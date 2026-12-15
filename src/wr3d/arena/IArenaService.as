package wr3d.arena
{
   /**
    * Arena, ring, ropes, cage, props/items, and weapons subsystem contract for WR3D.
    */
   public interface IArenaService
   {
      function GenerateArena(fed:int):void;
      function GenerateAttendance(fed:int):int;
      function ArenaCosts():int;
      function LoadArena():void;
      function SetupArena():void;
      function SetupRing():void;
      function ManageRing():void;
      function ShakeRing(cyc:int, level:int):void;
      function MeasureCorners():void;
      function TouchingCorner(checkX:Number, checkZ:Number, range:Number):int;
      function NearestCorner(checkX:Number, checkZ:Number):int;
      function NearestOfCorners(optionA:int, optionB:int, optionC:int, checkX:Number, checkZ:Number):int;
      function TranslateDoubleCorner(oldCorner:int):int;
      function FindCornerSlumps(cyc:int, angle:Number):void;
      function MeasureRopes():void;
      function SetupRopes():void;
      function ManageRopes():void;
      function InRopes(checkX:Number, checkZ:Number, range:Number):int;
      function TouchingRopes(cyc:int):int;
      function NearestRopes(checkX:Number, checkZ:Number):int;
      function RopeSegment(cyc:int, checkX:Number, checkZ:Number):int;
      function SetupCage():void;
      function ReorderCage(side:int):void;
      function ManageCage():void;
      function ShakeCage(cyc:int, dir:int, level:int):void;
      function RiskCageFall(cyc:int, chance:int):void;
      function CageDivide(cyc:int, v:int):int;
      function FindCageGap(cyc:int, side:int):int;
      function ChangeCageDoors(newState:int):void;
      function LoadItems():void;
      function SetupItems():void;
      function ItemCycle():void;
      function MountItem(cyc:int, plat:int):void;
      function DropItem(cyc:int, angle:Number, travel:Number):void;
      function StackItem(cyc:int, ontop:int):void;
      function TopOfStack(cyc:int):int;
      function BaseOfStack(cyc:int):int;
      function ResetItemStings(cyc:int):void;
      function ShakePlatform(cyc:int, risk:int):void;
      function BreakItem(cyc:int, v:int):void;
      function RockItem(cyc:int, rockX:Number, rockZ:Number):void;
      function ItemInteraction(cyc:int):void;
      function LoadWeapons():void;
      function LoadWeapon(cyc:int, specify:int):void;
      function SetupWeapons():void;
      function WeaponCycle():void;
      function NearestWeapon(cyc:int):int;
      function AcquireWeapon(cyc:int, w:int):void;
      function AcquireWeaponToHand(cyc:int, w:int, preferLeft:Boolean = false):void;
      function ReattachDualWeapons(cyc:int):void;
      function BindWeapon(cyc:int, v:int):void;
      function DropViable(cyc:int):int;
      function DropWeapon(cyc:int, risk:int):void;
      function DropHandWeapon(cyc:int, hand:int, risk:int):void;
      function RockWeapon(cyc:int, rockX:Number, rockZ:Number):void;
      function WeaponImpact(cyc:int, v:int, bodyPart:int, level:Number):void;
      function WeaponInteraction(cyc:int):void;
      function GetNoArena():int;
      function GetArenaType():int;
      function GetArenaCompany():int;
      function GetNoNameplate():int;
   }
}
