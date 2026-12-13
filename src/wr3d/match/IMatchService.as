package wr3d.match
{
   /**
    * Match rules, referee, card/segment, ratings, cast, and meter subsystem contract for WR3D.
    */
   public interface IMatchService
   {
      function TagViable(cyc:int):int;
      function TagCorner(team:int):int;
      function TagPosition(team:int, checkX:Number, checkZ:Number):int;
      function FindTags(cyc:int):int;
      function ResetMatch():void;
      function GetMatchRules(match:int):void;
      function CheckCast():void;
      function GenerateMatchSize(fed:int, match:int):int;
      function ChangeMatchSize(size:int):void;
      function AddGimmick(gimmick:int):void;
      function ConsistentRules():void;
      function GenerateExhibition(fed:int):void;
      function DescribeMatch():String;
      function DescribeGimmick():String;
      function FindTitleInCast():int;
      function DescribeRules(line:int):String;
      function ManageEntrance(cyc:*):void;
      function ManageMatch():void;
      function PersonalScoreKeeping(cyc:int):void;
      function RefViable(cyc:int):int;
      function AutoRef(cyc:int):void;
      function RiskDQ(cyc:int, v:int):void;
      function LegalMan(cyc:int):int;
      function GetNewLegal(cyc:int, newbie:int):int;
      function FallsCount(cyc:int):int;
      function DeclareFall(cyc:int, v:int):void;
      function EndMatch(cyc:int):void;
      function CauseChaos(chaos:int):void;
      function DisplayLabels(cyc:int):void;
      function RestartMatch():void;
      function DisplayClock():void;
      function ReadCard(card:int, segment:int):void;
      function DescribeSegment(n:int, winner:int):void;
      function UpdateLoadingDescription():void;
      function ResetCard():void;
      function ResetSegment(cyc:int):void;
      function CountSegments():int;
      function InitialRatings():void;
      function MonitorEntertainment():void;
      function ToggleRatingsDisplay(display:int):void;
      function FindClose():void;
      function FindChemistry():void;
      function FindChaos():int;
      function GetMatchRating(score:int):int;
      function GetShowScore():int;
      function GetShowRating(score:int):int;
      function ApplyShowRating(fed:int, score:int):void;
      function SimulateResult():void;
      function ResetCast():void;
      function FindCharacter(char:int):int;
      function FindInCast(char:int):int;
      function AddExtras():void;
      function AddIntruder(specify:int):void;
      function IncludeHuman():int;
      function LoadHealthMeter(id:int, cyc:int, displayX:int, displayY:int):void;
      function UpdateHealthMeter(id:int, cyc:int):void;
      function DisplayMeters():void;
   }
}
