// @require src/wr3d/match/MatchPsychologyService.as
package
{
   public class MatchPsychologyServiceTest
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
         h.no_wrestlers = 2;
         h.entScore = 0;
         h.pChar = [0, 10, 20];
         h.pHealth = [0, 10000, 10000];
         h.charRelationship = [];
         h.charRelationship[10] = [0, 0, 0, 0, 0, 0, 0];
         h.charRelationship[20] = [0, 0, 0, 0, 0, 0, 0];
         return h;
      }

      public function testInactiveBelowLegendary():void
      {
         var host:Object = this.makeHost(5);
         var svc:MatchPsychologyService = new MatchPsychologyService(host);
         svc.resetMatch();

         this.assertEqual(svc.isEnabled(), false, "disabled below Legendary");
         this.assertEqual(svc.shouldForceAdrenalineKickout(2), false, "no forced kickouts below Legendary");
         this.assertEqual(svc.shouldAudibleHighRiskForBoredCrowd(2), false, "no bored-crowd audible below Legendary");
      }

      public function testPacingProgressesThroughFivePhases():void
      {
         var host:Object = this.makeHost(6);
         var svc:MatchPsychologyService = new MatchPsychologyService(host);
         svc.resetMatch();

         this.assertEqual(svc.getPacingPhase(), MatchPsychologyService.PHASE_OPENING, "starts in OPENING");

         // Advance match time & drama
         for (var i:int = 0; i < 600; i++)
         {
            host.entScore += 5;
            svc.tickMatch();
         }
         this.assertTrue(svc.getPacingPhase() >= MatchPsychologyService.PHASE_HEAT, "progresses into HEAT");

         // Big drama + damaged wrestlers -> reaches FALSE_FINISH / CLIMAX
         host.entScore = 8000;
         host.pHealth[1] = 3500;
         host.pHealth[2] = 3000;
         for (var j:int = 0; j < 900; j++)
         {
            svc.tickMatch();
         }
         this.assertTrue(svc.getPacingPhase() >= MatchPsychologyService.PHASE_FALSE_FINISH, "reaches FALSE_FINISH/CLIMAX");
      }

      public function testColdFinisherTriggersAdrenalineKickoutInOpeningPhase():void
      {
         var host:Object = this.makeHost(6);
         var svc:MatchPsychologyService = new MatchPsychologyService(host);
         svc.resetMatch();

         // In OPENING phase, victim still has 60% health -> cold pin triggers adrenaline kickout!
         host.pHealth[2] = 6000;
         this.assertEqual(svc.shouldForceAdrenalineKickout(2), true, "cold early pin triggers adrenaline kickout");

         // Once match reaches CLIMAX, pins are allowed normally
         svc.setPacingPhaseForTest(MatchPsychologyService.PHASE_CLIMAX);
         this.assertEqual(svc.shouldForceAdrenalineKickout(2), false, "climax pins are not blocked");
      }

      public function testBackstageFeudTriggersSandbagAndShootMode():void
      {
         var host:Object = this.makeHost(6);
         var svc:MatchPsychologyService = new MatchPsychologyService(host);
         svc.resetMatch();

         // Neutral rival -> clean work, no sandbagging
         this.assertEqual(svc.isShooting(2), false, "neutral rival works cleanly");
         this.assertEqual(svc.getSandbagLiftPenalty(2), 1.0, "no sandbagging when cooperative");

         // Backstage blood feud -> elevated shootHeat -> sandbagging & shoot mode!
         host.charRelationship[20][4] = 10;
         svc.resetMatch();
         svc.recordShootIncident(2, 35);
         this.assertEqual(svc.isShooting(2), true, "feuding rival with shoot heat flips into Shoot mode");
         this.assertTrue(svc.getSandbagLiftPenalty(2) < 0.85, "shooting rival sandbags lifts");
      }

      public function testLiveCrowdControlAudiblesHighRiskMoveWhenCrowdChantsBoring():void
      {
         var host:Object = this.makeHost(6);
         var svc:MatchPsychologyService = new MatchPsychologyService(host);
         svc.resetMatch();

         this.assertEqual(svc.isCrowdBored(), false, "crowd starts engaged");
         this.assertEqual(svc.shouldAudibleHighRiskForBoredCrowd(2), false, "no emergency audible while crowd engaged");

         // Crowd starts chanting "Boring!"
         svc.notifyCrowdBored();
         this.assertEqual(svc.isCrowdBored(), true, "service detects BoredChant");
         this.assertEqual(svc.shouldAudibleHighRiskForBoredCrowd(2), true, "AI hears Boring! chant and triggers high-risk audible");

         // After AI performs a big spot/pop, boredom clears
         svc.notifyCrowdExcited();
         this.assertEqual(svc.isCrowdBored(), false, "big spot wakes crowd up and clears boredom");
      }
   }
}
