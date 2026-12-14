package wr3d.combat
{
   /**
    * 6-zone anatomical body damage, injury, and athletic-tape service.
    *
    * Zones:
    *   0 = HEAD
    *   1 = TORSO (ribs / back)
    *   2 = LEFT_ARM (shoulder / arm)
    *   3 = RIGHT_ARM (shoulder / arm)
    *   4 = LEFT_LEG (knee / ankle / leg)
    *   5 = RIGHT_LEG (knee / ankle / leg)
    *
    * Key invariants:
    * - Arm injuries reduce strike power and breakout strength, NEVER blocking running or causing leg collapses.
    * - Leg injuries block running (unless taped), slow movement (capped at >= 0.62), and weaken heavy lifts (>= 0.55).
    * - Formal injuries deal proportional health loss (~14% of max health) instead of halving pHealth or wiping pHP.
    * - Athletic tape masks 70% of a zone's mechanical penalty until targeted hits/submissions shred it to 0.
    */
   public class LimbDamageService implements ILimbDamageService
   {
      public static const ZONE_HEAD:int = 0;
      public static const ZONE_TORSO:int = 1;
      public static const ZONE_LEFT_ARM:int = 2;
      public static const ZONE_RIGHT_ARM:int = 3;
      public static const ZONE_LEFT_LEG:int = 4;
      public static const ZONE_RIGHT_LEG:int = 5;
      public static const ZONE_COUNT:int = 6;

      private static const ZONE_LABELS:Array = ["HEAD", "BACK", "L-ARM", "R-ARM", "L-LEG", "R-LEG"];

      private static const MOVE_SPEED_FLOOR:Number = 0.62;
      private static const LIFT_SUCCESS_FLOOR:Number = 0.55;
      private static const STRIKE_POWER_FLOOR:Number = 0.60;
      private static const BREAKOUT_FLOOR:Number = 0.60;
      private static const TAPE_MASK_RATIO:Number = 0.70;

      private var _host:Object;
      private var _zoneHp:Array;
      private var _zoneInjured:Array;
      private var _zoneTape:Array;
      private var _zoneFlash:Array;

      public function LimbDamageService(host:Object)
      {
         this._host = host;
         this._zoneHp = [];
         this._zoneInjured = [];
         this._zoneTape = [];
         this._zoneFlash = [];
      }

      private function ensureWrestler(cyc:int):void
      {
         if (cyc <= 0)
         {
            return;
         }
         if (this._zoneHp[cyc] == null)
         {
            this.resetWrestler(cyc);
         }
      }

      public function resetAll(maxWrestlers:int):void
      {
         this._zoneHp = [];
         this._zoneInjured = [];
         this._zoneTape = [];
         this._zoneFlash = [];
         for (var i:int = 1; i <= maxWrestlers; i++)
         {
            this.resetWrestler(i);
         }
      }

      public function resetWrestler(cyc:int):void
      {
         if (cyc <= 0)
         {
            return;
         }
         this._zoneHp[cyc] = [100, 100, 100, 100, 100, 100];
         this._zoneInjured[cyc] = [false, false, false, false, false, false];
         this._zoneTape[cyc] = [0, 0, 0, 0, 0, 0];
         this._zoneFlash[cyc] = [0, 0, 0, 0, 0, 0];
      }

      public function getZoneHealth(cyc:int, zone:int):Number
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return 100;
         }
         this.ensureWrestler(cyc);
         return Number(this._zoneHp[cyc][zone]);
      }

      public function isZoneInjured(cyc:int, zone:int):Boolean
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return false;
         }
         this.ensureWrestler(cyc);
         return Boolean(this._zoneInjured[cyc][zone]);
      }

      public function hasAnyLegInjury(cyc:int):Boolean
      {
         return this.isZoneInjured(cyc, ZONE_LEFT_LEG) || this.isZoneInjured(cyc, ZONE_RIGHT_LEG);
      }

      public function hasAnyArmInjury(cyc:int):Boolean
      {
         return this.isZoneInjured(cyc, ZONE_LEFT_ARM) || this.isZoneInjured(cyc, ZONE_RIGHT_ARM);
      }

      public function getZoneTape(cyc:int, zone:int):Number
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return 0;
         }
         this.ensureWrestler(cyc);
         return Number(this._zoneTape[cyc][zone]);
      }

      public function applyTape(cyc:int, zone:int, amount:Number):void
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return;
         }
         this.ensureWrestler(cyc);
         var clamped:Number = amount;
         if (clamped < 0)
         {
            clamped = 0;
         }
         if (clamped > 100)
         {
            clamped = 100;
         }
         this._zoneTape[cyc][zone] = clamped;
      }

      /**
       * Effective zone integrity (0..1) factoring in formal injury and athletic tape masking.
       */
      private function effectiveZoneIntegrity(cyc:int, zone:int):Number
      {
         this.ensureWrestler(cyc);
         var hpRatio:Number = Number(this._zoneHp[cyc][zone]) / 100.0;
         if (this._zoneInjured[cyc][zone])
         {
            hpRatio *= 0.65;
         }
         var rawLoss:Number = 1.0 - hpRatio;
         if (rawLoss < 0)
         {
            rawLoss = 0;
         }
         var tape:Number = Number(this._zoneTape[cyc][zone]);
         if (tape > 0)
         {
            var tapeFactor:Number = (tape / 100.0) * TAPE_MASK_RATIO;
            rawLoss *= (1.0 - tapeFactor);
         }
         var effective:Number = 1.0 - rawLoss;
         return effective < 0 ? 0 : (effective > 1 ? 1 : effective);
      }

      public function applyZoneDamage(cyc:int, zone:int, amount:Number, isSubmission:Boolean = false):void
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT || amount <= 0)
         {
            return;
         }
         this.ensureWrestler(cyc);
         var tape:Number = Number(this._zoneTape[cyc][zone]);
         if (tape > 0)
         {
            var tapeDrain:Number = isSubmission ? amount * 1.15 : amount * 0.45;
            tape -= tapeDrain;
            if (tape < 0)
            {
               tape = 0;
            }
            this._zoneTape[cyc][zone] = tape;
         }
         var hp:Number = Number(this._zoneHp[cyc][zone]) - amount;
         if (hp < 0)
         {
            hp = 0;
         }
         this._zoneHp[cyc][zone] = hp;
         // Trigger live damage flash outline on the HUD for this exact body part
         this._zoneFlash[cyc][zone] = 8;
      }

      public function getZoneFlash(cyc:int, zone:int):int
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return 0;
         }
         this.ensureWrestler(cyc);
         return int(this._zoneFlash[cyc][zone]);
      }

      public function tickZoneFlashes(cyc:int):void
      {
         if (cyc <= 0)
         {
            return;
         }
         this.ensureWrestler(cyc);
         for (var z:int = 0; z < ZONE_COUNT; z++)
         {
            if (int(this._zoneFlash[cyc][z]) > 0)
            {
               this._zoneFlash[cyc][z] = int(this._zoneFlash[cyc][z]) - 1;
            }
         }
      }

      /**
       * Maps WR3D's exact contact zone code (this._host.contact) to the 6 anatomical zones:
       * - 1 or 13 -> LEGS (low kicks, leg sweeps, ankle impacts)
       * - 2 or 12 -> TORSO / ARMS (body punches, kicks, ribs, arms)
       * - 3 or 11 -> HEAD (head strikes, superkicks, clotheslines)
       */
      public function mapContactToZone(contact:int, sideHint:int = 0):int
      {
         if (contact == 1 || contact == 13)
         {
            return sideHint > 0 ? ZONE_RIGHT_LEG : ZONE_LEFT_LEG;
         }
         if (contact == 2 || contact == 12)
         {
            if (sideHint < 0)
            {
               return ZONE_LEFT_ARM;
            }
            if (sideHint > 0)
            {
               return ZONE_RIGHT_ARM;
            }
            return ZONE_TORSO;
         }
         if (contact == 3 || contact == 11)
         {
            return ZONE_HEAD;
         }
         return ZONE_TORSO;
      }

      /**
       * Routes grapple move impacts (MoveImpact) to the exact targeted body part.
       * - Basic mat slams (style == 1 low impact, level <= 6) do NOT damage body zones
       *   unless executed onto furniture/objects (onObject == true -> TORSO).
       * - High-impact moves (style == 0, 2, 4 playing sHighImpact: DDT, Brainbuster, Piledriver,
       *   Neckbreaker, Powerbomb) damage HEAD or TORSO.
       * - Limb-breaker moves (style == 3 playing sBend: Armbreaker, Dragon Screw) damage ARM or LEG.
       * Returns the damaged zone (0..5), or -1 if no body-part damage was applied.
       */
      public function applyGrappleMoveImpact(victimCyc:int, style:int, level:int, animId:int, onObject:Boolean = false):int
      {
         if (victimCyc <= 0)
         {
            return -1;
         }
         var isHighImpact:Boolean = (style == 0 || style == 2 || style == 3 || style == 4 || level >= 7);
         if (!isHighImpact && !onObject)
         {
            // Light/basic slams (e.g. standard Body Slam on empty mat) don't damage body zones
            return -1;
         }
         var zone:int = ZONE_TORSO;
         if (onObject && style == 1)
         {
            zone = ZONE_TORSO;
         }
         else if (style == 0 || style == 2 || style == 4)
         {
            // High-impact head/neck drops (DDT, Brainbuster, Piledriver, RKO, Stunner)
            zone = ZONE_HEAD;
         }
         else if (style == 3)
         {
            // Limb-breaker moves (playing sBend): map to arm or leg
            zone = (animId % 2 == 0) ? ZONE_LEFT_ARM : ZONE_LEFT_LEG;
         }
         else
         {
            // Heavy power slams / backbreakers (level >= 7)
            zone = ZONE_TORSO;
         }
         var dmg:Number = onObject ? (8 + level * 1.5) : (4 + level * 1.4);
         if (dmg > 20)
         {
            dmg = 20;
         }
         this.applyZoneDamage(victimCyc, zone, dmg, false);
         return zone;
      }

      /**
       * Applies a formal injury to the specified zone.
       * Deals a proportional health chunk (14% of max health) instead of halving pHealth or zeroing pHP.
       * Returns true if this zone injury should trigger an immediate knockdown (Head or Leg only).
       */
      public function applyZoneInjury(cyc:int, zone:int):Boolean
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return false;
         }
         this.ensureWrestler(cyc);
         this._zoneInjured[cyc][zone] = true;
         if (Number(this._zoneHp[cyc][zone]) > 25)
         {
            this._zoneHp[cyc][zone] = 25;
         }
         // Sync legacy pInjured code for compatibility with commentary / career / selling hooks
         if (this._host.pInjured != null)
         {
            this._host.pInjured[cyc] = this.mapZoneToLegacyInjury(zone);
         }
         // Proportional health reduction (~14% of max match health), never wiping the entire bar
         if (this._host.pHealth != null)
         {
            var optLen:Number = this._host.optLength > 0 ? Number(this._host.optLength) : 2;
            var maxHealth:Number = optLen * 5000;
            var chunk:Number = maxHealth * 0.14;
            var newHealth:Number = Number(this._host.pHealth[cyc]) - chunk;
            if (newHealth < maxHealth * 0.05)
            {
               newHealth = maxHealth * 0.05;
            }
            this._host.pHealth[cyc] = newHealth;
         }
         // Only Head or Leg injuries force an immediate knockdown; Arm/Torso injuries keep wrestler standing
         return (zone == ZONE_HEAD || zone == ZONE_LEFT_LEG || zone == ZONE_RIGHT_LEG);
      }

      public function mapImpactYToZone(impactY:Number, sideHint:int = 0):int
      {
         if (impactY >= 23)
         {
            return ZONE_HEAD;
         }
         if (impactY >= 12)
         {
            if (sideHint < 0)
            {
               return ZONE_LEFT_ARM;
            }
            if (sideHint > 0)
            {
               return ZONE_RIGHT_ARM;
            }
            return ZONE_TORSO;
         }
         return sideHint > 0 ? ZONE_RIGHT_LEG : ZONE_LEFT_LEG;
      }

      public function mapLegacyInjuryToZone(legacyCode:int):int
      {
         if (legacyCode >= 1 && legacyCode <= 3)
         {
            return ZONE_HEAD;
         }
         if (legacyCode == 4)
         {
            return ZONE_LEFT_ARM;
         }
         if (legacyCode >= 5 && legacyCode <= 8)
         {
            return ZONE_TORSO;
         }
         if (legacyCode == 9)
         {
            return ZONE_LEFT_LEG;
         }
         if (legacyCode == 10)
         {
            return ZONE_RIGHT_LEG;
         }
         return ZONE_TORSO;
      }

      public function mapZoneToLegacyInjury(zone:int):int
      {
         if (zone == ZONE_HEAD)
         {
            return 1;
         }
         if (zone == ZONE_LEFT_ARM || zone == ZONE_RIGHT_ARM)
         {
            return 4;
         }
         if (zone == ZONE_TORSO)
         {
            return 6;
         }
         if (zone == ZONE_LEFT_LEG)
         {
            return 9;
         }
         if (zone == ZONE_RIGHT_LEG)
         {
            return 10;
         }
         return 6;
      }

      public function canRun(cyc:int):Boolean
      {
         if (cyc <= 0)
         {
            return true;
         }
         this.ensureWrestler(cyc);
         // Only an untaped formal leg injury blocks running. Arm/Torso/Head injuries NEVER block running.
         if (this._zoneInjured[cyc][ZONE_LEFT_LEG] && Number(this._zoneTape[cyc][ZONE_LEFT_LEG]) <= 0)
         {
            return false;
         }
         if (this._zoneInjured[cyc][ZONE_RIGHT_LEG] && Number(this._zoneTape[cyc][ZONE_RIGHT_LEG]) <= 0)
         {
            return false;
         }
         return true;
      }

      public function getMoveSpeedMultiplier(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 1.0;
         }
         var legIntegrity:Number = (this.effectiveZoneIntegrity(cyc, ZONE_LEFT_LEG) + this.effectiveZoneIntegrity(cyc, ZONE_RIGHT_LEG)) * 0.5;
         var mult:Number = MOVE_SPEED_FLOOR + (1.0 - MOVE_SPEED_FLOOR) * legIntegrity;
         return mult < MOVE_SPEED_FLOOR ? MOVE_SPEED_FLOOR : (mult > 1.0 ? 1.0 : mult);
      }

      public function getLiftSuccessMultiplier(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 1.0;
         }
         var legIntegrity:Number = (this.effectiveZoneIntegrity(cyc, ZONE_LEFT_LEG) + this.effectiveZoneIntegrity(cyc, ZONE_RIGHT_LEG)) * 0.5;
         var torsoIntegrity:Number = this.effectiveZoneIntegrity(cyc, ZONE_TORSO);
         var combined:Number = legIntegrity * 0.65 + torsoIntegrity * 0.35;
         var mult:Number = LIFT_SUCCESS_FLOOR + (1.0 - LIFT_SUCCESS_FLOOR) * combined;
         return mult < LIFT_SUCCESS_FLOOR ? LIFT_SUCCESS_FLOOR : (mult > 1.0 ? 1.0 : mult);
      }

      public function getStrikePowerMultiplier(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 1.0;
         }
         var armIntegrity:Number = (this.effectiveZoneIntegrity(cyc, ZONE_LEFT_ARM) + this.effectiveZoneIntegrity(cyc, ZONE_RIGHT_ARM)) * 0.5;
         var mult:Number = STRIKE_POWER_FLOOR + (1.0 - STRIKE_POWER_FLOOR) * armIntegrity;
         return mult < STRIKE_POWER_FLOOR ? STRIKE_POWER_FLOOR : (mult > 1.0 ? 1.0 : mult);
      }

      public function getSubmissionBreakoutMultiplier(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 1.0;
         }
         var armIntegrity:Number = (this.effectiveZoneIntegrity(cyc, ZONE_LEFT_ARM) + this.effectiveZoneIntegrity(cyc, ZONE_RIGHT_ARM)) * 0.5;
         var torsoIntegrity:Number = this.effectiveZoneIntegrity(cyc, ZONE_TORSO);
         var combined:Number = armIntegrity * 0.60 + torsoIntegrity * 0.40;
         var mult:Number = BREAKOUT_FLOOR + (1.0 - BREAKOUT_FLOOR) * combined;
         return mult < BREAKOUT_FLOOR ? BREAKOUT_FLOOR : (mult > 1.0 ? 1.0 : mult);
      }

      /**
       * Probabilistic injury risk multiplier: Green=1.0x, Yellow=1.5x, Orange=2.2x, Red/0%=3.2x.
       * A green limb can still suffer a freak injury; a red limb is more likely, but never guaranteed.
       */
      public function getInjuryRiskMultiplier(cyc:int, zone:int):Number
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return 1.0;
         }
         this.ensureWrestler(cyc);
         var hp:Number = Number(this._zoneHp[cyc][zone]);
         if (hp >= 70)
         {
            return 1.0;
         }
         if (hp >= 40)
         {
            return 1.5;
         }
         if (hp >= 15)
         {
            return 2.2;
         }
         return 3.2;
      }

      /**
       * Per-tick chance (0..0.03) of randomly stumbling/falling while running when legs are yellow -> red.
       */
      public function getRunStumbleChance(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 0;
         }
         var legIntegrity:Number = (this.effectiveZoneIntegrity(cyc, ZONE_LEFT_LEG) + this.effectiveZoneIntegrity(cyc, ZONE_RIGHT_LEG)) * 0.5;
         if (legIntegrity >= 0.70)
         {
            return 0;
         }
         var damageRatio:Number = (0.70 - legIntegrity) / 0.70;
         return damageRatio * 0.025;
      }

      /**
       * Chance (0..0.18) of slipping/falling when climbing turnbuckles/cages due to bad back/legs.
       */
      public function getClimbFallChance(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 0;
         }
         var torsoIntegrity:Number = this.effectiveZoneIntegrity(cyc, ZONE_TORSO);
         var legIntegrity:Number = (this.effectiveZoneIntegrity(cyc, ZONE_LEFT_LEG) + this.effectiveZoneIntegrity(cyc, ZONE_RIGHT_LEG)) * 0.5;
         var combined:Number = torsoIntegrity * 0.65 + legIntegrity * 0.35;
         if (combined >= 0.70)
         {
            return 0;
         }
         return ((0.70 - combined) / 0.70) * 0.18;
      }

      /**
       * Chance (0..0.32) of buckling/failing when lifting an opponent or carrying heavy furniture due to bad back/legs.
       */
      public function getLiftFailChance(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 0;
         }
         var torsoIntegrity:Number = this.effectiveZoneIntegrity(cyc, ZONE_TORSO);
         var legIntegrity:Number = (this.effectiveZoneIntegrity(cyc, ZONE_LEFT_LEG) + this.effectiveZoneIntegrity(cyc, ZONE_RIGHT_LEG)) * 0.5;
         var combined:Number = torsoIntegrity * 0.60 + legIntegrity * 0.40;
         if (combined >= 0.70)
         {
            return 0;
         }
         return ((0.70 - combined) / 0.70) * 0.32;
      }

      /**
       * Stun/groggy duration multiplier (1.0x healthy -> up to 1.45x on severely damaged head).
       */
      public function getStunDurationMultiplier(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 1.0;
         }
         var headIntegrity:Number = this.effectiveZoneIntegrity(cyc, ZONE_HEAD);
         return 1.0 + (1.0 - headIntegrity) * 0.45;
      }

      /**
       * Reversal sharpness multiplier (1.0x healthy -> down to 0.72x on severely damaged head).
       */
      public function getHeadReversalMultiplier(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 1.0;
         }
         var headIntegrity:Number = this.effectiveZoneIntegrity(cyc, ZONE_HEAD);
         return 0.72 + headIntegrity * 0.28;
      }

      /**
       * Tap-out odds multiplier when a submission targets a weakened or formally injured body zone.
       * Green=1.0x, Yellow=1.35x, Orange=1.75x, Red=2.25x, Formally Injured=3.0x.
       */
      public function getSubmissionTapOutMultiplier(cyc:int, zone:int):Number
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return 1.0;
         }
         this.ensureWrestler(cyc);
         if (this._zoneInjured[cyc][zone])
         {
            return Number(this._zoneTape[cyc][zone]) > 0 ? 1.85 : 3.0;
         }
         var hp:Number = Number(this._zoneHp[cyc][zone]);
         if (hp >= 70)
         {
            return 1.0;
         }
         if (hp >= 40)
         {
            return 1.35;
         }
         if (hp > 15)
         {
            return 1.75;
         }
         return 2.25;
      }

      /**
       * Maps WR3D submission animation IDs to the anatomical zone they target.
       * Leg locks (Figure-4, Sharpshooter, Ankle Lock, Single-Leg Crab) -> LEG
       * Arm locks (Armbar, Kimura, Fujiwara, Crossface Arm) -> ARM
       * Back/Torso holds (Boston Crab, Bearhug, Camel Clutch, Abdominal Stretch) -> TORSO
       * Chokes/Headlocks (Sleeper, Guillotine, Triangle, Cobra Clutch) -> HEAD
       */
      public function mapSubmissionAnimToZone(animId:int):int
      {
         // Ground leg submissions (ankle lock, figure-4, sharpshooter, STF leg, knee bar)
         if (animId == 350 || animId == 351 || animId == 352 || animId == 353 || animId == 355 || animId == 357 || animId == 364 || animId == 365)
         {
            return (animId % 2 == 0) ? ZONE_LEFT_LEG : ZONE_RIGHT_LEG;
         }
         // Arm submissions (armbar, kimura, hammerlock, wristlock, chickenwing)
         if (animId == 213 || animId == 240 || animId == 320 || animId == 325 || animId == 356 || animId == 358 || animId == 359 || animId == 366 || animId == 367)
         {
            return (animId % 2 == 0) ? ZONE_LEFT_ARM : ZONE_RIGHT_ARM;
         }
         // Back/Torso submissions (bearhug, boston crab, camel clutch, torture rack, abdominal stretch)
         if (animId == 216 || animId == 217 || animId == 218 || animId == 219 || animId == 321 || animId == 354 || animId == 360 || animId == 361)
         {
            return ZONE_TORSO;
         }
         // Default head/neck chokes & holds (sleeper, guillotine, headlock, dragon sleeper)
         return ZONE_HEAD;
      }

      /**
       * Returns HUD severity level: 0=green (>=70), 1=yellow (40..69), 2=orange (15..39), 3=red (<15 or injured).
       */
      public function getZoneSeverity(cyc:int, zone:int):int
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return 0;
         }
         this.ensureWrestler(cyc);
         if (this._zoneInjured[cyc][zone])
         {
            return 3;
         }
         var hp:Number = Number(this._zoneHp[cyc][zone]);
         if (hp >= 70)
         {
            return 0;
         }
         if (hp >= 40)
         {
            return 1;
         }
         if (hp >= 15)
         {
            return 2;
         }
         return 3;
      }

      public function getInjuredSummaryLabel(cyc:int):String
      {
         if (cyc <= 0)
         {
            return "";
         }
         this.ensureWrestler(cyc);
         var parts:Array = [];
         for (var z:int = 0; z < ZONE_COUNT; z++)
         {
            if (this._zoneInjured[cyc][z])
            {
               parts.push(ZONE_LABELS[z]);
            }
         }
         return parts.join(" ");
      }
   }
}
