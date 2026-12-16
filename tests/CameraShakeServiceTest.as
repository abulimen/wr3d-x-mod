// @require src/wr3d/render/CameraShakeService.as
package
{
   import wr3d.render.CameraShakeService;

   public class CameraShakeServiceTest
   {
      private function assertTrue(cond:Boolean, msg:String):void
      {
         if (!cond) throw new Error("ASSERTION FAILED: " + msg);
      }

      private function assertEqual(actual:*, expected:*, msg:String):void
      {
         if (actual != expected) throw new Error("ASSERTION FAILED: " + msg + " (expected=" + expected + ", actual=" + actual + ")");
      }

      public function testDisabledSettingProducesZeroShake():void
      {
         var host:Object = { optCameraShake: 0, screen: 50 };
         var svc:CameraShakeService = new CameraShakeService(host);

         svc.onSlamImpact(10, true, true);
         svc.tick();
         this.assertEqual(svc.getTrauma(), 0, "trauma stays 0 when optCameraShake is OFF");
         this.assertEqual(svc.getOffsetX(), 0, "offsetX is 0 when disabled");
         this.assertEqual(svc.getOffsetY(), 0, "offsetY is 0 when disabled");
      }

      public function testImpactScalingAndDecay():void
      {
         var host:Object = { optCameraShake: 1, screen: 50 };
         var svc:CameraShakeService = new CameraShakeService(host);

         // Light strike < Heavy weapon strike < Finisher slam
         svc.onStrikeImpact(100, false, false);
         var lightTrauma:Number = svc.getTrauma();
         svc.reset();

         svc.onStrikeImpact(350, true, true);
         var weaponTrauma:Number = svc.getTrauma();
         svc.reset();

         svc.onSlamImpact(10, true, false);
         var finisherTrauma:Number = svc.getTrauma();

         this.assertTrue(lightTrauma > 0 && weaponTrauma > lightTrauma, "weapon heavy strike shakes harder than light strike");
         this.assertTrue(finisherTrauma > weaponTrauma, "finisher slam shakes harder than weapon strike");

         // Ticking produces non-zero shake offsets and smoothly decays back to 0
         svc.tick();
         var mag:Number = Math.abs(svc.getOffsetX()) + Math.abs(svc.getOffsetY()) + Math.abs(svc.getOffsetZ());
         this.assertTrue(mag > 0.5, "finisher slam produces noticeable camera shake offset");

         for (var i:int = 0; i < 30; i++)
         {
            svc.tick();
         }
         this.assertEqual(svc.getTrauma(), 0, "trauma decays cleanly to 0 after ~0.6s");
         this.assertEqual(svc.getOffsetY(), 0, "offsetY returns cleanly to 0 after decay");
      }
   }
}
