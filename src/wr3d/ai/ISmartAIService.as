package wr3d.ai
{
   public interface ISmartAIService
   {
      function resetMatch():void;
      function getStyleArchetype(cyc:int):int;
      function shouldDragAwayFromRopes(aiCyc:int, victimCyc:int):Boolean;
      function shouldReturnToRingForCountOut(aiCyc:int):Boolean;
      function shouldSetupFinisher(aiCyc:int, victimCyc:int):Boolean;
      function shouldPlayDefensivelyAgainstSpecial(aiCyc:int, opponentCyc:int):Boolean;
      function canHeelCheatSafely(aiCyc:int):Boolean;
      function isSafeToClimbObject(aiCyc:int, opponentCyc:int):Boolean;
      function shouldTakeStaminaBreather(aiCyc:int):Boolean;
      function handleGroundRelease(victimCyc:int, wasDownOnMat:Boolean):Boolean;
      function handleStandUpRelease(victimCyc:int):void;
      function hasPendingCollapse(cyc:int):Boolean;
      function tickPendingCollapse(cyc:int):Boolean;
      function isCorruptRefAgainst(refCyc:int, pinnerCyc:int):Boolean;
      function shouldRefSprintToPin(refCyc:int, pinnerCyc:int):Boolean;
      function getLegendaryDodgeChance(aiCyc:int, incomingCyc:int):Number;
      function evaluateMidAirCounter(attackerCyc:int, defenderCyc:int, attackerAnim:int, defenderAttackInput:int, defenderGrappleInput:int):int;
      function canStartGroundReach(groundCyc:int):Boolean;
      function canPerformGroundLegTakedown(groundCyc:int, standingCyc:int):Boolean;
      function chooseGroundReachMove(groundCyc:int, roll:Number = -1):int;
      function getEliminationChamberGround(posX:Number, posZ:Number):Number;
      function chooseLadderMatchAction(aiCyc:int):int;
      function findBestLadderItem():int;
      function findClimbingOpponent(aiCyc:int):int;
      function shouldPrioritizeRopeElimination(aiCyc:int, victimCyc:int):Boolean;
      function shouldRetreatToCenterInRumble(aiCyc:int):Boolean;
      function sanitizeFrozenWrestlers():void;
   }
}
