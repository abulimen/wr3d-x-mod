package wr3d.match
{
   public interface IMatchPsychologyService
   {
      function isEnabled():Boolean;
      function resetMatch():void;
      function tickMatch():void;
      function getPacingPhase():int;
      function shouldForceAdrenalineKickout(victimCyc:int):Boolean;
      function recordShootIncident(actorCyc:int, amount:Number):void;
      function isShooting(actorCyc:int):Boolean;
      function getSandbagLiftPenalty(victimCyc:int):Number;
      function notifyCrowdBored():void;
      function notifyCrowdExcited():void;
      function isCrowdBored():Boolean;
      function shouldAudibleHighRiskForBoredCrowd(aiCyc:int):Boolean;
   }
}
