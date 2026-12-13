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
   }
}
