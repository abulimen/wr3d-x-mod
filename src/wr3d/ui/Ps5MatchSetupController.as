package wr3d.ui
{
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.text.AntiAliasType;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;

   /**
    * Console Keyboard Controller & Focus Overlay for Match Setup (screen == 14, frame11).
    * Preserves 100% of Match Setup's visual layout (Brock Lesnar HD backdrop + CAST/SCRIPT/RULES/ARENA tabs)
    * while adding crisp console focus brackets, Q/E/Tab tab switching, edge-triggered 4-way arrow
    * navigation & adjustment, Enter to pick/toggle, P to Play, and Esc to Exit.
    */
   public class Ps5MatchSetupController extends Sprite
   {
      private static const COL_CRIMSON:uint = 0xE11924;
      private static const COL_OBSIDIAN:uint = 0x0A0B10;
      private static const COL_OFFWHITE:uint = 0xF4F5F7;
      private static const COL_GOLD:uint = 0xF5B324;

      private var _host:Object;
      private var _w:Number;
      private var _h:Number;
      private var _active:Boolean;

      private var _focusFrame:Shape;
      private var _promptBar:Sprite;
      private var _usingKeyboard:Boolean;
      private var _lastMouseX:Number;
      private var _lastMouseY:Number;

      private var _pendingBox:int;
      private var _pendingDir:int;
      private var _pendingSelectCast:Boolean;
      private var _pendingTab:int;

      private var _input:Ps5KeyInput;

      public function Ps5MatchSetupController(host:Object)
      {
         super();
         this._host = host;
         this._w = (host.screenWidth > 0) ? Number(host.screenWidth) : 600 * Number(host.resX);
         this._h = (host.screenHeight > 0) ? Number(host.screenHeight) : 400 * Number(host.resY);
         if (this._w < 600) this._w = 600;
         if (this._h < 400) this._h = 400;

         this._active = true;
         this._usingKeyboard = true;
         this._lastMouseX = -1;
         this._lastMouseY = -1;
         this._pendingBox = 0;
         this._pendingDir = 0;
         this._pendingSelectCast = false;
         this._pendingTab = 0;

         this.mouseEnabled = false;
         this.mouseChildren = false;

         this._focusFrame = new Shape();
         this.addChild(this._focusFrame);

         this.buildPromptBar();

         this._input = new Ps5KeyInput(this._host.stage, this._host, this.onInputAction, false, false);
         if (this._host.stage != null)
         {
            this._host.stage.addEventListener(KeyboardEvent.KEY_DOWN, this.onExtraKeyDown, false, 0, true);
            this._host.stage.addEventListener(MouseEvent.MOUSE_MOVE, this.onMouseMoved, false, 0, true);
         }
      }

      private function buildPromptBar():void
      {
         this._promptBar = new Sprite();
         var prompts:Array = [
            {key: "Q / E", label: "TABS"},
            {key: "ARROWS", label: "NAV / ADJUST"},
            {key: "ENTER", label: "SELECT"},
            {key: "R", label: "SHUFFLE"},
            {key: "P", label: "PLAY"},
            {key: "ESC", label: "EXIT"}
         ];
         var padX:Number = Math.round(this._w * 0.032);
         var footH:Number = Math.max(22, Math.round(this._h * 0.052));
         var yTop:Number = this._h - footH;
         var barBg:Shape = new Shape();
         barBg.graphics.beginFill(COL_OBSIDIAN, 0.94);
         barBg.graphics.drawRect(0, yTop, this._w, footH);
         barBg.graphics.endFill();
         this._promptBar.addChild(barBg);

         var pillH:Number = Math.max(14, Math.round(footH * 0.68));
         var pillY:Number = yTop + Math.round((footH - pillH) * 0.5);
         var fSize:int = Math.max(8, Math.round(footH * 0.42));
         var cx:Number = padX;

         for (var i:int = 0; i < prompts.length; i++)
         {
            var p:Object = prompts[i];
            var kTf:TextField = this.makeText(p.key, Math.max(8, fSize - 1), COL_OBSIDIAN, true, 0.4);
            var kw:Number = Math.max(18, Math.round(kTf.textWidth + 10));
            var kBg:Shape = new Shape();
            kBg.graphics.beginFill(COL_OFFWHITE, 0.92);
            kBg.graphics.drawRect(cx, pillY, kw, pillH);
            kBg.graphics.endFill();
            this._promptBar.addChild(kBg);

            kTf.x = Math.round(cx + (kw - kTf.textWidth) * 0.5) - 2;
            kTf.y = Math.round(pillY + (pillH - kTf.textHeight) * 0.5) - 2;
            this._promptBar.addChild(kTf);

            var lTf:TextField = this.makeText(p.label, fSize, COL_OFFWHITE, true, 0.8);
            lTf.x = cx + kw + 6;
            lTf.y = Math.round(pillY + (pillH - lTf.textHeight) * 0.5) - 2;
            this._promptBar.addChild(lTf);

            cx = lTf.x + lTf.textWidth + 16;
         }
         this._promptBar.cacheAsBitmap = true;
         this.addChild(this._promptBar);
      }

      private function makeText(str:String, size:int, color:uint, bold:Boolean, spacing:Number):TextField
      {
         var tf:TextField = new TextField();
         tf.selectable = false;
         tf.mouseEnabled = false;
         tf.antiAliasType = AntiAliasType.ADVANCED;
         tf.autoSize = TextFieldAutoSize.LEFT;
         var fmt:TextFormat = new TextFormat("_sans", size, color, bold, false);
         fmt.letterSpacing = spacing;
         tf.defaultTextFormat = fmt;
         tf.text = str;
         return tf;
      }

      private function findNextActiveBox(start:int, step:int):int
      {
         var n:int = int(this._host.no_boxes);
         if (n <= 0) return 1;
         var idx:int = start;
         for (var tries:int = 0; tries < n; tries++)
         {
            idx += step;
            if (idx < 1) idx = n;
            if (idx > n) idx = 1;
            if (this._host.menuActive == null || int(this._host.menuActive[idx]) != 0)
            {
               return idx;
            }
         }
         return start;
      }

      private function onExtraKeyDown(e:KeyboardEvent):void
      {
         if (!this._active) return;
         var kc:uint = e.keyCode;
         var page:int = int(this._host.screenPage);
         if (kc == Keyboard.Q)
         {
            this._usingKeyboard = true;
            this._pendingTab = (page > 2) ? (page - 1) : 5;
         }
         else if (kc == Keyboard.E || kc == Keyboard.TAB)
         {
            this._usingKeyboard = true;
            this._pendingTab = (page < 5) ? (page + 1) : 2;
         }
         else if (kc == Keyboard.R)
         {
            this._usingKeyboard = true;
            if (int(this._host.gotim) > 5 && int(this._host.keytim) <= 0)
            {
               if (this._host.sSwing != null) this._host.sSwing.play();
               this._host.go = 5; // Shuffle / randomize match (same as clicking ONE ON ONE)
            }
         }
         else if (kc == Keyboard.P)
         {
            this._usingKeyboard = true;
            this._pendingTab = 6; // Instant PLAY!
         }
      }

      private function onMouseMoved(e:MouseEvent):void
      {
         if (!this._active) return;
         if (this._lastMouseX >= 0 && (Math.abs(e.stageX - this._lastMouseX) > 4 || Math.abs(e.stageY - this._lastMouseY) > 4))
         {
            this._usingKeyboard = false;
         }
         this._lastMouseX = e.stageX;
         this._lastMouseY = e.stageY;
      }

      private function onInputAction(act:String):void
      {
         if (!this._active) return;
         this._usingKeyboard = true;
         var page:int = int(this._host.screenPage);

         if (act == "back")
         {
            this._pendingTab = 1; // EXIT
            return;
         }

         // CAST TAB (screenPage == 2)
         if (page == 2)
         {
            var noNames:int = int(this._host.no_names);
            if (noNames <= 0) return;
            var cur:int = int(this._host.foc);
            if (cur < 1 || cur > noNames) cur = 1;
            if (act == "left" || act == "up")
            {
               cur = (cur > 1) ? (cur - 1) : noNames;
               this._host.foc = cur;
               if (this._host.sBrowse != null) this._host.sBrowse.play();
            }
            else if (act == "right" || act == "down")
            {
               cur = (cur < noNames) ? (cur + 1) : 1;
               this._host.foc = cur;
               if (this._host.sBrowse != null) this._host.sBrowse.play();
            }
            else if (act == "select")
            {
               this._pendingSelectCast = true;
            }
            return;
         }

         // SCRIPT (3), RULES (4), ARENA (5) TABS
         var count:int = int(this._host.no_boxes);
         if (count <= 0) return;
         var foc:int = int(this._host.foc);
         if (foc < 1 || foc > count) foc = this.findNextActiveBox(count, 1);

         if (act == "up")
         {
            this._host.foc = this.findNextActiveBox(foc, -1);
            if (this._host.sBrowse != null) this._host.sBrowse.play();
         }
         else if (act == "down")
         {
            this._host.foc = this.findNextActiveBox(foc, 1);
            if (this._host.sBrowse != null) this._host.sBrowse.play();
         }
         else if (act == "left" || act == "right")
         {
            this._pendingBox = foc;
            this._pendingDir = (act == "left") ? -1 : 1;
         }
         else if (act == "select")
         {
            this._pendingBox = foc;
            this._pendingDir = 1;
         }
      }

      /**
       * Called right AFTER MenuCycle() inside MatchSetupScreen to apply queued keyboard actions
       * and draw the crisp console focus highlight over the active option/slot.
       */
      public function tickAndRender():void
      {
         if (!this._active) return;
         if (this._input != null) this._input.tick();

         if (this._pendingTab > 0)
         {
            var t:int = this._pendingTab;
            this._pendingTab = 0;
            if (int(this._host.screenPage) != t)
            {
               this._host.ChangeTab(t);
            }
         }

         if (this._pendingSelectCast && int(this._host.screenPage) == 2 && int(this._host.gotim) > 5)
         {
            this._pendingSelectCast = false;
            if (this._host.sProceed != null) this._host.sProceed.play();
            this._host.go = 3;
            this._host.matchCastSlot = int(this._host.foc);
         }

         if (this._pendingBox > 0 && this._pendingBox <= int(this._host.no_boxes))
         {
            this._host.foc = this._pendingBox;
            this._host.menuClicked[this._pendingBox] = this._pendingDir;
            this._host.keytim = 0;
            this._pendingBox = 0;
            this._pendingDir = 0;
         }

         // Hide floating pen cursor while navigating with keyboard so it feels like a real console!
         if (this._host.gPen != null)
         {
            this._host.gPen.visible = !this._usingKeyboard;
         }

         // Clean console text-highlight + razor 2px crimson underline (ZERO giant overlapping boxes!)
         this._focusFrame.graphics.clear();
         var page:int = int(this._host.screenPage);
         var foc:int = int(this._host.foc);

         if (this.parent == this._host)
         {
            this._host.setChildIndex(this, this._host.numChildren - 1);
         }

         if (page == 2 && this._host.nameBox)
         {
            var nCount:int = int(this._host.no_names);
            for (var ni:int = 1; ni <= nCount; ni++)
            {
               var nItem:Object = this._host.nameBox[ni];
               if (nItem == null) continue;
               var isFocCast:Boolean = (ni == foc);
               nItem.alpha = isFocCast ? 1.0 : 0.72;
               if (isFocCast)
               {
                  nItem.Name.textColor = COL_GOLD;
                  var twCast:Number = Math.max(40, Number(nItem.Name.textWidth) * Math.abs(Number(nItem.scaleX)));
                  var cyCast:Number = Number(nItem.y) + (Number(nItem.Name.textHeight) * Math.abs(Number(nItem.scaleY)) * 0.5) + 4;
                  this.drawFocusUnderline(Number(nItem.x) - twCast * 0.5, cyCast, twCast);
               }
            }
         }
         else if ((page >= 3 && page <= 5) && this._host.menuBox)
         {
            var bCount:int = int(this._host.no_boxes);
            for (var bi:int = 1; bi <= bCount; bi++)
            {
               var mb:Object = this._host.menuBox[bi];
               if (mb == null) continue;
               var enabled:Boolean = (this._host.menuActive == null || int(this._host.menuActive[bi]) != 0);
               var isFocBox:Boolean = (bi == foc && enabled);
               if (enabled)
               {
                  mb.alpha = isFocBox ? 1.0 : 0.62;
               }
               if (mb.TitleText != null)
               {
                  mb.TitleText.textColor = isFocBox ? COL_GOLD : COL_OFFWHITE;
               }
               if (mb.ValueText != null && isFocBox)
               {
                  mb.ValueText.textColor = COL_GOLD;
               }
               if (isFocBox)
               {
                  var scX:Number = Math.abs(Number(mb.scaleX));
                  var scY:Number = Math.abs(Number(mb.scaleY));
                  var titleW:Number = (mb.TitleText != null) ? Number(mb.TitleText.textWidth) * scX : 0;
                  var valW:Number = (mb.ValueText != null) ? Number(mb.ValueText.textWidth) * scX : 0;
                  var spanW:Number = Math.max(48, Math.min(this._w * 0.42, titleW + valW + 22));
                  var lineY:Number = Number(mb.y) + 12 * scY;
                  this.drawFocusUnderline(Number(mb.x) - spanW * 0.5, lineY, spanW);
               }
            }
         }
      }

      private function drawFocusUnderline(x:Number, y:Number, w:Number):void
      {
         // Razor-thin 2px Broadcast Crimson underline + tiny gold center pip (clean, never overlaps neighbors!)
         this._focusFrame.graphics.beginFill(COL_CRIMSON, 0.95);
         this._focusFrame.graphics.drawRect(x, y, w, 2);
         this._focusFrame.graphics.endFill();
         this._focusFrame.graphics.beginFill(COL_GOLD, 1);
         this._focusFrame.graphics.drawRect(x, y - 1, 6, 4);
         this._focusFrame.graphics.drawRect(x + w - 6, y - 1, 6, 4);
         this._focusFrame.graphics.endFill();
      }

      public function destroy():void
      {
         this._active = false;
         if (this._input != null)
         {
            this._input.destroy();
            this._input = null;
         }
         if (this._host && this._host.stage != null)
         {
            this._host.stage.removeEventListener(KeyboardEvent.KEY_DOWN, this.onExtraKeyDown);
            this._host.stage.removeEventListener(MouseEvent.MOUSE_MOVE, this.onMouseMoved);
         }
         if (this.parent != null) this.parent.removeChild(this);
      }
   }
}
