package wr3d.combat
{
   /**
    * Strike, crush, flying, parry, and status monitoring contract for WR3D.
    */
   public interface IStrikeAndAerialService
   {
      function MonitorStatus(cyc:int):*;
      function Facing(cyc:int, tX:Number, tZ:Number, range:Number):int;
      function RiskHeadDamage(cyc:int, risk:int):void;
      function RiskInjury(cyc:int, bodyPart:int, risk:int):void;
      function AttackAnims(cyc:int):void;
      function AttackViable(cyc:int):int;
      function GrabViable(cyc:int):int;
      function MidAttack(cyc:int):int;
      function AimLevel(cyc:int, v:int):int;
      function SelectAttack(cyc:int, v:int, level:int):int;
      function GetAttackRange(anim:int):int;
      function GetAttackSpeed(stat:int):int;
      function CockAttack(cyc:int, minTim:int, travel:Number):void;
      function HitReaction(cyc:int, contact:int):void;
      function GetSellSequence(cyc:int, anim:int):void;
      function DoubleImpact(cyc:int, v:int):void;
      function RiskParry(cyc:int, v:int):void;
      function TriggerAttackMoves(cyc:int, v:int):void;
      function GetDT(cyc:int, pain:int):int;
      function AddDT(pain:int):int;
      function CrushAnims(cyc:int):void;
      function RisingImmunity(cyc:int):int;
      function GroundReaction(cyc:int, contact:int):void;
      function AttackFall(cyc:int, vol:Number, dir:int):void;
      function SellSentonLanding(cyc:int, flatten:int = 0):void;
      function FlyingAnims(cyc:int):void;
      function FlyViable(cyc:int):int;
      function PerchedMovement(cyc:int):void;
      function ResetStings(cyc:int):void;
      function RideVictim(cyc:int, v:int, elevation:Number):void;
   }
}
