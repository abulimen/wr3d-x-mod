package wr3d.physics
{
   public interface IProceduralRagdollService
   {
      function resetMatch():void;
      function applyImpactImpulse(cyc:int, zone:int, intensity:Number, dirSign:int = 1):void;
      function applyKnockdownBounce(cyc:int, intensity:Number):void;
      function stepWrestler(cyc:int):void;
      function applyToModel(cyc:int):void;
      function getHeadPitch(cyc:int):Number;
      function getTorsoPitch(cyc:int):Number;
      function getLimbBounce(cyc:int):Number;
   }
}
