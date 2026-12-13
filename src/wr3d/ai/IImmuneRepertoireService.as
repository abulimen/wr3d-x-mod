package wr3d.ai
{
   public interface IImmuneRepertoireService
   {
      function isEnabled():Boolean;
      function resetMatch():void;
      function recordPlayerAttack(attackerCyc:int, defenderCyc:int, moveFamily:int, posState:int):void;
      function getReversalChanceMultiplier(attackerCyc:int, defenderCyc:int):Number;
      function getFeintProbability(aiCyc:int, targetCyc:int):Number;
      function chooseTargetLimb(aiCyc:int, victimCyc:int):int;
      function getLimbTargetingAggression(aiCyc:int, victimCyc:int):Number;
      function getAntibodyCount(defenderCyc:int):int;
      function exportTopAntibodies(defenderCyc:int, topK:int = 8):Array;
      function importAntibodies(defenderCyc:int, entries:Array, decayFactor:Number = 0.80):void;
   }
}
