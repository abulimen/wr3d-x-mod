package wr3d.render
{
   public interface ICameraShakeService
   {
      function reset():void;
      function isEnabled():Boolean;
      function addTrauma(amount:Number, verticalBias:Number = 0.5):void;
      function onStrikeImpact(damage:Number, isHeavy:Boolean = false, isWeapon:Boolean = false):void;
      function onFallImpact(fallStrength:Number, weightScale:Number = 1.0):void;
      function onSlamImpact(level:int, isFinisher:Boolean = false, onObject:Boolean = false):void;
      function onFurnitureBreak():void;
      function tick():void;
      function getTrauma():Number;
      function getOffsetX():Number;
      function getOffsetY():Number;
      function getOffsetZ():Number;
      function getLookOffsetX():Number;
      function getLookOffsetY():Number;
   }
}
