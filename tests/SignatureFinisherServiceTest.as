// @require src/wr3d/combat/SignatureFinisherService.as
package
{
   public class SignatureFinisherServiceTest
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
         h.pChar = [0, 10, 20];
         h.pHeat = [0, 0, 0];
         h.pSpecial = [0, 0, 0];
         h.charAttack = [];
         h.charAttack[10] = [0, 1001, 1002, 1081, 1104];
         h.charMove = [];
         h.charMove[10] = [0, 201, 202, 203, 204, 205, 206, 207, 208, 220, 246, 211, 212, 213, 214, 263];
         // slot 10 = Pick + Centre (246 Samoan Drop), slot 15 = Special/Finisher (263 Spear)
         return h;
      }

      public function testDefaultsToGrapplePickForSignatureAndSpecialForFinisher():void
      {
         var host:Object = this.makeHost();
         var svc:SignatureFinisherService = new SignatureFinisherService(host);

         this.assertEqual(svc.getSignatureType(10), SignatureFinisherService.TYPE_GRAPPLE, "default Signature is Grapple");
         this.assertEqual(svc.getSignatureMove(10), 246, "default Signature move is Grapple+Pick (charMove[10])");
         this.assertEqual(svc.getFinisherType(10), SignatureFinisherService.TYPE_GRAPPLE, "default Finisher is Grapple");
         this.assertEqual(svc.getFinisherMove(10), 263, "default Finisher move is existing Special (charMove[15])");
      }

      public function testSignatureUnlocksAt750AndBoostsMomentumNearFinisher():void
      {
         var host:Object = this.makeHost();
         var svc:SignatureFinisherService = new SignatureFinisherService(host);

         host.pHeat[1] = 600;
         svc.tickWrestler(1);
         this.assertEqual(svc.isSignatureReady(1), false, "not ready at 600");

         host.pHeat[1] = 760;
         svc.tickWrestler(1);
         this.assertEqual(svc.isSignatureReady(1), true, "Signature unlocks at >= 750");
         this.assertEqual(host.pSpecial[1], 0, "Signature does NOT set pSpecial (remains counterable like normal move)");

         var mult:Number = svc.consumeSignature(1);
         this.assertEqual(mult, 1.35, "Signature deals 1.35x damage (more than normal, less than finisher)");
         this.assertEqual(svc.isSignatureReady(1), false, "Signature consumed");
         this.assertTrue(host.pHeat[1] >= 930 && host.pHeat[1] < 1000, "Momentum boosted near Finisher (short taunt reaches 1000)");
      }

      public function testSupportsAttackSignatureAndAttackFinisherConfiguration():void
      {
         var host:Object = this.makeHost();
         var svc:SignatureFinisherService = new SignatureFinisherService(host);

         svc.setSignatureConfig(10, SignatureFinisherService.TYPE_ATTACK, 1081);
         svc.setFinisherConfig(10, SignatureFinisherService.TYPE_ATTACK, 1104);

         host.pHeat[1] = 800;
         svc.tickWrestler(1);
         this.assertEqual(svc.shouldTriggerSignatureOnInput(1, SignatureFinisherService.TYPE_ATTACK), true, "triggers Attack Signature");
         this.assertEqual(svc.shouldTriggerSignatureOnInput(1, SignatureFinisherService.TYPE_GRAPPLE), false, "does not trigger on Grapple when set to Attack");

         host.pSpecial[1] = 100;
         svc.tickWrestler(1);
         this.assertEqual(svc.shouldTriggerFinisherOnInput(1, SignatureFinisherService.TYPE_ATTACK), true, "triggers Attack Finisher when pSpecial active");
         this.assertEqual(svc.consumeFinisher(1), 1.65, "Finisher deals 1.65x damage");
      }
   }
}
