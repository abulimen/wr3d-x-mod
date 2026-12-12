package wr3d.combat
{
   /**
    * Back-grapple, ground, corner, MMA, hold, and pin combat contract for WR3D.
    */
   public interface IBackGroundMmaService
   {
      function BackMoves(cyc:int):void;
      function TriggerBackMoves(cyc:int, v:int):void;
      function RiskCountersToRear(cyc:int, v:int):void;
      function RiskCountersFromRear(cyc:int, v:int):void;
      function GroundMoves(cyc:int):void;
      function TriggerGroundMoves(cyc:int, v:int, bodyPart:int):void;
      function CornerMoves(cyc:int):void;
      function CornerSync(corner:int, cyc:int, projectA:Number, projectRange:Number, tY:Number, angle:Number, transition:int):void;
      function RiskCornerLiftCounters(cyc:int, v:int):void;
      function RiskCornerKnockDown(cyc:int, v:int):void;
      function MMAMoves(cyc:int):void;
      function MMAMove(anim:int):int;
      function MMAStrikeHold(anim:int):int;
      function PinViable(cyc:int, v:int):int;
      function SeamlessHold(cyc:int, v:int, newAnim:int, newTim:int, newAngle:Number, chance:int):void;
      function HoldEffects(cyc:int, v:int, dir:Number, travel:Number, sway:int, transition:int, power:int, weapon:int):void;
      function ReleaseHold(cyc:int, v:int, risk:int):void;
      function ReleaseHoldEffects(cyc:int, v:int, abort:int):void;
      function ApplyMovePin(cyc:int, v:int, guaranteed:int):void;
      function ReleasePin(cyc:int, v:int):int;
      function NearestPinSide(cyc:int, v:int):int;
      function SyncPin(cyc:int, v:int, projectA:Number, projectRange:Number, cycA:Number, transition:int):void;
      function NearestGrapplePoint(cyc:int, v:int, directions:int):int;
      function DirectHold(activeA:Number, anchorA:Number, directions:int):int;
      function HoldPoint(activeA:Number, anchorA:Number):int;
      function FindHoldExits(cyc:int, v:int):int;
      function GetHoldInput(cyc:int):int;
      function FindHoldStrikes(cyc:int, v:int):int;
      function AnimateHoldStrikes(cyc:int, v:int):void;
      function TransitionEffects(cyc:int, v:int, tumble:int):void;
   }
}
