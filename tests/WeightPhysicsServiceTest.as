// @require src/wr3d/physics/WeightPhysicsService.as
package
{
   public class WeightPhysicsServiceTest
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
         h.pChar = [0, 1, 2, 3];
         h.pScale = [0, 0.88, 1.18, 1.0]; // 1=small, 2=tall giant, 3=average
         h.charBuild = [0, 2, 5, 3];      // 1=lean, 2=giant build, 3=average
         h.pHealth = [0, 10000, 10000, 10000];
         // pStat: [0, Pop, Str, Skill, Agi, Sta, Tough]
         h.pStat = [
            [],
            [0, 80, 70, 80, 90, 80, 72], // 1=small cruiserweight
            [0, 85, 92, 65, 55, 75, 92], // 2=big tough giant
            [0, 80, 78, 78, 78, 78, 78]  // 3=average
         ];
         return h;
      }

      public function testMassCombinesBothHeightAndBuild():void
      {
         var host:Object = this.makeHost();
         var svc:WeightPhysicsService = new WeightPhysicsService(host);

         var smallMass:Number = svc.getWrestlerMass(1);
         var avgMass:Number = svc.getWrestlerMass(3);
         var giantMass:Number = svc.getWrestlerMass(2);

         this.assertTrue(smallMass < avgMass, "cruiserweight mass < average");
         this.assertTrue(giantMass > avgMass * 1.25, "tall heavy giant mass >> average");
      }

      public function testBigToughOpponentResistsRunningBigStrikeUnlessWeakened():void
      {
         var host:Object = this.makeHost();
         var svc:WeightPhysicsService = new WeightPhysicsService(host);

         // Fresh big tough giant hit by small cruiserweight running strike -> mostly unfazed!
         var freshFallChance:Number = svc.getStrikeKnockdownChance(1, 2, 1105, false);
         this.assertTrue(freshFallChance <= 0.25, "fresh big tough opponent resists running/big strike (" + freshFallChance + ")");

         // Same giant weakened to 20% health -> now falls reliably
         host.pHealth[2] = 2000;
         var weakFallChance:Number = svc.getStrikeKnockdownChance(1, 2, 1105, false);
         this.assertTrue(weakFallChance >= 0.70, "weakened big opponent falls from running/big strike (" + weakFallChance + ")");
      }

      public function testFlyingAttackEspeciallyDropkickHasMuchHigherKnockdownChance():void
      {
         var host:Object = this.makeHost();
         var svc:WeightPhysicsService = new WeightPhysicsService(host);

         var groundRunChance:Number = svc.getStrikeKnockdownChance(1, 2, 1105, false);
         var flyingChance:Number = svc.getStrikeKnockdownChance(1, 2, 1306, true);
         var dropkickChance:Number = svc.getStrikeKnockdownChance(1, 2, 1304, true);

         this.assertTrue(flyingChance > groundRunChance + 0.25, "flying attack knocks down much more reliably than ground strike");
         this.assertTrue(dropkickChance > flyingChance, "flying dropkick has even higher knockdown odds");
      }

      public function testSmallerWrestlerStrugglesToLiftBiggerUnlessHighStrength():void
      {
         var host:Object = this.makeHost();
         var svc:WeightPhysicsService = new WeightPhysicsService(host);

         // Small cruiserweight (Str=70) trying to lift giant -> very hard
         var weakLiftMult:Number = svc.getSizeLiftMultiplier(1, 2);
         this.assertTrue(weakLiftMult <= 0.65, "smaller wrestler with normal strength struggles to lift giant");

         // Small wrestler with freak Strength (Str=94, e.g. Cesaro/Gable) -> can lift giant!
         host.pStat[1][2] = 94;
         var strongLiftMult:Number = svc.getSizeLiftMultiplier(1, 2);
         this.assertTrue(strongLiftMult >= 0.85, "high-strength smaller wrestler overcomes size gap");
      }

      public function testBiggerWrestlerClimbsSlowerFailsSpringboardsMoreAndDealsMassiveAerialDamage():void
      {
         var host:Object = this.makeHost();
         var svc:WeightPhysicsService = new WeightPhysicsService(host);

         var avgClimbSlow:Number = svc.getClimbSlowdownMultiplier(3);
         var giantClimbSlow:Number = svc.getClimbSlowdownMultiplier(2);
         this.assertTrue(giantClimbSlow > avgClimbSlow * 1.25, "bigger wrestler climbs noticeably slower");

         var smallSpringFail:Number = svc.getSpringboardFailChance(1);
         var giantSpringFail:Number = svc.getSpringboardFailChance(2);
         this.assertEqual(smallSpringFail, 0, "agile cruiserweight does not botch springboards from weight");
         this.assertTrue(giantSpringFail >= 0.20, "heavy/tall giant struggles with springboards");

         var avgAerialDmg:Number = svc.getAerialDamageMultiplier(3);
         var giantAerialDmg:Number = svc.getAerialDamageMultiplier(2);
         this.assertTrue(giantAerialDmg >= avgAerialDmg * 1.25, "giant landing a diving attack deals massive bonus damage");
      }
   }
}
