package wr3d.ai
{
   /**
    * Tactical AI decision-making and targeting subsystem contract for WR3D.
    */
   public interface ITacticalAI
   {
      function AI(cyc:int):void;
      function FocViable(cyc:int):int;
      function NearestOpponent(cyc:int):int;
      function AttackSensible(cyc:int, v:int):int;
      function AvoidDQ(cyc:int):void;
   }
}
