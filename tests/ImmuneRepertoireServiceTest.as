// @require src/wr3d/combat/LimbDamageService.as
// @require src/wr3d/ai/ImmuneRepertoireService.as
package
{
   public class ImmuneRepertoireServiceTest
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
         h.pHealth = [0, 10000, 10000];
         h.pHP = [0, 100, 100];
         h.pInjured = [0, 0, 0];
         h.pChar = [0, 10, 20];
         h.charHeel = [];
         h.charHeel[10] = 0; // player face
         h.charHeel[20] = 0; // opponent face by default
         h.charRelationship = [];
         h.charRelationship[10] = [0, 0, 0, 0, 0, 0, 0];
         h.charRelationship[20] = [0, 0, 0, 0, 0, 0, 0];
         h.pStat = [[], [0, 80, 80, 80, 80, 80, 80], [0, 80, 80, 85, 80, 80, 80]];
         h.Rnd = function(lo:int, hi:int):int { return lo; };
         var limbSvc:LimbDamageService = new LimbDamageService(h);
         limbSvc.resetAll(4);
         h._limbSvc = limbSvc;
         h.GetLimbDamageService = function():Object { return h._limbSvc; };
         return h;
      }

      public function testInactiveBelowLegendaryDifficulty():void
      {
         var host:Object = this.makeHost(5); // Extremely Hard (classic max)
         var ai:ImmuneRepertoireService = new ImmuneRepertoireService(host);

         this.assertEqual(ai.isEnabled(), false, "must be disabled on optLevel 5");
         ai.recordPlayerAttack(1, 2, ImmuneRepertoireService.FAM_STRIKE, 0);
         ai.recordPlayerAttack(1, 2, ImmuneRepertoireService.FAM_FRONT_GRAPPLE, 0);
         ai.recordPlayerAttack(1, 2, ImmuneRepertoireService.FAM_STRIKE, 0);
         ai.recordPlayerAttack(1, 2, ImmuneRepertoireService.FAM_FRONT_GRAPPLE, 0);

         this.assertEqual(ai.getReversalChanceMultiplier(1, 2), 1.0, "no reversal scaling below Legendary");
         this.assertEqual(ai.getFeintProbability(2, 1), 0, "no feints below Legendary");
         this.assertEqual(ai.chooseTargetLimb(2, 1), -1, "no limb targeting below Legendary");
      }

      public function testRepeatingSequenceBuildsAffinityAndScalesReversalsOnLegendary():void
      {
         var host:Object = this.makeHost(6); // Legendary
         var ai:ImmuneRepertoireService = new ImmuneRepertoireService(host);

         this.assertEqual(ai.isEnabled(), true, "enabled on Legendary (optLevel 6)");

         // Repeat Strike -> Front Grapple 4 times
         for (var i:int = 0; i < 4; i++)
         {
            ai.recordPlayerAttack(1, 2, ImmuneRepertoireService.FAM_STRIKE, 0);
            ai.recordPlayerAttack(1, 2, ImmuneRepertoireService.FAM_FRONT_GRAPPLE, 0);
         }

         var mult:Number = ai.getReversalChanceMultiplier(1, 2);
         this.assertTrue(mult < 0.90, "repeated combo lowers attacker chance (raises AI reversal odds)");
         this.assertTrue(mult >= 0.55, "reversal scaling respects fair 0.55 floor");
      }

      public function testMutatingOffenseGrantsNoveltyBonusAndDecaysOldEntries():void
      {
         var host:Object = this.makeHost(6);
         var ai:ImmuneRepertoireService = new ImmuneRepertoireService(host);

         for (var i:int = 0; i < 4; i++)
         {
            ai.recordPlayerAttack(1, 2, ImmuneRepertoireService.FAM_STRIKE, 0);
            ai.recordPlayerAttack(1, 2, ImmuneRepertoireService.FAM_FRONT_GRAPPLE, 0);
         }
         var spammedMult:Number = ai.getReversalChanceMultiplier(1, 2);

         // Switch to completely fresh aerial -> ground submission combo
         ai.recordPlayerAttack(1, 2, ImmuneRepertoireService.FAM_AERIAL, 2);
         ai.recordPlayerAttack(1, 2, ImmuneRepertoireService.FAM_SUBMISSION, 1);
         var novelMult:Number = ai.getReversalChanceMultiplier(1, 2);

         this.assertTrue(novelMult > spammedMult, "fresh combo breaks opponent's read");
         this.assertTrue(novelMult >= 1.0, "novel combo gets at least neutral/bonus odds");
      }

      public function testBoundedTop16CapAndCareerSerializationWithDecay():void
      {
         var host:Object = this.makeHost(6);
         var ai:ImmuneRepertoireService = new ImmuneRepertoireService(host);

         // Feed 30 distinct n-grams
         for (var i:int = 0; i < 30; i++)
         {
            ai.recordPlayerAttack(1, 2, (i % 6) + 1, i % 4);
            ai.recordPlayerAttack(1, 2, ((i + 2) % 6) + 1, (i + 1) % 4);
         }

         var exported:Array = ai.exportTopAntibodies(2, 8);
         this.assertTrue(exported.length <= 8, "export capped to top-K");
         this.assertTrue(ai.getAntibodyCount(2) <= 16, "in-match map capped at 16");

         // Import into fresh match with weekly decay
         var aiNextMatch:ImmuneRepertoireService = new ImmuneRepertoireService(host);
         aiNextMatch.importAntibodies(2, exported, 0.75);
         this.assertTrue(aiNextMatch.getAntibodyCount(2) > 0, "rematch loads persisted rival antibodies");
      }

      public function testFeintProbabilityScalesWithSkillAndInoculation():void
      {
         var host:Object = this.makeHost(6);
         var ai:ImmuneRepertoireService = new ImmuneRepertoireService(host);

         // Low skill opponent
         host.pStat[2][3] = 50;
         var lowSkillProb:Number = ai.getFeintProbability(2, 1);

         // High skill opponent + inoculated against player
         host.pStat[2][3] = 92;
         for (var i:int = 0; i < 4; i++)
         {
            ai.recordPlayerAttack(1, 2, ImmuneRepertoireService.FAM_STRIKE, 0);
            ai.recordPlayerAttack(1, 2, ImmuneRepertoireService.FAM_FRONT_GRAPPLE, 0);
         }
         var highSkillProb:Number = ai.getFeintProbability(2, 1);

         this.assertTrue(highSkillProb > lowSkillProb, "high-skill inoculated AI feints more often");
         this.assertTrue(highSkillProb <= 0.35, "feint rate stays realistic and readable");
      }

      public function testBodyPartAwareTargetingBoostedForHeelsAndFeuds():void
      {
         var host:Object = this.makeHost(6);
         var ai:ImmuneRepertoireService = new ImmuneRepertoireService(host);

         // Healthy player -> no priority limb
         this.assertEqual(ai.chooseTargetLimb(2, 1), -1, "no target limb when player is fully green");

         // Hurt player's left leg (orange)
         host._limbSvc.applyZoneDamage(1, LimbDamageService.ZONE_LEFT_LEG, 70, false);
         var faceAggression:Number = ai.getLimbTargetingAggression(2, 1);
         var targetLimb:int = ai.chooseTargetLimb(2, 1);
         this.assertEqual(targetLimb, LimbDamageService.ZONE_LEFT_LEG, "AI spots player's weakened left leg");

         // Make opponent a Heel
         host.charHeel[20] = 1;
         var heelAggression:Number = ai.getLimbTargetingAggression(2, 1);
         this.assertTrue(heelAggression > faceAggression, "Heel AI targets weakened limbs more aggressively");

         // Add a Feud / Enemy relationship
         host.charRelationship[20][4] = 10;
         var feudHeelAggression:Number = ai.getLimbTargetingAggression(2, 1);
         this.assertTrue(feudHeelAggression > heelAggression, "Heel with a feud targets weakened limbs even harder");

         // Tape on right arm -> Heel sees the tape and prioritizes ripping it off
         host._limbSvc.applyZoneDamage(1, LimbDamageService.ZONE_RIGHT_ARM, 75, false);
         host._limbSvc.applyTape(1, LimbDamageService.ZONE_RIGHT_ARM, 80);
         this.assertEqual(ai.chooseTargetLimb(2, 1), LimbDamageService.ZONE_RIGHT_ARM, "AI prioritizes taped injured limb");
      }
   }
}
