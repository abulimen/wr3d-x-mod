// @require src/wr3d/combat/LimbDamageService.as
package
{
   public class LimbDamageServiceTest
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
         h.optLength = 2;
         h.pHealth = [0, 10000, 10000];
         h.pHP = [0, 100, 100];
         h.pInjured = [0, 0, 0];
         h.pStat = [[], [0, 80, 80, 80, 80, 80, 80], [0, 80, 80, 80, 80, 80, 80]];
         h.Rnd = function(lo:int, hi:int):int { return lo; };
         return h;
      }

      public function testInitializesSixZonesAtFullHealth():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         for (var z:int = 0; z < 6; z++)
         {
            this.assertEqual(svc.getZoneHealth(1, z), 100, "zone " + z + " starts at 100");
            this.assertEqual(svc.isZoneInjured(1, z), false, "zone " + z + " not injured");
            this.assertEqual(svc.getZoneTape(1, z), 0, "zone " + z + " starts untaped");
         }
         this.assertTrue(svc.canRun(1), "healthy wrestler can run");
         this.assertEqual(svc.getMoveSpeedMultiplier(1), 1.0, "healthy move speed is 1.0");
      }

      public function testArmInjuryDoesNotBlockRunningOrSlowMovement():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         svc.applyZoneInjury(1, LimbDamageService.ZONE_LEFT_ARM);

         this.assertTrue(svc.isZoneInjured(1, LimbDamageService.ZONE_LEFT_ARM), "left arm marked injured");
         this.assertTrue(svc.canRun(1), "arm injury MUST NOT block running");
         this.assertEqual(svc.getMoveSpeedMultiplier(1), 1.0, "arm injury MUST NOT slow running");
         this.assertTrue(svc.getStrikePowerMultiplier(1) < 1.0, "arm injury reduces strike power");
         this.assertTrue(svc.getStrikePowerMultiplier(1) >= 0.60, "strike penalty respects floor");
      }

      public function testLegInjuryBlocksRunningAndReducesSpeedAndLiftWithFloor():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         svc.applyZoneInjury(1, LimbDamageService.ZONE_RIGHT_LEG);

         this.assertTrue(svc.isZoneInjured(1, LimbDamageService.ZONE_RIGHT_LEG), "right leg marked injured");
         this.assertTrue(!svc.canRun(1), "untaped leg injury blocks running");
         this.assertTrue(svc.getMoveSpeedMultiplier(1) < 1.0, "leg injury slows movement");
         this.assertTrue(svc.getMoveSpeedMultiplier(1) >= 0.62, "move speed respects 0.62 floor");
         this.assertTrue(svc.getLiftSuccessMultiplier(1) < 1.0, "leg injury penalizes heavy lifts");
         this.assertTrue(svc.getLiftSuccessMultiplier(1) >= 0.55, "lift penalty respects 0.55 floor");
         this.assertEqual(svc.getStrikePowerMultiplier(1), 1.0, "leg injury does not weaken arm punches");
      }

      public function testInjuryDoesNotWipeEntireHealthBar():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         var beforeHealth:Number = host.pHealth[1];
         var knockdownArm:Boolean = svc.applyZoneInjury(1, LimbDamageService.ZONE_LEFT_ARM);

         this.assertTrue(!knockdownArm, "arm injury should NOT force automatic knockdown");
         this.assertTrue(host.pHealth[1] >= beforeHealth * 0.78, "arm injury must not wipe/halve total health bar");
         this.assertTrue(host.pHealth[1] < beforeHealth, "arm injury still deals proportional health damage");
         this.assertTrue(host.pHP[1] > 0, "arm injury must not zero pHP");

         var knockdownLeg:Boolean = svc.applyZoneInjury(1, LimbDamageService.ZONE_LEFT_LEG);
         this.assertTrue(knockdownLeg, "leg injury CAN trigger knockdown");
      }

      public function testImpactYRoutesDamageToCorrectZone():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         var zHead:int = svc.mapImpactYToZone(26, 0);
         var zTorso:int = svc.mapImpactYToZone(17, 0);
         var zLeg:int = svc.mapImpactYToZone(6, 0);

         this.assertEqual(zHead, LimbDamageService.ZONE_HEAD, "high impact maps to HEAD");
         this.assertEqual(zTorso, LimbDamageService.ZONE_TORSO, "mid impact maps to TORSO");
         this.assertEqual(zLeg, LimbDamageService.ZONE_LEFT_LEG, "low impact maps to LEG");
      }

      public function testLegacyInjuryCodeMapsToExactZone():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);

         this.assertEqual(svc.mapLegacyInjuryToZone(1), LimbDamageService.ZONE_HEAD, "1=Head");
         this.assertEqual(svc.mapLegacyInjuryToZone(2), LimbDamageService.ZONE_HEAD, "2=Neck->Head");
         this.assertEqual(svc.mapLegacyInjuryToZone(4), LimbDamageService.ZONE_LEFT_ARM, "4=Shoulder->Arm");
         this.assertEqual(svc.mapLegacyInjuryToZone(6), LimbDamageService.ZONE_TORSO, "6=Back->Torso");
         this.assertEqual(svc.mapLegacyInjuryToZone(10), LimbDamageService.ZONE_RIGHT_LEG, "10=Leg->Leg");
      }

      public function testAthleticTapeMasksPenaltyUntilShredded():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         svc.applyZoneInjury(1, LimbDamageService.ZONE_RIGHT_LEG);
         var rawSpeed:Number = svc.getMoveSpeedMultiplier(1);

         svc.applyTape(1, LimbDamageService.ZONE_RIGHT_LEG, 100);
         var tapedSpeed:Number = svc.getMoveSpeedMultiplier(1);

         this.assertTrue(tapedSpeed > rawSpeed, "tape restores movement speed");
         this.assertTrue(svc.canRun(1), "taped leg allows running while tape holds");

         // Repeated leg attacks shred the tape off
         svc.applyZoneDamage(1, LimbDamageService.ZONE_RIGHT_LEG, 60, true);
         svc.applyZoneDamage(1, LimbDamageService.ZONE_RIGHT_LEG, 60, true);

         this.assertEqual(svc.getZoneTape(1, LimbDamageService.ZONE_RIGHT_LEG), 0, "tape shredded to 0");
         this.assertTrue(!svc.canRun(1), "running blocked again once tape is ripped off");
      }

      public function testZoneStatusColorsAndShortLabels():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         this.assertEqual(svc.getZoneSeverity(1, LimbDamageService.ZONE_HEAD), 0, "100% -> severity 0 (green)");
         svc.applyZoneDamage(1, LimbDamageService.ZONE_HEAD, 45, false);
         this.assertEqual(svc.getZoneSeverity(1, LimbDamageService.ZONE_HEAD), 1, "55% -> severity 1 (yellow)");
         svc.applyZoneDamage(1, LimbDamageService.ZONE_HEAD, 30, false);
         this.assertEqual(svc.getZoneSeverity(1, LimbDamageService.ZONE_HEAD), 2, "25% -> severity 2 (orange)");
         svc.applyZoneDamage(1, LimbDamageService.ZONE_HEAD, 15, false);
         this.assertEqual(svc.getZoneSeverity(1, LimbDamageService.ZONE_HEAD), 3, "10% -> severity 3 (red)");

         this.assertEqual(svc.getInjuredSummaryLabel(1), "", "no formal injury label yet");
         svc.applyZoneInjury(1, LimbDamageService.ZONE_LEFT_ARM);
         this.assertEqual(svc.getInjuredSummaryLabel(1), "L-ARM", "shows injured zone label");
      }

      public function testInjuryRiskScalesGraduallyWithoutGuaranteeingAtZero():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         var greenRisk:Number = svc.getInjuryRiskMultiplier(1, LimbDamageService.ZONE_LEFT_LEG);
         svc.applyZoneDamage(1, LimbDamageService.ZONE_LEFT_LEG, 45, false); // 55% yellow
         var yellowRisk:Number = svc.getInjuryRiskMultiplier(1, LimbDamageService.ZONE_LEFT_LEG);
         svc.applyZoneDamage(1, LimbDamageService.ZONE_LEFT_LEG, 30, false); // 25% orange
         var orangeRisk:Number = svc.getInjuryRiskMultiplier(1, LimbDamageService.ZONE_LEFT_LEG);
         svc.applyZoneDamage(1, LimbDamageService.ZONE_LEFT_LEG, 25, false); // 0% red
         var redRisk:Number = svc.getInjuryRiskMultiplier(1, LimbDamageService.ZONE_LEFT_LEG);

         this.assertEqual(svc.isZoneInjured(1, LimbDamageService.ZONE_LEFT_LEG), false, "hitting 0% must NOT auto-injure");
         this.assertEqual(greenRisk, 1.0, "green zone has 1.0x baseline injury risk");
         this.assertTrue(yellowRisk > greenRisk, "yellow increases injury risk");
         this.assertTrue(orangeRisk > yellowRisk, "orange increases injury risk further");
         this.assertTrue(redRisk > orangeRisk, "red has highest injury risk");
         this.assertTrue(redRisk <= 4.0, "red injury risk stays realistic, not guaranteed");
      }

      public function testLegDamageGraduallyIncreasesRunStumbleChance():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         this.assertEqual(svc.getRunStumbleChance(1), 0, "green legs never randomly stumble");
         svc.applyZoneDamage(1, LimbDamageService.ZONE_LEFT_LEG, 45, false);
         svc.applyZoneDamage(1, LimbDamageService.ZONE_RIGHT_LEG, 45, false);
         var yellowStumble:Number = svc.getRunStumbleChance(1);
         svc.applyZoneDamage(1, LimbDamageService.ZONE_LEFT_LEG, 55, false);
         svc.applyZoneDamage(1, LimbDamageService.ZONE_RIGHT_LEG, 55, false);
         var redStumble:Number = svc.getRunStumbleChance(1);

         this.assertTrue(yellowStumble > 0, "yellow legs have non-zero stumble chance");
         this.assertTrue(redStumble > yellowStumble, "red legs stumble more often than yellow");
      }

      public function testBackDamageIncreasesClimbAndLiftFailChances():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         this.assertEqual(svc.getClimbFallChance(1), 0, "healthy back does not slip climbing");
         this.assertEqual(svc.getLiftFailChance(1), 0, "healthy back does not fail lifts");
         svc.applyZoneDamage(1, LimbDamageService.ZONE_TORSO, 85, false); // 15% red/orange
         this.assertTrue(svc.getClimbFallChance(1) > 0, "damaged back increases climb slip chance");
         this.assertTrue(svc.getLiftFailChance(1) > 0, "damaged back increases lift/carry fail chance");
      }

      public function testHeadDamageIncreasesStunAndLowersReversalSharpness():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         this.assertEqual(svc.getStunDurationMultiplier(1), 1.0, "healthy head 1.0x stun");
         this.assertEqual(svc.getHeadReversalMultiplier(1), 1.0, "healthy head 1.0x reversal");
         svc.applyZoneDamage(1, LimbDamageService.ZONE_HEAD, 85, false);
         this.assertTrue(svc.getStunDurationMultiplier(1) > 1.2, "damaged head lengthens stun");
         this.assertTrue(svc.getHeadReversalMultiplier(1) < 0.9, "damaged head lowers reversal sharpness");
      }

      public function testSubmissionTargetsZoneAndScalesTapOutChance():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         var greenTap:Number = svc.getSubmissionTapOutMultiplier(1, LimbDamageService.ZONE_LEFT_LEG);
         this.assertEqual(greenTap, 1.0, "healthy zone has 1.0x tap-out odds");

         svc.applyZoneDamage(1, LimbDamageService.ZONE_LEFT_LEG, 85, true);
         var redTap:Number = svc.getSubmissionTapOutMultiplier(1, LimbDamageService.ZONE_LEFT_LEG);
         this.assertTrue(redTap >= 1.8, "weakened leg strongly boosts leg-submission tap-out odds");

         svc.applyZoneInjury(1, LimbDamageService.ZONE_LEFT_LEG);
         var injuredTap:Number = svc.getSubmissionTapOutMultiplier(1, LimbDamageService.ZONE_LEFT_LEG);
         this.assertTrue(injuredTap > redTap, "formally injured limb boosts tap-out odds even higher");
         this.assertEqual(svc.getSubmissionTapOutMultiplier(1, LimbDamageService.ZONE_HEAD), 1.0, "unrelated zone stays 1.0x");
      }

      public function testContactCodeMapsExactBodyPart():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);

         this.assertEqual(svc.mapContactToZone(1, -1), LimbDamageService.ZONE_LEFT_LEG, "contact 1 -> LEG");
         this.assertEqual(svc.mapContactToZone(13, 1), LimbDamageService.ZONE_RIGHT_LEG, "contact 13 -> LEG");
         this.assertEqual(svc.mapContactToZone(2, 0), LimbDamageService.ZONE_TORSO, "contact 2 center -> TORSO");
         this.assertEqual(svc.mapContactToZone(2, -1), LimbDamageService.ZONE_LEFT_ARM, "contact 2 left -> LEFT_ARM");
         this.assertEqual(svc.mapContactToZone(3, 0), LimbDamageService.ZONE_HEAD, "contact 3 -> HEAD");
         this.assertEqual(svc.mapContactToZone(11, 0), LimbDamageService.ZONE_HEAD, "contact 11 -> HEAD");
      }

      public function testMoveImpactOnlyDamagesBodyOnHighImpactOrFurniture():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         // Basic Body Slam on mat (style=1 low impact, level=5, not on furniture) -> NO body-part damage
         var slamZone:int = svc.applyGrappleMoveImpact(1, 1, 5, 220, false);
         this.assertEqual(slamZone, -1, "basic body slam on empty mat does not damage body zone");
         this.assertEqual(svc.getZoneHealth(1, LimbDamageService.ZONE_TORSO), 100, "torso untouched by basic slam on mat");

         // Body Slam onto a table/chair (onObject=true) -> DOES damage Torso/Back!
         var tableSlamZone:int = svc.applyGrappleMoveImpact(1, 1, 5, 220, true);
         this.assertEqual(tableSlamZone, LimbDamageService.ZONE_TORSO, "body slam onto furniture damages back/torso");
         this.assertTrue(svc.getZoneHealth(1, LimbDamageService.ZONE_TORSO) < 100, "torso took furniture slam damage");

         // High-impact DDT / Brainbuster (style=2 high impact sound, level=7) -> damages HEAD!
         var ddtZone:int = svc.applyGrappleMoveImpact(1, 2, 7, 250, false);
         this.assertEqual(ddtZone, LimbDamageService.ZONE_HEAD, "high-impact DDT/Brainbuster damages HEAD");
         this.assertTrue(svc.getZoneHealth(1, LimbDamageService.ZONE_HEAD) < 100, "head took DDT damage");
      }

      public function testZoneDamageTriggersLiveFlashOutlineAndDecays():void
      {
         var host:Object = this.makeHost();
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         this.assertEqual(svc.getZoneFlash(1, LimbDamageService.ZONE_RIGHT_ARM), 0, "no flash initially");
         svc.applyZoneDamage(1, LimbDamageService.ZONE_RIGHT_ARM, 10, false);
         this.assertTrue(svc.getZoneFlash(1, LimbDamageService.ZONE_RIGHT_ARM) > 0, "taking damage triggers live outline flash");

         for (var i:int = 0; i < 15; i++)
         {
            svc.tickZoneFlashes(1);
         }
         this.assertEqual(svc.getZoneFlash(1, LimbDamageService.ZONE_RIGHT_ARM), 0, "flash cleanly decays to 0");
      }

      public function testNamedGrappleMovesAndRealWR3DSubmissionsRouteToExactBodyZones():void
      {
         var host:Object = this.makeHost();
         host.textMove = [];
         host.textMove[215] = "Powerbomb";
         host.textMove[220] = "Backbreaker";
         host.textMove[260] = "DDT";
         host.textMove[413] = "Arm Bar";
         host.textMove[454] = "Ankle Lock (Low)";
         host.textMove[457] = "Boston Crab";
         host.textMove[463] = "Figure 4 Leglock";
         host.textMove[826] = "Kimura Lock";
         host.textMove[8311] = "Snap DDT";
         var svc:LimbDamageService = new LimbDamageService(host);
         svc.resetWrestler(1);

         // High-impact Powerbomb & Backbreaker must hit TORSO, NOT HEAD!
         this.assertEqual(svc.applyGrappleMoveImpact(1, 2, 8, 215, false), LimbDamageService.ZONE_TORSO, "Powerbomb targets TORSO/BACK");
         this.assertEqual(svc.applyGrappleMoveImpact(1, 2, 8, 220, false), LimbDamageService.ZONE_TORSO, "Backbreaker targets TORSO/BACK");
         this.assertEqual(svc.applyGrappleMoveImpact(1, 2, 8, 260, false), LimbDamageService.ZONE_HEAD, "DDT targets HEAD");
         this.assertEqual(svc.applyGrappleMoveImpact(1, 2, 8, 8311, false), LimbDamageService.ZONE_HEAD, "modded Snap DDT targets HEAD");

         // Real WR3D ground submissions route to exact limb/torso!
         this.assertEqual(svc.mapSubmissionAnimToZone(413), LimbDamageService.ZONE_RIGHT_ARM, "Arm Bar (413) targets ARM");
         this.assertEqual(svc.mapSubmissionAnimToZone(826), LimbDamageService.ZONE_LEFT_ARM, "Kimura Lock (826) targets ARM");
         this.assertEqual(svc.mapSubmissionAnimToZone(454), LimbDamageService.ZONE_LEFT_LEG, "Ankle Lock (454) targets LEG");
         this.assertEqual(svc.mapSubmissionAnimToZone(463), LimbDamageService.ZONE_RIGHT_LEG, "Figure 4 Leglock (463) targets LEG");
         this.assertEqual(svc.mapSubmissionAnimToZone(457), LimbDamageService.ZONE_TORSO, "Boston Crab (457) targets TORSO/BACK");
      }
   }
}
