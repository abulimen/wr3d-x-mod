// @require src/wr3d/combat/LimbDamageService.as
// @require src/wr3d/ai/SmartAIService.as
package
{
   public class SmartAIServiceTest
   {
      private function assertTrue(cond:Boolean, msg:String):void
      {
         if (!cond)
         {
            throw new Error("Assertion failed: " + msg);
         }
      }

      private function assertEqual(actual:*, expected:*, msg:String):void
      {
         if (actual !== expected)
         {
            throw new Error("Assertion failed (" + msg + "): expected " + expected + ", got " + actual);
         }
      }

      private function makeHost(optLevel:int):Object
      {
         var h:Object = {};
         h.optLevel = optLevel;
         h.optLength = 2;
         h.ringSize = 100;
         h.ringGround = 0;
         h.matchDQs = 1;
         h.matchCountOuts = 1;
         h.no_wrestlers = 2;
         h.no_refs = 1;
         h.pChar = [0, 10, 20, 30];
         h.pRole = [0, 1, 1, 3]; // 3 = referee
         h.pTeam = [0, 1, 2, 0];
         h.pActive = [0, 1, 1, 1];
         h.pHealth = [0, 10000, 10000, 10000];
         h.pHP = [0, 100, 100, 100];
         h.pDT = [0, 0, 0, 0];
         h.pDizzy = [0, 0, 0, 0];
         h.pSpecial = [0, 0, 0, 0];
         h.pBreathe = [0, 10, 10, 10];
         h.pOutCount = [0, 0, 0, 0];
         h.pX = [0, 0, 0, 0];
         h.pZ = [0, 0, 0, 0];
         h.pAnim = [0, 0, 0, 0];
         h.pPinning = [0, 0, 0, 0];
         h.pGrappling = [0, 0, 0, 0];
         h.pControl = [0, 1, 0, 0];
         h.charHeel = [];
         h.charHeel[10] = 0;
         h.charHeel[20] = 1; // heel AI
         h.charHeel[30] = 0;
         h.charRelationship = [];
         h.charRelationship[10] = [0, 0, 0, 0, 0, 0, 0];
         h.charRelationship[20] = [0, 0, 0, 0, 0, 0, 0];
         h.charRelationship[30] = [0, 0, 0, 0, 0, 0, 0];
         // pStat: [0, Pop, Str, Skill, Agi, Sta, Tough]
         h.pStat = [
            [],
            [0, 80, 75, 75, 75, 75, 75],
            [0, 80, 92, 65, 55, 75, 85], // powerhouse
            [0, 50, 50, 50, 70, 70, 50]
         ];
         h.Rnd = function(lo:int, hi:int):int { return lo; };
         var limbSvc:LimbDamageService = new LimbDamageService(h);
         limbSvc.resetAll(6);
         h._limbSvc = limbSvc;
         h.GetLimbDamageService = function():Object { return h._limbSvc; };
         return h;
      }

      public function testClassifiesWrestlingArchetypesFromStats():void
      {
         var host:Object = this.makeHost(2);
         var svc:SmartAIService = new SmartAIService(host);

         // Wrestler 2 has Str=92 -> POWERHOUSE
         this.assertEqual(svc.getStyleArchetype(2), SmartAIService.STYLE_POWERHOUSE, "high Strength -> POWERHOUSE");

         // High Agility -> HIGH_FLYER
         host.pStat[2] = [0, 80, 62, 72, 95, 80, 70];
         this.assertEqual(svc.getStyleArchetype(2), SmartAIService.STYLE_HIGH_FLYER, "high Agility -> HIGH_FLYER");

         // High Skill -> TECHNICIAN
         host.pStat[2] = [0, 80, 70, 94, 72, 80, 75];
         this.assertEqual(svc.getStyleArchetype(2), SmartAIService.STYLE_TECHNICIAN, "high Skill -> TECHNICIAN");

         // Balanced gritty stats -> BRAWLER
         host.pStat[2] = [0, 75, 78, 70, 68, 75, 82];
         this.assertEqual(svc.getStyleArchetype(2), SmartAIService.STYLE_BRAWLER, "balanced tough -> BRAWLER");
      }

      public function testRopeBreakDragToCenterAndHeelCountOutIQ():void
      {
         var host:Object = this.makeHost(3); // Hard
         var svc:SmartAIService = new SmartAIService(host);

         // Victim near ring edge (x=88, ringSize=100) -> must drag toward center before pin
         host.pX[1] = 88;
         host.pZ[1] = 10;
         this.assertEqual(svc.shouldDragAwayFromRopes(2, 1), true, "detects victim near ropes on Hard+");

         // Victim in center (x=15, z=10) -> safe to pin immediately
         host.pX[1] = 15;
         host.pZ[1] = 10;
         this.assertEqual(svc.shouldDragAwayFromRopes(2, 1), false, "no drag needed in ring center");

         // Count-out IQ: Heel stalls until 7, Face returns at 4
         host.pOutCount[2] = 5;
         this.assertEqual(svc.shouldReturnToRingForCountOut(2), false, "Heel stalls outside at count 5");
         host.pOutCount[2] = 7;
         this.assertEqual(svc.shouldReturnToRingForCountOut(2), true, "Heel slides back in at count 7");

         host.charHeel[20] = 0; // Face
         host.pOutCount[2] = 4;
         this.assertEqual(svc.shouldReturnToRingForCountOut(2), true, "Face returns early at count 4");
      }

      public function testFinisherSetupAndAntiSpecialDefense():void
      {
         var host:Object = this.makeHost(3);
         var svc:SmartAIService = new SmartAIService(host);

         host.pSpecial[2] = 100;
         this.assertEqual(svc.shouldSetupFinisher(2, 1), true, "AI sets up finisher when Special is full");
         host.pSpecial[2] = 0;

         host.pSpecial[1] = 100;
         this.assertEqual(svc.shouldPlayDefensivelyAgainstSpecial(2, 1), true, "AI plays defensively when player has Special");
      }

      public function testRefereeAwareDQCheatingAndLadderSafety():void
      {
         var host:Object = this.makeHost(3);
         var svc:SmartAIService = new SmartAIService(host);

         // Ref awake (pDT=0) in DQ match -> Heel does NOT cheat in front of ref
         host.pDT[3] = 0;
         this.assertEqual(svc.canHeelCheatSafely(2), false, "Heel hides weapon when ref is watching");

         // Ref knocked down (pDT=60) -> Heel cheats safely!
         host.pDT[3] = 60;
         this.assertEqual(svc.canHeelCheatSafely(2), true, "Heel uses weapon while ref is down");

         // Ladder/Cage safety: opponent standing close -> don't climb yet
         host.pX[2] = 0; host.pZ[2] = 0;
         host.pX[1] = 20; host.pZ[1] = 0;
         host.pDT[1] = 0;
         this.assertEqual(svc.isSafeToClimbObject(2, 1), false, "don't climb while opponent stands right next to you");

         // Opponent knocked down -> safe to climb!
         host.pDT[1] = 45;
         this.assertEqual(svc.isSafeToClimbObject(2, 1), true, "safe to climb once opponent is down");
      }

      public function testStaminaRestHoldGatedToVeryHardAndLegendary():void
      {
         var host:Object = this.makeHost(4); // Very Hard (optLevel 4)
         var svc:SmartAIService = new SmartAIService(host);
         host.pBreathe[2] = 28; // gassed
         this.assertEqual(svc.shouldTakeStaminaBreather(2), true, "gassed AI takes breather/rest-hold on Very Hard+");

         host.optLevel = 2; // Average
         this.assertEqual(svc.shouldTakeStaminaBreather(2), false, "disabled on lower difficulties");
      }

      public function testGroundReleaseKeepsDownedOpponentOnMat():void
      {
         var host:Object = this.makeHost(2);
         var svc:SmartAIService = new SmartAIService(host);

         // Victim was knocked down/out on ground (pDT=40) and released on ground
         host.pDT[1] = 40;
         var keepDown:Boolean = svc.handleGroundRelease(1, true);
         this.assertEqual(keepDown, true, "downed victim released on ground MUST stay down on mat");
         this.assertTrue(host.pDT[1] >= 35, "victim keeps enough downtime for immediate pin");
      }

      public function testStandUpReleaseStunsAndSchedulesCollapseForWeakOrLegInjured():void
      {
         var host:Object = this.makeHost(2);
         var svc:SmartAIService = new SmartAIService(host);

         // Healthy wrestler stood up and released -> brief stun, no collapse scheduled
         svc.handleStandUpRelease(1);
         this.assertTrue(host.pDizzy[1] >= 30, "standing release leaves opponent stunned/groggy");
         this.assertEqual(svc.hasPendingCollapse(1), false, "healthy legs do not collapse");

         // Leg-injured or very weak wrestler stood up and released -> delayed collapse scheduled (3-5s = 45-75 ticks)
         host._limbSvc.applyZoneInjury(1, LimbDamageService.ZONE_LEFT_LEG);
         host.pHealth[1] = 1500;
         svc.handleStandUpRelease(1);
         this.assertEqual(svc.hasPendingCollapse(1), true, "weak/leg-injured wrestler has delayed collapse scheduled");

         // Tick down 80 frames -> should trigger collapse once
         var collapsed:Boolean = false;
         for (var t:int = 0; t < 80; t++)
         {
            if (svc.tickPendingCollapse(1))
            {
               collapsed = true;
               break;
            }
         }
         this.assertEqual(collapsed, true, "weak/leg-injured wrestler collapses within 3-5 seconds");
      }

      public function testRefereeSprintsToPinUnlessFeudingWithPinner():void
      {
         var host:Object = this.makeHost(2);
         var svc:SmartAIService = new SmartAIService(host);

         // Impartial ref sprints to pin
         this.assertEqual(svc.shouldRefSprintToPin(3, 1), true, "impartial ref sprints to make the pin");
         this.assertEqual(svc.isCorruptRefAgainst(3, 1), false, "impartial ref is not corrupt");

         // Ref has a feud with pinner (char 30 hates char 10) -> corrupt ref walks slowly!
         host.charRelationship[30][4] = 10;
         this.assertEqual(svc.isCorruptRefAgainst(3, 1), true, "feuding ref detected as corrupt");
         this.assertEqual(svc.shouldRefSprintToPin(3, 1), false, "corrupt ref refuses to sprint for hated pinner");
      }

      public function testLegendaryAgileAIDodgeChanceVsRunningAndFlying():void
      {
         var host:Object = this.makeHost(5); // Below Legendary -> 0
         var svc:SmartAIService = new SmartAIService(host);
         host.pAnim[1] = 1306; // flying attack
         this.assertEqual(svc.getLegendaryDodgeChance(2, 1), 0, "dodge/sidestep boost disabled below Legendary");

         host.optLevel = 6; // Legendary
         host.pStat[2][4] = 65; // lower agility
         var lowAgiDodge:Number = svc.getLegendaryDodgeChance(2, 1);
         host.pStat[2][4] = 92; // agile wrestler
         var highAgiDodge:Number = svc.getLegendaryDodgeChance(2, 1);

         this.assertTrue(lowAgiDodge > 0, "Legendary AI can sidestep/dodge incoming flying/running attacks");
         this.assertTrue(highAgiDodge > lowAgiDodge, "agile wrestlers sidestep/dodge much more often");
      }

      public function testActiveMidAirCounterBigAttackAndGrappleBlocksDropkickCatch():void
      {
         var host:Object = this.makeHost(3);
         var svc:SmartAIService = new SmartAIService(host);

         // Flying clothesline (1306) + Big Attack button -> Mid-Air Strike Counter (1)
         this.assertEqual(svc.evaluateMidAirCounter(2, 1, 1306, 2, 0), 1, "Big Attack counters flying attack mid-air");

         // Flying clothesline (1306) + Grapple button -> Mid-Air Grapple Catch (2)
         this.assertEqual(svc.evaluateMidAirCounter(2, 1, 1306, 0, 1), 2, "Grapple catches flying clothesline mid-air");

         // Flying grapple (1350) + Big Attack -> Mid-Air Strike Counter (1)
         this.assertEqual(svc.evaluateMidAirCounter(2, 1, 1350, 3, 0), 1, "Big Attack knocks flying grapple out of air");

         // Missile dropkick (1304) + Grapple -> CANNOT grapple-catch dropkick (returns 0)
         this.assertEqual(svc.evaluateMidAirCounter(2, 1, 1304, 0, 1), 0, "cannot grapple-catch a missile dropkick");
         // Missile dropkick (1304) + Big Attack -> can still strike-counter (1)
         this.assertEqual(svc.evaluateMidAirCounter(2, 1, 1304, 2, 0), 1, "Big Attack can still counter dropkick");

         // Standing punch (1001) + Grapple -> MUST NOT trigger mid-air platform catch/suplex!
         this.assertEqual(svc.evaluateMidAirCounter(2, 1, 1001, 0, 1), 0, "standing punch must NEVER trigger mid-air grapple catch");
         this.assertEqual(svc.evaluateMidAirCounter(2, 1, 1001, 2, 0), 0, "standing punch must NEVER trigger mid-air strike counter");
      }

      public function testGroundCrawlingLegTakedownWorksOnAllDifficulties():void
      {
         var host:Object = this.makeHost(0); // Even Very Easy!
         var svc:SmartAIService = new SmartAIService(host);

         // Wrestler 1 is crawling on ground (anim 93), wrestler 2 standing close (dist 22)
         host.pAnim[1] = 93;
         host.pAnim[2] = 0;
         host.pX[1] = 0; host.pZ[1] = 0;
         host.pX[2] = 22; host.pZ[2] = 0;
         this.assertEqual(svc.canStartGroundReach(1), true, "crawling wrestler (93) can lunge-reach for legs");
         this.assertEqual(svc.canPerformGroundLegTakedown(1, 2), true, "crawling wrestler can leg-takedown standing foe");

         // Opponent climbed onto a table/ladder/platform (pPlatform > 0) MUST NOT be grabbed from the floor!
         host.pPlatform = [0, 0, 101];
         this.assertEqual(svc.canPerformGroundLegTakedown(1, 2), false, "cannot ground-grab opponent standing on a table/platform");
         host.pPlatform = [0, 0, 0];

         // Kneeling / almost standing (anim 96, 97) MUST NOT trigger ground-crawl reach!
         host.pAnim[1] = 96;
         this.assertEqual(svc.canStartGroundReach(1), false, "kneeling (96) must NOT trigger crawl reach");
         host.pAnim[1] = 97;
         this.assertEqual(svc.canStartGroundReach(1), false, "almost standing (97) must NOT trigger crawl reach");

         // Too far away (dist 60) -> can still reach (whiff anim), but cannot connect takedown
         host.pAnim[1] = 93;
         host.pX[2] = 60;
         this.assertEqual(svc.canStartGroundReach(1), true, "can still attempt lunge-reach animation even if foe is far");
         this.assertEqual(svc.canPerformGroundLegTakedown(1, 2), false, "cannot connect leg-takedown from too far");

         // Heavily stunned (pDT > 20) or dizzy (pDizzy > 10) -> CANNOT start ground reach!
         host.pDT[1] = 35;
         this.assertEqual(svc.canStartGroundReach(1), false, "too stunned (pDT > 20) to reach for legs");
         host.pDT[1] = 0;
         host.pDizzy[1] = 20;
         this.assertEqual(svc.canStartGroundReach(1), false, "too dizzy to reach for legs");
      }

      public function testGroundReachChoosesMoveByAgilityAndSkill():void
      {
         var host:Object = this.makeHost(3);
         var svc:SmartAIService = new SmartAIService(host);

         // High Skill, low Agility technician -> Ankle Lock Low (454) / Side Leglock (462) / Figure 4 (463)
         host.pStat[1] = [0, 80, 75, 90, 62, 75, 75];
         var techMove:int = svc.chooseGroundReachMove(1, 0.2);
         this.assertTrue(techMove == 454 || techMove == 462 || techMove == 463, "high-skill wrestler turns leg grab into leg submission (" + techMove + ")");

         // Low Agility, low Skill brawler -> Roll-Up Pinfall (270 Small Package), NOT agile Drop Toe Hold
         host.pStat[1] = [0, 80, 85, 65, 58, 75, 80];
         var powerMove:int = svc.chooseGroundReachMove(1, 0.4);
         this.assertEqual(powerMove, 270, "low-agility/low-skill wrestler defaults to roll-up pinfall");

         // High Agility cruiserweight -> Drop Toe Hold (267) or Roll-Up (270)
         host.pStat[1] = [0, 80, 65, 72, 92, 80, 70];
         var agileMove:int = svc.chooseGroundReachMove(1, 0.3);
         this.assertEqual(agileMove, 267, "high-agility wrestler can hit Drop Toe Hold");
         var agileRollup:int = svc.chooseGroundReachMove(1, 0.8);
         this.assertEqual(agileRollup, 270, "high-agility wrestler can also hit Roll-Up Pin");
      }

      public function testEliminationChamberFloorHeightIsLocalizedInsideCageOnly():void
      {
         var host:Object = this.makeHost(3);
         host.matchPreset = 26; // Elimination Chamber
         host.ringGround = 25.5;
         host.arenaGround = 2;
         var svc:SmartAIService = new SmartAIService(host);

         // Inside chamber steel grating (just outside ring, x=125, z=0) -> 25
         this.assertEqual(svc.getEliminationChamberGround(125, 0), 25, "steel grating inside chamber is elevated to 25");
         // Outside the chamber cage (entrance ramp z=260 or far ringside x=220) -> arenaGround (2)
         this.assertEqual(svc.getEliminationChamberGround(0, 260), 2, "outside chamber ramp stays on real floor (2), no walking on air");
         this.assertEqual(svc.getEliminationChamberGround(220, 0), 2, "outside chamber ringside stays on real floor (2)");
      }

      public function testLadderMatchAIGoalLoopInterceptClearClimbAndCenter():void
      {
         var host:Object = this.makeHost(3);
         host.matchPreset = 27; // Ladder Match
         host.no_plays = 2;
         host.pPlatform = [0, 0, 0];
         host.no_items = 1;
         host.iActive = [0, 1];
         host.iType = [0, 8];
         host.iName = [];
         host.iName[8] = "Big Ladder";
         host.iX = [0, 90]; // ladder far from center initially
         host.iZ = [0, 80];
         var svc:SmartAIService = new SmartAIService(host);

         // Ladder far from center -> FETCH (4)
         this.assertEqual(svc.chooseLadderMatchAction(2), SmartAIService.LADDER_FETCH, "fetches ladder when none is at center");

         // Ladder centered, opponent standing close -> CLEAR_FOE (1)
         host.iX[1] = 5; host.iZ[1] = 5;
         host.pX[1] = 15; host.pZ[1] = 10; host.pDT[1] = 0;
         host.pX[2] = 0; host.pZ[2] = 0;
         this.assertEqual(svc.chooseLadderMatchAction(2), SmartAIService.LADDER_CLEAR_FOE, "clears standing opponent before climbing");

         // Opponent knocked down -> CLIMB (2)
         host.pDT[1] = 45;
         this.assertEqual(svc.chooseLadderMatchAction(2), SmartAIService.LADDER_CLIMB, "climbs ladder when coast is clear");

         // Opponent already climbing ladder (pPlatform >= 100) -> EMERGENCY INTERCEPT (3)
         host.pDT[1] = 0;
         host.pPlatform[1] = 101;
         this.assertEqual(svc.chooseLadderMatchAction(2), SmartAIService.LADDER_INTERCEPT, "immediately intercepts climbing opponent");
      }

      public function testRoyalRumbleAIHerdsToRopesAndSelfPreserves():void
      {
         var host:Object = this.makeHost(3);
         host.matchCountOuts = 3; // Royal Rumble / Battle Royal
         host.ringSize = 100;
         var svc:SmartAIService = new SmartAIService(host);

         // Victim near right ropes (x=78, z=10) -> prioritize elimination!
         host.pX[1] = 78; host.pZ[1] = 10;
         host.pX[2] = 60; host.pZ[2] = 10;
         this.assertEqual(svc.shouldPrioritizeRopeElimination(2, 1), true, "prioritizes rope elimination when victim is near ropes");

         // Weakened AI (<35% HP) near ropes -> retreats toward ring center (0, 0)
         host.pHealth[2] = 2000;
         host.pX[2] = 82; host.pZ[2] = 5;
         this.assertEqual(svc.shouldRetreatToCenterInRumble(2), true, "weakened AI near ropes retreats toward ring center");
      }

      public function testSanitizeFrozenWrestlersRecoversBrokenGrapplesAndStuckAnims():void
      {
         var host:Object = this.makeHost(3);
         host.no_plays = 2;
         host.pActive = [0, 1, 1];
         host.pAnim = [0, 245, 706];
         host.pAnimTim = [0, 12, 12];
         host.pGrappling = [0, 2, 0];
         host.pGrappler = [0, 0, 0]; // Desynced! P1 thinks it's grappling P2, P2 has pGrappler=0
         host.pPinning = [0, 0, 0];
         host.pPinner = [0, 0, 0];
         host.pStretched = [0, 0, 0];
         host.pTravel = [0, 0, 0];
         host.pY = [0, 25.5, 45]; // P2 is floating upside down in mid-air!
         host.pGround = [0, 25.5, 25.5];
         host.pExcusedPlays = [0, 1, 1];
         host.pExcusedWorld = [0, 1, 1];
         host.pExcusedItems = [0, 1, 1];
         host.ChangeAnim = function(cyc:int, anim:int):void {
            host.pAnim[cyc] = anim;
            host.pAnimTim[cyc] = 0;
         };

         var svc:SmartAIService = new SmartAIService(host);
         svc.sanitizeFrozenWrestlers();

         this.assertEqual(host.pGrappling[1], 0, "broken grapple link on P1 cleared");
         this.assertEqual(host.pAnim[1], 0, "desynced P1 move anim recovered to idle");
         this.assertEqual(host.pAnim[2], 58, "floating desynced P2 transitions to safe fall-to-mat anim 58");

         // Now test stagnant move anim (pAnim=230 with pGrappling=0 stuck for 16 ticks)
         host.pAnim[1] = 230;
         host.pAnimTim[1] = 5;
         host.pGrappling[1] = 0;
         host.pY[1] = 25.5;
         for (var t:int = 0; t < 16; t++)
         {
            svc.sanitizeFrozenWrestlers();
         }
         this.assertEqual(host.pAnim[1], 0, "orphan move anim without grapple partner unfreezes");
      }

      public function testSanitizeFrozenRollUpPinAndFrozenFrameWithTickingAnimTim():void
      {
         var host:Object = this.makeHost(3);
         host.no_plays = 2;
         host.pActive = [0, 1, 1];
         host.pAnim = [0, 101, 0];
         host.pAnimTim = [0, 20, 20];
         host.pAnimFrame = [0, 512, 63];
         host.pGrappling = [0, 0, 0];
         host.pGrappler = [0, 0, 0];
         host.pPinning = [0, 0, 0];
         host.pPinner = [0, 0, 0]; // Orphan pinned victim (anim 101, no pinner!)
         host.pStretched = [0, 0, 0];
         host.pInside = [0, 0, 1];
         host.pX = [0, -120, 10];
         host.pZ = [0, 0, 0];
         host.pY = [0, 0, 25.5];
         host.pGround = [0, 0, 25.5];
         host.ChangeAnim = function(cyc:int, anim:int):void {
            host.pAnim[cyc] = anim;
            host.pAnimTim[cyc] = 0;
         };

         var svc:SmartAIService = new SmartAIService(host);
         svc.sanitizeFrozenWrestlers();
         this.assertEqual(host.pAnim[1], 0, "orphan pinned victim (anim 101, pPinner=0) recovers immediately");

         // Ring-edge split roll-up pin: P1 outside on steel steps (pInside=0), P2 inside ring (pInside=1)
         host.pAnim[1] = 101;
         host.pAnim[2] = 100;
         host.pPinner[1] = 2;
         host.pPinning[2] = 1;
         svc.sanitizeFrozenWrestlers();
         this.assertEqual(host.pAnim[1], 0, "ring-edge split roll-up victim breaks free immediately");
         this.assertEqual(host.pPinning[2], 0, "ring-edge split roll-up pinner link cleared");

         // Frozen pAnimFrame while pAnimTim keeps incrementing every frame (WR3D classic freeze!)
         host.pAnim[1] = 815;
         host.pAnimFrame[1] = 900;
         host.pAnimTim[1] = 1;
         host.pGrappler[1] = 2;
         host.pGrappling[2] = 1;
         host.pAnim[2] = 297;
         host.pX[1] = 10; host.pX[2] = 12; host.pInside[1] = 1; host.pInside[2] = 1;
         for (var f:int = 0; f < 45; f++)
         {
            host.pAnimTim[1] = host.pAnimTim[1] + 1; // AnimTim keeps ticking even though frame is frozen!
            svc.sanitizeFrozenWrestlers();
         }
         this.assertEqual(host.pAnim[1], 0, "frozen pAnimFrame recovers even when pAnimTim keeps incrementing");
      }

      public function testSanitizeOrphanVictimMinusOneAndAnim99Freeze():void
      {
         var host:Object = this.makeHost(3);
         host.no_plays = 2;
         host.pActive = [0, 1, 1];
         host.pAnim = [0, -1, 0];
         host.pAnimTim = [0, 50, 10];
         host.pAnimFrame = [0, 777, 63];
         host.pGrappling = [0, 0, 0];
         host.pGrappler = [0, 0, 0]; // Orphan anim=-1 victim with pGrappler=0 (AttackViable == 0!)
         host.pPinning = [0, 0, 0];
         host.pPinner = [0, 0, 0];
         host.pStretched = [0, 0, 0];
         host.pY = [0, 25.5, 25.5];
         host.pGround = [0, 25.5, 25.5];
         host.ChangeAnim = function(cyc:int, anim:int):void {
            host.pAnim[cyc] = anim;
            host.pAnimTim[cyc] = 0;
         };

         var svc:SmartAIService = new SmartAIService(host);
         svc.sanitizeFrozenWrestlers();
         this.assertEqual(host.pAnim[1], 0, "orphan victim in anim=-1 with pGrappler=0 recovers immediately on frame 1");

         // Also verify recovering a desynced grappler NEVER strands its anim=-1 victim!
         host.pAnim[2] = 0; // grappler lost move anim
         host.pGrappling[2] = 1;
         host.pGrappler[1] = 2;
         host.pAnim[1] = -1;
         svc.sanitizeFrozenWrestlers();
         this.assertEqual(host.pAnim[1], 0, "recovering desynced grappler also frees anim=-1 victim");
         this.assertEqual(host.pGrappler[1], 0, "victim pGrappler cleared");

         // Frozen anim 99 (untargetable limbo) must NOT be treated as resting state
         host.pAnim[1] = 99;
         host.pAnimFrame[1] = 412;
         for (var f:int = 0; f < 45; f++)
         {
            host.pAnimTim[1] = host.pAnimTim[1] + 1;
            svc.sanitizeFrozenWrestlers();
         }
         this.assertEqual(host.pAnim[1], 0, "frozen anim 99 recovers via frozen-frame watchdog");
      }
   }
}
