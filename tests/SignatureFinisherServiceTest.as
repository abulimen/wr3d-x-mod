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
         h.no_wrestlers = 2;
         h.pChar = [0, 10, 20];
         h.pHeat = [0, 0, 0];
         h.pSpecial = [0, 0, 0];
         h.charAttack = [];
         h.charAttack[10] = [0, 1001, 1002, 1081, 1104, 1306];
         h.charMove = [];
         h.charMove[10] = [0, 201, 202, 203, 204, 205, 206, 207, 208, 220, 221, 222, 223, 224, 225, 226];
         return h;
      }

      public function testConfigureAttackOrGrappleForSignatureAndFinisher():void
      {
         var host:Object = this.makeHost();
         var svc:SignatureFinisherService = new SignatureFinisherService(host);

         // Configure Roman Reigns: Attack Signature (Superman Punch 1104), Grapple Finisher (Spear 225)
         svc.setSignatureConfig(10, SignatureFinisherService.TYPE_ATTACK, 1104);
         svc.setFinisherConfig(10, SignatureFinisherService.TYPE_GRAPPLE, 225);

         this.assertEqual(svc.getSignatureType(10), SignatureFinisherService.TYPE_ATTACK, "sig type is Attack");
         this.assertEqual(svc.getSignatureMove(10), 1104, "sig move is 1104");
         this.assertEqual(svc.getFinisherType(10), SignatureFinisherService.TYPE_GRAPPLE, "fin type is Grapple");
         this.assertEqual(svc.getFinisherMove(10), 225, "fin move is 225");

         // Switch Finisher to Attack (e.g. Claymore Kick 1108)
         svc.setFinisherConfig(10, SignatureFinisherService.TYPE_ATTACK, 1108);
         this.assertEqual(svc.getFinisherType(10), SignatureFinisherService.TYPE_ATTACK, "fin type switched to Attack");
         this.assertEqual(svc.getFinisherMove(10), 1108, "fin move is 1108");
      }

      public function testSignatureModeCriteriaAndAwardsFinisherOnHit():void
      {
         var host:Object = this.makeHost();
         var svc:SignatureFinisherService = new SignatureFinisherService(host);
         svc.resetMatch();

         host.pHeat[1] = 600;
         svc.tickWrestler(1);
         this.assertEqual(svc.isSignatureReady(1), false, "below 750 momentum -> Signature not ready");

         host.pHeat[1] = 760;
         svc.tickWrestler(1);
         this.assertEqual(svc.isSignatureReady(1), true, ">= 750 momentum -> Signature mode unlocked!");

         var dmgMult:Number = svc.consumeSignature(1);
         this.assertTrue(dmgMult >= 1.30, "Signature deals bonus damage");
         this.assertEqual(svc.isSignatureReady(1), false, "Signature consumed after execution");
         this.assertEqual(svc.getStoredFinishers(1), 1, "landing Signature immediately awards +1 Finisher slot");
         this.assertEqual(svc.isFinisherReady(1), true, "Finisher mode now unlocked");
      }

      public function testFinisherModeStoresUpToThreeAndConsumesCleanly():void
      {
         var host:Object = this.makeHost();
         var svc:SignatureFinisherService = new SignatureFinisherService(host);
         svc.resetMatch();

         // Fill momentum to 1000 four times -> caps cleanly at 3 stored Finishers
         for (var i:int = 0; i < 4; i++)
         {
            host.pHeat[1] = 1000;
            svc.tickWrestler(1);
         }
         this.assertEqual(svc.getStoredFinishers(1), 3, "stores up to 3 Finishers max");
         this.assertEqual(host.pHeat[1], 0, "momentum resets cleanly after banking a Finisher");

         var finMult:Number = svc.consumeFinisher(1);
         this.assertTrue(finMult >= 1.60, "Finisher deals massive bonus damage");
         this.assertEqual(svc.getStoredFinishers(1), 2, "consuming Finisher decrements stored count");
      }

      public function testInputTypeRoutingForAttackVsGrappleModes():void
      {
         var host:Object = this.makeHost();
         var svc:SignatureFinisherService = new SignatureFinisherService(host);
         svc.resetMatch();

         // Attack Signature (1104), Grapple Finisher (225)
         svc.setSignatureConfig(10, SignatureFinisherService.TYPE_ATTACK, 1104);
         svc.setFinisherConfig(10, SignatureFinisherService.TYPE_GRAPPLE, 225);

         // Unlock Signature (760 momentum)
         host.pHeat[1] = 760;
         svc.tickWrestler(1);

         this.assertEqual(svc.shouldTriggerSignatureOnInput(1, SignatureFinisherService.TYPE_ATTACK), true, "Attack triggers Attack Signature");
         this.assertEqual(svc.shouldTriggerSignatureOnInput(1, SignatureFinisherService.TYPE_GRAPPLE), false, "Grapple does not trigger Attack Signature");

         // Consume Signature -> grants 1 Finisher
         svc.consumeSignature(1);
         this.assertEqual(svc.shouldTriggerFinisherOnInput(1, SignatureFinisherService.TYPE_GRAPPLE), true, "Grapple triggers Grapple Finisher");
         this.assertEqual(svc.shouldTriggerFinisherOnInput(1, SignatureFinisherService.TYPE_ATTACK), false, "Attack does not trigger Grapple Finisher");
      }
   }
}
