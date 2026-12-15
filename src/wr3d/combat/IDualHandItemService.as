package wr3d.combat
{
   public interface IDualHandItemService
   {
      function resetMatch():void;
      function getRightItem(cyc:int):int;
      function getLeftItem(cyc:int):int;
      function getGripStamina(cyc:int):Number;
      function isBusLocked(cyc:int):Boolean;
      function isLeftGuarding(cyc:int):Boolean;
      function getLimbForWeapon(cyc:int, weaponId:int):int;
      function canEquip(cyc:int, weaponId:int):Boolean;
      function equipItem(cyc:int, weaponId:int, preferLeft:Boolean = false):int;
      function dropHand(cyc:int, hand:int):int;
      function swapHands(cyc:int):Boolean;
      function canWhiffCancel(cyc:int):Boolean;
      function triggerOffHandAction(cyc:int, isRunning:Boolean):String;
      function setLeftGuard(cyc:int, active:Boolean):void;
      function applyBlockedHit(cyc:int, rawDamage:Number):Number;
      function tickWrestler(cyc:int, isRunning:Boolean, hitByHeavyAttack:Boolean):void;
   }
}
