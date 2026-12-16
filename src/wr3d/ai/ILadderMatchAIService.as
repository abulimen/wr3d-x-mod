package wr3d.ai
{
   public interface ILadderMatchAIService
   {
      function resetMatch():void;
      function updateSnapshot():void;
      function isLadderItem(itemId:int):Boolean;
      function processLadderImpact(itemId:int):Boolean;
      function repairLadder(itemId:int):Boolean;
      function evaluateAction(aiCyc:int):int;
      function shouldPreemptCurrentLock(aiCyc:int):Boolean;
      function shouldDropCarriedLadderAtCenter(aiCyc:int):Boolean;
      function shouldAbandonCarriedLadder(aiCyc:int):Boolean;
      function isLadderOnCooldownForAI(aiCyc:int, itemId:int):Boolean;
      function canAttemptPickup(aiCyc:int, itemId:int):Boolean;
      function recordPickupAttempt(aiCyc:int, itemId:int):void;
      function getTargetClimber(aiCyc:int):int;
      function getClaimedLadder(aiCyc:int):int;
      function getCenteredLadder():int;
      function getDiveTargetLadder(aiCyc:int):int;
      function getBaseThreat(aiCyc:int):int;
      function getLadderHitsRemaining(itemId:int):int;
      function findSuspendedPrizeWeapon():int;
      function shouldClimbDownToReposition(aiCyc:int):Boolean;
   }
}
