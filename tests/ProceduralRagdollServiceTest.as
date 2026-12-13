// @require src/wr3d/physics/ProceduralRagdollService.as
package
{
   public class ProceduralRagdollServiceTest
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

      public function testHeadStrikeImpulseSnapsHeadAndDampsSmoothly():void
      {
         var svc:ProceduralRagdollService = new ProceduralRagdollService({});
         svc.resetMatch();

         this.assertEqual(svc.getHeadPitch(1), 0, "starts neutral");
         svc.applyImpactImpulse(1, 0, 1.0, 1); // Head strike
         svc.stepWrestler(1);

         var peakPitch:Number = Math.abs(svc.getHeadPitch(1));
         this.assertTrue(peakPitch > 5, "head snaps back on strike (" + peakPitch + ")");

         // Step 30 frames -> spring-damper settles smoothly back near 0
         for (var i:int = 0; i < 35; i++)
         {
            svc.stepWrestler(1);
         }
         this.assertTrue(Math.abs(svc.getHeadPitch(1)) < peakPitch * 0.25, "spring-damper settles cleanly");
      }

      public function testKnockdownSlamTriggersLimbBounceInertia():void
      {
         var svc:ProceduralRagdollService = new ProceduralRagdollService({});
         svc.resetMatch();

         svc.applyKnockdownBounce(1, 1.2);
         svc.stepWrestler(1);

         this.assertTrue(Math.abs(svc.getLimbBounce(1)) > 4, "knockdown slam produces visible limb bounce");
         this.assertTrue(Math.abs(svc.getTorsoPitch(1)) > 2, "knockdown slam produces torso recoil");
      }
   }
}
