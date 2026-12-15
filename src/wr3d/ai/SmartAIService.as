package wr3d.ai
{
   import wr3d.combat.ILimbDamageService;
   import wr3d.combat.LimbDamageService;

   /**
    * Cross-difficulty Smart AI, Ground-Release Physics, and Referee Intelligence service.
    *
    * Difficulty gating:
    * - ALL difficulties: Ground-release stays down, Stand-up stagger & delayed collapse,
    *   Referee sprint-to-pin vs. Corrupt Feud-Ref slow walk.
    * - Average+ (optLevel >= 2): Wrestling Style Personalities + Tag-Team/Multi-Man saves.
    * - Hard+ (optLevel >= 3): Rope-break drag-to-center, Count-out IQ, Finisher setup &
    *   Anti-Special defense, Ref-aware DQ cheating, Ladder/Cage safety.
    * - Very Hard+ (optLevel >= 4): Stamina management & rest-hold breathers.
    */
   public class SmartAIService implements ISmartAIService
   {
      public static const STYLE_BRAWLER:int = 0;
      public static const STYLE_HIGH_FLYER:int = 1;
      public static const STYLE_POWERHOUSE:int = 2;
      public static const STYLE_TECHNICIAN:int = 3;

      public static const LADDER_NONE:int = 0;
      public static const LADDER_CLEAR_FOE:int = 1;
      public static const LADDER_CLIMB:int = 2;
      public static const LADDER_INTERCEPT:int = 3;
      public static const LADDER_FETCH:int = 4;

      private var _host:Object;
      // Per-wrestler delayed collapse countdown in frames (45..75 ticks = 3..5s at 15fps)
      private var _collapseTimer:Array;

      public function SmartAIService(host:Object)
      {
         this._host = host;
         this.resetMatch();
      }

      public function resetMatch():void
      {
         this._collapseTimer = [];
      }

      private function isHeel(cyc:int):Boolean
      {
         if (this._host.pChar == null || this._host.charHeel == null)
         {
            return false;
         }
         var c:int = int(this._host.pChar[cyc]);
         return c > 0 && int(this._host.charHeel[c]) > 0;
      }

      private function hasFeud(cycA:int, cycB:int):Boolean
      {
         if (this._host.pChar == null || this._host.charRelationship == null)
         {
            return false;
         }
         var cA:int = int(this._host.pChar[cycA]);
         var cB:int = int(this._host.pChar[cycB]);
         if (cA <= 0 || cB <= 0)
         {
            return false;
         }
         var relA:Array = this._host.charRelationship[cA];
         var relB:Array = this._host.charRelationship[cB];
         if (relA != null && (int(relA[4]) == cB || int(relA[6]) == cB))
         {
            return true;
         }
         if (relB != null && (int(relB[4]) == cA || int(relB[6]) == cA))
         {
            return true;
         }
         return false;
      }

      /**
       * #1 Wrestling Style Personalities (Average+ / optLevel >= 2).
       * Reads Strength (pStat[2]), Skill (pStat[3]), Agility (pStat[4]).
       */
      public function getStyleArchetype(cyc:int):int
      {
         if (cyc <= 0 || this._host.pStat == null || this._host.pStat[cyc] == null)
         {
            return STYLE_BRAWLER;
         }
         var str:Number = Number(this._host.pStat[cyc][2]);
         var skl:Number = Number(this._host.pStat[cyc][3]);
         var agi:Number = Number(this._host.pStat[cyc][4]);

         if (agi >= 85 && agi >= str + 8 && agi >= skl)
         {
            return STYLE_HIGH_FLYER;
         }
         if (str >= 85 && str >= agi + 10 && str >= skl + 5)
         {
            return STYLE_POWERHOUSE;
         }
         if (skl >= 85 && skl >= str + 5 && skl >= agi + 5)
         {
            return STYLE_TECHNICIAN;
         }
         return STYLE_BRAWLER;
      }

      /**
       * #2 Ring & Rope-Break IQ (Hard+ / optLevel >= 3).
       * True if downed victim is near the ring ropes so AI should drag them to center before pinning/submitting.
       */
      public function shouldDragAwayFromRopes(aiCyc:int, victimCyc:int):Boolean
      {
         if (int(this._host.optLevel) < 3 || aiCyc <= 0 || victimCyc <= 0)
         {
            return false;
         }
         var ringEdge:Number = this._host.ringSize > 0 ? Number(this._host.ringSize) : 100;
         var vx:Number = Math.abs(Number(this._host.pX[victimCyc]));
         var vz:Number = Math.abs(Number(this._host.pZ[victimCyc]));
         var dangerDist:Number = ringEdge * 0.72;
         return (vx >= dangerDist || vz >= dangerDist);
      }

      /**
       * #2 Count-out timing IQ (Hard+ / optLevel >= 3):
       * Heels stall outside until count 7; Faces return early at count 4.
       */
      public function shouldReturnToRingForCountOut(aiCyc:int):Boolean
      {
         if (aiCyc <= 0)
         {
            return true;
         }
         var outCount:int = int(this._host.pOutCount[aiCyc]);
         if (int(this._host.optLevel) < 3)
         {
            return outCount >= 5;
         }
         if (this.isHeel(aiCyc))
         {
            return outCount >= 7;
         }
         return outCount >= 4;
      }

      /**
       * #4 Finisher Setup IQ (Hard+ / optLevel >= 3).
       */
      public function shouldSetupFinisher(aiCyc:int, victimCyc:int):Boolean
      {
         if (int(this._host.optLevel) < 3 || aiCyc <= 0 || victimCyc <= 0)
         {
            return false;
         }
         return Number(this._host.pSpecial[aiCyc]) > 0;
      }

      /**
       * #4 Anti-Special Defense IQ (Hard+ / optLevel >= 3).
       */
      public function shouldPlayDefensivelyAgainstSpecial(aiCyc:int, opponentCyc:int):Boolean
      {
         if (int(this._host.optLevel) < 3 || aiCyc <= 0 || opponentCyc <= 0)
         {
            return false;
         }
         return Number(this._host.pSpecial[opponentCyc]) > 0 && Number(this._host.pSpecial[aiCyc]) <= 0;
      }

      /**
       * #5 Referee-Aware DQ Cheating (Hard+ / optLevel >= 3).
       * In DQ matches, Heels only use weapons when the referee is knocked down (or no ref exists).
       */
      public function canHeelCheatSafely(aiCyc:int):Boolean
      {
         if (int(this._host.optLevel) < 3 || aiCyc <= 0)
         {
            return false;
         }
         if (int(this._host.matchDQs) == 0)
         {
            return true;
         }
         if (!this.isHeel(aiCyc))
         {
            return false;
         }
         var noRefs:int = int(this._host.no_refs);
         if (noRefs <= 0)
         {
            return true;
         }
         var refCyc:int = int(this._host.no_wrestlers) + 1;
         var refDown:Boolean = Number(this._host.pDT[refCyc]) > 0 || (int(this._host.pAnim[refCyc]) >= 50 && int(this._host.pAnim[refCyc]) < 100);
         return refDown;
      }

      /**
       * #5 Ladder / Cage Safety IQ (Hard+ / optLevel >= 3).
       * Refuses to climb while an active opponent is standing close by (< 55 units).
       */
      public function isSafeToClimbObject(aiCyc:int, opponentCyc:int):Boolean
      {
         if (int(this._host.optLevel) < 3 || aiCyc <= 0 || opponentCyc <= 0)
         {
            return true;
         }
         if (Number(this._host.pDT[opponentCyc]) > 10)
         {
            return true;
         }
         var dx:Number = Number(this._host.pX[aiCyc]) - Number(this._host.pX[opponentCyc]);
         var dz:Number = Number(this._host.pZ[aiCyc]) - Number(this._host.pZ[opponentCyc]);
         var dist:Number = Math.sqrt(dx * dx + dz * dz);
         return dist >= 55;
      }

      /**
       * #6 Stamina Management & Rest-Holds (Very Hard / Legendary: optLevel >= 4).
       */
      public function shouldTakeStaminaBreather(aiCyc:int):Boolean
      {
         if (int(this._host.optLevel) < 4 || aiCyc <= 0)
         {
            return false;
         }
         return Number(this._host.pBreathe[aiCyc]) >= 24 && Number(this._host.pSpecial[aiCyc]) <= 0;
      }

      /**
       * Ground-Release Physics (ALL difficulties):
       * If a downed/KO'd victim is released while still on the ground (e.g. after dragging away from ropes),
       * keep them down on the mat with sufficient pDT so the attacker can immediately pin or submit them.
       */
      public function handleGroundRelease(victimCyc:int, wasDownOnMat:Boolean):Boolean
      {
         if (victimCyc <= 0 || !wasDownOnMat)
         {
            return false;
         }
         var optLen:Number = this._host.optLength > 0 ? Number(this._host.optLength) : 2;
         var hpRatio:Number = Number(this._host.pHealth[victimCyc]) / (optLen * 5000);
         if (Number(this._host.pDT[victimCyc]) > 0 || hpRatio < 0.35 || Number(this._host.pHP[victimCyc]) <= 0)
         {
            if (Number(this._host.pDT[victimCyc]) < 40)
            {
               this._host.pDT[victimCyc] = 40;
            }
            this._host.pHP[victimCyc] = 0;
            return true;
         }
         return false;
      }

      /**
       * Stand-Up Release Physics (ALL difficulties):
       * Releasing a wrestler after standing them up leaves them stunned/groggy.
       * If they are very weak (<30% HP) or have damaged/injured legs, schedules a collapse in 3-5 seconds (45-75 ticks).
       */
      public function handleStandUpRelease(victimCyc:int):void
      {
         if (victimCyc <= 0)
         {
            return;
         }
         if (Number(this._host.pDizzy[victimCyc]) < 35)
         {
            this._host.pDizzy[victimCyc] = 35;
         }
         var optLen:Number = this._host.optLength > 0 ? Number(this._host.optLength) : 2;
         var hpRatio:Number = Number(this._host.pHealth[victimCyc]) / (optLen * 5000);
         var limbSvc:ILimbDamageService = this._host.GetLimbDamageService() as ILimbDamageService;
         var legWeak:Boolean = false;
         if (limbSvc != null)
         {
            var minLegHp:Number = Math.min(limbSvc.getZoneHealth(victimCyc, LimbDamageService.ZONE_LEFT_LEG), limbSvc.getZoneHealth(victimCyc, LimbDamageService.ZONE_RIGHT_LEG));
            legWeak = limbSvc.hasAnyLegInjury(victimCyc) || minLegHp < 40;
         }
         if (hpRatio < 0.30 || legWeak)
         {
            // Schedule delayed collapse in 45..75 frames (3..5 seconds at 15fps)
            var delay:int = 45 + int(Math.random() * 31);
            this._collapseTimer[victimCyc] = delay;
         }
      }

      public function hasPendingCollapse(cyc:int):Boolean
      {
         return cyc > 0 && int(this._collapseTimer[cyc]) > 0;
      }

      /**
       * Ticks a standing wrestler's delayed collapse timer. Returns true on the frame they collapse.
       */
      public function tickPendingCollapse(cyc:int):Boolean
      {
         if (cyc <= 0 || int(this._collapseTimer[cyc]) <= 0)
         {
            return false;
         }
         this._collapseTimer[cyc] = int(this._collapseTimer[cyc]) - 1;
         if (int(this._collapseTimer[cyc]) <= 0)
         {
            this._collapseTimer[cyc] = 0;
            return true;
         }
         return false;
      }

      /**
       * Referee Corrupt-Feud Check (ALL difficulties):
       * True if the referee has a personal feud/enemy relationship with the wrestler making the pin.
       */
      public function isCorruptRefAgainst(refCyc:int, pinnerCyc:int):Boolean
      {
         if (refCyc <= 0 || pinnerCyc <= 0)
         {
            return false;
         }
         return this.hasFeud(refCyc, pinnerCyc);
      }

      /**
       * Referee Sprint-to-Pin (ALL difficulties):
       * Referees immediately sprint to count a pin UNLESS they have a feud with the pinner (corrupt slow-walk).
       */
      public function shouldRefSprintToPin(refCyc:int, pinnerCyc:int):Boolean
      {
         if (refCyc <= 0 || pinnerCyc <= 0)
         {
            return false;
         }
         return !this.isCorruptRefAgainst(refCyc, pinnerCyc);
      }

      /**
       * Legendary-tier (optLevel >= 6) side-step / dodge / counter chance against incoming
       * running (pRunUp > 0 or anim 1100..1199) or flying (anim 1300..1399) attacks.
       * Agile wrestlers (pStat[4] >= 80) dodge much more frequently (up to 0.45).
       */
      public function getLegendaryDodgeChance(aiCyc:int, incomingCyc:int):Number
      {
         if (int(this._host.optLevel) < 6 || aiCyc <= 0 || incomingCyc <= 0)
         {
            return 0;
         }
         var incAnim:int = int(this._host.pAnim[incomingCyc]);
         var isIncomingFast:Boolean = (incAnim >= 1300 && incAnim < 1400)
            || (incAnim >= 1100 && incAnim < 1200)
            || (this._host.pRunUp != null && Number(this._host.pRunUp[incomingCyc]) > 0);
         if (!isIncomingFast)
         {
            return 0;
         }
         var agi:Number = 70;
         if (this._host.pStat != null && this._host.pStat[aiCyc] != null)
         {
            agi = Number(this._host.pStat[aiCyc][4]);
         }
         var baseChance:Number = 0.14 + Math.max(0, (agi - 55) / 45.0) * 0.31;
         return baseChance > 0.45 ? 0.45 : baseChance;
      }

      /**
       * Active Mid-Air Counter evaluation (Player & AI, all difficulties):
       * - Returns 1 for Big Attack Mid-Air Strike Counter (knocks flyer out of air, e.g. Superman Punch)
       * - Returns 2 for Grapple Mid-Air Catch Counter (e.g. Spear / RKO / Catch Slam)
       * - Returns 0 if no active counter input or if trying to grapple-catch a dropkick (1304, 1305)
       */
      public function evaluateMidAirCounter(attackerCyc:int, defenderCyc:int, attackerAnim:int, defenderAttackInput:int, defenderGrappleInput:int):int
      {
         if (attackerCyc <= 0 || defenderCyc <= 0)
         {
            return 0;
         }
         // ONLY allow active mid-air counters against actual flying attacks/grapples (1300..1399),
         // NEVER against standing punches/kicks/strikes!
         if (attackerAnim < 1300 || attackerAnim >= 1400)
         {
            return 0;
         }
         var isDropkick:Boolean = (attackerAnim == 1304 || attackerAnim == 1305);
         // Big Attack button (2 = strong/combo, 3 = heavy) counters BOTH flying grapples & flying attacks
         if (defenderAttackInput >= 2)
         {
            return 1;
         }
         // Grapple button catches flying grapples & flying attacks mid-air, EXCEPT dropkicks
         if (defenderGrappleInput > 0 && !isDropkick)
         {
            return 2;
         }
         return 0;
      }

      /**
       * True ONLY when wrestler is lying or crawling on the mat (pAnim 90..94),
       * NOT kneeling (96, 97), AND NOT too stunned/KO'd (pDT <= 20 and pDizzy <= 10).
       */
      public function canStartGroundReach(groundCyc:int):Boolean
      {
         if (groundCyc <= 0)
         {
            return false;
         }
         var gAnim:int = int(this._host.pAnim[groundCyc]);
         if (gAnim < 90 || gAnim > 94)
         {
            return false;
         }
         if (this._host.pDT != null && Number(this._host.pDT[groundCyc]) > 20)
         {
            return false;
         }
         if (this._host.pDizzy != null && Number(this._host.pDizzy[groundCyc]) > 10)
         {
            return false;
         }
         return true;
      }

      /**
       * Selects the realistic follow-up move when a ground-crawl leg reach connects:
       * - High Skill (>= 80): lying-position Leg Submissions (454 Ankle Lock Low, 462 Side Leglock, 463 Figure 4)
       *   or Small Package Roll-Up Pinfall (270).
       * - High Agility (>= 80): Drop Toe Hold (267) or Small Package Roll-Up (270).
       * - Lower Agility & Skill: predominantly Roll-Up Pinfall (270).
       */
      public function chooseGroundReachMove(groundCyc:int, roll:Number = -1):int
      {
         var r:Number = roll >= 0 ? roll : Math.random();
         var skl:Number = 70;
         var agi:Number = 70;
         if (groundCyc > 0 && this._host.pStat != null && this._host.pStat[groundCyc] != null)
         {
            skl = Number(this._host.pStat[groundCyc][3]);
            agi = Number(this._host.pStat[groundCyc][4]);
         }
         if (skl >= 80)
         {
            if (r < 0.22)
            {
               return 454; // Ankle Lock (Low)
            }
            if (r < 0.44)
            {
               return 462; // Side Leglock
            }
            if (r < 0.62)
            {
               return 463; // Figure 4 Leglock
            }
            if (r < 0.85 || agi < 75)
            {
               return 270; // Small Package Roll-Up Pin
            }
            return 267; // Drop Toe Hold
         }
         if (agi >= 80)
         {
            return r < 0.55 ? 267 : 270;
         }
         // Less agile & less skilled: mostly Roll-Up Pinfalls (270), rare Drop Toe Hold
         return r < 0.82 ? 270 : 267;
      }

      /**
       * Ground-to-Standing Leg Takedown check (ALL difficulties, Player & AI):
       * True when groundCyc is crawling on the mat (90..94) or actively reaching (990)
       * and standingCyc is standing right in front of them (< 34 units).
       */
      public function canPerformGroundLegTakedown(groundCyc:int, standingCyc:int):Boolean
      {
         if (groundCyc <= 0 || standingCyc <= 0)
         {
            return false;
         }
         var gAnim:int = int(this._host.pAnim[groundCyc]);
         var isCrawlingOrReaching:Boolean = (gAnim >= 90 && gAnim <= 94) || gAnim == 990;
         if (!isCrawlingOrReaching)
         {
            return false;
         }
         var sAnim:int = int(this._host.pAnim[standingCyc]);
         if (sAnim >= 50)
         {
            return false;
         }
         // Cannot grab someone who climbed onto a table, ladder, turnbuckle, or any elevated platform!
         if (this._host.pPlatform != null && int(this._host.pPlatform[standingCyc]) > 0)
         {
            return false;
         }
         if (this._host.pY != null && Math.abs(Number(this._host.pY[groundCyc]) - Number(this._host.pY[standingCyc])) > 8)
         {
            return false;
         }
         if (this._host.pGround != null && Math.abs(Number(this._host.pGround[groundCyc]) - Number(this._host.pGround[standingCyc])) > 3)
         {
            return false;
         }
         var dx:Number = Number(this._host.pX[groundCyc]) - Number(this._host.pX[standingCyc]);
         var dz:Number = Number(this._host.pZ[groundCyc]) - Number(this._host.pZ[standingCyc]);
         return Math.sqrt(dx * dx + dz * dz) < 34;
      }

      /**
       * Elimination Chamber (matchPreset == 26) localized floor elevation:
       * - Inside the Chamber steel grating (within 165 units of ring center) -> 25 (steel floor height)
       * - Outside the Chamber cage (ramp / ringside) -> arenaGround (2, real floor — no walking on air!)
       */
      public function getEliminationChamberGround(posX:Number, posZ:Number):Number
      {
         var baseFloor:Number = (this._host != null && Number(this._host.arenaGround) > 0) ? Number(this._host.arenaGround) : 2;
         if (this._host == null || int(this._host.matchPreset) != 26)
         {
            return baseFloor;
         }
         var chamberRadius:Number = 165;
         if (Math.abs(posX) <= chamberRadius && Math.abs(posZ) <= chamberRadius)
         {
            return 25;
         }
         return baseFloor;
      }

      public function findBestLadderItem():int
      {
         if (this._host == null || this._host.iActive == null || this._host.iType == null || this._host.iName == null)
         {
            return 0;
         }
         var nItems:int = int(this._host.no_items);
         var bestId:int = 0;
         var bestDist:Number = 99999;
         for (var it:int = 1; it <= nItems; it++)
         {
            if (int(this._host.iActive[it]) <= 0)
            {
               continue;
            }
            var nm:String = String(this._host.iName[int(this._host.iType[it])]);
            if (nm.indexOf("Ladder") >= 0)
            {
               var dx:Number = Number(this._host.iX[it]);
               var dz:Number = Number(this._host.iZ[it]);
               var d:Number = Math.sqrt(dx * dx + dz * dz);
               if (d < bestDist)
               {
                  bestDist = d;
                  bestId = it;
               }
            }
         }
         return bestId;
      }

      public function findClimbingOpponent(aiCyc:int):int
      {
         if (this._host == null || this._host.pPlatform == null)
         {
            return 0;
         }
         var nPlays:int = int(this._host.no_plays);
         for (var p:int = 1; p <= nPlays; p++)
         {
            if (p != aiCyc && int(this._host.pActive[p]) > 0 && int(this._host.pTeam[p]) != int(this._host.pTeam[aiCyc]))
            {
               if (int(this._host.pPlatform[p]) >= 100)
               {
                  return p;
               }
            }
         }
         return 0;
      }

      /**
       * Ladder Match (matchPreset == 27) goal-oriented AI state machine:
       * 1. LADDER_INTERCEPT if any opponent is already climbing a ladder
       * 2. LADDER_FETCH if no ladder is positioned near ring center (0, 0)
       * 3. LADDER_CLEAR_FOE if a standing opponent is close to the centered ladder
       * 4. LADDER_CLIMB when ladder is centered and coast is clear!
       */
      public function chooseLadderMatchAction(aiCyc:int):int
      {
         if (this._host == null || int(this._host.matchPreset) != 27 || aiCyc <= 0)
         {
            return LADDER_NONE;
         }
         if (this.findClimbingOpponent(aiCyc) > 0)
         {
            return LADDER_INTERCEPT;
         }
         var lad:int = this.findBestLadderItem();
         if (lad <= 0)
         {
            return LADDER_NONE;
         }
         var lx:Number = Number(this._host.iX[lad]);
         var lz:Number = Number(this._host.iZ[lad]);
         var distToCenter:Number = Math.sqrt(lx * lx + lz * lz);
         if (distToCenter > 42)
         {
            return LADDER_FETCH;
         }
         var nPlays:int = int(this._host.no_plays);
         for (var p:int = 1; p <= nPlays; p++)
         {
            if (p != aiCyc && int(this._host.pActive[p]) > 0 && int(this._host.pTeam[p]) != int(this._host.pTeam[aiCyc]))
            {
               if (!this.isSafeToClimbObject(aiCyc, p))
               {
                  return LADDER_CLEAR_FOE;
               }
            }
         }
         return LADDER_CLIMB;
      }

      /**
       * Royal Rumble / Battle Royal (matchCountOuts == 3):
       * True when victim is near the ring ropes/corners so AI should prioritize whips/suplexes/clotheslines out of the ring.
       */
      public function shouldPrioritizeRopeElimination(aiCyc:int, victimCyc:int):Boolean
      {
         if (this._host == null || int(this._host.matchCountOuts) != 3 || aiCyc <= 0 || victimCyc <= 0)
         {
            return false;
         }
         var edge:Number = this._host.ringSize > 0 ? Number(this._host.ringSize) : 100;
         var vx:Number = Math.abs(Number(this._host.pX[victimCyc]));
         var vz:Number = Math.abs(Number(this._host.pZ[victimCyc]));
         return (vx >= edge * 0.62 || vz >= edge * 0.62);
      }

      /**
       * Royal Rumble / Battle Royal self-preservation:
       * True when AI is weakened (<35% HP) near the ropes and should fight back toward ring center (0, 0).
       */
      public function shouldRetreatToCenterInRumble(aiCyc:int):Boolean
      {
         if (this._host == null || int(this._host.matchCountOuts) != 3 || aiCyc <= 0)
         {
            return false;
         }
         var optLen:Number = this._host.optLength > 0 ? Number(this._host.optLength) : 2;
         var hpRatio:Number = Number(this._host.pHealth[aiCyc]) / (optLen * 5000);
         if (hpRatio >= 0.35)
         {
            return false;
         }
         var edge:Number = this._host.ringSize > 0 ? Number(this._host.ringSize) : 100;
         var ax:Number = Math.abs(Number(this._host.pX[aiCyc]));
         var az:Number = Math.abs(Number(this._host.pZ[aiCyc]));
         return (ax >= edge * 0.65 || az >= edge * 0.65);
      }
   }
}
