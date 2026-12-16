package wr3d.combat
{
   public interface IHeavyFurnitureWeaponService
   {
      function resetMatch():void;
      function getFurnitureMass(itemType:int):Number;
      function isCarryableType(itemType:int):Boolean;
      function getCarryTier(cyc:int, itemId:int):int;
      function canLaunch(cyc:int, itemId:int):Boolean;
      function getCarrySpeedMultiplier(cyc:int, itemId:int):Number;
      function getCapacitor(cyc:int):Number;
      function isRamming(cyc:int):Boolean;
      function isProjectileLocked(itemId:int):Boolean;
      function isPinnedByItem(cyc:int):Boolean;
      function consumeHitstopTick():Boolean;
      function startRam(cyc:int):Boolean;
      function launchCarried(cyc:int):Boolean;
      function tickMatch():void;
      function reconcileCarryParity():void;
   }
}
