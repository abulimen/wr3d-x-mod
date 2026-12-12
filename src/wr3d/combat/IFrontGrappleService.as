package wr3d.combat
{
   /**
    * Front-grapple, team-move, and grapple-counter combat contract for WR3D.
    */
   public interface IFrontGrappleService
   {
      function FrontMoves(cyc:int):void;
      function FrontMovesA(cyc:int):void;
      function FrontMovesB(cyc:int):void;
      function FrontMovesC(cyc:int):void;
      function FrontMovesD(cyc:int):void;
      function FrontMovesE(cyc:int):void;
      function FrontMovesF(cyc:int):void;
      function InstantMoves(cyc:int, v:int):void;
      function TriggerMoves(cyc:int, v:int):void;
      function ExecuteMove(cyc:int, v:int, moveAnim:int, startTim:int):void;
      function SyncMove(cyc:int, v:int, projectA:Number, projectRange:Number, cycA:Number, vA:Number, transition:int):void;
      function CentreSync(cyc:int, v:int, range:Number, transition:int):void;
      function DirectMove(cyc:int, offsetA:Number, speed:Number):void;
      function MoveTravel(cyc:int, v:int, angle:Number, travel:Number):void;
      function SizeDifference(cyc:int, v:int):Number;
      function RiskStruggle(cyc:int, v:int, style:int, risk:int, rewind:int):void;
      function RiskReversal(cyc:int, v:int, risk:int):void;
      function RiskCounter(cyc:int, v:int, risk:int, newAnim:int, newTim:int, newAngle:Number):void;
      function BreakMove(cyc:int, v:int, style:int, risk:int):void;
      function BreakEffects(cyc:int):void;
      function ThrowOut(v:int, travelA:Number, fallA:Number, range:Number, fall:int):void;
      function MoveImpact(cyc:int, v:int, style:int, level:int, weapon:Number):void;
      function MoveAttack(cyc:int, v:int, style:int, pain:Number, weapon:Number):void;
      function PrematureFinisher(cyc:int):int;
      function RiskPutLowCounters(cyc:int, v:int):void;
      function RiskDipLowCounters(cyc:int, v:int):void;
      function RiskBellyCounters(cyc:int, v:int):void;
      function RiskLeapCounters(cyc:int, v:int):void;
      function RiskGoOverheadCounters(cyc:int, v:int):void;
      function RiskPutOverheadCounters(cyc:int, v:int):void;
      function RiskHighHugCounters(cyc:int, v:int):void;
      function TeamMoves(cyc:int):void;
      function TeamSync(cyc:int, v:int, projectA:Number, projectRange:Number, angle:Number, transition:int):void;
      function GetTeamMove(cyc:int, a:int):int;
   }
}
