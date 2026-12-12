package wr3d.input
{
   import flash.events.Event;
   import flash.events.GameInputEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TouchEvent;

   /**
    * Input, touch, keyboard, mouse, virtual controls, and gamepad contract for WR3D.
    */
   public interface IInputService
   {
      function DeactivateDevice(event:Event):void;
      function ReactivateDevice(event:Event):void;
      function TouchBegin(e:TouchEvent):void;
      function TouchMove(e:TouchEvent):void;
      function TouchRelease(e:TouchEvent):void;
      function FindGestures():void;
      function MousePress(event:MouseEvent):void;
      function MouseRelease(event:MouseEvent):void;
      function KeyPress(event:KeyboardEvent):void;
      function KeyRelease(event:KeyboardEvent):void;
      function SetKeyStatus(k:*, num:*):void;
      function GetInput(cyc:int):void;
      function TranslateInput(cyc:int):void;
      function ControlNewPlayer(cyc:int, newbie:int, role:int):void;
      function DirPressed(cyc:int):Boolean;
      function ActionPressed(cyc:int):Boolean;
      function FindStruggle(cyc:int):int;
      function NearestPoint(sX:Number, sY:Number, tX:Number, tY:Number, points:int):int;
      function RequestAngle(cyc:int):int;
      function SwitchFocus(cyc:int, dir:int):void;
      function ControllerActivated(e:GameInputEvent):void;
      function ControllerRemoved(event:GameInputEvent):void;
      function UpdateP1Gamepad(event:Event):void;
      function UpdateP2Gamepad(event:Event):void;
      function UpdateP3Gamepad(event:Event):void;
      function UpdateP4Gamepad(event:Event):void;
      function MapGamepad(cyc:int, controlID:String, controlValue:Number):void;
      function NavigateMenu():void;
      function FindNewOption(cyc:int, searchX:Number, searchY:Number):int;
      function ButtonPressed(port:int):int;
      function ButtonBrowse(port:int, stick:int):int;
      function LoadControlDiagram(page:int):void;
      function LoadVirtualControls():void;
      function VirtualInput(cyc:int):void;
      function GamepadLogic():void;
      function AssignControls():void;
      function MapKeysToGamepad(port:int):void;
      function GamepadInput(cyc:int, port:int):void;
      function GetAnalog(port:int):Number;
      function LoadKeyPrompts():void;
      function DisplayKeyPrompts():void;
   }
}
