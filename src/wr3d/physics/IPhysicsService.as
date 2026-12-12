package wr3d.physics
{
   /**
    * Collision, spatial bounds, item/weapon blocks, landing, and flight physics contract for WR3D.
    */
   public interface IPhysicsService
   {
      function MeasureBlocks():void;
      function InsideBlock(v:int, checkX:Number, checkZ:Number, offset:Number):int;
      function EnforceBlocks(cyc:int):void;
      function WorldBlocks(cyc:int):void;
      function PlatformBlocks(cyc:int):void;
      function InsideRing(checkX:Number, checkZ:Number, offset:Number):int;
      function BetweenRings(checkX:Number, checkZ:Number):int;
      function RingCentre(checkX:Number):Number;
      function InsideBarriers(checkX:Number, checkZ:Number, offset:Number):int;
      function FixLocation(cyc:int):void;
      function ApronBlocks(cyc:int):void;
      function ConfineToRing(cyc:int, plat:int):void;
      function ApronViable(cyc:int, checkX:Number, checkZ:Number):int;
      function MeasureItem(cyc:int):void;
      function RotateItemPoints(cyc:int, dir:int):void;
      function InsideItem(v:int, checkX:Number, checkZ:Number, offset:Number):int;
      function NearestItem(cyc:int):int;
      function NearestItemSide(v:int, checkX:Number, checkZ:Number, includeAll:int):int;
      function ScalingItem(cyc:int):int;
      function ItemBlocks(cyc:int):void;
      function ExtraItemBlocks(cyc:int):void;
      function FindSmashes(cyc:int, impactY:Number, landing:int, includeHumans:int):void;
      function WeaponBlocks(cyc:int):void;
      function BlockViable(cyc:int, v:int):int;
      function PlayerBlocks(cyc:int):void;
      function Advance(cyc:int, angle:Number, distance:Number):void;
      function EntryBlock(cyc:int):int;
      function ExitBlock(cyc:int):int;
      function FindImpacts(cyc:int, sweetSpot:int, range:Number, impactY:Number, pain:Number, weapon:Number):void;
      function ImpactChecks(cyc:int, v:int):void;
      function FindGroundImpacts(cyc:int, range:Number, spread:Number, impactY:Number, pain:Number, weapon:Number):void;
      function LyingContact(cyc:int, checkX:Number, checkZ:Number, range:Number):int;
      function LyingOrientation(cyc:int):int;
      function CheckLanding(cyc:int):void;
      function ClearLanding(cyc:int, checkX:Number, checkZ:Number, offset:Number):int;
      function RedirectFlight(cyc:int):void;
      function FlightPhysics(cyc:int):void;
      function FindFlyingImpacts(cyc:int, range:Number, impactY:Number, pain:Number, weapon:Number):void;
   }
}
