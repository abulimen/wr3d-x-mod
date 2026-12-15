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
    * WWE 2K26 Broadcast-Style Superstar Select screen (screen == 11, frame10).
    * Sharp broadcast geometry, tabular OVR on every superstar row, real ChampIcon
    * belt badges (no "C"), exact Championship title banner on the right-hand card,
    * and calm standing preview (single brief basic gesture on focus, no taunt loops).
    */
   public class Ps5CharSelectMenu extends Sprite
   {
      private static const COL_CRIMSON:uint = 0xE11924;
      private static const COL_OBSIDIAN:uint = 0x0A0B10;
      private static const COL_HEADER:uint = 0x1E222E;
      private static const COL_PANEL:uint = 0x0E1018;
      private static const COL_ROW_A:uint = 0x151824;
      private static const COL_ROW_B:uint = 0x11141E;
      private static const COL_OFFWHITE:uint = 0xF4F5F7;
      private static const COL_MUTED:uint = 0x9CA7BA;
      private static const COL_GOLD:uint = 0xF5B324;

      private var _host:Object;
      private var _w:Number;
      private var _h:Number;
      private var _active:Boolean;

      private var _fed:int;
      private var _rosterSize:int;
      private var _cols:int;
      private var _visibleRows:int;
      private var _scrollRow:int;
      private var _selectedIndex:int;

      private var _cells:Array;
      private var _scrollThumb:Shape;
      private var _scrollTrackX:Number;
      private var _scrollTrackY:Number;
      private var _scrollTrackH:Number;

      // Bottom-right Superstar Attribute + Championship Card
      private var _statNameTf:TextField;
      private var _statOvrTf:TextField;
      private var _titleBannerBg:Shape;
      private var _titleBannerTf:TextField;
      private var _statBars:Array;
      private var _statVals:Array;
      private var _statBarMaxW:Number;
      private var _cardX:Number;
      private var _cardW:Number;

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
         var padX:Number = Math.round(this._w * 0.032);
         var topH:Number = Math.round(this._h * 0.115);
         var footH:Number = Math.round(this._h * 0.075);

         // 1. Sharp Top Broadcast Header Bar
         var topBar:Shape = new Shape();
         topBar.graphics.beginFill(COL_OBSIDIAN, 0.94);
         topBar.graphics.drawRect(0, 0, this._w, topH);
         topBar.graphics.endFill();
         topBar.graphics.beginFill(COL_CRIMSON, 1);
         topBar.graphics.drawRect(0, topH - 2, this._w, 2);
         topBar.graphics.endFill();
         topBar.cacheAsBitmap = true;
         this.addChild(topBar);

         var fedLogo:MovieClip = new FedClip();
         fedLogo.gotoAndStop(this._fed);
         var lb:Rectangle = fedLogo.getBounds(fedLogo);
         var logoRightX:Number = padX;
         if (lb.width > 0 && lb.height > 0)
         {
            var sc:Number = Math.min((this._w * 0.11) / lb.width, (topH * 0.68) / lb.height);
            fedLogo.scaleX = sc;
            fedLogo.scaleY = sc;
            fedLogo.x = padX - lb.x * sc;
            fedLogo.y = topH * 0.5 - (lb.y + lb.height * 0.5) * sc;
            logoRightX = padX + lb.width * sc + 16;
         }
         this.addChild(fedLogo);

         var fName:String = (this._host.fedName && this._host.fedName[this._fed]) ? String(this._host.fedName[this._fed]).toUpperCase() : "ROSTER";
         var titleTf:TextField = this.makeText(fName, Math.max(14, Math.round(topH * 0.36)), COL_OFFWHITE, true, 1.2);
         titleTf.x = logoRightX;
         titleTf.y = Math.round((topH - titleTf.textHeight) * 0.5) - 2;
         this.addChild(titleTf);

         var countTf:TextField = this.makeText(this._rosterSize + " SUPERSTARS", Math.max(10, Math.round(topH * 0.22)), COL_MUTED, true, 1.2);
         countTf.x = titleTf.x + titleTf.textWidth + 18;
         countTf.y = Math.round((topH - countTf.textHeight) * 0.5) - 1;
         this.addChild(countTf);

         var btnH:Number = Math.round(topH * 0.52);
         var btnY:Number = Math.round((topH - btnH) * 0.5);
         var backW:Number = Math.round(this._w * 0.095);
         var switchW:Number = Math.round(this._w * 0.145);

         var backBtn:Sprite = this.makeActionBtn("BACK", backW, btnH, true);
         backBtn.x = this._w - padX - backW;
         backBtn.y = btnY;
         backBtn.addEventListener(MouseEvent.CLICK, this.onBackClick, false, 0, true);
         this.addChild(backBtn);

         var rosterBtn:Sprite = this.makeActionBtn("SWITCH ROSTER", switchW, btnH, false);
         rosterBtn.x = backBtn.x - switchW - 10;
         rosterBtn.y = btnY;
         rosterBtn.addEventListener(MouseEvent.CLICK, this.onSwitchRosterClick, false, 0, true);
         this.addChild(rosterBtn);

         // 2. Left 55% Sharp Broadcast Roster Table (with OVR + real Belt Icons!)
         var panelX:Number = padX;
         var panelY:Number = topH + 14;
         var panelW:Number = Math.round(this._w * 0.555);
         var panelH:Number = (this._h - footH - 14) - panelY;
         var hdrH:Number = Math.round(this._h * 0.048);

         var panelBg:Shape = new Shape();
         var pg:Graphics = panelBg.graphics;
         pg.beginFill(COL_PANEL, 0.94);
         pg.lineStyle(1, 0x2A3042, 0.9);
         pg.drawRect(panelX, panelY, panelW, panelH);
         pg.endFill();
         pg.beginFill(COL_HEADER, 1);
         pg.lineStyle(0, 0, 0);
         pg.drawRect(panelX, panelY, panelW, hdrH);
         pg.endFill();
         panelBg.cacheAsBitmap = true;
         this.addChild(panelBg);

         var hdrTf:TextField = this.makeText("SELECT SUPERSTAR", Math.max(10, Math.round(hdrH * 0.44)), COL_OFFWHITE, true, 1.8);
         hdrTf.x = panelX + 14;
         hdrTf.y = panelY + Math.round((hdrH - hdrTf.textHeight) * 0.5) - 2;
         this.addChild(hdrTf);

         var ovrHdr:TextField = this.makeText("OVR", Math.max(9, Math.round(hdrH * 0.38)), COL_MUTED, true, 1.2);
         ovrHdr.x = panelX + panelW - ovrHdr.textWidth - 22;
         ovrHdr.y = panelY + Math.round((hdrH - ovrHdr.textHeight) * 0.5) - 2;
         this.addChild(ovrHdr);

         var innerPad:Number = 8;
         var gridX:Number = panelX + innerPad;
         var gridY:Number = panelY + hdrH + 6;
         var gridW:Number = panelW - innerPad * 2 - 10;
         var gridH:Number = (panelY + panelH - 6) - gridY;
         var colGap:Number = 6;
         var cellW:Number = Math.floor((gridW - colGap) / this._cols);
         var cellH:Number = Math.floor(gridH / this._visibleRows);
         var nameFont:int = Math.max(11, Math.min(14, Math.round(cellH * 0.43)));
         var ovrFont:int = Math.max(10, Math.min(13, Math.round(cellH * 0.40)));

         for (var r:int = 0; r < this._visibleRows; r++)
         {
            for (var c:int = 0; c < this._cols; c++)
            {
               var slot:int = r * this._cols + c;
               var sp:Sprite = new Sprite();
               sp.name = "cell_" + slot;
               sp.buttonMode = true;
               sp.mouseChildren = false;
               sp.x = gridX + c * (cellW + colGap);
               sp.y = gridY + r * cellH;

               var rowH:Number = cellH - 2;
               var bgNorm:Shape = new Shape();
               bgNorm.graphics.beginFill((r % 2 == 0) ? COL_ROW_A : COL_ROW_B, 0.96);
               bgNorm.graphics.drawRect(0, 0, cellW, rowH);
               bgNorm.graphics.endFill();
               sp.addChild(bgNorm);

               var bgAct:Shape = new Shape();
               bgAct.graphics.beginFill(COL_OFFWHITE, 1);
               bgAct.graphics.drawRect(0, 0, cellW, rowH);
               bgAct.graphics.endFill();
               bgAct.graphics.beginFill(COL_CRIMSON, 1);
               bgAct.graphics.drawRect(0, 0, cellW, 2);
               bgAct.graphics.drawRect(0, rowH - 2, cellW, 2);
               bgAct.graphics.endFill();
               bgAct.visible = false;
               sp.addChild(bgAct);

               var nTf:TextField = new TextField();
               nTf.selectable = false;
               nTf.mouseEnabled = false;
               nTf.antiAliasType = AntiAliasType.ADVANCED;
               nTf.autoSize = TextFieldAutoSize.NONE;
               nTf.x = 10;
               sp.addChild(nTf);

               // Real Championship Belt icon container (supports single or double champions!)
               var beltLayer:Sprite = new Sprite();
               beltLayer.mouseEnabled = false;
               beltLayer.mouseChildren = false;
               sp.addChild(beltLayer);

               // Tabular OVR score on right of every row
               var ovrTf:TextField = this.makeText("85", ovrFont, COL_MUTED, true, 0.3);
               ovrTf.y = Math.round((rowH - ovrTf.textHeight) * 0.5) - 2;
               sp.addChild(ovrTf);

               sp.addEventListener(MouseEvent.MOUSE_OVER, this.onCellHover, false, 0, true);
               sp.addEventListener(MouseEvent.CLICK, this.onCellClick, false, 0, true);
               this.addChild(sp);

               this._cells.push({
                  sprite: sp,
                  bgAct: bgAct,
                  nameTf: nTf,
                  beltLayer: beltLayer,
                  ovrTf: ovrTf,
                  w: cellW,
                  rowH: rowH,
                  baseFont: nameFont,
                  rosterIdx: -1
               });
            }
         }

         this._scrollTrackX = panelX + panelW - 7;
         this._scrollTrackY = gridY;
         this._scrollTrackH = gridH - 2;
         var sTrack:Shape = new Shape();
         sTrack.graphics.beginFill(0xFFFFFF, 0.08);
         sTrack.graphics.drawRect(this._scrollTrackX, this._scrollTrackY, 3, this._scrollTrackH);
         sTrack.graphics.endFill();
         this.addChild(sTrack);
         this._scrollThumb = new Shape();
         this.addChild(this._scrollThumb);

         // 3. Bottom-Right Sharp Superstar Attribute + Championship Card
         this._cardW = Math.round(this._w * 0.36);
         var cardH:Number = Math.round(this._h * 0.31);
         this._cardX = this._w - padX - this._cardW;
         var cardY:Number = (this._h - footH - 14) - cardH;

         var cardBg:Shape = new Shape();
         cardBg.graphics.beginFill(COL_OBSIDIAN, 0.92);
         cardBg.graphics.lineStyle(1, 0x2A3042, 0.9);
         cardBg.graphics.drawRect(this._cardX, cardY, this._cardW, cardH);
         cardBg.graphics.endFill();
         cardBg.graphics.beginFill(COL_CRIMSON, 1);
         cardBg.graphics.lineStyle(0, 0, 0);
         cardBg.graphics.drawRect(this._cardX, cardY, this._cardW, 3);
         cardBg.graphics.endFill();
         cardBg.cacheAsBitmap = true;
         this.addChild(cardBg);

         this._statNameTf = this.makeText("SUPERSTAR", Math.max(13, Math.round(cardH * 0.125)), COL_OFFWHITE, true, 0.4);
         this._statNameTf.x = this._cardX + 14;
         this._statNameTf.y = cardY + 9;
         this.addChild(this._statNameTf);

         this._statOvrTf = this.makeText("OVR 85", Math.max(13, Math.round(cardH * 0.125)), COL_CRIMSON, true, 0.6);
         this._statOvrTf.y = cardY + 9;
         this.addChild(this._statOvrTf);

         // Gold Championship Title Banner (shows exact title(s) held!)
         var bannerY:Number = cardY + Math.round(cardH * 0.23);
         var bannerH:Number = Math.max(18, Math.round(cardH * 0.135));
         this._titleBannerBg = new Shape();
         this._titleBannerBg.graphics.beginFill(COL_GOLD, 0.16);
         this._titleBannerBg.graphics.lineStyle(1, COL_GOLD, 0.75);
         this._titleBannerBg.graphics.drawRect(this._cardX + 12, bannerY, this._cardW - 24, bannerH);
         this._titleBannerBg.graphics.endFill();
         this._titleBannerBg.visible = false;
         this.addChild(this._titleBannerBg);

         this._titleBannerTf = this.makeText("", Math.max(9, Math.round(bannerH * 0.56)), COL_GOLD, true, 0.8);
         this._titleBannerTf.x = this._cardX + 18;
         this._titleBannerTf.y = bannerY + Math.round((bannerH - this._titleBannerTf.textHeight) * 0.5) - 2;
         this._titleBannerTf.visible = false;
         this.addChild(this._titleBannerTf);

         var statLabels:Array = ["POP", "STR", "SKL", "AGI", "STA", "TGH"];
         var sTop:Number = bannerY + bannerH + 7;
         var sStep:Number = Math.floor((cardY + cardH - 8 - sTop) / statLabels.length);
         var barX:Number = this._cardX + 54;
         this._statBarMaxW = this._cardW - 102;
         var sFont:int = Math.max(9, Math.round(sStep * 0.68));

         for (var si:int = 0; si < statLabels.length; si++)
         {
            var sy:Number = sTop + si * sStep;
            var sl:TextField = this.makeText(statLabels[si], sFont, COL_MUTED, true, 0.8);
            sl.x = this._cardX + 14;
            sl.y = sy + Math.round((sStep - sl.textHeight) * 0.5) - 2;
            this.addChild(sl);

            var track:Shape = new Shape();
            track.graphics.beginFill(0xFFFFFF, 0.10);
            track.graphics.drawRect(barX, sy + Math.round(sStep * 0.5) - 2, this._statBarMaxW, 5);
            track.graphics.endFill();
            this.addChild(track);

            var fill:Shape = new Shape();
            fill.x = barX;
            fill.y = sy + Math.round(sStep * 0.5) - 2;
            this.addChild(fill);
            this._statBars.push(fill);

            var sv:TextField = this.makeText("80", sFont, COL_OFFWHITE, true, 0.4);
            sv.x = barX + this._statBarMaxW + 10;
            sv.y = sy + Math.round((sStep - sv.textHeight) * 0.5) - 2;
            this.addChild(sv);
            this._statVals.push(sv);
         }

         this.buildFooterBar(padX, this._h - footH, footH);
      }

      private function makeActionBtn(label:String, w:Number, h:Number, primary:Boolean):Sprite
      {
         var sp:Sprite = new Sprite();
         sp.buttonMode = true;
         sp.mouseChildren = false;
         var bg:Shape = new Shape();
         bg.graphics.beginFill(primary ? COL_CRIMSON : COL_HEADER, 0.96);
         bg.graphics.lineStyle(1, primary ? COL_CRIMSON : 0x3A4258, 1);
         bg.graphics.drawRect(0, 0, w, h);
         bg.graphics.endFill();
         sp.addChild(bg);
         var tf:TextField = this.makeText(label, Math.max(10, Math.round(h * 0.40)), COL_OFFWHITE, true, 1.0);
         tf.x = Math.round((w - tf.textWidth) * 0.5) - 2;
         tf.y = Math.round((h - tf.textHeight) * 0.5) - 2;
         sp.addChild(tf);
         return sp;
      }

      private function buildFooterBar(leftX:Number, yTop:Number, footH:Number):void
      {
         var bar:Sprite = new Sprite();
         var bg:Shape = new Shape();
         bg.graphics.beginFill(COL_OBSIDIAN, 0.92);
         bg.graphics.drawRect(0, yTop, this._w, footH);
         bg.graphics.endFill();
         bg.graphics.beginFill(0xFFFFFF, 0.08);
         bg.graphics.drawRect(0, yTop, this._w, 1);
         bg.graphics.endFill();
         bar.addChild(bg);

         var prompts:Array = [
            {key: "ARROWS", label: "BROWSE"},
            {key: "ENTER", label: "SELECT"},
            {key: "F", label: "SWITCH ROSTER"},
            {key: "ESC", label: "BACK"}
         ];
         var cx:Number = leftX;
         var fSize:int = Math.max(10, Math.round(footH * 0.34));
         var pillH:Number = Math.round(footH * 0.54);
         var pillY:Number = yTop + Math.round((footH - pillH) * 0.5);

         for (var i:int = 0; i < prompts.length; i++)
         {
            var p:Object = prompts[i];
            var kTf:TextField = this.makeText(p.key, Math.max(9, fSize - 1), COL_OBSIDIAN, true, 0.6);
            var kw:Number = Math.max(22, Math.round(kTf.textWidth + 14));
            var kBg:Shape = new Shape();
            kBg.graphics.beginFill(COL_OFFWHITE, 0.95);
            kBg.graphics.drawRect(cx, pillY, kw, pillH);
            kBg.graphics.endFill();
            bar.addChild(kBg);

            kTf.x = Math.round(cx + (kw - kTf.textWidth) * 0.5) - 2;
            kTf.y = Math.round(pillY + (pillH - kTf.textHeight) * 0.5) - 2;
            bar.addChild(kTf);

            var lTf:TextField = this.makeText(p.label, fSize, COL_OFFWHITE, true, 1.0);
            lTf.x = cx + kw + 8;
            lTf.y = Math.round(pillY + (pillH - lTf.textHeight) * 0.5) - 2;
            bar.addChild(lTf);

            cx = lTf.x + lTf.textWidth + 24;
         }
         bar.cacheAsBitmap = true;
         this.addChild(bar);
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

      /**
       * Returns list of ChampIcon frame numbers (1=World, 2=Midcard, 3/4=Tag, 5=GM) held by charId.
       */
      private function getHeldBeltFrames(charId:int):Array
      {
         var out:Array = [];
         if (this._host.fedChamp && this._host.fedChamp[this._fed])
         {
            for (var b:int = 1; b <= 4; b++)
            {
               if (int(this._host.fedChamp[this._fed][b]) == charId)
               {
                  out.push(b);
               }
            }
         }
         if (this._host.fedBooker && int(this._host.fedBooker[this._fed]) == charId)
         {
            out.push(5);
         }
         return out;
      }

      private function getHeldTitlesLabel(charId:int):String
      {
         var titles:Array = [];
         if (this._host.fedChamp && this._host.fedChamp[this._fed])
         {
            if (int(this._host.fedChamp[this._fed][1]) == charId)
            {
               var b1:String = (this._host.fedBeltName && this._host.fedBeltName[this._fed] && this._host.fedBeltName[this._fed][1]) ? String(this._host.fedBeltName[this._fed][1]) : "World";
               titles.push(b1 + " Champion");
            }
            if (int(this._host.fedChamp[this._fed][2]) == charId)
            {
               var b2:String = (this._host.fedBeltName && this._host.fedBeltName[this._fed] && this._host.fedBeltName[this._fed][2]) ? String(this._host.fedBeltName[this._fed][2]) : "Midcard";
               titles.push(b2 + " Champion");
            }
            if (int(this._host.fedChamp[this._fed][3]) == charId || int(this._host.fedChamp[this._fed][4]) == charId)
            {
               titles.push("Tag Team Champion");
            }
         }
         if (this._host.fedBooker && int(this._host.fedBooker[this._fed]) == charId)
         {
            titles.push("General Manager");
         }
         return titles.join("  •  ").toUpperCase();
      }

      private function computeOvr(charId:int):int
      {
         var sum:int = 0;
         for (var s:int = 1; s <= 6; s++)
         {
            sum += this.safeStat(this._host.charStat, charId, s);
         }
         return Math.round(sum / 6);
      }

      private function renderVisibleCells():void
      {
         var totalRows:int = Math.ceil(this._rosterSize / this._cols);
         var maxScroll:int = Math.max(0, totalRows - this._visibleRows);
         if (this._scrollRow > maxScroll) this._scrollRow = maxScroll;
         if (this._scrollRow < 0) this._scrollRow = 0;

         for (var i:int = 0; i < this._cells.length; i++)
         {
            var cell:Object = this._cells[i];
            var rIdx:int = this._scrollRow * this._cols + i;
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
            cell.bgAct.visible = active;

            // 1. Tabular OVR on far right
            var ovr:int = this.computeOvr(charId);
            var ovrTf:TextField = cell.ovrTf as TextField;
            ovrTf.text = String(ovr);
            var oFmt:TextFormat = ovrTf.getTextFormat();
            oFmt.color = active ? COL_OBSIDIAN : ((ovr >= 90) ? COL_GOLD : ((ovr >= 80) ? COL_OFFWHITE : COL_MUTED));
            ovrTf.setTextFormat(oFmt);
            ovrTf.x = cell.w - ovrTf.textWidth - 10;
            ovrTf.y = Math.round((cell.rowH - ovrTf.textHeight) * 0.5) - 2;

            // 2. Miniature real Championship Belt Icons left of OVR (no "C"!)
            var beltLayer:Sprite = cell.beltLayer as Sprite;
            while (beltLayer.numChildren > 0) beltLayer.removeChildAt(0);
            var belts:Array = this.getHeldBeltFrames(charId);
            var rightCursor:Number = ovrTf.x - 6;
            for (var bi:int = belts.length - 1; bi >= 0; bi--)
            {
               var bClip:MovieClip = new ChampIcon();
               bClip.gotoAndStop(int(belts[bi]));
               var bb:Rectangle = bClip.getBounds(bClip);
               if (bb.width > 0 && bb.height > 0)
               {
                  var bScale:Number = Math.min(26 / bb.width, (cell.rowH * 0.68) / bb.height);
                  bClip.scaleX = bScale;
                  bClip.scaleY = bScale;
                  var bw:Number = bb.width * bScale;
                  bClip.x = rightCursor - bw - bb.x * bScale;
                  bClip.y = cell.rowH * 0.5 - (bb.y + bb.height * 0.5) * bScale;
                  beltLayer.addChild(bClip);
                  rightCursor -= (bw + 4);
               }
            }

            // 3. Superstar Name fitted cleanly with guaranteed clearance from belts & OVR
            var cName:String = (this._host.charName && this._host.charName[charId]) ? String(this._host.charName[charId]) : ("Wrestler " + charId);
            var maxW:Number = Math.max(40, rightCursor - 16);
            var tf:TextField = cell.nameTf as TextField;
            var fSize:int = int(cell.baseFont);
            var fmt:TextFormat = new TextFormat("_sans", fSize, active ? COL_OBSIDIAN : COL_OFFWHITE, true);
            fmt.letterSpacing = 0.2;
            tf.defaultTextFormat = fmt;
            tf.text = cName;
            tf.setTextFormat(fmt);

            while (tf.textWidth + 6 > maxW && fSize > 9)
            {
               fSize--;
               fmt.size = fSize;
               tf.setTextFormat(fmt);
            }
            tf.width = maxW + 6;
            tf.height = tf.textHeight + 6;
            tf.y = Math.round((cell.rowH - tf.textHeight) * 0.5) - 2;
         }

         this._scrollThumb.graphics.clear();
         if (totalRows > this._visibleRows && maxScroll > 0)
         {
            var thumbH:Number = Math.max(24, this._scrollTrackH * (this._visibleRows / totalRows));
            var thumbY:Number = this._scrollTrackY + (this._scrollTrackH - thumbH) * (this._scrollRow / maxScroll);
            this._scrollThumb.graphics.beginFill(COL_CRIMSON, 1);
            this._scrollThumb.graphics.drawRect(this._scrollTrackX, thumbY, 3, thumbH);
            this._scrollThumb.graphics.endFill();
         }
      }

      private function updateStatsCard(charId:int):void
      {
         var name:String = (this._host.charName && this._host.charName[charId]) ? String(this._host.charName[charId]) : "SUPERSTAR";
         this._statNameTf.text = name.toUpperCase();

         var stats:Array = [
            this.safeStat(this._host.charStat, charId, 1),
            this.safeStat(this._host.charStat, charId, 2),
            this.safeStat(this._host.charStat, charId, 3),
            this.safeStat(this._host.charStat, charId, 4),
            this.safeStat(this._host.charStat, charId, 5),
            this.safeStat(this._host.charStat, charId, 6)
         ];
         var sum:int = 0;
         for (var i:int = 0; i < stats.length; i++)
         {
            var v:int = int(stats[i]);
            sum += v;
            var fill:Shape = this._statBars[i] as Shape;
            fill.graphics.clear();
            var col:uint = (v >= 90) ? COL_GOLD : ((v >= 80) ? COL_CRIMSON : 0xCBD5E1);
            fill.graphics.beginFill(col, 1);
            fill.graphics.drawRect(0, 0, Math.max(3, this._statBarMaxW * (v / 100)), 5);
            fill.graphics.endFill();
            (this._statVals[i] as TextField).text = String(v);
         }
         var ovr:int = Math.round(sum / stats.length);
         this._statOvrTf.text = "OVR " + ovr;
         this._statOvrTf.x = (this._cardX + this._cardW) - this._statOvrTf.textWidth - 16;

         // Championship Title Banner (shows exact title(s) held!)
         var titleStr:String = this.getHeldTitlesLabel(charId);
         if (titleStr.length > 0)
         {
            this._titleBannerBg.visible = true;
            this._titleBannerTf.visible = true;
            this._titleBannerTf.scaleX = 1;
            this._titleBannerTf.text = titleStr;
            var maxBannerW:Number = this._cardW - 36;
            if (this._titleBannerTf.textWidth + 6 > maxBannerW && maxBannerW > 40)
            {
               this._titleBannerTf.scaleX = maxBannerW / (this._titleBannerTf.textWidth + 6);
            }
         }
         else
         {
            this._titleBannerBg.visible = false;
            this._titleBannerTf.visible = false;
         }
      }

      private function safeStat(arr:*, charId:int, statIdx:int):int
      {
         if (!arr || !arr[charId]) return 70;
         var v:int = int(arr[charId][statIdx]);
         if (v < 0) v = 0;
         if (v > 100) v = 100;
         return v;
      }

      private function focusIndex(idx:int, playSfx:Boolean):void
      {
         if (this._rosterSize <= 0) return;
         if (idx < 0) idx = 0;
         if (idx >= this._rosterSize) idx = this._rosterSize - 1;
         var changed:Boolean = (idx != this._selectedIndex);
         this._selectedIndex = idx;
         this._host.foc = idx + 1;

         var row:int = Math.floor(idx / this._cols);
         if (row < this._scrollRow) this._scrollRow = row;
         else if (row >= this._scrollRow + this._visibleRows) this._scrollRow = row - this._visibleRows + 1;

         this.renderVisibleCells();
         var charId:int = int(this._host.fedRoster[this._fed][idx + 1]);
         this.updateStatsCard(charId);

         if (this._host.screenLoaded > 100 && this._host.pModel && this._host.pModel[1] != null)
         {
            this._host.UpdateProfilePortrait(1, charId);
            // Reset anim timer so wrestler performs ONE brief basic gesture and then stands composed
            this._host.pAnim[1] = 0;
            this._host.pAnimTim[1] = 0;
         }
         if (changed && playSfx && this._host.sBrowse != null)
         {
            this._host.sBrowse.play();
         }
      }

      private function selectCurrent():void
      {
         if (this._rosterSize <= 0) return;
         var charId:int = int(this._host.fedRoster[this._fed][this._selectedIndex + 1]);
         this._host.SelectCharacter(charId);
      }

      private function goBack():void
      {
         if (this._host.sBack != null) this._host.sBack.play();
         if (this._host.screenAgenda == 2) this._host.screen = 14;
         else if (this._host.screenAgenda == 7)
         {
            this._host.cueChar[this._host.matchCastSlot] = 0;
            this._host.screen = 14;
         }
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
         if (rIdx >= 0 && rIdx != this._selectedIndex) this.focusIndex(rIdx, true);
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

      private function onSwitchRosterClick(e:MouseEvent):void
      {
         if (!this._active) return;
         if (this._host.sBack != null) this._host.sBack.play();
         this._host.screen = 10;
      }

      private function onBackClick(e:MouseEvent):void
      {
         if (!this._active) return;
         this.goBack();
      }

      public function destroy():void
      {
         this._active = false;
         if (this._input != null)
         {
            this._input.destroy();
            this._input = null;
         }
         if (this.parent != null) this.parent.removeChild(this);
      }
   }
}
