// @require src/wr3d/combat/DualHandItemService.as
package
{
   import wr3d.combat.DualHandItemService;

   public class DualHandItemServiceTest
   {
      private function assertTrue(cond:Boolean, msg:String):void
      {
         if (!cond) throw new Error("ASSERTION FAILED: " + msg);
      }

      private function assertEqual(actual:*, expected:*, msg:String):void
      {
         if (actual != expected) throw new Error("ASSERTION FAILED: " + msg + " (expected=" + expected + ", actual=" + actual + ")");
      }

      private function makeHost():Object
      {
         return {
            pHolding: [0, 0, 0],
            pAnim: [0, 0, 0],
            pAnimTim: [0, 0, 0],
            pHit: [0, 0, 0],
            weapType: [0, 1, 2, 3],
            weapHold: [0, 1, 1, 2],    // item 1 & 2 are 1H, item 3 is 2H BUS_LOCK
            weapWeight: [0, 0.8, 1.0, 2.5]
         };
      }

      public function testEquipAutoFillsRightThenLeftAndEnforcesTwoHandBusLock():void
      {
         var host:Object = this.makeHost();
         var svc:DualHandItemService = new DualHandItemService(host);

         this.assertEqual(svc.equipItem(1, 1), DualHandItemService.HAND_RIGHT, "first 1H item equips to Right hand");
         this.assertEqual(svc.equipItem(1, 2), DualHandItemService.HAND_LEFT, "second 1H item auto-equips to free Left hand");
         this.assertEqual(svc.getLimbForWeapon(1, 1), DualHandItemService.LIMB_RIGHT_HAND, "right item maps to limb 10");
         this.assertEqual(svc.getLimbForWeapon(1, 2), DualHandItemService.LIMB_LEFT_HAND, "left item maps to limb 13");
         this.assertEqual(svc.canEquip(1, 3), false, "cannot equip a third item when both hands are full");

         // Dropping Left hand leaves Right hand intact
         this.assertEqual(svc.dropHand(1, DualHandItemService.HAND_LEFT), 2, "drop left returns item 2");
         this.assertEqual(svc.getRightItem(1), 1, "right item remains held");
         this.assertEqual(svc.getLeftItem(1), 0, "left hand is now empty");

         // 2H item requires empty budget and sets BUS_LOCK
         this.assertEqual(svc.canEquip(1, 3), false, "cannot equip 2H item while Right hand holds 1H item");
         svc.dropHand(1, DualHandItemService.HAND_RIGHT);
         this.assertEqual(svc.equipItem(1, 3), DualHandItemService.HAND_RIGHT, "2H item equips when budget is 2.0");
         this.assertTrue(svc.isBusLocked(1), "2H item asserts BUS_LOCK");
         this.assertEqual(svc.canEquip(1, 1), false, "BUS_LOCK blocks off-hand equip");
      }

      public function testSwapHandsAndWhiffCancelAndSprintThrow():void
      {
         var host:Object = this.makeHost();
         var svc:DualHandItemService = new DualHandItemService(host);

         svc.equipItem(1, 1);
         svc.equipItem(1, 2);
         this.assertTrue(svc.swapHands(1), "swapHands swaps Right <-> Left");
         this.assertEqual(svc.getRightItem(1), 2, "Right hand now holds item 2");
         this.assertEqual(svc.getLeftItem(1), 1, "Left hand now holds item 1");
         this.assertEqual(host.pHolding[1], 2, "legacy pHolding syncs to new Right hand item");

         // Whiff Cancel during missed main-hand weapon swing recovery (anim 1090, tim 104, pHit 0)
         host.pAnim[1] = 1090;
         host.pAnimTim[1] = 104;
         host.pHit[1] = 0;
         this.assertTrue(svc.canWhiffCancel(1), "whiff cancel window is open on missed swing recovery");
         this.assertEqual(svc.triggerOffHandAction(1, false), DualHandItemService.ACTION_WHIFF_CANCEL, "triggers whiff cancel");
         this.assertTrue(svc.getGripStamina(1) < 100, "whiff cancel consumes Grip Stamina");

         // Sprint-Release Throw while running
         this.assertEqual(svc.triggerOffHandAction(1, true), DualHandItemService.ACTION_SPRINT_THROW, "running off-hand action triggers sprint throw");
      }

      public function testOffHandGuardReducesDamageAndHeavyDualWieldFumblesAtZeroGrip():void
      {
         var host:Object = this.makeHost();
         host.weapWeight = [0, 3.0, 3.0, 4.0]; // heavy dual chairs
         var svc:DualHandItemService = new DualHandItemService(host);

         svc.equipItem(1, 1);
         svc.equipItem(1, 2);
         svc.setLeftGuard(1, true);
         this.assertTrue(svc.isLeftGuarding(1), "left-hand guard active");
         var reduced:Number = svc.applyBlockedHit(1, 100);
         this.assertEqual(reduced, 45, "off-hand guard reduces incoming strike damage by 55%");

         // Drain grip stamina to 0 -> triggers Off-Hand Fumble
         for (var i:int = 0; i < 60; i++)
         {
            svc.tickWrestler(1, true, false);
         }
         this.assertEqual(svc.getLeftItem(1), 0, "exhausted Grip Stamina fumbles Left-Hand item onto mat");
         this.assertEqual(svc.getRightItem(1), 1, "Right-Hand primary item remains held after off-hand fumble");

         // Swapping a single item from Right -> Left MUST clear legacy pHolding[1] to 0 (Right Hand is now bare-handed!)
         this.assertTrue(svc.swapHands(1), "swap single item from Right to Left");
         this.assertEqual(svc.getRightItem(1), 0, "Right hand is now empty");
         this.assertEqual(svc.getLeftItem(1), 1, "Left hand now holds item 1");
         this.assertEqual(host.pHolding[1], 0, "legacy pHolding[1] is 0 when Right hand is empty so Right attacks are bare-handed");
      }
   }
}
