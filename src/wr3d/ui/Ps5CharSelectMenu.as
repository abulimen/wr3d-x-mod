package wr3d.ui
{
   import flash.display.Graphics;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.text.AntiAliasType;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;

   /**
    * Ground-up PS5 / WWE 2K26 Superstar Select screen (screen == 11, frame10).
    * Keeps WR3D's live 3D Flare3D wrestler model unobstructed on the right 44% of the viewport,
    * with a clean 2-column scrollable obsidian roster list on the left and a sleek tabular
    * Superstar Attribute card at bottom-right (zero muddy gold bars, zero cartoon emojis!).
    */
   public class Ps5CharSelectMenu extends Sprite
   {
      private static const COL_CRIMSON:uint = 0xE11924;
      private static const COL_OBSIDIAN:uint = 0x0A0B10;
      private static const COL_PANEL_BG:uint = 0x0F121B;
      private static const COL_ROW_EVEN:uint = 0x161A26;
      private static const COL_ROW_ODD:uint = 0x121520;
      private static const COL_BORDER:uint = 0x2B3246;
      private static const COL_OFFWHITE:uint = 0xF4F5F7;
      private static const COL_MUTED:uint = 0x9CA6B8;
      private static const COL_GOLD:uint = 0xEAB308;

      private var _host:Object;
      private var _w:Number;
      private var _h:Number;
      private var _active:Boolean;

      private var _fed:int;
      private var _rosterSize:int;
      private var _selectedIndex:int;
      private var _scrollRow:int;
      private var _visibleRows:int;
      private var _cols:int;

      private var _listContainer:Sprite;
      private var _cells:Array;
      private var _statNameTf:TextField;
      private var _statOvrTf:TextField;
      private var _statBars:Array;
      private var _statVals:Array;
      private var _input:Ps5KeyInput;

      public function Ps5CharSelectMenu(host:Object)
      {
         super();
         this._host = host;
         this._w = (host.screenWidth > 0) ? Number(host.screenWidth) : 600 * Number(host.resX);
         this._h = (host.screenHeight > 0) ? Number(host.screenHeight) : 400 * Number(host.resY);
         if (this._w < 600) this._w = 600;
         if (this._h < 400) this._h = 400;

         this._active = true;
         this._fed = int(host.fed);
         this._rosterSize = (host.fedSize && host.fedSize[this._fed]) ? int(host.fedSize[this._fed]) : 0;
         this._cols = 2;
         this._visibleRows = 10;
         this._scrollRow = 0;
         this._selectedIndex = (int(host.foc) >= 1 && int(host.foc) <= this._rosterSize) ? (int(host.foc) - 1) : 0;
         this._cells = [];
         this._statBars = [];
         this._statVals = [];

         this.buildUI();
         this.focusIndex(this._selectedIndex, false);
         this._input = new Ps5KeyInput(this._host.stage, this._host, this.onInputAction);
      }

      private function buildUI():void
      {
         var padX:Number = Math.round(this._w * 0.035);
         var topH:Number = Math.round(this._h * 0.125);
         var leftPanelW:Number = Math.round(this._w * 0.54);

         // 1. Top Broadcast Header Bar (leaves right 3D stage open below!)
         var topBar:Shape = new Shape();
         topBar.graphics.beginFill(COL_OBSIDIAN, 0.90);
         topBar.graphics.drawRect(0, 0, this._w, topH);
         topBar.graphics.endFill();
         topBar.graphics.beginFill(COL_CRIMSON, 1);
         topBar.graphics.drawRect(0, topH - 2, this._w, 2);
         topBar.graphics.endFill();
         topBar.cacheAsBitmap = true;
         this.addChild(topBar);

         // Brand logo cleanly fitted on top-left
         var fedLogo:MovieClip = new FedClip();
         fedLogo.gotoAndStop(this._fed);
         var lb:Rectangle = fedLogo.getBounds(fedLogo);
         var logoRightX:Number = padX;
         if (lb.width > 0 && lb.height > 0)
         {
            var sc:Number = Math.min((this._w * 0.12) / lb.width, (topH * 0.72) / lb.height);
            fedLogo.scaleX = sc;
            fedLogo.scaleY = sc;
            fedLogo.x = padX - lb.x * sc;
            fedLogo.y = topH * 0.5 - (lb.y + lb.height * 0.5) * sc;
            logoRightX = padX + lb.width * sc + 16;
         }
         this.addChild(fedLogo);

         var fName:String = (this._host.fedName && this._host.fedName[this._fed]) ? String(this._host.fedName[this._fed]) : "Roster";
         var titleTf:TextField = this.makeText(fName + "  (" + this._rosterSize + ")", Math.round(this._h * 0.032), COL_OFFWHITE, true, 0.3);
         titleTf.x = logoRightX;
         titleTf.y = Math.round((topH - titleTf.height) * 0.5);
         this.addChild(titleTf);

         // Top-right buttons: Switch Roster & Back
         var bw:Number = Math.round(this._w * 0.125);
         var bh:Number = Math.round(topH * 0.56);
         var btnY:Number = Math.round((topH - bh) * 0.5);
         var backBtn:Sprite = this.makePillButton("Back", Math.round(this._w * 0.095), bh, true);
         backBtn.x = this._w - padX - Math.round(this._w * 0.095);
         backBtn.y = btnY;
         backBtn.addEventListener(MouseEvent.CLICK, this.onBackClick, false, 0, true);
         this.addChild(backBtn);

         var rosterBtn:Sprite = this.makePillButton("Switch Roster", bw, bh, false);
         rosterBtn.x = backBtn.x - bw - 10;
         rosterBtn.y = btnY;
         rosterBtn.addEventListener(MouseEvent.CLICK, this.onSwitchRosterClick, false, 0, true);
         this.addChild(rosterBtn);

         // 2. Left 54% Obsidian Superstar Grid Panel (NEVER overlaps the 3D wrestler on the right!)
         var listTop:Number = topH + 16;
         var listH:Number = Math.round(this._h * 0.76);
         var panelBg:Shape = new Shape();
         panelBg.graphics.beginFill(COL_PANEL_BG, 0.90);
         panelBg.graphics.lineStyle(1, COL_BORDER, 0.8);
         panelBg.graphics.drawRoundRect(padX, listTop, leftPanelW, listH, 8, 8);
         panelBg.graphics.endFill();
         panelBg.cacheAsBitmap = true;
         this.addChild(panelBg);

         this._listContainer = new Sprite();
         this._listContainer.x = padX + 12;
         this._listContainer.y = listTop + 12;
         this.addChild(this._listContainer);

         var innerW:Number = leftPanelW - 24;
         var innerH:Number = listH - 24;
         var colGap:Number = 8;
         var rowGap:Number = 4;
         var cellW:Number = Math.floor((innerW - colGap * (this._cols - 1)) / this._cols);
         var cellH:Number = Math.floor((innerH - rowGap * (this._visibleRows - 1)) / this._visibleRows);

         for (var slot:int = 0; slot < this._visibleRows * this._cols; slot++)
         {
            var r:int = int(slot / this._cols);
            var c:int = slot % this._cols;
            var cell:Sprite = this.createCell(slot, c * (cellW + colGap), r * (cellH + rowGap), cellW, cellH);
            this._listContainer.addChild(cell);
            this._cells.push({
               sprite: cell,
               bgActive: cell.getChildByName("bgActive") as Shape,
               nameTf: cell.getChildByName("nameTf") as TextField,
               champBadge: cell.getChildByName("champBadge") as TextField,
               rosterIdx: -1
            });
         }

         // 3. Compact Superstar Attribute Card at Bottom-Right (cleanly below/beside 3D wrestler)
         this.buildStatsCard(padX + leftPanelW + 20, Math.round(this._h * 0.61), this._w - (padX * 2 + leftPanelW + 20), Math.round(this._h * 0.295));

         // 4. Bottom keycap legend
         this.buildPromptBar(padX, Math.round(this._h * 0.925));
      }

      private function createCell(slot:int, x:Number, y:Number, w:Number, h:Number):Sprite
      {
         var sp:Sprite = new Sprite();
         sp.x = x;
         sp.y = y;
         sp.buttonMode = true;
         sp.mouseChildren = false;
         sp.name = "cell_" + slot;

         var bgBase:Shape = new Shape();
         bgBase.graphics.beginFill((int(slot / 2) % 2 == 0) ? COL_ROW_EVEN : COL_ROW_ODD, 0.94);
         bgBase.graphics.drawRoundRect(0, 0, w, h, 4, 4);
         bgBase.graphics.endFill();
         sp.addChild(bgBase);

         var bgActive:Shape = new Shape();
         bgActive.name = "bgActive";
         bgActive.graphics.beginFill(COL_OFFWHITE, 1);
         bgActive.graphics.lineStyle(2, COL_CRIMSON, 1);
         bgActive.graphics.drawRoundRect(0, 0, w, h, 4, 4);
         bgActive.graphics.endFill();
         bgActive.visible = false;
         sp.addChild(bgActive);

         var fSize:int = Math.max(11, Math.round(h * 0.44));
         var nameTf:TextField = this.makeText("", fSize, COL_OFFWHITE, true, 0.2);
         nameTf.name = "nameTf";
         nameTf.x = 10;
         nameTf.y = Math.round((h - nameTf.height) * 0.5);
         sp.addChild(nameTf);

         var champBadge:TextField = this.makeText("C", Math.max(10, fSize - 2), COL_GOLD, true, 0);
         champBadge.name = "champBadge";
         champBadge.x = w - 20;
         champBadge.y = Math.round((h - champBadge.height) * 0.5);
         champBadge.visible = false;
         sp.addChild(champBadge);

         sp.addEventListener(MouseEvent.MOUSE_OVER, this.onCellHover, false, 0, true);
         sp.addEventListener(MouseEvent.CLICK, this.onCellClick, false, 0, true);
         return sp;
      }

      private function buildStatsCard(x:Number, y:Number, w:Number, h:Number):void
      {
         var card:Sprite = new Sprite();
         card.x = x;
         card.y = y;

         var bg:Shape = new Shape();
         bg.graphics.beginFill(COL_PANEL_BG, 0.90);
         bg.graphics.lineStyle(1, COL_BORDER, 0.85);
         bg.graphics.drawRoundRect(0, 0, w, h, 8, 8);
         bg.graphics.endFill();
         bg.graphics.beginFill(COL_CRIMSON, 1);
         bg.graphics.lineStyle(0, 0, 0);
         bg.graphics.drawRect(1, 1, w - 2, 3);
         bg.graphics.endFill();
         card.addChild(bg);

         var pad:Number = 14;
         this._statNameTf = this.makeText("", Math.round(this._h * 0.028), COL_OFFWHITE, true, 0.2);
         this._statNameTf.x = pad;
         this._statNameTf.y = 10;
         card.addChild(this._statNameTf);

         this._statOvrTf = this.makeText("", Math.round(this._h * 0.028), COL_CRIMSON, true, 0.4);
         this._statOvrTf.y = 10;
         card.addChild(this._statOvrTf);

         var labels:Array = ["POP", "STR", "SKL", "AGI", "STA", "TGH"];
         var startY:Number = Math.round(h * 0.26);
         var rowH:Number = Math.floor((h - startY - 10) / labels.length);
         var barX:Number = pad + 42;
         var barW:Number = w - barX - 46;

         for (var i:int = 0; i < labels.length; i++)
         {
            var ry:Number = startY + i * rowH;
            var lTf:TextField = this.makeText(labels[i], Math.max(10, Math.round(rowH * 0.62)), COL_MUTED, true, 0.5);
            lTf.x = pad;
            lTf.y = ry;
            card.addChild(lTf);

            var track:Shape = new Shape();
            track.graphics.beginFill(0x232838, 1);
            track.graphics.drawRoundRect(barX, ry + Math.round(rowH * 0.3), barW, 5, 2, 2);
            track.graphics.endFill();
            card.addChild(track);

            var fill:Shape = new Shape();
            fill.x = barX;
            fill.y = ry + Math.round(rowH * 0.3);
            card.addChild(fill);
            this._statBars.push({shape: fill, maxW: barW});

            var vTf:TextField = this.makeText("0", Math.max(10, Math.round(rowH * 0.62)), COL_OFFWHITE, true, 0.2);
            vTf.x = barX + barW + 10;
            vTf.y = ry;
            card.addChild(vTf);
            this._statVals.push(vTf);
         }

         this.addChild(card);
      }

      private function makePillButton(label:String, w:Number, h:Number, crimsonBorder:Boolean):Sprite
      {
         var sp:Sprite = new Sprite();
         sp.buttonMode = true;
         sp.mouseChildren = false;
         var bg:Shape = new Shape();
         bg.graphics.beginFill(COL_PANEL_BG, 0.94);
         bg.graphics.lineStyle(1.5, crimsonBorder ? COL_CRIMSON : COL_BORDER, 0.95);
         bg.graphics.drawRoundRect(0, 0, w, h, 6, 6);
         bg.graphics.endFill();
         sp.addChild(bg);
         var tf:TextField = this.makeText(label, Math.round(this._h * 0.020), COL_OFFWHITE, true, 0.3);
         tf.x = Math.round((w - tf.width) * 0.5);
         tf.y = Math.round((h - tf.height) * 0.5);
         sp.addChild(tf);
         return sp;
      }

      private function buildPromptBar(leftX:Number, yPos:Number):void
      {
         var bar:Sprite = new Sprite();
         var items:Array = [
            {k: "Arrows", l: "Browse"},
            {k: "Enter", l: "Select Superstar"},
            {k: "F", l: "Switch Roster"},
            {k: "Esc", l: "Back"}
         ];
         var cx:Number = leftX;
         var fSize:int = Math.round(this._h * 0.018);
         for (var i:int = 0; i < items.length; i++)
         {
            var it:Object = items[i];
            var kTf:TextField = this.makeText(it.k, Math.max(10, fSize - 2), COL_OBSIDIAN, true, 0.2);
            var bw:Number = kTf.width + 12;
            var bh:Number = kTf.height + 4;
            var pill:Shape = new Shape();
            pill.graphics.beginFill(COL_OFFWHITE, 0.9);
            pill.graphics.drawRoundRect(cx, yPos, bw, bh, 4, 4);
            pill.graphics.endFill();
            bar.addChild(pill);
            kTf.x = cx + 6;
            kTf.y = yPos + 2;
            bar.addChild(kTf);
            var lTf:TextField = this.makeText(it.l, fSize, COL_MUTED, false, 0.2);
            lTf.x = cx + bw + 7;
            lTf.y = yPos + 2;
            bar.addChild(lTf);
            cx = lTf.x + lTf.width + Math.round(this._w * 0.022);
         }
         bar.cacheAsBitmap = true;
         this.addChild(bar);
      }

      private function makeText(str:String, size:int, color:uint, bold:Boolean, letterSpacing:Number):TextField
      {
         var tf:TextField = new TextField();
         tf.selectable = false;
         tf.mouseEnabled = false;
         tf.antiAliasType = AntiAliasType.ADVANCED;
         tf.autoSize = TextFieldAutoSize.LEFT;
         var fmt:TextFormat = new TextFormat("_sans", size, color, bold, false);
         fmt.letterSpacing = letterSpacing;
         tf.defaultTextFormat = fmt;
         tf.text = str;
         return tf;
      }

      private function focusIndex(idx:int, playSfx:Boolean):void
      {
         if (this._rosterSize <= 0) return;
         if (idx < 0) idx = this._rosterSize - 1;
         if (idx >= this._rosterSize) idx = 0;

         var changed:Boolean = (idx != this._selectedIndex);
         this._selectedIndex = idx;
         this._host.foc = idx + 1;

         // Keep selected row visible in scrollable window
         var selRow:int = int(idx / this._cols);
         if (selRow < this._scrollRow) this._scrollRow = selRow;
         if (selRow >= this._scrollRow + this._visibleRows) this._scrollRow = selRow - this._visibleRows + 1;

         this.renderGrid();
         var charId:int = int(this._host.fedRoster[this._fed][idx + 1]);
         this.updateStats(charId);

         if (this._host.UpdateProfilePortrait != null && charId > 0)
         {
            this._host.UpdateProfilePortrait(1, charId);
         }
         if (changed && playSfx && this._host.sBrowse != null)
         {
            this._host.sBrowse.play();
         }
      }

      private function renderGrid():void
      {
         var startSlot:int = this._scrollRow * this._cols;
         for (var i:int = 0; i < this._cells.length; i++)
         {
            var cell:Object = this._cells[i];
            var rIdx:int = startSlot + i;
            if (rIdx >= this._rosterSize)
            {
               cell.sprite.visible = false;
               cell.rosterIdx = -1;
               continue;
            }
            cell.sprite.visible = true;
            cell.rosterIdx = rIdx;
            var charId:int = int(this._host.fedRoster[this._fed][rIdx + 1]);
            var active:Boolean = (rIdx == this._selectedIndex);
            cell.bgActive.visible = active;

            var nm:String = (this._host.charName && this._host.charName[charId]) ? String(this._host.charName[charId]) : "";
            cell.nameTf.text = nm;
            var fmt:TextFormat = cell.nameTf.getTextFormat();
            fmt.color = active ? COL_OBSIDIAN : COL_OFFWHITE;
            cell.nameTf.setTextFormat(fmt);

            var isChamp:Boolean = (this._host.TitleHolder != null && int(this._host.TitleHolder(charId)) > 0);
            cell.champBadge.visible = isChamp;
         }
      }

      private function updateStats(charId:int):void
      {
         if (charId <= 0 || !this._host.charStat || !this._host.charStat[charId]) return;
         var nm:String = String(this._host.charName[charId]);
         this._statNameTf.text = nm;

         var sum:int = 0;
         for (var i:int = 0; i < 6; i++)
         {
            var v:int = int(this._host.charStat[charId][i + 1]);
            sum += v;
            var barObj:Object = this._statBars[i];
            var fill:Shape = barObj.shape as Shape;
            fill.graphics.clear();
            var col:uint = (v >= 85) ? COL_CRIMSON : 0xD4DCE8;
            fill.graphics.beginFill(col, 1);
            fill.graphics.drawRoundRect(0, 0, Math.max(2, Math.round(barObj.maxW * (Math.min(100, v) / 100))), 5, 2, 2);
            fill.graphics.endFill();
            (this._statVals[i] as TextField).text = String(v);
         }
         var ovr:int = Math.round(sum / 6);
         this._statOvrTf.text = "OVR " + ovr;
         this._statOvrTf.x = this._statBars[0].maxW + 42 + 14 + 34 - this._statOvrTf.width;
      }

      private function selectCurrent():void
      {
         if (this._selectedIndex < 0 || this._selectedIndex >= this._rosterSize) return;
         var charId:int = int(this._host.fedRoster[this._fed][this._selectedIndex + 1]);
         if (charId > 0)
         {
            this._host.SelectCharacter(charId);
         }
      }

      private function goBack():void
      {
         if (this._host.sBack != null) this._host.sBack.play();
         if (this._host.screenAgenda == 2) this._host.screen = 14;
         else if (this._host.screenAgenda == 7) { this._host.cueChar[this._host.matchCastSlot] = 0; this._host.screen = 14; }
         else if (this._host.screenAgenda == 4) this._host.screen = 60;
         else if (this._host.screenAgenda == 5 || this._host.screenAgenda == 8 || (this._host.screenAgenda == 1 && this._host.gamMode == 2)) this._host.screen = 20;
         else this._host.screen = 10;
      }

      private function onInputAction(act:String):void
      {
         if (!this._active) return;
         if (act == "left") this.focusIndex(this._selectedIndex - 1, true);
         else if (act == "right") this.focusIndex(this._selectedIndex + 1, true);
         else if (act == "up") this.focusIndex(this._selectedIndex - this._cols, true);
         else if (act == "down") this.focusIndex(this._selectedIndex + this._cols, true);
         else if (act == "select") this.selectCurrent();
         else if (act == "back") this.goBack();
         else if (act == "roster")
         {
            if (this._host.sBack != null) this._host.sBack.play();
            this._host.screen = 10;
         }
      }

      public function tick():void
      {
         if (!this._active) return;
         this._input.tick();
      }

      private function onCellHover(e:MouseEvent):void
      {
         if (!this._active) return;
         var slot:int = int((e.currentTarget as Sprite).name.substr(5));
         var rIdx:int = int(this._cells[slot].rosterIdx);
         if (rIdx >= 0 && rIdx != this._selectedIndex)
         {
            this.focusIndex(rIdx, true);
         }
      }

      private function onCellClick(e:MouseEvent):void
      {
         if (!this._active) return;
         var slot:int = int((e.currentTarget as Sprite).name.substr(5));
         var rIdx:int = int(this._cells[slot].rosterIdx);
         if (rIdx >= 0)
         {
            this._selectedIndex = rIdx;
            this.selectCurrent();
         }
      }

      private function onBackClick(e:MouseEvent):void
      {
         if (!this._active) return;
         this.goBack();
      }

      private function onSwitchRosterClick(e:MouseEvent):void
      {
         if (!this._active) return;
         if (this._host.sBack != null) this._host.sBack.play();
         this._host.screen = 10;
      }

      public function destroy():void
      {
         this._active = false;
         if (this._input != null) this._input.destroy();
         if (this.parent != null) this.parent.removeChild(this);
      }
   }
}
