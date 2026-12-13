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
   }
}
