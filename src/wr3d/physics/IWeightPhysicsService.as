package wr3d.physics
{
   public interface IWeightPhysicsService
   {
      function getWrestlerMass(cyc:int):Number;
      function getStrikeKnockdownChance(attackerCyc:int, victimCyc:int, animId:int, isFlying:Boolean):Number;
      function getSizeLiftMultiplier(lifterCyc:int, targetCyc:int):Number;
      function getClimbSlowdownMultiplier(cyc:int):Number;
      function getSpringboardFailChance(cyc:int):Number;
      function getAerialDamageMultiplier(cyc:int):Number;
   }
}
