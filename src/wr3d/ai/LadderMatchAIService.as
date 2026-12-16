package wr3d.ai
{
   public class LadderMatchAIService implements ILadderMatchAIService
   {
      public static const ACT_STUNNED:int = 0;
      public static const ACT_KEEP_CLIMBING:int = 1;
      public static const ACT_CLIMB_ALARM_INTERCEPT:int = 2;
      public static const ACT_CARRY_TO_CENTER:int = 3;
      public static const ACT_SNEAK_CLIMB:int = 4;
      public static const ACT_CLEAR_BASE:int = 5;
      public static const ACT_REPAIR_LADDER:int = 6;
      public static const ACT_FETCH_LADDER:int = 7;
      public static const ACT_COMBAT:int = 8;

      public static const LADDER_MAX_HITS:int = 10;
      public static const CENTER_RADIUS:Number = 26;
      public static const DROP_CENTER_RADIUS:Number = 20;
      public static const REPAIR_SAFE_RADIUS:Number = 42;
      public static const BASE_THREAT_RADIUS:Number = 58;
      public static const CLIMB_DEBOUNCE_TICKS:int = 3;
      public static const ALARM_COMMIT_TICKS:int = 20;
      public static const CLAIM_TTL_TICKS:int = 90;
      public static const STUCK_TICKS_LIMIT:int = 35;
      public static const LADDER_COOLDOWN_TICKS:int = 90;
      public static const PICKUP_RETRY_TICKS:int = 22;

      private var _host:Object;
      private var _tick:int;
      private var _ladderHits:Array;
      private var _climberTicks:Array;
      private var _alarmCommit:Array;
      private var _alarmTarget:Array;
      private var _claims:Array;
      private var _claimExpiry:Array;
      private var _anchorX:Array;
      private var _anchorZ:Array;
      private var _stuckTicks:Array;
      private var _abandonCarry:Array;
      private var _ladderCooldown:Object;
      private var _lastPickupTick:Array;
      private var _pickupFails:Object;
      private var _topGrabTicks:Array;
      private var _prizeWeapon:int;

      private var _activeClimbers:Array;
      private var _centeredLadder:int;
      private var _inRingIntactLadders:Array;
      private var _inRingBrokenLadders:Array;
      private var _ringsideLadders:Array;
      private var _assignedClimber:Array;

      public function LadderMatchAIService(host:Object)
      {
         this._host = host;
         this.resetMatch();
      }

      public function resetMatch():void
      {
         this._tick = 0;
         this._ladderHits = [];
         this._climberTicks = [];
         this._alarmCommit = [];
         this._alarmTarget = [];
         this._claims = [];
         this._claimExpiry = [];
         this._anchorX = [];
         this._anchorZ = [];
         this._stuckTicks = [];
         this._abandonCarry = [];
         this._ladderCooldown = {};
         this._lastPickupTick = [];
         this._pickupFails = {};
         this._topGrabTicks = [];
         this._prizeWeapon = 0;
         this._activeClimbers = [];
         this._centeredLadder = 0;
         this._inRingIntactLadders = [];
         this._inRingBrokenLadders = [];
         this._ringsideLadders = [];
         this._assignedClimber = [];
      }

      public function isLadderItem(itemId:int):Boolean
      {
         if (!this._host || itemId <= 0)
         {
            return false;
         }
         if (this._host.no_items != null && itemId > int(this._host.no_items))
         {
            return false;
         }
         // Note: WR3D does NOT have an iActive array; only check it if a test harness defines it
         if (this._host.iActive != null && int(this._host.iActive[itemId]) <= 0)
         {
            return false;
         }
         var t:int = this._host.iType ? int(this._host.iType[itemId]) : 0;
         if (t <= 0)
         {
            return false;
         }
         if (this._host.iName && this._host.iName[t] != null)
         {
            var nm:String = String(this._host.iName[t]).toLowerCase();
            if (nm.indexOf("ladder") >= 0 && nm.indexOf("table") < 0)
            {
               return true;
            }
            return false;
         }
         return t == 8 || t == 9;
      }

      private function safeInt(arr:Array, idx:int):int
      {
         if (!arr || idx < 0 || arr[idx] == null)
         {
            return 0;
         }
         return int(arr[idx]);
      }

      public function processLadderImpact(itemId:int):Boolean
      {
         if (itemId <= 0)
         {
            return true;
         }
         var hits:int = this.safeInt(this._ladderHits, itemId) + 1;
         if (hits < LADDER_MAX_HITS)
         {
            this._ladderHits[itemId] = hits;
            return false;
         }
         this._ladderHits[itemId] = 0;
         return true;
      }

      public function getLadderHitsRemaining(itemId:int):int
      {
         if (itemId <= 0)
         {
            return 0;
         }
         var rem:int = LADDER_MAX_HITS - this.safeInt(this._ladderHits, itemId);
         return rem > 0 ? rem : 0;
      }

      public function repairLadder(itemId:int):Boolean
      {
         if (!this._host || !this.isLadderItem(itemId))
         {
            return false;
         }
         if (this._host.iBroken)
         {
            this._host.iBroken[itemId] = 0;
         }
         if (this._host.iAnim)
         {
            this._host.iAnim[itemId] = 20;
         }
         if (this._host.iAnimTim)
         {
            this._host.iAnimTim[itemId] = 0;
         }
         this._ladderHits[itemId] = 0;
         this._claims[itemId] = 0;
         this._claimExpiry[itemId] = 0;
         return true;
      }

      private function isInRingGround(g:Number):Boolean
      {
         var rg:Number = this._host.ringGround != null ? Number(this._host.ringGround) : 25.5;
         return Math.abs(g - rg) < 1.5;
      }

      private function dist2D(x1:Number, z1:Number, x2:Number, z2:Number):Number
      {
         var dx:Number = x1 - x2;
         var dz:Number = z1 - z2;
         return Math.sqrt(dx * dx + dz * dz);
      }

      private function isStunned(cyc:int):Boolean
      {
         if (!this._host || cyc <= 0)
         {
            return true;
         }
         if (this._host.pDT && Number(this._host.pDT[cyc]) > 0)
         {
            return true;
         }
         if (this._host.pGrappler && int(this._host.pGrappler[cyc]) > 0)
         {
            return true;
         }
         var anim:int = this._host.pAnim ? int(this._host.pAnim[cyc]) : 0;
         if ((anim >= 55 && anim <= 65) || (anim >= 90 && anim <= 95))
         {
            return true;
         }
         return false;
      }

      private function isClimbingLadder(cyc:int):Boolean
      {
         if (!this._host || !this._host.pPlatform || cyc <= 0)
         {
            return false;
         }
         var plat:int = int(this._host.pPlatform[cyc]);
         if (plat >= 100)
         {
            return this.isLadderItem(plat - 100);
         }
         return false;
      }

      private function isSameTeam(a:int, b:int):Boolean
      {
         if (a == b)
         {
            return true;
         }
         if (this._host.pTeam && int(this._host.pTeam[a]) > 0 && int(this._host.pTeam[a]) == int(this._host.pTeam[b]))
         {
            return true;
         }
         return false;
      }

      private function isDistractedInBrawl(cyc:int):Boolean
      {
         if (!this._host || cyc <= 0)
         {
            return false;
         }
         if (this._host.pPinning && int(this._host.pPinning[cyc]) > 0)
         {
            return true;
         }
         if (this._host.pGrappling && int(this._host.pGrappling[cyc]) > 0)
         {
            return true;
         }
         if (this._host.pGrappler && int(this._host.pGrappler[cyc]) > 0)
         {
            return true;
         }
         return false;
      }

      private function isFreeThreat(rivalCyc:int, aiCyc:int):Boolean
      {
         if (rivalCyc <= 0 || rivalCyc == aiCyc)
         {
            return false;
         }
         if (!this._host.pActive || int(this._host.pActive[rivalCyc]) <= 0)
         {
            return false;
         }
         if (this._host.pRole && int(this._host.pRole[rivalCyc]) != 1)
         {
            return false;
         }
         if (this.isSameTeam(rivalCyc, aiCyc))
         {
            return false;
         }
         if (this.isStunned(rivalCyc))
         {
            return false;
         }
         if (!this.isInRingGround(Number(this._host.pGround[rivalCyc])))
         {
            return false;
         }
         if (this.isDistractedInBrawl(rivalCyc))
         {
            return false;
         }
         return true;
      }

      public function isLadderOnCooldownForAI(aiCyc:int, itemId:int):Boolean
      {
         var key:String = aiCyc + "_" + itemId;
         var exp:int = this._ladderCooldown[key] != null ? int(this._ladderCooldown[key]) : 0;
         return exp > this._tick;
      }

      private function setLadderCooldownForAI(aiCyc:int, itemId:int, duration:int):void
      {
         var key:String = aiCyc + "_" + itemId;
         this._ladderCooldown[key] = this._tick + duration;
         this._pickupFails[key] = 0;
      }

      public function shouldAbandonCarriedLadder(aiCyc:int):Boolean
      {
         if (aiCyc <= 0)
         {
            return false;
         }
         return this.safeInt(this._abandonCarry, aiCyc) > 0;
      }

      public function canAttemptPickup(aiCyc:int, itemId:int):Boolean
      {
         if (aiCyc <= 0 || itemId <= 0)
         {
            return false;
         }
         if (this.isLadderOnCooldownForAI(aiCyc, itemId))
         {
            return false;
         }
         var lastTick:int = this.safeInt(this._lastPickupTick, aiCyc);
         return (this._tick - lastTick) >= PICKUP_RETRY_TICKS;
      }

      public function recordPickupAttempt(aiCyc:int, itemId:int):void
      {
         if (aiCyc <= 0 || itemId <= 0)
         {
            return;
         }
         this._lastPickupTick[aiCyc] = this._tick;
         var key:String = aiCyc + "_" + itemId;
         var fails:int = (this._pickupFails[key] != null ? int(this._pickupFails[key]) : 0) + 1;
         this._pickupFails[key] = fails;
         if (fails >= 2)
         {
            // Failed to pick up this ladder twice (e.g. ropes blocking) -> temporarily abandon!
            this.setLadderCooldownForAI(aiCyc, itemId, LADDER_COOLDOWN_TICKS);
            if (this.safeInt(this._claims, itemId) == aiCyc)
            {
               this._claims[itemId] = 0;
               this._claimExpiry[itemId] = 0;
            }
         }
      }

      private function releaseClaimsByOwner(ownerCyc:int):void
      {
         for (var it:int = 1; it < this._claims.length; it++)
         {
            if (this.safeInt(this._claims, it) == ownerCyc)
            {
               this._claims[it] = 0;
               this._claimExpiry[it] = 0;
            }
         }
      }

      public function updateSnapshot():void
      {
         if (!this._host)
         {
            return;
         }
         this._tick++;

         var noItems:int = int(this._host.no_items);
         var noPlays:int = int(this._host.no_plays);

         // 1. Expire invalid or timed-out ladder claims
         for (var ci:int = 1; ci <= noItems; ci++)
         {
            var owner:int = this.safeInt(this._claims, ci);
            if (owner > 0)
            {
               if (this._tick > this.safeInt(this._claimExpiry, ci) ||
                  !this.isLadderItem(ci) ||
                  this.isStunned(owner) ||
                  this.isClimbingLadder(owner) ||
                  (this._host.iCarrier && int(this._host.iCarrier[ci]) > 0 && int(this._host.iCarrier[ci]) != owner))
               {
                  this._claims[ci] = 0;
                  this._claimExpiry[ci] = 0;
               }
            }
         }

         // 1b. Track per-wrestler movement progress to detect stuck AI loops (e.g. blocked by ropes/apron)
         for (var sp:int = 1; sp <= noPlays; sp++)
         {
            if (!this._host.pActive || int(this._host.pActive[sp]) <= 0)
            {
               this._stuckTicks[sp] = 0;
               this._abandonCarry[sp] = 0;
               continue;
            }
            var curX:Number = Number(this._host.pX[sp]);
            var curZ:Number = Number(this._host.pZ[sp]);
            var isDoingLadderLogistics:Boolean = (this.getClaimedLadder(sp) > 0) ||
               (this._host.pCarrying && int(this._host.pCarrying[sp]) > 0 && this.isLadderItem(int(this._host.pCarrying[sp])));

            if (!isDoingLadderLogistics || this.isStunned(sp) || this.isClimbingLadder(sp))
            {
               this._anchorX[sp] = curX;
               this._anchorZ[sp] = curZ;
               this._stuckTicks[sp] = 0;
               if (!this._host.pCarrying || int(this._host.pCarrying[sp]) == 0)
               {
                  this._abandonCarry[sp] = 0;
               }
               continue;
            }

            if (this._anchorX[sp] == null || this.dist2D(curX, curZ, Number(this._anchorX[sp]), Number(this._anchorZ[sp])) >= 6)
            {
               this._anchorX[sp] = curX;
               this._anchorZ[sp] = curZ;
               this._stuckTicks[sp] = 0;
               this._abandonCarry[sp] = 0;
            }
            else
            {
               this._stuckTicks[sp] = this.safeInt(this._stuckTicks, sp) + 1;
               if (this.safeInt(this._stuckTicks, sp) >= STUCK_TICKS_LIMIT)
               {
                  // Stuck trying to fetch, repair, or carry a ladder -> temporarily abandon it!
                  var carriedId:int = this._host.pCarrying ? int(this._host.pCarrying[sp]) : 0;
                  if (carriedId > 0 && this.isLadderItem(carriedId))
                  {
                     this._abandonCarry[sp] = 1;
                     this.setLadderCooldownForAI(sp, carriedId, LADDER_COOLDOWN_TICKS);
                  }
                  var claimedId:int = this.getClaimedLadder(sp);
                  if (claimedId > 0)
                  {
                     this.setLadderCooldownForAI(sp, claimedId, LADDER_COOLDOWN_TICKS);
                     this._claims[claimedId] = 0;
                     this._claimExpiry[claimedId] = 0;
                  }
                  this._stuckTicks[sp] = 0;
               }
            }
         }

         // 2. Locate the actual suspended prize weapon (briefcase or title belt) and scan ladders
         this._prizeWeapon = this.findSuspendedPrizeWeapon();
         var prizeX:Number = (this._prizeWeapon > 0 && this._host.weapX) ? Number(this._host.weapX[this._prizeWeapon]) : 0;
         var prizeZ:Number = (this._prizeWeapon > 0 && this._host.weapZ) ? Number(this._host.weapZ[this._prizeWeapon]) : 0;
         if (isNaN(prizeX)) prizeX = 0;
         if (isNaN(prizeZ)) prizeZ = 0;

         this._centeredLadder = 0;
         this._inRingIntactLadders = [];
         this._inRingBrokenLadders = [];
         this._ringsideLadders = [];

         var bestCenterDist:Number = 9999;
         for (var it:int = 1; it <= noItems; it++)
         {
            if (!this.isLadderItem(it))
            {
               continue;
            }
            var carrier:int = this._host.iCarrier ? int(this._host.iCarrier[it]) : 0;
            if (carrier > 0)
            {
               continue;
            }
            var ix:Number = Number(this._host.iX[it]);
            var iz:Number = Number(this._host.iZ[it]);
            var ig:Number = Number(this._host.iGround[it]);
            var broken:int = this._host.iBroken ? int(this._host.iBroken[it]) : 0;
            var inRing:Boolean = this.isInRingGround(ig);

            if (inRing)
            {
               if (broken > 0)
               {
                  this._inRingBrokenLadders.push(it);
               }
               else
               {
                  var dCenter:Number = this.dist2D(ix, iz, prizeX, prizeZ);
                  if (dCenter <= CENTER_RADIUS && dCenter < bestCenterDist)
                  {
                     if (this._centeredLadder > 0)
                     {
                        this._inRingIntactLadders.push(this._centeredLadder);
                     }
                     this._centeredLadder = it;
                     bestCenterDist = dCenter;
                  }
                  else
                  {
                     this._inRingIntactLadders.push(it);
                  }
               }
            }
            else if (broken == 0)
            {
               this._ringsideLadders.push(it);
            }
         }

         // 3. Detect climbers with anti-feint debounce
         this._activeClimbers = [];
         this._assignedClimber = [];
         for (var p:int = 1; p <= noPlays; p++)
         {
            if (!this._host.pActive || int(this._host.pActive[p]) <= 0)
            {
               this._climberTicks[p] = 0;
               continue;
            }
            if (this.isClimbingLadder(p))
            {
               this._climberTicks[p] = this.safeInt(this._climberTicks, p) + 1;
               if (this.safeInt(this._climberTicks, p) >= CLIMB_DEBOUNCE_TICKS)
               {
                  this._activeClimbers.push(p);
               }
            }
            else
            {
               this._climberTicks[p] = 0;
            }
            // Decay defender commitment
            if (this.safeInt(this._alarmCommit, p) > 0)
            {
               this._alarmCommit[p] = this.safeInt(this._alarmCommit, p) - 1;
               var prevT:int = this.safeInt(this._alarmTarget, p);
               if (prevT <= 0 || !this.isClimbingLadder(prevT))
               {
                  this._alarmCommit[p] = 0;
                  this._alarmTarget[p] = 0;
               }
            }
         }

         // Sort climbers highest pY first (most urgent threat!)
         this._activeClimbers.sort(this.compareClimberHeightDesc);

         // 4. Assign Arena-Wide Climb Alarm responders (top 2 closest free non-stunned rivals per climber, even outside ring!)
         for (var ci2:int = 0; ci2 < this._activeClimbers.length; ci2++)
         {
            var climber:int = int(this._activeClimbers[ci2]);
            var candidates:Array = [];
            for (var r:int = 1; r <= noPlays; r++)
            {
               if (r == climber)
               {
                  continue;
               }
               if (!this._host.pActive || int(this._host.pActive[r]) <= 0)
               {
                  continue;
               }
               if (this._host.pRole && int(this._host.pRole[r]) != 1)
               {
                  continue;
               }
               if (this.isSameTeam(r, climber))
               {
                  continue;
               }
               if (this.isStunned(r) || this.isClimbingLadder(r))
               {
                  continue;
               }
               if (this.safeInt(this._assignedClimber, r) > 0)
               {
                  continue;
               }
               var score:Number = this.dist2D(Number(this._host.pX[r]), Number(this._host.pZ[r]), Number(this._host.pX[climber]), Number(this._host.pZ[climber]));
               if (!this.isInRingGround(Number(this._host.pGround[r])))
               {
                  score += 45; // Prefer in-ring interceptors first, but outside-ring wrestlers still respond!
               }
               candidates.push({cyc: r, score: score});
            }
            candidates.sort(this.compareCandidateScoreAsc);
            var maxResponders:int = Number(this._host.pY[climber]) > 55 ? 3 : 2;
            var picked:int = 0;
            for (var k:int = 0; k < candidates.length && picked < maxResponders; k++)
            {
               var resp:int = int(candidates[k].cyc);
               this._assignedClimber[resp] = climber;
               this._alarmTarget[resp] = climber;
               this._alarmCommit[resp] = ALARM_COMMIT_TICKS;
               picked++;
            }
         }
      }

      private function compareClimberHeightDesc(a:int, b:int):Number
      {
         var ya:Number = this._host.pY ? Number(this._host.pY[a]) : 0;
         var yb:Number = this._host.pY ? Number(this._host.pY[b]) : 0;
         if (yb > ya) return 1;
         if (yb < ya) return -1;
         return 0;
      }

      private function compareCandidateScoreAsc(a:Object, b:Object):Number
      {
         if (a.score < b.score) return -1;
         if (a.score > b.score) return 1;
         return 0;
      }

      public function getTargetClimber(aiCyc:int):int
      {
         if (aiCyc <= 0)
         {
            return 0;
         }
         var assigned:int = this.safeInt(this._assignedClimber, aiCyc);
         if (assigned > 0)
         {
            return assigned;
         }
         if (this.safeInt(this._alarmCommit, aiCyc) > 0 && this.safeInt(this._alarmTarget, aiCyc) > 0 && this.isClimbingLadder(this.safeInt(this._alarmTarget, aiCyc)))
         {
            return this.safeInt(this._alarmTarget, aiCyc);
         }
         return 0;
      }

      public function getClaimedLadder(aiCyc:int):int
      {
         if (aiCyc <= 0)
         {
            return 0;
         }
         for (var it:int = 1; it < this._claims.length; it++)
         {
            if (this.safeInt(this._claims, it) == aiCyc)
            {
               return it;
            }
         }
         return 0;
      }

      public function getCenteredLadder():int
      {
         return this._centeredLadder;
      }

      /**
       * Returns an off-center intact in-ring ladder when a rival is lying stunned/downed
       * right next to it (<= 34 units) so an AI can climb it to dive onto them.
       */
      public function getDiveTargetLadder(aiCyc:int):int
      {
         if (!this._host || aiCyc <= 0 || this._inRingIntactLadders.length == 0)
         {
            return 0;
         }
         if (!this.isInRingGround(Number(this._host.pGround[aiCyc])))
         {
            return 0;
         }
         var noPlays:int = int(this._host.no_plays);
         var ax:Number = Number(this._host.pX[aiCyc]);
         var az:Number = Number(this._host.pZ[aiCyc]);
         for (var i:int = 0; i < this._inRingIntactLadders.length; i++)
         {
            var lad:int = int(this._inRingIntactLadders[i]);
            if (this.isLadderOnCooldownForAI(aiCyc, lad))
            {
               continue;
            }
            var lx:Number = Number(this._host.iX[lad]);
            var lz:Number = Number(this._host.iZ[lad]);
            if (this.dist2D(ax, az, lx, lz) > 55)
            {
               continue;
            }
            for (var r:int = 1; r <= noPlays; r++)
            {
               if (r == aiCyc || this.isSameTeam(r, aiCyc))
               {
                  continue;
               }
               if (!this._host.pActive || int(this._host.pActive[r]) <= 0)
               {
                  continue;
               }
               if (this._host.pRole && int(this._host.pRole[r]) != 1)
               {
                  continue;
               }
               if (this.isStunned(r) && this.isInRingGround(Number(this._host.pGround[r])))
               {
                  if (this.dist2D(Number(this._host.pX[r]), Number(this._host.pZ[r]), lx, lz) <= 34)
                  {
                     return lad;
                  }
               }
            }
         }
         return 0;
      }

      public function getBaseThreat(aiCyc:int):int
      {
         if (!this._host || aiCyc <= 0)
         {
            return 0;
         }
         var lx:Number = 0;
         var lz:Number = 0;
         if (this._centeredLadder > 0)
         {
            lx = Number(this._host.iX[this._centeredLadder]);
            lz = Number(this._host.iZ[this._centeredLadder]);
         }
         var noPlays:int = int(this._host.no_plays);
         var bestRival:int = 0;
         var bestDist:Number = BASE_THREAT_RADIUS;
         for (var r:int = 1; r <= noPlays; r++)
         {
            if (!this.isFreeThreat(r, aiCyc))
            {
               continue;
            }
            var d:Number = this.dist2D(Number(this._host.pX[r]), Number(this._host.pZ[r]), lx, lz);
            if (d <= bestDist)
            {
               bestDist = d;
               bestRival = r;
            }
         }
         return bestRival;
      }

      private function isSafeToRepair(itemId:int, aiCyc:int):Boolean
      {
         var ix:Number = Number(this._host.iX[itemId]);
         var iz:Number = Number(this._host.iZ[itemId]);
         var noPlays:int = int(this._host.no_plays);
         for (var r:int = 1; r <= noPlays; r++)
         {
            if (!this.isFreeThreat(r, aiCyc))
            {
               continue;
            }
            var d:Number = this.dist2D(Number(this._host.pX[r]), Number(this._host.pZ[r]), ix, iz);
            if (d <= REPAIR_SAFE_RADIUS)
            {
               return false;
            }
         }
         return true;
      }

      private function claimLadder(itemId:int, aiCyc:int):void
      {
         this.releaseClaimsByOwner(aiCyc);
         this._claims[itemId] = aiCyc;
         this._claimExpiry[itemId] = this._tick + CLAIM_TTL_TICKS;
      }

      private function findBestUnclaimed(list:Array, aiCyc:int, requireRepairSafe:Boolean):int
      {
         var px:Number = Number(this._host.pX[aiCyc]);
         var pz:Number = Number(this._host.pZ[aiCyc]);
         var bestId:int = 0;
         var bestDist:Number = 99999;
         for (var i:int = 0; i < list.length; i++)
         {
            var id:int = int(list[i]);
            if (this.isLadderOnCooldownForAI(aiCyc, id))
            {
               continue;
            }
            var existingOwner:int = this.safeInt(this._claims, id);
            if (existingOwner > 0 && existingOwner != aiCyc)
            {
               continue;
            }
            if (requireRepairSafe && !this.isSafeToRepair(id, aiCyc))
            {
               continue;
            }
            var d:Number = this.dist2D(px, pz, Number(this._host.iX[id]), Number(this._host.iZ[id]));
            if (d < bestDist)
            {
               bestDist = d;
               bestId = id;
            }
         }
         return bestId;
      }

      public function evaluateAction(aiCyc:int):int
      {
         if (!this._host || aiCyc <= 0 || int(this._host.matchPreset) != 27)
         {
            return ACT_COMBAT;
         }
         if (!this._host.pActive || int(this._host.pActive[aiCyc]) <= 0)
         {
            return ACT_COMBAT;
         }

         // Priority 0: Stunned wrestlers cannot magically act or sprint
         if (this.isStunned(aiCyc))
         {
            this.releaseClaimsByOwner(aiCyc);
            return ACT_STUNNED;
         }

         // Priority 1: Already climbing a ladder -> keep climbing!
         if (this.isClimbingLadder(aiCyc))
         {
            return ACT_KEEP_CLIMBING;
         }

         // Priority 2: Arena-Wide Climb Alarm -> drop everything and stop climber!
         if (this.getTargetClimber(aiCyc) > 0)
         {
            return ACT_CLIMB_ALARM_INTERCEPT;
         }

         // Priority 3: Carrying a ladder -> steer it into ring center and set it upright!
         var carrying:int = this._host.pCarrying ? int(this._host.pCarrying[aiCyc]) : 0;
         if (carrying > 0 && this.isLadderItem(carrying))
         {
            return ACT_CARRY_TO_CENTER;
         }

         // Priority 4 & 5: Centered intact ladder is ready in the middle of the ring
         if (this._centeredLadder > 0)
         {
            var threat:int = this.getBaseThreat(aiCyc);
            if (threat == 0)
            {
               // All rivals are stunned, outside the ring, or distracted in brawls/holds!
               return ACT_SNEAK_CLIMB;
            }
            return ACT_CLEAR_BASE;
         }

         // Priority 6: Safe broken-ladder auto-repair (with single-owner claim lock)
         var repairId:int = this.findBestUnclaimed(this._inRingBrokenLadders, aiCyc, true);
         if (repairId > 0)
         {
            this.claimLadder(repairId, aiCyc);
            return ACT_REPAIR_LADDER;
         }

         // Priority 7: Fetch an off-center in-ring ladder; only go outside for a ringside ladder
         // if there is NO intact ladder in the ring (or occasionally if not stuck).
         var fetchId:int = this.findBestUnclaimed(this._inRingIntactLadders, aiCyc, false);
         if (fetchId == 0 && this._inRingIntactLadders.length == 0)
         {
            fetchId = this.findBestUnclaimed(this._ringsideLadders, aiCyc, false);
         }
         if (fetchId > 0)
         {
            this.claimLadder(fetchId, aiCyc);
            return ACT_FETCH_LADDER;
         }

         // Priority 8: Fallback combat
         return ACT_COMBAT;
      }

      public function shouldPreemptCurrentLock(aiCyc:int):Boolean
      {
         if (!this._host || aiCyc <= 0)
         {
            return false;
         }
         if (this.evaluateAction(aiCyc) != ACT_CLIMB_ALARM_INTERCEPT)
         {
            return false;
         }
         var pinning:int = this._host.pPinning ? int(this._host.pPinning[aiCyc]) : 0;
         if (pinning > 0)
         {
            return true;
         }
         var grappling:int = this._host.pGrappling ? int(this._host.pGrappling[aiCyc]) : 0;
         if (grappling > 0)
         {
            // Only preempt lockups (201/301) or active submission holds (pStretched != 0),
            // NEVER mid-throw/mid-reversal animations where victim is paired in mid-air!
            var anim:int = this._host.pAnim ? int(this._host.pAnim[aiCyc]) : 0;
            var stretched:int = (this._host.pStretched && this._host.pStretched[grappling] != null) ? int(this._host.pStretched[grappling]) : 0;
            return anim == 201 || anim == 301 || stretched != 0;
         }
         return false;
      }

      public function shouldDropCarriedLadderAtCenter(aiCyc:int):Boolean
      {
         if (!this._host || aiCyc <= 0)
         {
            return false;
         }
         var carrying:int = this._host.pCarrying ? int(this._host.pCarrying[aiCyc]) : 0;
         if (carrying <= 0 || !this.isLadderItem(carrying))
         {
            return false;
         }
         if (!this.isInRingGround(Number(this._host.pGround[aiCyc])))
         {
            return false;
         }
         var prizeW:int = this.findSuspendedPrizeWeapon();
         var tx:Number = (prizeW > 0 && this._host.weapX) ? Number(this._host.weapX[prizeW]) : 0;
         var tz:Number = (prizeW > 0 && this._host.weapZ) ? Number(this._host.weapZ[prizeW]) : 0;
         if (isNaN(tx)) tx = 0;
         if (isNaN(tz)) tz = 0;
         var d:Number = this.dist2D(Number(this._host.pX[aiCyc]), Number(this._host.pZ[aiCyc]), tx, tz);
         return d <= DROP_CENTER_RADIUS;
      }

      /**
       * Locates the ACTUAL weapon instance index (1..no_weaps) of the suspended briefcase or title belt.
       * Fixes WR3D 2K25's bug where matchTrophy was set to weapType (e.g. 35) instead of weapon index,
       * or left as 0 in briefcase ladder matches (matchReward == -1).
       */
      public function findSuspendedPrizeWeapon():int
      {
         if (!this._host || !this._host.weapY)
         {
            return 0;
         }
         var nWeaps:int = int(this._host.no_weaps);
         var rg:Number = Number(this._host.ringGround);
         if (isNaN(rg)) rg = 25.5;
         var bestW:int = 0;
         var bestY:Number = rg + 30;
         for (var w:int = 1; w <= nWeaps; w++)
         {
            if (this._host.weapHolder && int(this._host.weapHolder[w]) > 0)
            {
               continue;
            }
            var wy:Number = Number(this._host.weapY[w]);
            if (isNaN(wy) || wy < bestY)
            {
               continue;
            }
            bestY = wy;
            bestW = w;
         }
         if (bestW > 0)
         {
            return bestW;
         }
         var mt:int = int(this._host.matchTrophy);
         if (mt > 0 && mt <= nWeaps && (!this._host.weapHolder || int(this._host.weapHolder[mt]) == 0))
         {
            return mt;
         }
         return 0;
      }

      /**
       * Returns true when a climber at the top of a ladder cannot reach the suspended briefcase/title
       * (either too far horizontally > 30 units, or grab attempts timed out after 45 ticks)
       * so they should climb DOWN and reposition the ladder directly underneath the prize.
       */
      public function shouldClimbDownToReposition(aiCyc:int):Boolean
      {
         if (!this._host || aiCyc <= 0)
         {
            return false;
         }
         var prizeW:int = this.findSuspendedPrizeWeapon();
         if (prizeW <= 0)
         {
            return false;
         }
         var px:Number = Number(this._host.pX[aiCyc]);
         var pz:Number = Number(this._host.pZ[aiCyc]);
         var wx:Number = Number(this._host.weapX[prizeW]);
         var wz:Number = Number(this._host.weapZ[prizeW]);
         var dist:Number = this.dist2D(px, pz, wx, wz);
         if (dist > 30)
         {
            this._topGrabTicks[aiCyc] = 0;
            return true;
         }
         var ticks:int = this.safeInt(this._topGrabTicks, aiCyc) + 1;
         this._topGrabTicks[aiCyc] = ticks;
         if (ticks >= 45)
         {
            this._topGrabTicks[aiCyc] = 0;
            return true;
         }
         return false;
      }
   }
}
