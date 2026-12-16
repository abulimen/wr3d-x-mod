package wr3d.combat
{
   /**
    * Unified Heavy Furniture Weapon Engine (Blueprints 1 + 2 + 3):
    * - Canonical mass ratings for real-wrestling furniture (Steel Steps, Trashcan, Chair, Table, Ladder, Stretcher, Wheelchair, Casket)
    * - Live Strength-to-Mass Carry & Launch Envelope (WeightPhysicsService + LimbDamageService arm/back integrity)
    * - Leaky Momentum Capacitor charging on sprint strides
    * - Charging Battering-Ram Attack (2x steel-chair impact, push-through knockback, per-swing hit registry, 3-frame hitstop)
    * - Ballistic Furniture Launch (gravity arc, Strength-scaled throw velocity, anti-juggle bounce lock, ground pin-down)
    * - Bidirectional Carry-Parity Watchdog (iCarrier[pCarrying[cyc]] == cyc) to prevent stuck-in-hand soft-locks
    */
   public class HeavyFurnitureWeaponService implements IHeavyFurnitureWeaponService
   {
      public static const TIER_EASY:int = 0;
      public static const TIER_STRAINED:int = 1;
      public static const TIER_SHOVE:int = 2;
      public static const TIER_BLOCKED:int = 3;

      public static const STATE_NONE:int = 0;
      public static const STATE_CARRIED:int = 1;
      public static const STATE_RAMMING:int = 2;
      public static const STATE_PROJECTILE:int = 3;

      private var _host:Object;
      private var _capacitor:Array;
      private var _ramTicks:Array;
      private var _ramSlideTicks:Array;
      private var _ramHitMap:Array;
      private var _ramItem:Array;
      private var _ramDidHit:Array;

      private var _projActive:Array;
      private var _projOwner:Array;
      private var _projVelY:Array;
      private var _projSpeed:Array;
      private var _projAngle:Array;
      private var _projHitMap:Array;
      private var _antiJuggleTicks:Array;

      private var _pinnedTicks:Array;
      private var _hitstopTicks:int;

      public function HeavyFurnitureWeaponService(host:Object)
      {
         this._host = host;
         this.resetMatch();
      }

      public function resetMatch():void
      {
         this._capacitor = [];
         this._ramTicks = [];
         this._ramSlideTicks = [];
         this._ramHitMap = [];
         this._ramItem = [];
         this._ramDidHit = [];
         this._projActive = [];
         this._projOwner = [];
         this._projVelY = [];
         this._projSpeed = [];
         this._projAngle = [];
         this._projHitMap = [];
         this._antiJuggleTicks = [];
         this._pinnedTicks = [];
         this._hitstopTicks = 0;
      }

      public function getFurnitureMass(itemType:int):Number
      {
         // Light (1.0): Chair (4), Trashcan (6), Steel Chair (7), 2 Chairs (10)
         if (itemType == 4 || itemType == 6 || itemType == 7 || itemType == 10) return 1.0;
         // Medium (1.8): Desk (1), Ladder (2), Table (3), Flaming table (13), Contract table (18), Glass table (19)
         if (itemType == 1 || itemType == 2 || itemType == 3 || itemType == 13 || itemType == 18 || itemType == 19) return 1.8;
         // Heavy (2.7): Steel Steps (5), Big Ladder (8), Stretcher (15), Wheelchair (17)
         if (itemType == 5 || itemType == 8 || itemType == 15 || itemType == 17) return 2.7;
         // Super-Heavy (3.6): Casket (16)
         if (itemType == 16) return 3.6;
         // Uncarryable massive arena fixtures (Ambulance 14, Pool table 22, Bed 23, Barricades 12, Table tower 9, TNT 11)
         return 99.0;
      }

      public function isCarryableType(itemType:int):Boolean
      {
         return this.getFurnitureMass(itemType) < 10.0;
      }

      private function getLiveLiftCeiling(cyc:int):Number
      {
         if (!this._host || cyc <= 0) return 2.0;
         var str:Number = (this._host.pStat && this._host.pStat[cyc]) ? Number(this._host.pStat[cyc][2]) : 75;
         if (isNaN(str) || str <= 0) str = 75;
         var massScale:Number = 1.0;
         if (this._host.GetWeightPhysics != null && this._host.GetWeightPhysics() != null)
         {
            massScale = Number(this._host.GetWeightPhysics().getWrestlerMass(cyc));
            if (isNaN(massScale) || massScale <= 0) massScale = 1.0;
         }
         var limbMult:Number = 1.0;
         if (this._host.GetLimbDamageService != null && this._host.GetLimbDamageService() != null)
         {
            limbMult = Number(this._host.GetLimbDamageService().getCarryPowerMultiplier(cyc));
            if (isNaN(limbMult) || limbMult <= 0) limbMult = 1.0;
         }
         // Powerhouse (Str 90+, mass 1.15) -> ceiling ~4.1 (easily hoists & hurls Steel Steps 2.7 & Casket 3.6)
         // Average wrestler (Str 75, mass 1.0) -> ceiling ~3.0 (strains Steps 2.7, shoves Casket 3.6)
         // Cruiserweight (Str 55, mass 0.82) -> ceiling ~1.9 (hoists Chairs/Tables, shoves Steps, blocked on Casket)
         return (str / 25.0) * (0.65 + massScale * 0.35) * limbMult;
      }

      public function getCarryTier(cyc:int, itemId:int):int
      {
         if (!this._host || cyc <= 0 || itemId <= 0 || !this._host.iType) return TIER_BLOCKED;
         var iType:int = int(this._host.iType[itemId]);
         var mass:Number = this.getFurnitureMass(iType);
         if (mass >= 10.0) return TIER_BLOCKED;
         var ceiling:Number = this.getLiveLiftCeiling(cyc);
         if (ceiling <= 0.1) return TIER_BLOCKED;
         var ratio:Number = mass / ceiling;
         if (ratio < 0.55) return TIER_EASY;
         if (ratio <= 0.95) return TIER_STRAINED;
         if (ratio <= 1.30) return TIER_SHOVE;
         return TIER_BLOCKED;
      }

      public function canLaunch(cyc:int, itemId:int):Boolean
      {
         var tier:int = this.getCarryTier(cyc, itemId);
         return (tier == TIER_EASY || tier == TIER_STRAINED);
      }

      public function getCarrySpeedMultiplier(cyc:int, itemId:int):Number
      {
         var tier:int = this.getCarryTier(cyc, itemId);
         if (tier == TIER_EASY) return 1.15;
         if (tier == TIER_STRAINED) return 0.85;
         if (tier == TIER_SHOVE) return 0.62;
         return 0.45;
      }

      public function getCapacitor(cyc:int):Number
      {
         if (cyc <= 0 || this._capacitor[cyc] == null) return 0;
         return Number(this._capacitor[cyc]);
      }

      public function isRamming(cyc:int):Boolean
      {
         if (cyc <= 0) return false;
         return (int(this._ramTicks[cyc]) > 0 || int(this._ramSlideTicks[cyc]) > 0);
      }

      public function isProjectileLocked(itemId:int):Boolean
      {
         if (itemId <= 0) return false;
         return Boolean(this._projActive[itemId]) || int(this._antiJuggleTicks[itemId]) > 0;
      }

      public function isPinnedByItem(cyc:int):Boolean
      {
         return (cyc > 0 && int(this._pinnedTicks[cyc]) > 0);
      }

      public function consumeHitstopTick():Boolean
      {
         if (this._hitstopTicks > 0)
         {
            this._hitstopTicks--;
            return true;
         }
         return false;
      }

      /**
       * Starts a charging Battering-Ram attack (or Ground Drop Smash if over a downed rival)
       * using the currently carried furniture item.
       */
      public function startRam(cyc:int):Boolean
      {
         if (!this._host || cyc <= 0 || !this._host.pCarrying) return false;
         var itemId:int = int(this._host.pCarrying[cyc]);
         if (itemId <= 0 || this.isRamming(cyc)) return false;
         if (int(this._host.pAnim[cyc]) != 141) return false;

         this._ramItem[cyc] = itemId;
         this._ramTicks[cyc] = 14;
         this._ramSlideTicks[cyc] = 0;
         this._ramHitMap[cyc] = {};
         this._ramDidHit[cyc] = false;
         // Boost capacitor slightly on lunge initiation so even standing rams feel forceful
         var cap:Number = this.getCapacitor(cyc);
         if (cap < 0.35) cap = 0.35;
         this._capacitor[cyc] = cap;

         if (this._host.ProduceSound != null && this._host.sSwing != null)
         {
            this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.45);
         }
         return true;
      }

      /**
       * Launches/hurls the currently carried furniture as a ballistic projectile if the wrestler is strong enough.
       * Transfers carrier sprint capacitor + Strength into horizontal flight speed & gravity arc.
       */
      public function launchCarried(cyc:int):Boolean
      {
         if (!this._host || cyc <= 0 || !this._host.pCarrying) return false;
         var itemId:int = int(this._host.pCarrying[cyc]);
         if (itemId <= 0) return false;
         if (!this.canLaunch(cyc, itemId)) return false;

         var cap:Number = this.getCapacitor(cyc);
         var str:Number = (this._host.pStat && this._host.pStat[cyc]) ? Number(this._host.pStat[cyc][2]) : 75;
         var mass:Number = this.getFurnitureMass(int(this._host.iType[itemId]));
         var power:Number = Math.max(0.7, Math.min(1.6, (str / 75.0) * (1.8 / Math.max(1.0, mass)) + cap * 0.45));

         // Detach cleanly from carrier
         this._host.iCarrier[itemId] = 0;
         this._host.pCarrying[cyc] = 0;
         this._ramTicks[cyc] = 0;
         this._ramSlideTicks[cyc] = 0;
         this._ramItem[cyc] = 0;
         this._capacitor[cyc] = 0;

         // Enter ballistic projectile state
         var angle:Number = Number(this._host.pA[cyc]);
         this._projActive[itemId] = true;
         this._projOwner[itemId] = cyc;
         this._projAngle[itemId] = angle;
         this._projSpeed[itemId] = 3.2 + power * 2.1;
         this._projVelY[itemId] = 3.2 + power * 1.6;
         this._projHitMap[itemId] = {};
         this._antiJuggleTicks[itemId] = 20;

         if (this._host.iTravelA) this._host.iTravelA[itemId] = angle;
         if (this._host.iTravel) this._host.iTravel[itemId] = this._projSpeed[itemId] * 0.5;
         if (this._host.ChangeAnim != null)
         {
            this._host.ChangeAnim(cyc, 144);
         }
         if (this._host.ProduceSound != null && this._host.sSwing != null)
         {
            this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.65);
         }
         return true;
      }

      public function tickMatch():void
      {
         if (!this._host || !this._host.pActive) return;
         var nPlays:int = int(this._host.no_plays);
         var nItems:int = int(this._host.no_items);

         // 1. Reconcile bidirectional carry parity first (prevents stuck-in-hand / orphan locks)
         this.reconcileCarryParity();

         // 2. Tick per-wrestler momentum capacitor, ramming lunge, deceleration slide, and ground pin-down
         for (var cyc:int = 1; cyc <= nPlays; cyc++)
         {
            if (int(this._host.pActive[cyc]) <= 0) continue;

            if (int(this._pinnedTicks[cyc]) > 0)
            {
               this._pinnedTicks[cyc] = int(this._pinnedTicks[cyc]) - 1;
               if (this._host.pDT && int(this._host.pDT[cyc]) < 15)
               {
                  this._host.pDT[cyc] = 15;
               }
            }

            var carried:int = this._host.pCarrying ? int(this._host.pCarrying[cyc]) : 0;
            if (carried > 0 && int(this._host.pAnim[cyc]) == 141)
            {
               var isMoving:Boolean = (this._host.pWalkTim && int(this._host.pWalkTim[cyc]) > 0);
               var isSprinting:Boolean = (this._host.pRun && int(this._host.pRun[cyc]) > 0) || (this._host.pRunUp && int(this._host.pRunUp[cyc]) > 0);
               var cap:Number = this.getCapacitor(cyc);
               if (isSprinting)
               {
                  cap = Math.min(1.0, cap + 0.08);
               }
               else if (isMoving)
               {
                  cap = Math.min(0.65, cap + 0.035);
               }
               else
               {
                  cap = Math.max(0, cap - 0.06);
               }
               this._capacitor[cyc] = cap;
            }
            else if (int(this._ramTicks[cyc]) <= 0)
            {
               this._capacitor[cyc] = 0;
            }

            // Active Battering-Ram lunge tick
            if (int(this._ramTicks[cyc]) > 0)
            {
               this.tickRammingWrestler(cyc);
            }
            else if (int(this._ramSlideTicks[cyc]) > 0)
            {
               this._ramSlideTicks[cyc] = int(this._ramSlideTicks[cyc]) - 1;
               if (this._host.Advance != null)
               {
                  this._host.Advance(cyc, this._host.pA[cyc], 0.65);
               }
            }
         }

         // 3. Tick ballistic furniture projectiles & anti-juggle locks
         for (var it:int = 1; it <= nItems; it++)
         {
            if (int(this._antiJuggleTicks[it]) > 0)
            {
               this._antiJuggleTicks[it] = int(this._antiJuggleTicks[it]) - 1;
            }
            if (Boolean(this._projActive[it]))
            {
               this.tickProjectileItem(it);
            }
         }
      }

      private function tickRammingWrestler(cyc:int):void
      {
         var itemId:int = int(this._ramItem[cyc]);
         if (itemId <= 0 || !this._host.pCarrying || int(this._host.pCarrying[cyc]) != itemId || int(this._host.pAnim[cyc]) != 141)
         {
            this._ramTicks[cyc] = 0;
            this._ramSlideTicks[cyc] = 0;
            return;
         }

         var rem:int = int(this._ramTicks[cyc]) - 1;
         this._ramTicks[cyc] = rem;

         // Drive aggressive forward charging ram movement + running-carry stride pose
         var cap:Number = this.getCapacitor(cyc);
         var lungeSpeed:Number = 2.6 + cap * 1.8;
         if (this._host.Advance != null)
         {
            this._host.Advance(cyc, this._host.pA[cyc], lungeSpeed);
         }
         if (this._host.pAnimFrame && this._host.animID)
         {
            this._host.pAnimFrame[cyc] = this._host.animID[9] + 47 + ((14 - rem) % 4);
            this._host.pTransition[cyc] = 3;
         }
         if (this._host.iX && this._host.iZ && this._host.AdvanceX != null)
         {
            var depth:Number = (this._host.iCarryDepth && this._host.iType) ? Number(this._host.iCarryDepth[this._host.iType[itemId]]) : 16;
            this._host.iX[itemId] = Number(this._host.pX[cyc]) + Number(this._host.AdvanceX(this._host.pA[cyc], depth + 3));
            this._host.iZ[itemId] = Number(this._host.pZ[cyc]) + Number(this._host.AdvanceZ(this._host.pA[cyc], depth + 3));
            this._host.iA[itemId] = this._host.pA[cyc] + (this._host.iCarryA ? Number(this._host.iCarryA[this._host.iType[itemId]]) : 90);
         }

         // Sweep furniture footprint against all opponents using per-swing hit registry
         var hitMap:Object = this._ramHitMap[cyc];
         var mass:Number = this.getFurnitureMass(int(this._host.iType[itemId]));
         var hitRadius:Number = 26 + mass * 2.5;
         var nPlays:int = int(this._host.no_plays);

         for (var v:int = 1; v <= nPlays; v++)
         {
            if (v == cyc || int(this._host.pActive[v]) <= 0 || hitMap[v]) continue;
            if (Math.abs(Number(this._host.pGround[cyc]) - Number(this._host.pGround[v])) > 12) continue;
            var dx:Number = Number(this._host.iX[itemId]) - Number(this._host.pX[v]);
            var dz:Number = Number(this._host.iZ[itemId]) - Number(this._host.pZ[v]);
            var dist:Number = Math.sqrt(dx * dx + dz * dz);
            if (dist <= hitRadius)
            {
               hitMap[v] = true;
               this._ramDidHit[cyc] = true;
               this.applyFurnitureImpact(cyc, v, itemId, true, cap);
               // Slight momentum drag per victim struck
               this._capacitor[cyc] = Math.max(0.2, cap * 0.72);
            }
         }

         // Committed deceleration slide on whiff
         if (rem <= 0 && !Boolean(this._ramDidHit[cyc]))
         {
            this._ramSlideTicks[cyc] = 6;
         }
      }

      private function tickProjectileItem(itemId:int):void
      {
         var spd:Number = Number(this._projSpeed[itemId]);
         var ang:Number = Number(this._projAngle[itemId]);
         var velY:Number = Number(this._projVelY[itemId]);
         var owner:int = int(this._projOwner[itemId]);

         if (this._host.AdvanceX != null)
         {
            this._host.iX[itemId] = Number(this._host.iX[itemId]) + Number(this._host.AdvanceX(ang, spd));
            this._host.iZ[itemId] = Number(this._host.iZ[itemId]) + Number(this._host.AdvanceZ(ang, spd));
         }
         this._host.iY[itemId] = Number(this._host.iY[itemId]) + velY;
         velY -= 0.48;
         this._projVelY[itemId] = velY;
         this._projSpeed[itemId] = spd * 0.96;

         // Check mid-flight collision with opponents
         var hitMap:Object = this._projHitMap[itemId];
         var nPlays:int = int(this._host.no_plays);
         var hitRadius:Number = 24;
         for (var v:int = 1; v <= nPlays; v++)
         {
            if (v == owner || int(this._host.pActive[v]) <= 0 || hitMap[v]) continue;
            var dx:Number = Number(this._host.iX[itemId]) - Number(this._host.pX[v]);
            var dz:Number = Number(this._host.iZ[itemId]) - Number(this._host.pZ[v]);
            var dy:Number = Math.abs(Number(this._host.iY[itemId]) - (Number(this._host.pY[v]) + 14));
            if (Math.sqrt(dx * dx + dz * dz) <= hitRadius && dy <= 24)
            {
               hitMap[v] = true;
               this.applyFurnitureImpact(owner, v, itemId, false, Math.min(1.0, spd / 5.0));
               // Deflect & dampen projectile after impact
               this._projSpeed[itemId] = spd * 0.35;
               if (this._projVelY[itemId] > 0) this._projVelY[itemId] = -0.5;
            }
         }

         // Check landing on iGround
         var gY:Number = (this._host.iGround && !isNaN(Number(this._host.iGround[itemId]))) ? Number(this._host.iGround[itemId]) : 0;
         if (Number(this._host.iY[itemId]) <= gY)
         {
            this._host.iY[itemId] = gY;
            this._projActive[itemId] = false;
            this._projVelY[itemId] = 0;
            this._antiJuggleTicks[itemId] = 14;
            if (this._host.iTravel) this._host.iTravel[itemId] = Math.min(1.2, spd * 0.35);
            if (this._host.ProduceSound != null && this._host.iSound && this._host.iType)
            {
               this._host.ProduceSound(this._host.iSound[this._host.iType[itemId]], this._host.iX[itemId], this._host.iZ[itemId], 0.75);
            }
            if (this._host.ShakeRing != null)
            {
               this._host.ShakeRing(owner, 2);
            }
         }
      }

      private function applyFurnitureImpact(attacker:int, victim:int, itemId:int, isRam:Boolean, intensity:Number):void
      {
         var iType:int = this._host.iType ? int(this._host.iType[itemId]) : 5;
         var mass:Number = this.getFurnitureMass(iType);
         // 2x Steel Chair impact for heavy ram (~480..680), strong projectile damage (~320..520)
         var baseDmg:Number = isRam ? (360 + mass * 75 + intensity * 120) : (240 + mass * 65 + intensity * 100);
         if (this._host.pHealth)
         {
            this._host.pHealth[victim] = Number(this._host.pHealth[victim]) - baseDmg;
         }
         if (this._host.pDT && this._host.GetDT != null)
         {
            this._host.pDT[victim] = Number(this._host.pDT[victim]) + this._host.GetDT(victim, baseDmg);
         }
         else if (this._host.pDT)
         {
            this._host.pDT[victim] = Number(this._host.pDT[victim]) + 45;
         }
         if (this._host.pHP)
         {
            this._host.pHP[victim] = 0;
         }
         // Heavy LimbDamageService trauma (Torso/Head for standing ram, or overlapping zone for ground drop)
         var wasDowned:Boolean = (this._host.AttackViable != null && int(this._host.AttackViable(victim)) >= 3);
         if (this._host.GetLimbDamageService != null && this._host.GetLimbDamageService() != null)
         {
            var zone:int = (iType == 5 || mass >= 2.5) ? LimbDamageService.ZONE_HEAD : LimbDamageService.ZONE_TORSO;
            this._host.GetLimbDamageService().applyZoneDamage(victim, zone, Math.min(26, 12 + mass * 4.5), false);
            this._host.GetLimbDamageService().applyZoneDamage(victim, LimbDamageService.ZONE_TORSO, Math.min(18, 8 + mass * 3.0), false);
         }
         // Sound & Ring Shake & Crowd Pop
         if (this._host.ProduceSound != null)
         {
            if (this._host.iSound && this._host.iSound[iType] != null)
            {
               this._host.ProduceSound(this._host.iSound[iType], this._host.pX[victim], this._host.pZ[victim], 1.0);
            }
            if (this._host.sHighImpact && this._host.sHighImpact[5] != null)
            {
               this._host.ProduceSound(this._host.sHighImpact[5], this._host.pX[victim], this._host.pZ[victim], 1.0);
            }
         }
         if (this._host.PainSound != null) this._host.PainSound(victim, 1.0);
         if (this._host.Pop != null) this._host.Pop(attacker, -1, 0.9);
         if (this._host.ShakeRing != null) this._host.ShakeRing(victim, 3);
         if (this._host.ImpactChecks != null) this._host.ImpactChecks(attacker, victim);

         // Knockdown + Push-through shove velocity
         var pushAngle:Number = isRam ? Number(this._host.pA[attacker]) : Number(this._projAngle[itemId]);
         if (this._host.pTravelA) this._host.pTravelA[victim] = pushAngle;
         if (this._host.pTravel) this._host.pTravel[victim] = isRam ? (3.5 + mass * 0.4) : (2.6 + mass * 0.3);
         if (wasDowned)
         {
            // Ground Drop / Projectile Pin-Down on downed victim!
            this._pinnedTicks[victim] = 35;
            if (this._host.GroundReaction != null) this._host.GroundReaction(victim, 2);
         }
         else
         {
            if (this._host.SellBackFall != null)
            {
               this._host.SellBackFall(victim);
            }
            else if (this._host.ChangeAnim != null)
            {
               this._host.ChangeAnim(victim, 70);
            }
         }
         // Crisp 3-frame WWE impact hitstop!
         this._hitstopTicks = (mass >= 2.5) ? 3 : 2;
      }

      /**
       * Constant-time bidirectional parity watchdog:
       * Guarantees iCarrier[pCarrying[cyc]] == cyc and pCarrying[iCarrier[it]] == it
       * so interrupted pickups, grapples, or reversals NEVER glue furniture to a wrestler.
       */
      public function reconcileCarryParity():void
      {
         if (!this._host || !this._host.pCarrying || !this._host.iCarrier) return;
         var nPlays:int = int(this._host.no_plays);
         var nItems:int = int(this._host.no_items);

         for (var cyc:int = 1; cyc <= nPlays; cyc++)
         {
            var it:int = int(this._host.pCarrying[cyc]);
            if (it <= 0) continue;
            var anim:int = this._host.pAnim ? int(this._host.pAnim[cyc]) : 0;
            var grappled:Boolean = (this._host.pGrappler && int(this._host.pGrappler[cyc]) > 0);
            var invalidItem:Boolean = (it > nItems || int(this._host.iCarrier[it]) != cyc);
            var invalidAnim:Boolean = (anim != 140 && anim != 141 && anim != 20 && anim != 23);
            if (grappled || invalidItem || invalidAnim)
            {
               if (it > 0 && it <= nItems && int(this._host.iCarrier[it]) == cyc)
               {
                  this._host.iCarrier[it] = 0;
               }
               this._host.pCarrying[cyc] = 0;
               this._ramTicks[cyc] = 0;
               this._ramSlideTicks[cyc] = 0;
               this._capacitor[cyc] = 0;
            }
         }

         for (var j:int = 1; j <= nItems; j++)
         {
            var owner:int = int(this._host.iCarrier[j]);
            if (owner <= 0) continue;
            if (owner > nPlays || int(this._host.pCarrying[owner]) != j)
            {
               this._host.iCarrier[j] = 0;
            }
         }
      }
   }
}
