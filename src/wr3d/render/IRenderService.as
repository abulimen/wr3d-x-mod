package wr3d.render
{
   import flare.core.Pivot3D;
   import flash.display.DisplayObject;
   import flash.events.Event;

   /**
    * Camera, lighting, color effects, and 3D rendering contract for WR3D.
    */
   public interface IRenderService
   {
      function ChangeColour(entity:*, r:Number, g:Number, b:Number):void;
      function DrainColour(image:DisplayObject):void;
      function SetQuality(quality:int):void;
      function LoadCamera():void;
      function ManageCamera():void;
      function ClosestCamAngle(angleA:Number, angleB:Number):Number;
      function CamViable(cyc:int):int;
      function TempFocus(cyc:int, tim:int):void;
      function RenderScreen(e:Event):void;
      function LoadLights():void;
      function ManageLighting():void;
      function RenderPlayer(cyc:int, init:int):void;
      function PostUpdateEffects(e:Event):void;
      function LimbX(cyc:int, limb:int):Number;
      function LimbY(cyc:int, limb:int):Number;
      function LimbZ(cyc:int, limb:int):Number;
      function ScreenX(entity:Pivot3D):Number;
      function ScreenY(entity:Pivot3D):Number;
   }
}
