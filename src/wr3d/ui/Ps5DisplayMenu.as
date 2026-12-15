package wr3d.ui
{
   import flash.display.Bitmap;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.text.AntiAliasType;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;

   /**
    * Ground-up PS5 / WWE 2K26 Display Settings screen (matches Ps5OptionsMenu).
    * Zero-lag 45fps UI with two-column layout, white/crimson active row highlight,
    * contextual right-hand description panel, and full mouse/keyboard/gamepad support.
    */
   public class Ps5DisplayMenu extends Sprite
   {
      private static const COL_CRIMSON:uint = 0xE11924;
      private static const COL_OBSIDIAN:uint = 0x0A0B10;
      private static const COL_PANEL_HEADER:uint = 0x252834;
      private static const COL_ROW_EVEN:uint = 0x131620;
      private static const COL_ROW_ODD:uint = 0x0E1018;
      private static const COL_DESC_BG:uint = 0x0B0D14;
      private static const COL_OFFWHITE:uint = 0xF4F5F7;
      private static const COL_MUTED:uint = 0xA8B2C2;

      private var _host:Object;
      private var _w:Number;
      private var _h:Number;
      private var _active:Boolean;

      private var _rows:Array;
      private var _selectedIndex:int;
      private var _inputCooldown:int;
      private var _isTouchMode:Boolean;

      private var _descTitle:TextField;
      private var _descBody:TextField;

      public function Ps5DisplayMenu(host:Object)
      {
         super();
         this._host = host;
         this._w = (host.screenWidth > 0) ? Number(host.screenWidth) : 600 * Number(host.resX);
         this._h = (host.screenHeight > 0) ? Number(host.screenHeight) : 400 * Number(host.resY);
         if (this._w < 600) this._w = 600;
         if (this._h < 400) this._h = 400;

         this._active = true;
         this._rows = [];
         this._selectedIndex = 0;
         this._inputCooldown = 8;
         this._isTouchMode = (int(this._host.optDevice) >= 2 && int(this._host.optGamepad) <= 0);

         this.buildUI();
         this.refreshAllValues();
         this.selectRow(0, false);

         if (this._host.stage != null)
         {
            this._host.stage.frameRate = 45;
            this._host.stage.addEventListener(KeyboardEvent.KEY_DOWN, this.onKeyDown, false, 0, true);
         }
      }

      private function buildUI():void
      {
         var bg:Bitmap = MenuAssets.createCoverBitmap(MenuAssets.BG_TRAILER_ARENA, this._w, this._h);
         bg.transform.colorTransform = new ColorTransform(0.24, 0.26, 0.34, 1, 0, 0, 0, 0);
         bg.cacheAsBitmap = true;
         this.addChild(bg);

         var wash:Shape = new Shape();
         wash.graphics.beginFill(COL_OBSIDIAN, 0.55);
         wash.graphics.drawRect(0, 0, this._w, this._h);
         wash.graphics.endFill();
         wash.cacheAsBitmap = true;
         this.addChild(wash);

         var panelW:Number = Math.round(this._w * 0.74);
         var panelH:Number = Math.round(this._h * 0.78);
         var panelX:Number = Math.round((this._w - panelW) * 0.5);
         var panelY:Number = Math.round(this._h * 0.085);
         var headerH:Number = Math.round(panelH * 0.075);
         var leftW:Number = Math.round(panelW * 0.63);
         var rightW:Number = panelW - leftW;

         var panelBg:Shape = new Shape();
         var g:Graphics = panelBg.graphics;
         g.beginFill(0x000000, 0.55);
         g.drawRect(panelX + 6, panelY + 8, panelW, panelH);
         g.endFill();
         g.beginFill(COL_DESC_BG, 0.96);
         g.lineStyle(1, 0x2A2E3D, 0.9);
         g.drawRect(panelX, panelY, panelW, panelH);
         g.endFill();
         g.beginFill(COL_PANEL_HEADER, 1);
         g.lineStyle(0, 0, 0);
         g.drawRect(panelX, panelY, panelW, headerH);
         g.endFill();
         g.lineStyle(1, 0x262A38, 0.9);
         g.moveTo(panelX + leftW, panelY + headerH);
         g.lineTo(panelX + leftW, panelY + panelH);
         panelBg.cacheAsBitmap = true;
         this.addChild(panelBg);

         var hdrTf:TextField = this.makeText("DISPLAY SETTINGS", Math.round(headerH * 0.52), COL_OFFWHITE, true, false, 2.2);
         hdrTf.x = panelX + Math.round((panelW - hdrTf.width) * 0.5);
         hdrTf.y = panelY + Math.round((headerH - hdrTf.height) * 0.5);
         this.addChild(hdrTf);

         var defs:Array = [
            {id: "cast", label: "CAST LIMIT", desc: "Maximum number of wrestlers allowed in the arena simultaneously (up to 50 for Royal Rumbles)."},
            {id: "models", label: "MODELS", desc: "Toggle between detailed full-geometry wrestler models and lightweight performance models."},
            {id: "shadows", label: "SHADOWS", desc: "Choose real-time dynamic wrestler shadows, simple contact shadows, or off."},
            {id: "items", label: "ITEM LIMIT", desc: "Maximum number of ladders, tables, chairs, and weapons active in the arena at once."},
            {id: "ropes", label: "ROPES", desc: "Toggle animated physics ring ropes that flex on impact and Irish whips."},
            {id: "arena", label: "ARENA", desc: "Select your default broadcast arena (RAW, SmackDown, NXT, PPVs, or Dynamic)."},
            {id: "lighting", label: "LIGHTING", desc: "Enable dynamic arena spotlights and championship ring illumination."},
            {id: "meters", label: "METERS", desc: "Show in-match health, Signature/Finisher momentum bars, and the 6-zone Body Damage HUD."},
            {id: "prompts", label: this._isTouchMode ? "BUTTON SIZE" : "KEY PROMPTS", desc: this._isTouchMode ? "Adjust on-screen touch button sizing." : "Display on-screen keyboard and controller button prompts during matches."}
         ];

         var bodyY:Number = panelY + headerH;
         var bodyH:Number = panelH - headerH;
         var rowH:Number = Math.floor(bodyH / defs.length);

         for (var i:int = 0; i < defs.length; i++)
         {
            var row:Sprite = this.createRow(defs[i], i, panelX, bodyY + i * rowH, leftW, rowH);
            this.addChild(row);
            this._rows.push({
               sprite: row,
               def: defs[i],
               bgActive: row.getChildByName("bgActive") as Shape,
               lblTf: row.getChildByName("lblTf") as TextField,
               valTf: row.getChildByName("valTf") as TextField,
               arrowL: row.getChildByName("arrowL") as TextField,
               arrowR: row.getChildByName("arrowR") as TextField,
               w: leftW,
               h: rowH
            });
         }

         var descPad:Number = Math.round(rightW * 0.09);
         var descX:Number = panelX + leftW + descPad;
         var descY:Number = bodyY + Math.round(bodyH * 0.05);
         var descW:Number = rightW - descPad * 2;

         this._descTitle = this.makeText("", Math.round(this._h * 0.028), COL_OFFWHITE, true, false, 1.4);
         this._descTitle.x = descX;
         this._descTitle.y = descY;
         this.addChild(this._descTitle);

         var descRule:Shape = new Shape();
         descRule.graphics.beginFill(COL_CRIMSON, 1);
         descRule.graphics.drawRect(descX, descY + Math.round(this._h * 0.042), Math.round(descW * 0.28), 3);
         descRule.graphics.endFill();
         this.addChild(descRule);

         this._descBody = new TextField();
         this._descBody.selectable = false;
         this._descBody.mouseEnabled = false;
         this._descBody.wordWrap = true;
         this._descBody.multiline = true;
         this._descBody.antiAliasType = AntiAliasType.ADVANCED;
         this._descBody.x = descX;
         this._descBody.y = descY + Math.round(this._h * 0.062);
         this._descBody.width = descW;
         this._descBody.height = bodyH * 0.72;
         var bodyFmt:TextFormat = new TextFormat("_sans", Math.round(this._h * 0.020), COL_MUTED, false, false);
         bodyFmt.leading = 5;
         this._descBody.defaultTextFormat = bodyFmt;
         this.addChild(this._descBody);

         this.buildBottomBar(panelX, Math.round(this._h * 0.91));
      }

      private function createRow(def:Object, idx:int, x:Number, y:Number, w:Number, h:Number):Sprite
      {
         var sp:Sprite = new Sprite();
         sp.x = x;
         sp.y = y;
         sp.buttonMode = true;
         sp.mouseChildren = false;
         sp.name = "row_" + idx;

         var bgBase:Shape = new Shape();
         bgBase.graphics.beginFill((idx % 2 == 0) ? COL_ROW_EVEN : COL_ROW_ODD, 0.96);
         bgBase.graphics.drawRect(0, 0, w, h);
         bgBase.graphics.endFill();
         sp.addChild(bgBase);

         var bgActive:Shape = new Shape();
         bgActive.name = "bgActive";
         bgActive.graphics.beginFill(COL_OFFWHITE, 1);
         bgActive.graphics.lineStyle(2, COL_CRIMSON, 1);
         bgActive.graphics.drawRect(1, 1, w - 2, h - 2);
         bgActive.graphics.endFill();
         bgActive.visible = false;
         sp.addChild(bgActive);

         var fontSize:int = Math.max(11, Math.round(h * 0.38));
         var lblTf:TextField = this.makeText(String(def.label), fontSize, COL_MUTED, true, false, 1.0);
         lblTf.name = "lblTf";
         lblTf.x = Math.round(w * 0.045);
         lblTf.y = Math.round((h - lblTf.height) * 0.5);
         sp.addChild(lblTf);

         var arrowL:TextField = this.makeText("<", fontSize, COL_OBSIDIAN, true, false, 0);
         arrowL.name = "arrowL";
         arrowL.x = Math.round(w * 0.52);
         arrowL.y = Math.round((h - arrowL.height) * 0.5);
         arrowL.visible = false;
         sp.addChild(arrowL);

         var arrowR:TextField = this.makeText(">", fontSize, COL_OBSIDIAN, true, false, 0);
         arrowR.name = "arrowR";
         arrowR.x = Math.round(w * 0.92);
         arrowR.y = Math.round((h - arrowR.height) * 0.5);
         arrowR.visible = false;
         sp.addChild(arrowR);

         var valTf:TextField = this.makeText("", fontSize, COL_OFFWHITE, true, false, 0.8);
         valTf.name = "valTf";
         valTf.y = Math.round((h - valTf.height) * 0.5);
         sp.addChild(valTf);

         sp.addEventListener(MouseEvent.MOUSE_OVER, this.onRowHover, false, 0, true);
         sp.addEventListener(MouseEvent.CLICK, this.onRowClick, false, 0, true);
         return sp;
      }

      private function buildBottomBar(leftX:Number, yPos:Number):void
      {
         var bar:Sprite = new Sprite();
         var prompts:Array = [
            {key: "ESC", label: "BACK TO SETTINGS"},
            {key: "<  >", label: "ADJUST"}
         ];
         var cx:Number = leftX;
         var fSize:int = Math.round(this._h * 0.020);
         for (var i:int = 0; i < prompts.length; i++)
         {
            var p:Object = prompts[i];
            var bTf:TextField = this.makeText(p.key, Math.max(10, fSize - 2), COL_OBSIDIAN, true, false, 0.8);
            var bw:Number = bTf.width + 12;
            var bh:Number = bTf.height + 4;
            var pill:Shape = new Shape();
            pill.graphics.beginFill(COL_OFFWHITE, 0.92);
            pill.graphics.drawRoundRect(cx, yPos, bw, bh, 4, 4);
            pill.graphics.endFill();
            bar.addChild(pill);
            bTf.x = cx + 6;
            bTf.y = yPos + 2;
            bar.addChild(bTf);
            var lTf:TextField = this.makeText(p.label, fSize, COL_OFFWHITE, true, false, 1.2);
            lTf.x = cx + bw + 7;
            lTf.y = yPos + 1;
            bar.addChild(lTf);
            cx = lTf.x + lTf.width + Math.round(this._w * 0.026);
         }

         var markTf:TextField = this.makeText("W 2K26", Math.round(this._h * 0.036), COL_CRIMSON, true, true, -1);
         markTf.x = this._w - leftX - markTf.width;
         markTf.y = yPos - 6;
         bar.addChild(markTf);

         bar.cacheAsBitmap = true;
         this.addChild(bar);
      }

      private function makeText(str:String, size:int, color:uint, bold:Boolean, italic:Boolean, letterSpacing:Number):TextField
      {
         var tf:TextField = new TextField();
         tf.selectable = false;
         tf.mouseEnabled = false;
         tf.antiAliasType = AntiAliasType.ADVANCED;
         tf.autoSize = TextFieldAutoSize.LEFT;
         var fmt:TextFormat = new TextFormat("_sans", size, color, bold, italic);
         fmt.letterSpacing = letterSpacing;
         tf.defaultTextFormat = fmt;
         tf.text = str;
         return tf;
      }

      private function selectRow(idx:int, playSfx:Boolean):void
      {
         if (idx < 0) idx = this._rows.length - 1;
         if (idx >= this._rows.length) idx = 0;
         var changed:Boolean = (idx != this._selectedIndex);
         this._selectedIndex = idx;

         for (var i:int = 0; i < this._rows.length; i++)
         {
            var r:Object = this._rows[i];
            var active:Boolean = (i == idx);
            r.bgActive.visible = active;
            r.arrowL.visible = active;
            r.arrowR.visible = active;

            var lblFmt:TextFormat = r.lblTf.getTextFormat();
            lblFmt.color = active ? COL_OBSIDIAN : COL_MUTED;
            r.lblTf.setTextFormat(lblFmt);

            var valFmt:TextFormat = r.valTf.getTextFormat();
            valFmt.color = active ? COL_OBSIDIAN : COL_OFFWHITE;
            r.valTf.setTextFormat(valFmt);
         }

         var sel:Object = this._rows[idx];
         this._descTitle.text = String(sel.def.label);
         this._descBody.text = String(sel.def.desc);

         if (changed && playSfx && this._host.sBrowse != null)
         {
            this._host.sBrowse.play();
         }
      }

      private function refreshAllValues():void
      {
         for (var i:int = 0; i < this._rows.length; i++)
         {
            var r:Object = this._rows[i];
            var id:String = String(r.def.id);
            var txt:String = "";
            if (id == "cast") txt = int(this._host.optCastLimit) + " CHARACTERS";
            else if (id == "models") txt = String(this._host.textModelQuality[this._host.optModels]).toUpperCase();
            else if (id == "shadows") txt = String(this._host.textShadows[this._host.optShadows]).toUpperCase();
            else if (id == "items") txt = int(this._host.optItemLimit) + " ITEMS";
            else if (id == "ropes") txt = String(this._host.textRopeQuality[this._host.optRopes]).toUpperCase();
            else if (id == "arena") txt = String(this._host.textCrowdQuality[this._host.optCrowd]).toUpperCase();
            else if (id == "lighting") txt = String(this._host.textOnOff[this._host.optLight]).toUpperCase();
            else if (id == "meters") txt = String(this._host.textOnOff[this._host.optMeters]).toUpperCase();
            else if (id == "prompts") txt = this._isTouchMode ? String(this._host.textButtonSize[this._host.optButtonSize]).toUpperCase() : String(this._host.textOnOff[this._host.optKeyPrompts]).toUpperCase();

            r.valTf.text = txt;
            var centerX:Number = r.w * 0.73;
            r.valTf.x = Math.round(centerX - r.valTf.width * 0.5);
            var active:Boolean = (i == this._selectedIndex);
            var valFmt:TextFormat = r.valTf.getTextFormat();
            valFmt.color = active ? COL_OBSIDIAN : COL_OFFWHITE;
            r.valTf.setTextFormat(valFmt);
         }
      }

      private function adjustSelected(delta:int):void
      {
         var r:Object = this._rows[this._selectedIndex];
         var id:String = String(r.def.id);

         if (id == "cast") this._host.optCastLimit = this.clampInt(int(this._host.optCastLimit) + delta * 2, 2, 50);
         else if (id == "models") this._host.optModels = this.wrapInt(int(this._host.optModels) + delta, 0, 1);
         else if (id == "shadows") this._host.optShadows = this.wrapInt(int(this._host.optShadows) + delta, 0, 2);
         else if (id == "items") this._host.optItemLimit = this.clampInt(int(this._host.optItemLimit) + delta, 0, 30);
         else if (id == "ropes") this._host.optRopes = this.wrapInt(int(this._host.optRopes) + delta, 0, 1);
         else if (id == "arena") this._host.optCrowd = this.wrapInt(int(this._host.optCrowd) + delta, 1, int(this._host.no_arenas) + 1);
         else if (id == "lighting") this._host.optLight = this.wrapInt(int(this._host.optLight) + delta, 0, 1);
         else if (id == "meters") this._host.optMeters = this.wrapInt(int(this._host.optMeters) + delta, 0, 1);
         else if (id == "prompts")
         {
            if (this._isTouchMode) this._host.optButtonSize = this.wrapInt(int(this._host.optButtonSize) + delta, 0, 1);
            else this._host.optKeyPrompts = this.wrapInt(int(this._host.optKeyPrompts) + delta, 0, 1);
         }

         if (this._host.sBrowse != null) this._host.sBrowse.play();
         this.refreshAllValues();
      }

      private function clampInt(v:int, lo:int, hi:int):int
      {
         if (v < lo) return lo;
         if (v > hi) return hi;
         return v;
      }

      private function wrapInt(v:int, lo:int, hi:int):int
      {
         if (v < lo) return hi;
         if (v > hi) return lo;
         return v;
      }

      public function tick():void
      {
         if (!this._active) return;
         if (this._inputCooldown > 0) this._inputCooldown--;
         if (this._inputCooldown <= 0)
         {
            if (int(this._host.cUp) > 0) { this.selectRow(this._selectedIndex - 1, true); this._inputCooldown = 6; }
            else if (int(this._host.cDown) > 0) { this.selectRow(this._selectedIndex + 1, true); this._inputCooldown = 6; }
            else if (int(this._host.cLeft) > 0) { this.adjustSelected(-1); this._inputCooldown = 6; }
            else if (int(this._host.cRight) > 0) { this.adjustSelected(1); this._inputCooldown = 6; }
            else if (int(this._host.cExit) > 0) { this.goBack(); this._inputCooldown = 10; }
         }
      }

      private function goBack():void
      {
         if (this._host.sBack != null) this._host.sBack.play();
         this._host.screen = 2;
      }

      private function onRowHover(e:MouseEvent):void
      {
         if (!this._active) return;
         var sp:Sprite = e.currentTarget as Sprite;
         if (!sp) return;
         var idx:int = int(sp.name.substr(4));
         if (idx != this._selectedIndex) this.selectRow(idx, true);
      }

      private function onRowClick(e:MouseEvent):void
      {
         if (!this._active || this._inputCooldown > 0) return;
         var sp:Sprite = e.currentTarget as Sprite;
         if (!sp) return;
         var idx:int = int(sp.name.substr(4));
         this.selectRow(idx, false);
         var r:Object = this._rows[idx];
         this.adjustSelected((e.localX < r.w * 0.72) ? -1 : 1);
         this._inputCooldown = 5;
      }

      private function onKeyDown(e:KeyboardEvent):void
      {
         if (!this._active || this._inputCooldown > 0) return;
         if (e.keyCode == Keyboard.UP || e.keyCode == Keyboard.W) { this.selectRow(this._selectedIndex - 1, true); this._inputCooldown = 4; }
         else if (e.keyCode == Keyboard.DOWN || e.keyCode == Keyboard.S) { this.selectRow(this._selectedIndex + 1, true); this._inputCooldown = 4; }
         else if (e.keyCode == Keyboard.LEFT || e.keyCode == Keyboard.A) { this.adjustSelected(-1); this._inputCooldown = 4; }
         else if (e.keyCode == Keyboard.RIGHT || e.keyCode == Keyboard.D) { this.adjustSelected(1); this._inputCooldown = 4; }
         else if (e.keyCode == Keyboard.ESCAPE || e.keyCode == Keyboard.BACKSPACE) { this.goBack(); this._inputCooldown = 8; }
      }

      public function destroy():void
      {
         this._active = false;
         if (this._host && this._host.stage != null)
         {
            this._host.stage.removeEventListener(KeyboardEvent.KEY_DOWN, this.onKeyDown);
            this._host.stage.frameRate = (this._host.optFrameRate > 0) ? int(this._host.optFrameRate) : 15;
         }
         if (this.parent != null) this.parent.removeChild(this);
      }
   }
}
