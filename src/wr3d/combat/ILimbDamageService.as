package wr3d.combat
{
   public interface ILimbDamageService
   {
      function resetAll(maxWrestlers:int):void;
      function resetWrestler(cyc:int):void;
      function getZoneHealth(cyc:int, zone:int):Number;
      function isZoneInjured(cyc:int, zone:int):Boolean;
      function hasAnyLegInjury(cyc:int):Boolean;
      function hasAnyArmInjury(cyc:int):Boolean;
      function getZoneTape(cyc:int, zone:int):Number;
      function applyTape(cyc:int, zone:int, amount:Number):void;
      function applyZoneDamage(cyc:int, zone:int, amount:Number, isSubmission:Boolean = false):void;
      function applyZoneInjury(cyc:int, zone:int):Boolean;
      function mapImpactYToZone(impactY:Number, sideHint:int = 0):int;
      function mapLegacyInjuryToZone(legacyCode:int):int;
      function mapZoneToLegacyInjury(zone:int):int;
      function canRun(cyc:int):Boolean;
      function getMoveSpeedMultiplier(cyc:int):Number;
      function getLiftSuccessMultiplier(cyc:int):Number;
      function getStrikePowerMultiplier(cyc:int):Number;
      function getSubmissionBreakoutMultiplier(cyc:int):Number;
      function getZoneSeverity(cyc:int, zone:int):int;
      function getInjuredSummaryLabel(cyc:int):String;
   }
}
