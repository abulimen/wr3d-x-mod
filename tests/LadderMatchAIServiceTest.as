// @require src/wr3d/ai/LadderMatchAIService.as
package
{
   public class LadderMatchAIServiceTest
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

      private function makeHost():Object
      {
         var h:Object = {};
         h.matchPreset = 27; // Ladder Match
         h.matchState = 1;
         h.ringGround = 25.5;
         h.arenaGround = 2;
         h.no_plays = 4;
         h.no_items = 2;
         h.pActive = [0, 1, 1, 1, 1];
         h.pTeam = [0, 1, 2, 3, 4];
         h.pRole = [0, 1, 1, 1, 1];
         h.pControl = [0, 1, 0, 0, 0];
         h.pX = [0, 0, 40, -50, 180];
         h.pZ = [0, 0, 20, -20, 180];
         h.pY = [0, 25.5, 25.5, 25.5, 2];
         h.pGround = [0, 25.5, 25.5, 25.5, 2]; // P4 is outside the ring!
         h.pAnim = [0, 0, 0, 0, 0];
         h.pDT = [0, 0, 0, 0, 0];
         h.pPlatform = [0, 0, 0, 0, 0];
         h.pCarrying = [0, 0, 0, 0, 0];
         h.pGrappling = [0, 0, 0, 0, 0];
         h.pGrappler = [0, 0, 0, 0, 0];
         h.pPinning = [0, 0, 0, 0, 0];
         // Note: Real WR3D host does NOT have iActive! Keep it absent in test mock too!
         h.iType = [0, 8, 8];
         h.iName = [];
         h.iName[8] = "Big Ladder";
         h.iX = [0, 5, 160];
         h.iZ = [0, 5, 140];
         h.iGround = [0, 25.5, 2];
         h.iBroken = [0, 0, 0];
         h.iCarrier = [0, 0, 0];
         return h;
      }

      public function testLaddersAreTenTimesHarderToBreak():void
      {
         var host:Object = this.makeHost();
         var svc:LadderMatchAIService = new LadderMatchAIService(host);
         svc.resetMatch();

         // First 9 hits MUST NOT break the ladder
         for (var i:int = 1; i <= 9; i++)
         {
            this.assertEqual(svc.processLadderImpact(1), false, "hit " + i + " must not break 10x ladder");
         }
         // 10th hit breaks it!
         this.assertEqual(svc.processLadderImpact(1), true, "10th hit finally breaks ladder");
      }

      public function testClimbAlarmPreemptsPinsSubmissionsAndOutsideWrestlers():void
      {
         var host:Object = this.makeHost();
         var svc:LadderMatchAIService = new LadderMatchAIService(host);

         // P1 mounts centered ladder 1 (pPlatform = 101)
         host.pPlatform[1] = 101;
         host.pY[1] = 45;
         // P2 is busy pinning P3! P4 is outside the ring!
         host.pPinning[2] = 3;
         host.pStretched = [0, 0, 0, 0, 0];
         host.pX[2] = 60; host.pZ[2] = 10;
         host.pX[3] = 65; host.pZ[3] = 10;
         host.pDT[3] = 50; // P3 is stunned!
         // P4 is outside the ring and NOT stunned!
         host.pX[4] = 150; host.pZ[4] = 10; host.pGround[4] = 2;

         // Tick 4 frames to clear anti-feint debounce
         for (var t:int = 0; t < 4; t++) { svc.updateSnapshot(); }

         this.assertEqual(svc.evaluateAction(2), LadderMatchAIService.ACT_CLIMB_ALARM_INTERCEPT, "P2 drops pin to intercept climber");
         this.assertEqual(svc.shouldPreemptCurrentLock(2), true, "P2 MUST force-release active pin");
         // Mid-throw move (anim 225, not stretched) must NOT be interrupted mid-air!
         host.pPinning[2] = 0;
         host.pGrappling[2] = 3;
         host.pAnim[2] = 225;
         this.assertEqual(svc.shouldPreemptCurrentLock(2), false, "mid-throw move must NOT be preempted mid-air");
         // Active submission (pStretched != 0) MUST be preempted!
         host.pStretched[3] = 1;
         this.assertEqual(svc.shouldPreemptCurrentLock(2), true, "active submission MUST be preempted");
         this.assertEqual(svc.evaluateAction(3), LadderMatchAIService.ACT_STUNNED, "stunned P3 cannot magically sprint");
         this.assertEqual(svc.evaluateAction(4), LadderMatchAIService.ACT_CLIMB_ALARM_INTERCEPT, "outside-ring P4 rushes back in to stop climber");
      }

      public function testSneakClimbTriggersWhenRivalsAreDistractedOrStunned():void
      {
         var host:Object = this.makeHost();
         var svc:LadderMatchAIService = new LadderMatchAIService(host);

         // Ladder 1 is centered at (5,5). P1 & P3 are locked in a corner brawl far from center, P4 is outside!
         host.pX[1] = -85; host.pZ[1] = -85; host.pGrappling[1] = 3;
         host.pX[3] = -82; host.pZ[3] = -82; host.pGrappler[3] = 1;
         host.pX[2] = 15; host.pZ[2] = 10; // P2 is free right by center ladder!
         host.pX[4] = 180; host.pZ[4] = 180; host.pGround[4] = 2;

         svc.updateSnapshot();
         this.assertEqual(svc.evaluateAction(2), LadderMatchAIService.ACT_SNEAK_CLIMB, "P2 sneaks rush climb while P1 & P3 fight in corner and P4 is outside");
      }

      public function testClearBaseBeforeClimbingWhenFreeRivalIsClose():void
      {
         var host:Object = this.makeHost();
         var svc:LadderMatchAIService = new LadderMatchAIService(host);

         // P1 is standing free right next to the centered ladder
         host.pX[1] = 12; host.pZ[1] = 8; host.pDT[1] = 0;
         host.pX[2] = 20; host.pZ[2] = 12;
         svc.updateSnapshot();

         this.assertEqual(svc.evaluateAction(2), LadderMatchAIService.ACT_CLEAR_BASE, "P2 clears free rival next to centered ladder before climbing");
      }

      public function testAutoRepairsBrokenLadderWhenSafeAndFetchesFromRingsideWithClaimLock():void
      {
         var host:Object = this.makeHost();
         var svc:LadderMatchAIService = new LadderMatchAIService(host);

         // Ladder 1 in ring is BROKEN; P1 is far away (-85,-85) so repair is safe
         host.iBroken[1] = 1;
         host.pX[1] = -85; host.pZ[1] = -85;
         host.pX[2] = 15; host.pZ[2] = 15;
         host.pX[3] = 40; host.pZ[3] = 40;
         svc.updateSnapshot();

         this.assertEqual(svc.evaluateAction(2), LadderMatchAIService.ACT_REPAIR_LADDER, "P2 claims and repairs broken in-ring ladder when safe");
         // P3 sees ladder 1 is already claimed -> goes to fetch ringside ladder 2 instead of clumping!
         this.assertEqual(svc.evaluateAction(3), LadderMatchAIService.ACT_FETCH_LADDER, "P3 fetches ringside ladder 2 instead of duplicating P2's claim");
      }

      public function testCarryingLadderSteersToCenterAndSetsDownAtCenter():void
      {
         var host:Object = this.makeHost();
         var svc:LadderMatchAIService = new LadderMatchAIService(host);

         // P2 is carrying ladder 2 far from center (x=80, z=70)
         host.pCarrying[2] = 2;
         host.iCarrier[2] = 2;
         host.pX[2] = 80; host.pZ[2] = 70; host.pGround[2] = 25.5;
         svc.updateSnapshot();

         this.assertEqual(svc.evaluateAction(2), LadderMatchAIService.ACT_CARRY_TO_CENTER, "carrier routes toward ring center");
         this.assertEqual(svc.shouldDropCarriedLadderAtCenter(2), false, "not at center yet");

         // Arrives inside center zone (x=10, z=-12) -> sets ladder down!
         host.pX[2] = 10; host.pZ[2] = -12;
         this.assertEqual(svc.shouldDropCarriedLadderAtCenter(2), true, "drops/sets ladder upright at center zone");
      }

      public function testStuckDetectionAbandonsLadderTemporarilyAndLetsOthersOrCombatTakeOver():void
      {
         var host:Object = this.makeHost();
         var svc:LadderMatchAIService = new LadderMatchAIService(host);

         // Move ladder 1 off-center so P2 tries to fetch it
         host.iX[1] = 85; host.iZ[1] = 85;
         host.iBroken[1] = 0;
         host.pX[2] = 70; host.pZ[2] = 70;
         host.pX[3] = -60; host.pZ[3] = -60;

         svc.updateSnapshot();
         this.assertEqual(svc.evaluateAction(2), LadderMatchAIService.ACT_FETCH_LADDER, "P2 starts fetching off-center ladder 1");
         this.assertEqual(svc.getClaimedLadder(2), 1, "P2 holds claim on ladder 1");

         // Simulate P2 stuck at exact same spot (70, 70) for 40 ticks (ropes/obstacle blocking!)
         for (var t:int = 0; t < 40; t++)
         {
            svc.updateSnapshot();
            svc.evaluateAction(2);
         }

         // P2 must temporarily abandon ladder 1 (cooldown/blacklist) instead of looping forever!
         this.assertTrue(svc.getClaimedLadder(2) != 1, "stuck P2 releases claim on ladder 1");
         this.assertEqual(svc.isLadderOnCooldownForAI(2, 1), true, "ladder 1 is temporarily on cooldown for stuck P2");
         // Meanwhile P3 (not stuck) CAN still claim ladder 1!
         this.assertEqual(svc.isLadderOnCooldownForAI(3, 1), false, "other AI P3 is not blocked from ladder 1");

         // Stuck while carrying a ladder -> must drop it instead of wrestling the ropes forever!
         host.pCarrying[4] = 2;
         host.iCarrier[2] = 4;
         host.pX[4] = 130; host.pZ[4] = 10; host.pGround[4] = 2;
         for (var t2:int = 0; t2 < 40; t2++)
         {
            svc.updateSnapshot();
            svc.evaluateAction(4);
         }
         this.assertEqual(svc.shouldAbandonCarriedLadder(4), true, "stuck carrier abandons ladder instead of looping at ropes");
      }

      public function testDriftedLadderIsReCenteredBeforeClimbingUnlessDivingOnDownedRival():void
      {
         var host:Object = this.makeHost();
         var svc:LadderMatchAIService = new LadderMatchAIService(host);

         // Ladder 1 drifted to (35, 0) — too far from hanging prize at (0,0)!
         host.iX[1] = 35; host.iZ[1] = 0;
         host.pX[2] = 40; host.pZ[2] = 0;
         host.pX[1] = -85; host.pZ[1] = -85; host.pDT[1] = 0;
         host.pX[3] = -80; host.pZ[3] = -80;
         host.pX[4] = 180; host.pZ[4] = 180; host.pGround[4] = 2;
         svc.updateSnapshot();

         // Must NOT climb an off-center ladder for the trophy -> fetches it back to center!
         this.assertEqual(svc.getCenteredLadder(), 0, "ladder at (35,0) is too far from hanging prize");
         this.assertEqual(svc.evaluateAction(2), LadderMatchAIService.ACT_FETCH_LADDER, "AI fetches drifted ladder back to center");

         // Exception: if a rival (P1) is lying stunned right next to that off-center ladder (45, 5),
         // AI can climb it to dive onto them!
         host.pX[1] = 45; host.pZ[1] = 5; host.pDT[1] = 40;
         svc.updateSnapshot();
         this.assertEqual(svc.getDiveTargetLadder(2) == 1, true, "detects off-center ladder dive opportunity on downed rival");
      }

      public function testFindsSuspendedPrizeWeaponAndClimbsDownToRepositionWhenUnreachable():void
      {
         var host:Object = this.makeHost();
         host.no_weaps = 4;
         host.matchTrophy = 35; // WR3D 2K25 bug: matchTrophy holds weapType 35 (> no_weaps) instead of weapon index!
         host.weapHolder = [0, 0, 0, 0, 0];
         host.weapX = [0, 80, -70, 50, 2];
         host.weapZ = [0, 40, -30, 10, -1];
         host.weapY = [0, 25.5, 25.5, 25.5, 95]; // Weapon #4 is suspended high above ring!
         var svc:LadderMatchAIService = new LadderMatchAIService(host);

         this.assertEqual(svc.findSuspendedPrizeWeapon(), 4, "finds actual suspended briefcase/belt weapon index even when matchTrophy is bogus");

         // Climber at top of ladder 42 units away from prize -> must climb down to reposition!
         host.pX[1] = 44; host.pZ[1] = 0;
         this.assertEqual(svc.shouldClimbDownToReposition(1), true, "climbs down to reposition when top of ladder is >30 units from prize");

         // Climber right under prize (dist ~5) -> stays at top to grab!
         host.pX[1] = 5; host.pZ[1] = 2;
         this.assertEqual(svc.shouldClimbDownToReposition(1), false, "stays at ladder top to grab when within reach of prize");
      }
   }
}
