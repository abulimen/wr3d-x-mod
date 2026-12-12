package
{
   import flash.system.Capabilities;
   import flash.ui.GameInputControl;
   import flash.ui.GameInputDevice;
   
   public final class GameInputControlName
   {
      
      public static const BUTTON_O:String = "buttonO";
      
      public static const JOYSTICK_LEFT_X:String = "joystickLeftX";
      
      public static const BUTTON_U:String = "buttonU";
      
      public static const JOYSTICK_LEFT_TRIGGER:String = "joystickLeftTrigger";
      
      public static const TRIGGER_TOP_RIGHT:String = "triggerTopRight";
      
      public static const BUTTON_Y:String = "buttonY";
      
      public static const JOYSTICK_RIGHT_TRIGGER:String = "joystickRightTrigger";
      
      public static const JOYSTICK_LEFT_Y:String = "joystickLeftY";
      
      public static const DPAD_LEFT:String = "dpadLeft";
      
      public static const TRIGGER_TOP_LEFT:String = "triggerTopLeft";
      
      public static const BUTTON_X:String = "buttonX";
      
      public static const JOYSTICK_LEFT:String = "joystickLeft";
      
      public static const DPAD_UP:String = "dpadUp";
      
      public static const TRIGGER_BOTTOM_RIGHT:String = "triggerBottomRight";
      
      public static const UNKNOWN:String = "unknown";
      
      public static const DPAD_DOWN:String = "dpadDown";
      
      public static const JOYSTICK_GENERIC:String = "joystickGeneric";
      
      public static const DPAD_UP_DOWN:String = "dpadUpDown";
      
      public static const JOYSTICK_RIGHT:String = "joystickRight";
      
      public static const JOYSTICK_RIGHT_X:String = "joystickRightX";
      
      public static const JOYSTICK_RIGHT_Y:String = "joystickRightY";
      
      public static const DPAD_LEFT_RIGHT:String = "dpadLeftRight";
      
      public static const DPAD_RIGHT:String = "dpadRight";
      
      public static const BUTTON_A:String = "buttonA";
      
      public static const BUTTON_B:String = "buttonB";
      
      public static const TRIGGER_BOTTOM_LEFT:String = "triggerBottomLeft";
      
      public static const BUTTON_START:String = "buttonStart";
       
      
      public function GameInputControlName()
      {
         super();
      }
      
      public static function initialize(device:GameInputDevice) : void
      {
         var control:GameInputControl = null;
         var index:int = 0;
         if(device.name == "OUYA Game Controller" && Capabilities.manufacturer.search("Android") >= 0)
         {
            for(index = 0; index < device.numControls; index++)
            {
               control = device.getControlAt(index);
               switch(control.id)
               {
                  case "AXIS_0":
                     control.name = JOYSTICK_LEFT_X;
                     break;
                  case "AXIS_1":
                     control.name = JOYSTICK_LEFT_Y;
                     break;
                  case "AXIS_17":
                     control.name = JOYSTICK_LEFT_TRIGGER;
                     break;
                  case "AXIS_11":
                     control.name = JOYSTICK_RIGHT_X;
                     break;
                  case "AXIS_14":
                     control.name = JOYSTICK_RIGHT_Y;
                     break;
                  case "AXIS_18":
                     control.name = JOYSTICK_RIGHT_TRIGGER;
                     break;
                  case "AXIS_32":
                     control.name = JOYSTICK_GENERIC;
                     break;
                  case "BUTTON_19":
                     control.name = DPAD_UP;
                     break;
                  case "BUTTON_20":
                     control.name = DPAD_DOWN;
                     break;
                  case "BUTTON_21":
                     control.name = DPAD_LEFT;
                     break;
                  case "BUTTON_22":
                     control.name = DPAD_RIGHT;
                     break;
                  case "BUTTON_96":
                     control.name = BUTTON_O;
                     break;
                  case "BUTTON_97":
                     control.name = BUTTON_A;
                     break;
                  case "BUTTON_99":
                     control.name = BUTTON_U;
                     break;
                  case "BUTTON_100":
                     control.name = BUTTON_Y;
                     break;
                  case "BUTTON_102":
                     control.name = TRIGGER_TOP_LEFT;
                     break;
                  case "BUTTON_103":
                     control.name = TRIGGER_TOP_RIGHT;
                     break;
                  case "BUTTON_104":
                     control.name = TRIGGER_BOTTOM_LEFT;
                     break;
                  case "BUTTON_105":
                     control.name = TRIGGER_BOTTOM_RIGHT;
                     break;
                  case "BUTTON_106":
                     control.name = JOYSTICK_LEFT;
                     break;
                  case "BUTTON_107":
                     control.name = JOYSTICK_RIGHT;
                     break;
               }
            }
         }
         else if(device.name == "Microsoft X-Box 360 pad" && Capabilities.manufacturer.search("Android") >= 0)
         {
            for(index = 0; index < device.numControls; index++)
            {
               control = device.getControlAt(index);
               switch(control.id)
               {
                  case "AXIS_0":
                     control.name = JOYSTICK_LEFT_X;
                     break;
                  case "AXIS_1":
                     control.name = JOYSTICK_LEFT_Y;
                     break;
                  case "AXIS_17":
                     control.name = JOYSTICK_LEFT_TRIGGER;
                     break;
                  case "AXIS_11":
                     control.name = JOYSTICK_RIGHT_X;
                     break;
                  case "AXIS_14":
                     control.name = JOYSTICK_RIGHT_Y;
                     break;
                  case "AXIS_18":
                     control.name = JOYSTICK_RIGHT_TRIGGER;
                     break;
                  case "AXIS_15":
                     control.name = DPAD_LEFT_RIGHT;
                     break;
                  case "AXIS_16":
                     control.name = DPAD_UP_DOWN;
                     break;
                  case "BUTTON_96":
                     control.name = BUTTON_A;
                     break;
                  case "BUTTON_97":
                     control.name = BUTTON_B;
                     break;
                  case "BUTTON_99":
                     control.name = BUTTON_X;
                     break;
                  case "BUTTON_100":
                     control.name = BUTTON_Y;
                     break;
                  case "BUTTON_102":
                     control.name = TRIGGER_TOP_LEFT;
                     break;
                  case "BUTTON_103":
                     control.name = TRIGGER_TOP_RIGHT;
                     break;
                  case "BUTTON_106":
                     control.name = JOYSTICK_LEFT;
                     break;
                  case "BUTTON_107":
                     control.name = JOYSTICK_RIGHT;
                     break;
                  case "BUTTON_108":
                     control.name = BUTTON_START;
                     break;
               }
            }
         }
         else
         {
            for(index = 0; index < device.numControls; index++)
            {
               control = device.getControlAt(index);
               control.name = UNKNOWN;
            }
         }
      }
   }
}
