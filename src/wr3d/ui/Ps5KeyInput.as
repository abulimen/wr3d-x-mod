package wr3d.ui
{
   import flash.display.Stage;
   import flash.events.KeyboardEvent;
   import flash.ui.Keyboard;
   import flash.utils.getTimer;

   /**
    * Edge-triggered PS5-style menu input controller.
    * Guarantees 1 key tap = EXACTLY 1 move (zero double-fires from OS key-repeat
    * or WR3D InputService overlap), with a framerate-independent 360ms hold-before-repeat.
    */
   public class Ps5KeyInput
   {
      private static const HOLD_DELAY_MS:int = 360;
      private static const REPEAT_RATE_MS:int = 105;

      private var _stage:Stage;
      private var _host:Object;
      private var _callback:Function;
      private var _allowSearchKey:Boolean;
      private var _arrowsOnly:Boolean;
      private var _paused:Boolean;
      private var _keysDown:Object;
      private var _heldDir:String;
      private var _holdStartMs:int;
      private var _lastRepeatMs:int;
      private var _prevPadDir:String;
      private var _padHoldStartMs:int;
      private var _padLastRepeatMs:int;
      private var _prevPadAct:Boolean;
      private var _prevPadBack:Boolean;

      public function Ps5KeyInput(stage:Stage, host:Object, onAction:Function, allowSearchKey:Boolean = false, arrowsOnly:Boolean = false)
      {
         this._stage = stage;
         this._host = host;
         this._callback = onAction;
         this._allowSearchKey = allowSearchKey;
         this._arrowsOnly = arrowsOnly;
         this._paused = false;
         this._keysDown = {};
         this._heldDir = "";
         this._holdStartMs = 0;
         this._lastRepeatMs = 0;
         this._prevPadDir = "";
         this._padHoldStartMs = 0;
         this._padLastRepeatMs = 0;
         this._prevPadAct = true; // Ignore any button still held from previous screen!
         this._prevPadBack = true;

         if (this._stage != null)
         {
            this._stage.addEventListener(KeyboardEvent.KEY_DOWN, this.onKeyDown, false, 0, true);
            this._stage.addEventListener(KeyboardEvent.KEY_UP, this.onKeyUp, false, 0, true);
         }
      }

      public function setPaused(p:Boolean):void
      {
         this._paused = p;
         if (p)
         {
            this._heldDir = "";
            this._keysDown = {};
         }
      }

      private function onKeyDown(e:KeyboardEvent):void
      {
         if (this._paused) return;
         var kc:uint = e.keyCode;
         if (this._keysDown[kc])
         {
            return; // Ignore OS auto-repeat! We handle hold-repeat cleanly in tick()
         }
         this._keysDown[kc] = true;

         var dir:String = this.keyToDir(kc);
         if (dir != "")
         {
            var now:int = getTimer();
            this._heldDir = dir;
            this._holdStartMs = now;
            this._lastRepeatMs = now;
            this._callback(dir);
            return;
         }
         if (kc == Keyboard.ENTER || (!this._arrowsOnly && kc == Keyboard.SPACE))
         {
            this._callback("select");
         }
         else if (kc == Keyboard.ESCAPE || (!this._arrowsOnly && kc == Keyboard.BACKSPACE))
         {
            this._callback("back");
         }
         else if (!this._arrowsOnly && (kc == Keyboard.O || kc == Keyboard.Y))
         {
            this._callback("options");
         }
         else if (this._allowSearchKey && kc == Keyboard.S)
         {
            this._callback("search");
         }
         else if (!this._arrowsOnly && kc == Keyboard.F)
         {
            this._callback("roster");
         }
      }

      private function onKeyUp(e:KeyboardEvent):void
      {
         var kc:uint = e.keyCode;
         this._keysDown[kc] = false;
         var dir:String = this.keyToDir(kc);
         if (dir != "" && dir == this._heldDir)
         {
            this._heldDir = "";
            this._holdStartMs = 0;
         }
      }

      private function keyToDir(kc:uint):String
      {
         if (kc == Keyboard.LEFT || (!this._arrowsOnly && kc == Keyboard.A)) return "left";
         if (kc == Keyboard.RIGHT || (!this._arrowsOnly && kc == Keyboard.D)) return "right";
         if (kc == Keyboard.UP || (!this._arrowsOnly && kc == Keyboard.W)) return "up";
         if (kc == Keyboard.DOWN || (!this._arrowsOnly && !this._allowSearchKey && kc == Keyboard.S)) return "down";
         return "";
      }

      public function tick():void
      {
         if (this._paused) return;
         var now:int = getTimer();

         // 1. Clean framerate-independent hold-to-repeat for keyboard arrows
         if (this._heldDir != "")
         {
            if ((now - this._holdStartMs) >= HOLD_DELAY_MS && (now - this._lastRepeatMs) >= REPEAT_RATE_MS)
            {
               this._lastRepeatMs = now;
               this._callback(this._heldDir);
            }
         }

         // 2. Gamepad polling ONLY when an actual gamepad is enabled (never double-fires with keyboard!)
         if (this._host != null && int(this._host.optGamepad) > 0)
         {
            var pDir:String = "";
            if (int(this._host.cLeft) > 0) pDir = "left";
            else if (int(this._host.cRight) > 0) pDir = "right";
            else if (int(this._host.cUp) > 0) pDir = "up";
            else if (int(this._host.cDown) > 0) pDir = "down";

            if (pDir != "")
            {
               if (pDir != this._prevPadDir)
               {
                  this._prevPadDir = pDir;
                  this._padHoldStartMs = now;
                  this._padLastRepeatMs = now;
                  this._callback(pDir);
               }
               else if ((now - this._padHoldStartMs) >= HOLD_DELAY_MS && (now - this._padLastRepeatMs) >= REPEAT_RATE_MS)
               {
                  this._padLastRepeatMs = now;
                  this._callback(pDir);
               }
            }
            else
            {
               this._prevPadDir = "";
               this._padHoldStartMs = 0;
            }

            var actDown:Boolean = int(this._host.cAction) > 0;
            if (actDown && !this._prevPadAct)
            {
               this._callback("select");
            }
            this._prevPadAct = actDown;

            var backDown:Boolean = int(this._host.cExit) > 0;
            if (backDown && !this._prevPadBack)
            {
               this._callback("back");
            }
            this._prevPadBack = backDown;
         }
      }

      public function destroy():void
      {
         if (this._stage != null)
         {
            this._stage.removeEventListener(KeyboardEvent.KEY_DOWN, this.onKeyDown);
            this._stage.removeEventListener(KeyboardEvent.KEY_UP, this.onKeyUp);
         }
         this._keysDown = {};
      }
   }
}
