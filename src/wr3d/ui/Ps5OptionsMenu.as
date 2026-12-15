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
    * Ground-up PS5 / WWE 2K26 Game Settings screen (modeled on WWE 2K26 Session Settings).
    * Zero-lag 45fps UI with two-column layout, white/crimson active row highlight,
    * contextual right-hand description panel, and full mouse/keyboard/gamepad support.
    */
   public class Ps5OptionsMenu extends Sprite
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

      private var _descTitle:TextField;
      private var _descBody:TextField;

      public function Ps5OptionsMenu(host:Object)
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
         // 1. Crisp darkened 1080p HD backdrop (cached static = zero CPU lag)
         var bg:Bitmap = MenuAssets.createCoverBitmap(MenuAssets.BG_STEEL_CAGE, this._w, this._h);
         bg.transform.colorTransform = new ColorTransform(0.24, 0.26, 0.34, 1, 0, 0, 0, 0);
         bg.cacheAsBitmap = true;
         this.addChild(bg);

         // Subtle crimson-tinted broadcast vertical wash
         var wash:Shape = new Shape();
         wash.graphics.beginFill(COL_OBSIDIAN, 0.52);
         wash.graphics.drawRect(0, 0, this._w, this._h);
         wash.graphics.endFill();
         wash.cacheAsBitmap = true;
         this.addChild(wash);

         // 2. Centered Two-Column Settings Panel
         var panelW:Number = Math.round(this._w * 0.74);
         var panelH:Number = Math.round(this._h * 0.78);
         var panelX:Number = Math.round((this._w - panelW) * 0.5);
         var panelY:Number = Math.round(this._h * 0.085);
         var headerH:Number = Math.round(panelH * 0.075);
         var leftW:Number = Math.round(panelW * 0.63);
         var rightW:Number = panelW - leftW;

         var panelBg:Shape = new Shape();
         var g:Graphics = panelBg.graphics;
         // Drop shadow rectangle
         g.beginFill(0x000000, 0.55);
         g.drawRect(panelX + 6, panelY + 8, panelW, panelH);
         g.endFill();
         // Main obsidian frame
         g.beginFill(COL_DESC_BG, 0.96);
         g.lineStyle(1, 0x2A2E3D, 0.9);
         g.drawRect(panelX, panelY, panelW, panelH);
         g.endFill();
         // Top slate header bar
         g.beginFill(COL_PANEL_HEADER, 1);
         g.lineStyle(0, 0, 0);
         g.drawRect(panelX, panelY, panelW, headerH);
         g.endFill();
         // Vertical divider between rows and description panel
         g.lineStyle(1, 0x262A38, 0.9);
         g.moveTo(panelX + leftW, panelY + headerH);
         g.lineTo(panelX + leftW, panelY + panelH);
         panelBg.cacheAsBitmap = true;
         this.addChild(panelBg);

         // Header title
         var hdrTf:TextField = this.makeText("GAME SETTINGS", Math.round(headerH * 0.52), COL_OFFWHITE, true, false, 2.2);
         hdrTf.x = panelX + Math.round((panelW - hdrTf.width) * 0.5);
         hdrTf.y = panelY + Math.round((headerH - hdrTf.height) * 0.5);
         this.addChild(hdrTf);

         // 3. Build 11 Setting Rows
         var defs:Array = [
            {id: "controls", label: "CONTROLS", desc: "Choose your active input method: Keyboard, Gamepad, or Touch controls."},
            {id: "team", label: "TEAM CONTROL", desc: "Control only your selected superstar or switch freely between tag-team partners."},
            {id: "cpu", label: "CPU LEVEL", desc: "Set AI intelligence from Very Easy up to LEGENDARY (adaptive reversals, feints, agile dodges & heel/feud limb targeting)."},
            {id: "length", label: "MATCH LENGTH", desc: "Scales superstar health pools and match pacing for quick bouts or epic main events."},
            {id: "speed", label: "GAME SPEED", desc: "Adjust simulation speed from 100% (classic 15fps feel) up to faster arcade pacing."},
            {id: "refs", label: "REFEREES", desc: "Toggle live ring referees who sprint to count pins (unless feuding with you)."},
            {id: "managers", label: "MANAGERS", desc: "Allow managers at ringside to distract officials and assist their clients."},
            {id: "interferences", label: "INTERFERENCES", desc: "Enable surprise run-ins and storyline interferences during matches."},
            {id: "entrances", label: "ENTRANCES", desc: "Play full superstar ring entrances and theme music before the bell."},
            {id: "music", label: "MUSIC VOLUME", desc: "Live volume for the seamless crossfading WWE 2K26 Menu Jukebox and entrance themes."},
            {id: "display", label: "DISPLAY SETTINGS", desc: "Open graphics, resolution, shadows, crowd density, and camera preferences."}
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

         // 4. Right-hand Contextual Description Panel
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

         // 5. Bottom-Left Prompt Bar + Bottom-Right Compact W 2K26 Mark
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

         // Crisp white active bar with Broadcast Crimson border (exact WWE 2K26 reference!)
         var bgActive:Shape = new Shape();
         bgActive.name = "bgActive";
         bgActive.graphics.beginFill(COL_OFFWHITE, 1);
         bgActive.graphics.lineStyle(2, COL_CRIMSON, 1);
         bgActive.graphics.drawRect(1, 1, w - 2, h - 2);
         bgActive.graphics.endFill();
         bgActive.visible = false;
         sp.addChild(bgActive);

         var fontSize:int = Math.max(11, Math.round(h * 0.42));
         var lblTf:TextField = this.makeText(String(def.label), fontSize, COL_MUTED, true, false, 1.0);
         lblTf.name = "lblTf";
         lblTf.x = Math.round(w * 0.045);
         lblTf.y = Math.round((h - lblTf.height) * 0.5);
         sp.addChild(lblTf);

         var arrowL:TextField = this.makeText("<", fontSize, COL_OBSIDIAN, true, false, 0);
         arrowL.name = "arrowL";
         arrowL.x = Math.round(w * 0.54);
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
            {key: "ESC", label: "BACK"},
            {key: "<  >", label: "ADJUST"},
            {key: "ENTER", label: "SELECT"}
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

         // Bottom-right compact W 2K26 badge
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
            var isDisplay:Boolean = (r.def.id == "display");
            r.arrowL.visible = active && !isDisplay;
            r.arrowR.visible = active && !isDisplay;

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
            if (id == "controls") txt = String(this._host.textControl[this._host.optControl]).toUpperCase();
            else if (id == "team") txt = String(this._host.textTagControl[this._host.optTagControl]).toUpperCase();
            else if (id == "cpu") txt = String(this._host.textLevel[this._host.optLevel]).toUpperCase();
            else if (id == "length") txt = String(this._host.textLength[this._host.optLength]).toUpperCase();
            else if (id == "speed") txt = (100 + (int(this._host.optFrameRate) - 15) * 10) + "%";
            else if (id == "refs") txt = String(this._host.textOnOff[this._host.optReferees]).toUpperCase();
            else if (id == "managers") txt = String(this._host.textOnOff[this._host.optManagers]).toUpperCase();
            else if (id == "interferences") txt = String(this._host.textOnOff[this._host.optIntruders]).toUpperCase();
            else if (id == "entrances") txt = String(this._host.textOnOff[this._host.optEntrances]).toUpperCase();
            else if (id == "music") txt = int(this._host.optMusicVol) + "%";
            else if (id == "display") txt = "OPEN  >";

            r.valTf.text = txt;
            var centerX:Number = r.w * 0.74;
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
         if (id == "display")
         {
            if (this._host.sProceed != null) this._host.sProceed.play();
            this._host.screen = 3;
            return;
         }

         if (id == "controls")
         {
            var maxC:int = (this._host.optGamepad >= 0) ? 4 : 1;
            this._host.optControl = this.wrapInt(int(this._host.optControl) + delta, 0, maxC);
            this._host.GamepadLogic();
         }
         else if (id == "team")
         {
            this._host.optTagControl = this.wrapInt(int(this._host.optTagControl) + delta, 0, 1);
         }
         else if (id == "cpu")
         {
            this._host.optLevel = this.clampInt(int(this._host.optLevel) + delta, 0, 6);
         }
         else if (id == "length")
         {
            this._host.optLength = this.clampInt(int(this._host.optLength) + delta, 1, 3);
         }
         else if (id == "speed")
         {
            this._host.optFrameRate = this.clampInt(int(this._host.optFrameRate) + delta, 15, 60);
         }
         else if (id == "refs")
         {
            this._host.optReferees = this.wrapInt(int(this._host.optReferees) + delta, 0, 1);
         }
         else if (id == "managers")
         {
            this._host.optManagers = this.wrapInt(int(this._host.optManagers) + delta, 0, 1);
         }
         else if (id == "interferences")
         {
            this._host.optIntruders = this.wrapInt(int(this._host.optIntruders) + delta, 0, 1);
         }
         else if (id == "entrances")
         {
            this._host.optEntrances = this.wrapInt(int(this._host.optEntrances) + delta, 0, 1);
         }
         else if (id == "music")
         {
            this._host.optMusicVol = this.clampInt(int(this._host.optMusicVol) + delta * 10, 0, 100);
            this._host.ChangeMusicVol(this._host.optMusicVol / 100);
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
            if (int(this._host.cUp) > 0)
            {
               this.selectRow(this._selectedIndex - 1, true);
               this._inputCooldown = 6;
            }
            else if (int(this._host.cDown) > 0)
            {
               this.selectRow(this._selectedIndex + 1, true);
               this._inputCooldown = 6;
            }
            else if (int(this._host.cLeft) > 0)
            {
               this.adjustSelected(-1);
               this._inputCooldown = 6;
            }
            else if (int(this._host.cRight) > 0)
            {
               this.adjustSelected(1);
               this._inputCooldown = 6;
            }
            else if (int(this._host.cAction) > 0)
            {
               this.adjustSelected(1);
               this._inputCooldown = 8;
            }
            else if (int(this._host.cExit) > 0)
            {
               this.goBack();
               this._inputCooldown = 10;
            }
         }
      }

      private function goBack():void
      {
         if (this._host.sBack != null) this._host.sBack.play();
         this._host.screen = 1;
      }

      private function onRowHover(e:MouseEvent):void
      {
         if (!this._active) return;
         var sp:Sprite = e.currentTarget as Sprite;
         if (!sp) return;
         var idx:int = int(sp.name.substr(4));
         if (idx != this._selectedIndex)
         {
            this.selectRow(idx, true);
         }
      }

      private function onRowClick(e:MouseEvent):void
      {
         if (!this._active || this._inputCooldown > 0) return;
         var sp:Sprite = e.currentTarget as Sprite;
         if (!sp) return;
         var idx:int = int(sp.name.substr(4));
         this.selectRow(idx, false);
         var localX:Number = e.localX;
         var r:Object = this._rows[idx];
         if (r.def.id == "display")
         {
            this.adjustSelected(1);
         }
         else if (localX < r.w * 0.72)
         {
            this.adjustSelected(-1);
         }
         else
         {
            this.adjustSelected(1);
         }
         this._inputCooldown = 5;
      }

      private function onKeyDown(e:KeyboardEvent):void
      {
         if (!this._active || this._inputCooldown > 0) return;
         if (e.keyCode == Keyboard.UP || e.keyCode == Keyboard.W)
         {
            this.selectRow(this._selectedIndex - 1, true);
            this._inputCooldown = 4;
         }
         else if (e.keyCode == Keyboard.DOWN || e.keyCode == Keyboard.S)
         {
            this.selectRow(this._selectedIndex + 1, true);
            this._inputCooldown = 4;
         }
         else if (e.keyCode == Keyboard.LEFT || e.keyCode == Keyboard.A)
         {
            this.adjustSelected(-1);
            this._inputCooldown = 4;
         }
         else if (e.keyCode == Keyboard.RIGHT || e.keyCode == Keyboard.D)
         {
            this.adjustSelected(1);
            this._inputCooldown = 4;
         }
         else if (e.keyCode == Keyboard.ENTER || e.keyCode == Keyboard.SPACE)
         {
            this.adjustSelected(1);
            this._inputCooldown = 6;
         }
         else if (e.keyCode == Keyboard.ESCAPE || e.keyCode == Keyboard.BACKSPACE)
         {
            this.goBack();
            this._inputCooldown = 8;
         }
      }

      public function destroy():void
      {
         this._active = false;
         if (this._host && this._host.stage != null)
         {
            this._host.stage.removeEventListener(KeyboardEvent.KEY_DOWN, this.onKeyDown);
            this._host.stage.frameRate = (this._host.optFrameRate > 0) ? int(this._host.optFrameRate) : 15;
         }
         if (this.parent != null)
         {
            this.parent.removeChild(this);
         }
      }
   }
}
