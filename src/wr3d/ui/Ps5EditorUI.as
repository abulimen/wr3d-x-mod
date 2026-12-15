package wr3d.ui
{
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.AntiAliasType;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;

   /**
    * Ground-up PS5 / WWE 2K26 Superstar Creator UI (screen == 60, frame20).
    * Completely replaces all legacy WR3D gold bars, cartoon arrows, raw RGB bars,
    * and floating Comic Sans text across every Editor page (Overview, Profile,
    * Attributes, Gestures, Costumes, Attire Parts, RGB Sliders, Moves, Relationships,
    * Entrance, and Alphabet Picker) with a machined double-bezel right-hand inspector
    * while leaving the left 46% completely open for the live 3D spotlight wrestler(s).
    */
   public class Ps5EditorUI extends Sprite
   {
      private static const COL_CRIMSON:uint = 0xE11924;
      private static const COL_OBSIDIAN:uint = 0x0A0B10;
      private static const COL_BEZEL:uint = 0x181C29;
      private static const COL_CORE:uint = 0x0C0F18;
      private static const COL_ROW_EVEN:uint = 0x141825;
      private static const COL_ROW_ODD:uint = 0x10141F;
      private static const COL_PILL:uint = 0x1C2132;
      private static const COL_OFFWHITE:uint = 0xF4F5F7;
      private static const COL_MUTED:uint = 0x9BA6B8;
      private static const COL_GOLD:uint = 0xF59E0B;
      private static const COL_EMERALD:uint = 0x22C55E;

      private var _host:Object;
      private var _w:Number;
      private var _h:Number;
      private var _active:Boolean;

      // Panel geometry
      private var _panelX:Number;
      private var _panelY:Number;
      private var _panelW:Number;
      private var _panelH:Number;
      private var _innerX:Number;
      private var _innerW:Number;
      private var _contentTop:Number;
      private var _contentBottom:Number;

      // Persistent chrome
      private var _headerTitle:TextField;
      private var _charNameTag:TextField;
      private var _warningTf:TextField;
      private var _costBadge:Sprite;
      private var _costTf:TextField;
      private var _contentLayer:Sprite;

      // Dynamic page cache
      private var _lastPage:int;
      private var _lastBoxCount:int;
      private var _rows:Array;       // [{boxIdx, sprite, bgAct, lblTf, valTf, arrowL, arrowR, barFill, isAction, isPrimary, w, h, x, y}]
      private var _sliders:Array;    // [{idx(1..3), sprite, trackBg, fill, thumb, valTf, activeGlow, trackX, trackW}]
      private var _swatch:Shape;
      private var _copyBar:Sprite;

      // Alphabet picker state (screenPage == -1)
      private var _alphaRows:Array;
      private var _alphaVisible:int;
      private var _alphaScroll:int;
      private var _alphaThumb:Shape;
      private var _alphaTrackX:Number;
      private var _alphaTrackY:Number;
      private var _alphaTrackH:Number;

      // Pending actions consumed cleanly inside EditScreen
      private var _pendingBox:int;
      private var _pendingDir:int;
      private var _pendingBack:Boolean;
      private var _pendingAlphaSelect:Boolean;
      private var _pendingCopyArrow:int;
      private var _draggingSlider:int;

      private var _input:Ps5KeyInput;

      public function Ps5EditorUI(host:Object)
      {
         super();
         this._host = host;
         this._w = (host.screenWidth > 0) ? Number(host.screenWidth) : 600 * Number(host.resX);
         this._h = (host.screenHeight > 0) ? Number(host.screenHeight) : 400 * Number(host.resY);
         if (this._w < 600) this._w = 600;
         if (this._h < 400) this._h = 400;

         this._active = true;
         this._lastPage = -999;
         this._lastBoxCount = -1;
         this._rows = [];
         this._sliders = [];
         this._alphaRows = [];
         this._alphaVisible = 11;
         this._alphaScroll = 0;

         this._pendingBox = 0;
         this._pendingDir = 0;
         this._pendingBack = false;
         this._pendingAlphaSelect = false;
         this._pendingCopyArrow = 0;
         this._draggingSlider = 0;

         this.buildChrome();
         this.visible = false; // Stay hidden behind MatchLoader until 3D spotlight wrestler is ready
         this._input = new Ps5KeyInput(this._host.stage, this._host, this.onInputAction, false, false);
         if (this._host.stage != null)
         {
            this._host.stage.addEventListener(MouseEvent.MOUSE_MOVE, this.onStageMouseMove, false, 0, true);
            this._host.stage.addEventListener(MouseEvent.MOUSE_UP, this.onStageMouseUp, false, 0, true);
         }
      }

      private function buildChrome():void
      {
         // 1. Top-Left Floating Back Pill (leaves left 46% 3D stage unobstructed)
         var padX:Number = Math.round(this._w * 0.03);
         var topY:Number = Math.round(this._h * 0.042);
         var backW:Number = Math.round(this._w * 0.125);
         var backH:Number = Math.round(this._h * 0.052);
         var backBtn:Sprite = new Sprite();
         backBtn.buttonMode = true;
         backBtn.mouseChildren = false;
         backBtn.x = padX;
         backBtn.y = topY;
         var bBg:Shape = new Shape();
         bBg.graphics.beginFill(COL_BEZEL, 0.90);
         bBg.graphics.lineStyle(1, 0xFFFFFF, 0.14);
         bBg.graphics.drawRoundRect(0, 0, backW, backH, backH * 0.5, backH * 0.5);
         bBg.graphics.endFill();
         backBtn.addChild(bBg);

         var escDot:Shape = new Shape();
         escDot.graphics.beginFill(COL_CRIMSON, 1);
         escDot.graphics.drawRoundRect(6, 5, Math.round(backH * 0.95), backH - 10, (backH - 10) * 0.5, (backH - 10) * 0.5);
         escDot.graphics.endFill();
         backBtn.addChild(escDot);

         var escTf:TextField = this.makeText("ESC", Math.max(9, Math.round(backH * 0.36)), COL_OFFWHITE, true, 0.4);
         escTf.x = 6 + Math.round((backH * 0.95 - escTf.width) * 0.5);
         escTf.y = Math.round((backH - escTf.height) * 0.5);
         backBtn.addChild(escTf);

         var bkTf:TextField = this.makeText("BACK", Math.max(10, Math.round(backH * 0.40)), COL_OFFWHITE, true, 1.0);
         bkTf.x = Math.round(backH * 0.95 + 16);
         bkTf.y = Math.round((backH - bkTf.height) * 0.5);
         backBtn.addChild(bkTf);

         backBtn.addEventListener(MouseEvent.CLICK, this.onBackClick, false, 0, true);
         this.addChild(backBtn);

         // Optional Career Cost Pill (bottom-left)
         this._costBadge = new Sprite();
         this._costBadge.x = padX;
         this._costBadge.y = Math.round(this._h * 0.86);
         this._costBadge.visible = false;
         var cBg:Shape = new Shape();
         cBg.graphics.beginFill(COL_BEZEL, 0.92);
         cBg.graphics.lineStyle(1, COL_GOLD, 0.5);
         cBg.graphics.drawRoundRect(0, 0, Math.round(this._w * 0.18), Math.round(this._h * 0.055), 8, 8);
         cBg.graphics.endFill();
         this._costBadge.addChild(cBg);
         this._costTf = this.makeText("", Math.max(11, Math.round(this._h * 0.022)), COL_GOLD, true, 0.6);
         this._costTf.x = 12;
         this._costTf.y = Math.round((this._h * 0.055 - this._costTf.height) * 0.5);
         this._costBadge.addChild(this._costTf);
         this.addChild(this._costBadge);

         // 2. Right-Hand Double-Bezel Machined Obsidian Inspector Panel
         this._panelX = Math.round(this._w * 0.465);
         this._panelY = Math.round(this._h * 0.042);
         this._panelW = Math.round(this._w * 0.505);
         this._panelH = Math.round(this._h * 0.865);

         var bezel:Shape = new Shape();
         var g:Graphics = bezel.graphics;
         // Subtle outer elevation shadow
         g.beginFill(0x000000, 0.45);
         g.drawRoundRect(this._panelX + 4, this._panelY + 6, this._panelW, this._panelH, 16, 16);
         g.endFill();
         // Outer machined bezel
         g.beginFill(COL_BEZEL, 0.93);
         g.lineStyle(1, 0xFFFFFF, 0.12);
         g.drawRoundRect(this._panelX, this._panelY, this._panelW, this._panelH, 16, 16);
         g.endFill();
         // Concentric inner obsidian core
         g.beginFill(COL_CORE, 0.97);
         g.lineStyle(1, 0xFFFFFF, 0.05);
         g.drawRoundRect(this._panelX + 6, this._panelY + 6, this._panelW - 12, this._panelH - 12, 11, 11);
         g.endFill();
         bezel.cacheAsBitmap = true;
         this.addChild(bezel);

         this._innerX = this._panelX + 20;
         this._innerW = this._panelW - 40;
         var hdrY:Number = this._panelY + 18;

         // Header inside panel
         var accent:Shape = new Shape();
         accent.graphics.beginFill(COL_CRIMSON, 1);
         accent.graphics.drawRoundRect(this._innerX, hdrY + 2, 4, Math.round(this._h * 0.052), 2, 2);
         accent.graphics.endFill();
         this.addChild(accent);

         var eyeTf:TextField = this.makeText("SUPERSTAR CREATOR", Math.max(9, Math.round(this._h * 0.0135)), COL_CRIMSON, true, 1.8);
         eyeTf.x = this._innerX + 12;
         eyeTf.y = hdrY;
         this.addChild(eyeTf);

         this._headerTitle = this.makeText("Overview", Math.round(this._h * 0.032), COL_OFFWHITE, true, 0.3);
         this._headerTitle.x = this._innerX + 12;
         this._headerTitle.y = hdrY + Math.round(this._h * 0.017);
         this.addChild(this._headerTitle);

         this._charNameTag = this.makeText("", Math.max(10, Math.round(this._h * 0.018)), COL_MUTED, true, 0.5);
         this._charNameTag.y = hdrY + Math.round(this._h * 0.024);
         this.addChild(this._charNameTag);

         var divY:Number = hdrY + Math.round(this._h * 0.068);
         var div:Shape = new Shape();
         div.graphics.beginFill(0xFFFFFF, 0.08);
         div.graphics.drawRect(this._innerX, divY, this._innerW, 1);
         div.graphics.endFill();
         this.addChild(div);

         this._contentTop = divY + 12;
         this._contentBottom = this._panelY + this._panelH - 18;

         this._contentLayer = new Sprite();
         this.addChild(this._contentLayer);

         // Contract / notice warning bar below panel if needed
         this._warningTf = this.makeText("", Math.max(10, Math.round(this._h * 0.016)), COL_CRIMSON, true, 0.4);
         this._warningTf.y = Math.round(this._h * 0.935);
         this._warningTf.visible = false;
         this.addChild(this._warningTf);

         // Bottom console prompt bar (aligned under inspector)
         this.buildPromptBar(this._panelX, Math.round(this._h * 0.932));
      }

      private function buildPromptBar(leftX:Number, yPos:Number):void
      {
         var bar:Sprite = new Sprite();
         var prompts:Array = [
            {key: "^ v", label: "NAV"},
            {key: "< >", label: "ADJUST"},
            {key: "ENTER", label: "SELECT"},
            {key: "ESC", label: "BACK"}
         ];
         var cx:Number = leftX;
         var fSize:int = Math.max(9, Math.round(this._h * 0.0165));
         for (var i:int = 0; i < prompts.length; i++)
         {
            var p:Object = prompts[i];
            var bTf:TextField = this.makeText(p.key, Math.max(8, fSize - 2), COL_OBSIDIAN, true, 0.5);
            var bw:Number = bTf.width + 10;
            var bh:Number = bTf.height + 3;
            var pill:Shape = new Shape();
            pill.graphics.beginFill(COL_OFFWHITE, 0.90);
            pill.graphics.drawRoundRect(cx, yPos, bw, bh, 4, 4);
            pill.graphics.endFill();
            bar.addChild(pill);
            bTf.x = cx + 5;
            bTf.y = yPos + 1;
            bar.addChild(bTf);
            var lTf:TextField = this.makeText(p.label, fSize, COL_OFFWHITE, true, 0.8);
            lTf.x = cx + bw + 6;
            lTf.y = yPos + 1;
            bar.addChild(lTf);
            cx = lTf.x + lTf.width + Math.round(this._w * 0.018);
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

      private function getSectionTitle(page:int):String
      {
         if (page == 0) return "Superstar Overview";
         if (page == 110) return "Profile";
         if (page == 120) return "Attributes";
         if (page == 130) return "Gestures";
         if (page == 140) return "Attire Slots";
         if (page == 141) return "Attire Parts";
         if (page == 150) return "Moveset";
         if (page == 151) return "Standing Attacks";
         if (page == 152) return "Aerial & Crush";
         if (page == 153) return "Front Grapples";
         if (page == 154) return "Power & Special";
         if (page == 155) return "Rear Grapples";
         if (page == 156) return "Aerial & Corner";
         if (page == 157) return "Ground Moves";
         if (page == 160) return "Relationships";
         if (page == 170) return "Entrance";
         if (page == -1) return "Select Option";
         if (page == 18) return "Attire — Hair";
         if (page == 3) return "Attire — Face";
         if (page == 2) return "Attire — Body";
         if (page == 8) return "Attire — Right Shoulder";
         if (page == 11) return "Attire — Left Shoulder";
         if (page == 9) return "Attire — Right Forearm";
         if (page == 12) return "Attire — Left Forearm";
         if (page == 1) return "Attire — Upper Legs";
         if (page == 5) return "Attire — Lower Legs";
         return "Customize";
      }

      private function cleanLabel(raw:String):String
      {
         if (raw == "<<< Save <<<") return "Save Changes";
         if (raw == ">>> Test >>>") return "Test Entrance";
         return raw;
      }

      private function hasRGBSliders(page:int):Boolean
      {
         return (page >= 1 && page <= int(this._host.no_limbs));
      }

      private function rebuildPageContent():void
      {
         while (this._contentLayer.numChildren > 0)
         {
            this._contentLayer.removeChildAt(0);
         }
         this._rows = [];
         this._sliders = [];
         this._alphaRows = [];
         this._swatch = null;
         this._copyBar = null;

         var page:int = int(this._host.screenPage);
         var count:int = int(this._host.no_boxes);
         this._lastPage = page;
         this._lastBoxCount = count;
         this._headerTitle.text = this.getSectionTitle(page);

         var availH:Number = this._contentBottom - this._contentTop;

         // MODE 1: Scrollable Alphabet Move / Relationship Picker (screenPage == -1)
         if (page == -1)
         {
            this.buildAlphabetList(availH);
            return;
         }

         var curY:Number = this._contentTop;

         // Optional RGB Color Tinting Card at top of Costume Part pages
         if (this.hasRGBSliders(page))
         {
            curY = this.buildRgbCard(curY);
         }

         if (count <= 0) return;

         // Reserve space for Quick Copy bar on Costumes page (140)
         var bottomReserve:Number = (page == 140) ? Math.round(this._h * 0.12) : 0;
         var rowsAvailH:Number = (this._contentBottom - bottomReserve) - curY;

         // Group boxes into visual lines (detect paired 2-column buttons sharing menuY)
         var lines:Array = [];
         var i:int = 1;
         while (i <= count)
         {
            if (i < count && Math.abs(Number(this._host.menuY[i]) - Number(this._host.menuY[i + 1])) < 4)
            {
               lines.push([i, i + 1]);
               i += 2;
            }
            else
            {
               lines.push([i]);
               i += 1;
            }
         }

         var lineCount:int = lines.length;
         var gapY:Number = Math.min(8, Math.max(4, Math.floor(rowsAvailH * 0.02)));
         var rowH:Number = Math.min(Math.round(this._h * 0.088), Math.floor((rowsAvailH - gapY * (lineCount - 1)) / Math.max(1, lineCount)));
         if (rowH < 24) rowH = 24;

         // Center vertically if few items (like Costumes 3 slots)
         var totalUsedH:Number = lineCount * rowH + (lineCount - 1) * gapY;
         if (totalUsedH < rowsAvailH * 0.72)
         {
            curY += Math.round((rowsAvailH - totalUsedH) * 0.30);
         }

         var colGap:Number = 10;
         for (var li:int = 0; li < lineCount; li++)
         {
            var group:Array = lines[li];
            var isPair:Boolean = (group.length == 2);
            var cellW:Number = isPair ? Math.floor((this._innerW - colGap) / 2) : this._innerW;
            for (var gi:int = 0; gi < group.length; gi++)
            {
               var boxIdx:int = int(group[gi]);
               var rx:Number = this._innerX + gi * (cellW + colGap);
               var ry:Number = curY + li * (rowH + gapY);
               this.createRowItem(boxIdx, rx, ry, cellW, rowH, li);
            }
         }

         if (page == 140)
         {
            this.buildCostumeCopyBar(this._contentBottom - bottomReserve + 8);
         }
      }

      private function buildRgbCard(startY:Number):Number
      {
         var cardH:Number = Math.round(this._h * 0.22);
         var bg:Shape = new Shape();
         bg.graphics.beginFill(COL_ROW_EVEN, 0.92);
         bg.graphics.lineStyle(1, 0xFFFFFF, 0.08);
         bg.graphics.drawRoundRect(this._innerX, startY, this._innerW, cardH, 10, 10);
         bg.graphics.endFill();
         this._contentLayer.addChild(bg);

         var titleTf:TextField = this.makeText("COLOR TINT", Math.max(9, Math.round(this._h * 0.014)), COL_MUTED, true, 1.5);
         titleTf.x = this._innerX + 14;
         titleTf.y = startY + 8;
         this._contentLayer.addChild(titleTf);

         // Live color swatch preview pill on top-right of tint card
         this._swatch = new Shape();
         this._swatch.x = this._innerX + this._innerW - 58;
         this._swatch.y = startY + 7;
         this._contentLayer.addChild(this._swatch);

         var channels:Array = [
            {idx: 1, lbl: "R", col: 0xEF4444},
            {idx: 2, lbl: "G", col: 0x22C55E},
            {idx: 3, lbl: "B", col: 0x3B82F6}
         ];
         var sTop:Number = startY + Math.round(cardH * 0.25);
         var sStep:Number = Math.round((cardH * 0.70) / 3);
         var trackX:Number = this._innerX + 38;
         var trackW:Number = this._innerW - 102;

         for (var ci:int = 0; ci < 3; ci++)
         {
            var ch:Object = channels[ci];
            var sy:Number = sTop + ci * sStep;

            var sp:Sprite = new Sprite();
            sp.name = "sld_" + ch.idx;
            sp.buttonMode = true;
            sp.x = this._innerX + 8;
            sp.y = sy;

            var hitBg:Shape = new Shape();
            hitBg.graphics.beginFill(0xFFFFFF, 0.001);
            hitBg.graphics.drawRect(0, 0, this._innerW - 16, sStep);
            hitBg.graphics.endFill();
            sp.addChild(hitBg);

            var activeGlow:Shape = new Shape();
            activeGlow.graphics.beginFill(0xFFFFFF, 0.08);
            activeGlow.graphics.lineStyle(1, COL_CRIMSON, 0.9);
            activeGlow.graphics.drawRoundRect(0, 0, this._innerW - 16, sStep - 2, 5, 5);
            activeGlow.graphics.endFill();
            activeGlow.visible = false;
            sp.addChild(activeGlow);

            var lTf:TextField = this.makeText(ch.lbl, Math.max(10, Math.round(sStep * 0.50)), ch.col, true, 0);
            lTf.x = 8;
            lTf.y = Math.round((sStep - lTf.height) * 0.5);
            sp.addChild(lTf);

            var localTrackX:Number = 30;
            var trackBg:Shape = new Shape();
            trackBg.graphics.beginFill(0x090B12, 0.95);
            trackBg.graphics.drawRoundRect(localTrackX, Math.round(sStep * 0.5) - 3, trackW, 6, 3, 3);
            trackBg.graphics.endFill();
            sp.addChild(trackBg);

            var fill:Shape = new Shape();
            sp.addChild(fill);

            var thumb:Shape = new Shape();
            thumb.graphics.beginFill(COL_OFFWHITE, 1);
            thumb.graphics.lineStyle(2, ch.col, 1);
            thumb.graphics.drawCircle(0, 0, 6);
            thumb.graphics.endFill();
            thumb.y = Math.round(sStep * 0.5);
            sp.addChild(thumb);

            var vTf:TextField = this.makeText("100%", Math.max(10, Math.round(sStep * 0.45)), COL_OFFWHITE, true, 0.3);
            vTf.x = localTrackX + trackW + 10;
            vTf.y = Math.round((sStep - vTf.height) * 0.5);
            sp.addChild(vTf);

            sp.addEventListener(MouseEvent.MOUSE_DOWN, this.onSliderDown, false, 0, true);
            this._contentLayer.addChild(sp);

            this._sliders.push({
               idx: ch.idx,
               col: ch.col,
               sprite: sp,
               activeGlow: activeGlow,
               fill: fill,
               thumb: thumb,
               valTf: vTf,
               localTrackX: localTrackX,
               trackW: trackW,
               midY: Math.round(sStep * 0.5)
            });
         }

         return startY + cardH + 10;
      }

      private function createRowItem(boxIdx:int, rx:Number, ry:Number, rw:Number, rh:Number, lineIdx:int):void
      {
         var rawTitle:String = (this._host.menuTitle && this._host.menuTitle[boxIdx]) ? String(this._host.menuTitle[boxIdx]) : "";
         var label:String = this.cleanLabel(rawTitle);
         var mType:int = (this._host.menuType && this._host.menuType[boxIdx]) ? int(this._host.menuType[boxIdx]) : 1;
         var isAction:Boolean = (mType == 1);
         var isPrimary:Boolean = (rawTitle == "<<< Save <<<" || rawTitle == ">>> Test >>>" || rawTitle == "Update");

         var sp:Sprite = new Sprite();
         sp.name = "edr_" + boxIdx;
         sp.buttonMode = true;
         sp.mouseChildren = false;
         sp.x = rx;
         sp.y = ry;

         // Idle background
         var bgNorm:Shape = new Shape();
         if (isPrimary)
         {
            bgNorm.graphics.beginFill(COL_CRIMSON, 0.92);
            bgNorm.graphics.lineStyle(1, 0xFFFFFF, 0.20);
            bgNorm.graphics.drawRoundRect(0, 0, rw, rh, 8, 8);
            bgNorm.graphics.endFill();
         }
         else
         {
            bgNorm.graphics.beginFill((lineIdx % 2 == 0) ? COL_ROW_EVEN : COL_ROW_ODD, 0.94);
            bgNorm.graphics.lineStyle(1, 0xFFFFFF, 0.06);
            bgNorm.graphics.drawRoundRect(0, 0, rw, rh, 7, 7);
            bgNorm.graphics.endFill();
         }
         sp.addChild(bgNorm);

         // Focused background (WWE 2K26 crisp white row + crimson left indicator)
         var bgAct:Shape = new Shape();
         bgAct.graphics.beginFill(COL_OFFWHITE, 1);
         bgAct.graphics.drawRoundRect(0, 0, rw, rh, 7, 7);
         bgAct.graphics.endFill();
         bgAct.graphics.beginFill(COL_CRIMSON, 1);
         bgAct.graphics.drawRect(0, 0, 5, rh);
         bgAct.graphics.endFill();
         bgAct.visible = false;
         sp.addChild(bgAct);

         // Optional Attribute Bar fill (for Attributes screenPage == 120)
         var barFill:Shape = new Shape();
         sp.addChild(barFill);

         var fontSize:int = Math.max(11, Math.min(18, Math.round(rh * 0.42)));
         var lblTf:TextField = this.makeText(label, fontSize, isPrimary ? COL_OFFWHITE : COL_MUTED, true, 0.4);
         lblTf.x = 16;
         lblTf.y = Math.round((rh - lblTf.height) * 0.5);
         sp.addChild(lblTf);

         var valTf:TextField = this.makeText("", fontSize, COL_OFFWHITE, true, 0.4);
         valTf.y = Math.round((rh - valTf.height) * 0.5);
         sp.addChild(valTf);

         // Button-in-Button trailing circle chevron for action buttons OR < > arrows for value rows
         var arrowL:TextField = this.makeText("<", fontSize, COL_OBSIDIAN, true, 0);
         arrowL.x = Math.round(rw * 0.52);
         arrowL.y = Math.round((rh - arrowL.height) * 0.5);
         arrowL.visible = false;
         sp.addChild(arrowL);

         var arrowR:TextField = this.makeText(">", fontSize, COL_OBSIDIAN, true, 0);
         arrowR.x = rw - 22;
         arrowR.y = Math.round((rh - arrowR.height) * 0.5);
         arrowR.visible = false;
         sp.addChild(arrowR);

         var chevCircle:Shape = null;
         var chevTf:TextField = null;
         if (isAction)
         {
            var cr:Number = Math.max(9, Math.round(rh * 0.28));
            chevCircle = new Shape();
            chevCircle.graphics.beginFill(isPrimary ? 0x000000 : 0xFFFFFF, isPrimary ? 0.22 : 0.08);
            chevCircle.graphics.drawCircle(rw - cr - 12, rh * 0.5, cr);
            chevCircle.graphics.endFill();
            sp.addChild(chevCircle);

            chevTf = this.makeText(">", Math.max(10, Math.round(cr * 1.15)), COL_OFFWHITE, true, 0);
            chevTf.x = Math.round(rw - cr - 12 - chevTf.width * 0.5);
            chevTf.y = Math.round(rh * 0.5 - chevTf.height * 0.5);
            sp.addChild(chevTf);
         }

         sp.addEventListener(MouseEvent.MOUSE_OVER, this.onRowHover, false, 0, true);
         sp.addEventListener(MouseEvent.CLICK, this.onRowClick, false, 0, true);
         this._contentLayer.addChild(sp);

         this._rows.push({
            boxIdx: boxIdx,
            sprite: sp,
            bgAct: bgAct,
            lblTf: lblTf,
            valTf: valTf,
            arrowL: arrowL,
            arrowR: arrowR,
            chevTf: chevTf,
            barFill: barFill,
            isAction: isAction,
            isPrimary: isPrimary,
            w: rw,
            h: rh,
            x: rx,
            y: ry
         });
      }

      private function buildCostumeCopyBar(yPos:Number):void
      {
         this._copyBar = new Sprite();
         var lbl:TextField = this.makeText("QUICK COPY ATTIRE", Math.max(9, Math.round(this._h * 0.0135)), COL_MUTED, true, 1.4);
         lbl.x = this._innerX;
         lbl.y = yPos;
         this._copyBar.addChild(lbl);

         var items:Array = [
            {arrow: 1, text: "Wrestling -> Casual"},
            {arrow: 2, text: "Casual -> Wrestling"},
            {arrow: 3, text: "Casual -> Referee"}
         ];
         var gap:Number = 8;
         var bw:Number = Math.floor((this._innerW - gap * 2) / 3);
         var bh:Number = Math.round(this._h * 0.048);
         var by:Number = yPos + 18;

         for (var i:int = 0; i < 3; i++)
         {
            var it:Object = items[i];
            var btn:Sprite = new Sprite();
            btn.name = "cpy_" + it.arrow;
            btn.buttonMode = true;
            btn.mouseChildren = false;
            btn.x = this._innerX + i * (bw + gap);
            btn.y = by;

            var bg:Shape = new Shape();
            bg.graphics.beginFill(COL_PILL, 0.94);
            bg.graphics.lineStyle(1, 0xFFFFFF, 0.12);
            bg.graphics.drawRoundRect(0, 0, bw, bh, 6, 6);
            bg.graphics.endFill();
            btn.addChild(bg);

            var tf:TextField = this.makeText(it.text, Math.max(9, Math.round(bh * 0.38)), COL_OFFWHITE, true, 0.2);
            if (tf.width > bw - 10) tf.scaleX = (bw - 10) / tf.width;
            tf.x = Math.round((bw - tf.width) * 0.5);
            tf.y = Math.round((bh - tf.height) * 0.5);
            btn.addChild(tf);

            btn.addEventListener(MouseEvent.CLICK, this.onCopyClick, false, 0, true);
            this._copyBar.addChild(btn);
         }
         this._contentLayer.addChild(this._copyBar);
      }

      private function buildAlphabetList(availH:Number):void
      {
         var listW:Number = this._innerW - 12;
         var rowH:Number = Math.floor(availH / this._alphaVisible);
         var fontSize:int = Math.max(11, Math.min(16, Math.round(rowH * 0.48)));

         for (var i:int = 0; i < this._alphaVisible; i++)
         {
            var sp:Sprite = new Sprite();
            sp.name = "alp_" + i;
            sp.buttonMode = true;
            sp.mouseChildren = false;
            sp.x = this._innerX;
            sp.y = this._contentTop + i * rowH;

            var bgNorm:Shape = new Shape();
            bgNorm.graphics.beginFill((i % 2 == 0) ? COL_ROW_EVEN : COL_ROW_ODD, 0.92);
            bgNorm.graphics.drawRoundRect(0, 1, listW, rowH - 3, 5, 5);
            bgNorm.graphics.endFill();
            sp.addChild(bgNorm);

            var bgAct:Shape = new Shape();
            bgAct.graphics.beginFill(COL_OFFWHITE, 1);
            bgAct.graphics.drawRoundRect(0, 1, listW, rowH - 3, 5, 5);
            bgAct.graphics.endFill();
            bgAct.graphics.beginFill(COL_CRIMSON, 1);
            bgAct.graphics.drawRect(0, 1, 5, rowH - 3);
            bgAct.graphics.endFill();
            bgAct.visible = false;
            sp.addChild(bgAct);

            var tf:TextField = this.makeText("", fontSize, COL_OFFWHITE, true, 0.3);
            tf.x = 16;
            tf.y = Math.round((rowH - 2 - tf.height) * 0.5);
            sp.addChild(tf);

            sp.addEventListener(MouseEvent.MOUSE_OVER, this.onAlphaHover, false, 0, true);
            sp.addEventListener(MouseEvent.CLICK, this.onAlphaClick, false, 0, true);
            this._contentLayer.addChild(sp);
            this._alphaRows.push({sprite: sp, bgAct: bgAct, tf: tf, optIdx: -1, w: listW, h: rowH});
         }

         this._alphaTrackX = this._innerX + this._innerW - 5;
         this._alphaTrackY = this._contentTop + 2;
         this._alphaTrackH = availH - 4;
         var track:Shape = new Shape();
         track.graphics.beginFill(0xFFFFFF, 0.07);
         track.graphics.drawRoundRect(this._alphaTrackX, this._alphaTrackY, 4, this._alphaTrackH, 2, 2);
         track.graphics.endFill();
         this._contentLayer.addChild(track);
         this._alphaThumb = new Shape();
         this._contentLayer.addChild(this._alphaThumb);
      }

      /**
       * Called inside EditScreen right AFTER MenuCycle() to inject clean PS5 actions
       * into EditScreen's battle-tested menuClicked / cExit / alphabet handlers.
       */
      public function applyPendingActions():void
      {
         if (!this._active) return;

         // Pause keyboard nav while typing inside NameBox
         var typingName:Boolean = (this._host.stage != null && this._host.NameBox != null && this._host.stage.focus == this._host.NameBox);
         if (this._input != null)
         {
            this._input.setPaused(typingName);
            this._input.tick();
         }

         // Clear legacy invisible menuBox clicks so only PS5 UI controls fire
         for (var k:int = 1; k <= int(this._host.no_boxes); k++)
         {
            this._host.menuClicked[k] = 0;
         }

         if (this._pendingBox > 0 && this._pendingBox <= int(this._host.no_boxes))
         {
            this._host.foc = this._pendingBox;
            this._host.menuClicked[this._pendingBox] = this._pendingDir;
            this._host.keytim = 0;
            this._pendingBox = 0;
            this._pendingDir = 0;
         }

         if (this._pendingCopyArrow > 0 && int(this._host.screenPage) == 140)
         {
            var cid:int = int(this._host.editChar);
            if (this._pendingCopyArrow == 1) this._host.CopyCostume(cid, 1, cid, 2, 1);
            else if (this._pendingCopyArrow == 2) this._host.CopyCostume(cid, 2, cid, 1, 1);
            else if (this._pendingCopyArrow == 3) this._host.CopyCostume(cid, 2, cid, 3, 1);
            if (this._host.sSwing != null) this._host.sSwing.play();
            this._host.pCostume[1] = (this._pendingCopyArrow == 2) ? 1 : ((this._pendingCopyArrow == 3) ? 3 : 2);
            for (var lb:int = 1; lb <= int(this._host.no_limbs); lb++)
            {
               this._host.limbUpdate[lb] = 1;
            }
            this._pendingCopyArrow = 0;
         }

         if (this._pendingAlphaSelect && int(this._host.screenPage) == -1)
         {
            this._pendingAlphaSelect = false;
            if (this._host.sProceed != null) this._host.sProceed.play();
            this._host.ApplyListSelection(this._host.pChar[1]);
            this._host.screenPage = this._host.listReturnPage;
            this._host.foc = this._host.listReturnFoc;
            this._host.ChangeMenu();
            this._host.gotim = 0;
         }

         if (this._pendingBack)
         {
            this._pendingBack = false;
            if (int(this._host.screenPage) == -1)
            {
               if (this._host.sBack != null) this._host.sBack.play();
               this._host.screenPage = this._host.listReturnPage;
               this._host.foc = this._host.listReturnFoc;
               this._host.ChangeMenu();
               this._host.gotim = 0;
            }
            else
            {
               this._host.cExit = 1;
               this._host.keytim = 0;
            }
         }
      }

      /**
       * Called at the end of each EditScreen tick: hides all legacy WR3D boxes/arrows/sliders/text
       * and updates our PS5 inspector rows, bars, sliders, and NameBox position.
       */
      public function syncAndRender():void
      {
         if (!this._active) return;
         this.visible = true;

         // Keep Ps5EditorUI on top of legacy display objects (except NameBox when visible)
         if (this.parent == this._host)
         {
            this._host.setChildIndex(this, this._host.numChildren - 1);
         }

         // 1. Hide ALL legacy Editor chrome so zero gold bars / red arrows / Comic Sans bleed through
         var i:int = 0;
         for (i = 0; i <= 3; i++)
         {
            if (this._host.menuArrow && this._host.menuArrow[i]) this._host.menuArrow[i].visible = false;
         }
         for (i = 1; i <= int(this._host.no_boxes); i++)
         {
            if (this._host.menuBox && this._host.menuBox[i]) this._host.menuBox[i].visible = false;
         }
         for (i = 1; i <= 3; i++)
         {
            if (this._host.menuSlider && this._host.menuSlider[i]) this._host.menuSlider[i].visible = false;
         }
         if (this._host.gCash != null) this._host.gCash.visible = false;
         if (this._host.NameOutline != null) this._host.NameOutline.visible = false;
         for (i = 0; i <= int(this._host.no_textfields); i++)
         {
            if (this._host.textMessage && this._host.textMessage[i]) this._host.textMessage[i].visible = false;
            if (this._host.textOutline && this._host.textOutline[i]) this._host.textOutline[i].visible = false;
         }

         var page:int = int(this._host.screenPage);
         var count:int = int(this._host.no_boxes);
         if (page != this._lastPage || count != this._lastBoxCount)
         {
            this.rebuildPageContent();
         }

         // Update superstar name tag in header
         var cid:int = int(this._host.editChar);
         var cName:String = (cid > 0 && this._host.charName && this._host.charName[cid]) ? String(this._host.charName[cid]) : "";
         this._charNameTag.text = cName.toUpperCase();
         this._charNameTag.x = this._innerX + this._innerW - this._charNameTag.width;

         // Contract notice
         if (this._host.stringer && String(this._host.stringer).length > 0 && String(this._host.stringer).indexOf("contract") >= 0)
         {
            this._warningTf.text = String(this._host.stringer);
            this._warningTf.x = Math.round(this._w * 0.03);
            this._warningTf.visible = true;
         }
         else
         {
            this._warningTf.visible = false;
         }

         var foc:int = int(this._host.foc);

         // MODE 1: Alphabet Picker
         if (page == -1)
         {
            this.syncAlphabetList(foc);
            return;
         }

         // Update RGB Sliders if present
         if (this._sliders.length == 3)
         {
            this.syncRgbSliders(foc);
         }

         // Update every row
         for (i = 0; i < this._rows.length; i++)
         {
            var r:Object = this._rows[i];
            var bIdx:int = int(r.boxIdx);
            var active:Boolean = (foc == bIdx);
            var enabled:Boolean = (this._host.menuActive == null || this._host.menuActive[bIdx] != 0);

            r.sprite.alpha = enabled ? 1.0 : 0.42;
            r.bgAct.visible = active;

            var rawVal:String = (this._host.menuVariable && this._host.menuVariable[bIdx] != null) ? String(this._host.menuVariable[bIdx]) : "";
            var isNameRow:Boolean = ((page == 110 || page == 160) && bIdx == 1);

            var lblFmt:TextFormat = r.lblTf.getTextFormat();
            if (active) lblFmt.color = COL_OBSIDIAN;
            else if (r.isPrimary) lblFmt.color = COL_OFFWHITE;
            else lblFmt.color = r.isAction ? COL_OFFWHITE : COL_MUTED;
            r.lblTf.setTextFormat(lblFmt);

            if (r.chevTf != null)
            {
               var cFmt:TextFormat = r.chevTf.getTextFormat();
               cFmt.color = active ? COL_OBSIDIAN : COL_OFFWHITE;
               r.chevTf.setTextFormat(cFmt);
            }

            // Attributes horizontal rating bar (screenPage == 120)
            r.barFill.graphics.clear();
            if (page == 120 && rawVal.indexOf("%") >= 0)
            {
               var pct:int = int(rawVal.replace("%", ""));
               if (pct < 0) pct = 0;
               if (pct > 100) pct = 100;
               var bx:Number = Math.round(r.w * 0.46);
               var bwMax:Number = Math.round(r.w * 0.34);
               var bh:Number = 6;
               var by:Number = Math.round((r.h - bh) * 0.5);
               var tierCol:uint = (pct >= 90) ? COL_GOLD : ((pct >= 75) ? COL_EMERALD : 0x64748B);
               r.barFill.graphics.beginFill(active ? 0x1E293B : 0x090B12, active ? 0.25 : 0.9);
               r.barFill.graphics.drawRoundRect(bx, by, bwMax, bh, 3, 3);
               r.barFill.graphics.endFill();
               r.barFill.graphics.beginFill(tierCol, 1);
               r.barFill.graphics.drawRoundRect(bx, by, Math.max(4, bwMax * (pct / 100)), bh, 3, 3);
               r.barFill.graphics.endFill();
            }

            if (!r.isAction && !isNameRow)
            {
               r.valTf.scaleX = 1;
               r.valTf.text = rawVal;
               var maxValW:Number = (page == 120) ? (r.w * 0.16) : (r.w * 0.40);
               if (r.valTf.width > maxValW && maxValW > 20)
               {
                  r.valTf.scaleX = maxValW / r.valTf.width;
               }
               if (page == 120)
               {
                  r.valTf.x = r.w - r.valTf.width - 28;
               }
               else
               {
                  r.valTf.x = Math.round(r.w * 0.74 - r.valTf.width * 0.5);
               }
               r.valTf.y = Math.round((r.h - r.valTf.height) * 0.5);
               var vFmt:TextFormat = r.valTf.getTextFormat();
               vFmt.color = active ? COL_OBSIDIAN : COL_OFFWHITE;
               r.valTf.setTextFormat(vFmt);
               r.arrowL.visible = active && enabled;
               r.arrowR.visible = active && enabled;
               if (page == 120)
               {
                  r.arrowL.x = Math.round(r.w * 0.42);
               }
            }
            else
            {
               r.valTf.text = "";
               r.arrowL.visible = false;
               r.arrowR.visible = false;
            }

            // Cleanly dock WR3D's editable NameBox right inside our Profile/Team Name row
            if (isNameRow && this._host.NameBox != null && this._host.NameBox.visible)
            {
               var nb:TextField = this._host.NameBox;
               nb.scaleX = 1;
               nb.scaleY = 1;
               nb.embedFonts = false;
               nb.width = Math.round(r.w * 0.54);
               nb.height = Math.max(24, Math.round(r.h * 0.72));
               nb.x = r.x + Math.round(r.w * 0.42);
               nb.y = r.y + Math.round((r.h - nb.height) * 0.5) + 2;
               var nbFmt:TextFormat = new TextFormat("_sans", Math.max(12, Math.round(r.h * 0.42)), active ? COL_OBSIDIAN : COL_OFFWHITE, true);
               nbFmt.align = "center";
               nb.defaultTextFormat = nbFmt;
               nb.setTextFormat(nbFmt);
               if (nb.parent == this._host)
               {
                  this._host.setChildIndex(nb, this._host.numChildren - 1);
               }
            }
         }
      }

      private function syncRgbSliders(foc:int):void
      {
         var ch:int = int(this._host.pChar[1]);
         var cz:int = int(this._host.pCostume[1]);
         var lb:int = int(this._host.limbFoc);
         var rVal:Number = (this._host.charR && this._host.charR[ch] && this._host.charR[ch][cz]) ? Number(this._host.charR[ch][cz][lb]) : 1.0;
         var gVal:Number = (this._host.charG && this._host.charG[ch] && this._host.charG[ch][cz]) ? Number(this._host.charG[ch][cz][lb]) : 1.0;
         var bVal:Number = (this._host.charB && this._host.charB[ch] && this._host.charB[ch][cz]) ? Number(this._host.charB[ch][cz][lb]) : 1.0;
         var vals:Array = [rVal, gVal, bVal];

         for (var i:int = 0; i < 3; i++)
         {
            var s:Object = this._sliders[i];
            var v:Number = Number(vals[i]);
            if (isNaN(v)) v = 1.0;
            var pct:int = Math.round(v * 100);
            var norm:Number = Math.max(0, Math.min(1, v / 2.0));
            var fw:Number = Math.max(4, s.trackW * norm);

            s.fill.graphics.clear();
            s.fill.graphics.beginFill(s.col, 1);
            s.fill.graphics.drawRoundRect(s.localTrackX, s.midY - 3, fw, 6, 3, 3);
            s.fill.graphics.endFill();

            s.thumb.x = s.localTrackX + fw;
            s.valTf.text = pct + "%";
            s.activeGlow.visible = (foc == int(this._host.no_boxes) + s.idx);
         }

         if (this._swatch != null)
         {
            var rc:int = Math.min(255, Math.max(0, Math.round(rVal * 128)));
            var gc:int = Math.min(255, Math.max(0, Math.round(gVal * 128)));
            var bc:int = Math.min(255, Math.max(0, Math.round(bVal * 128)));
            var hex:uint = (rc << 16) | (gc << 8) | bc;
            this._swatch.graphics.clear();
            this._swatch.graphics.beginFill(hex, 1);
            this._swatch.graphics.lineStyle(1, 0xFFFFFF, 0.35);
            this._swatch.graphics.drawRoundRect(0, 0, 44, 16, 4, 4);
            this._swatch.graphics.endFill();
         }
      }

      private function syncAlphabetList(foc:int):void
      {
         var total:int = int(this._host.no_options) + 1;
         if (total <= 0) return;
         if (foc < 0) foc = 0;
         if (foc >= total) foc = total - 1;
         this._host.foc = foc;

         if (foc < this._alphaScroll) this._alphaScroll = foc;
         else if (foc >= this._alphaScroll + this._alphaVisible) this._alphaScroll = foc - this._alphaVisible + 1;
         var maxScroll:int = Math.max(0, total - this._alphaVisible);
         if (this._alphaScroll > maxScroll) this._alphaScroll = maxScroll;
         if (this._alphaScroll < 0) this._alphaScroll = 0;

         for (var i:int = 0; i < this._alphaRows.length; i++)
         {
            var r:Object = this._alphaRows[i];
            var idx:int = this._alphaScroll + i;
            if (idx >= total)
            {
               r.sprite.visible = false;
               r.optIdx = -1;
               continue;
            }
            r.sprite.visible = true;
            r.optIdx = idx;
            var active:Boolean = (idx == foc);
            r.bgAct.visible = active;
            r.tf.scaleX = 1;
            r.tf.text = String(this._host.GetListName(idx));
            if (r.tf.width > r.w - 28) r.tf.scaleX = (r.w - 28) / r.tf.width;
            var fmt:TextFormat = r.tf.getTextFormat();
            fmt.color = active ? COL_OBSIDIAN : COL_OFFWHITE;
            r.tf.setTextFormat(fmt);
         }

         this._alphaThumb.graphics.clear();
         if (total > this._alphaVisible && maxScroll > 0)
         {
            var th:Number = Math.max(24, this._alphaTrackH * (this._alphaVisible / total));
            var ty:Number = this._alphaTrackY + (this._alphaTrackH - th) * (this._alphaScroll / maxScroll);
            this._alphaThumb.graphics.beginFill(COL_CRIMSON, 0.9);
            this._alphaThumb.graphics.drawRoundRect(this._alphaTrackX, ty, 4, th, 2, 2);
            this._alphaThumb.graphics.endFill();
         }
      }

      private function adjustRgbChannel(channelIdx:int, deltaPct:int):void
      {
         var ch:int = int(this._host.pChar[1]);
         var cz:int = int(this._host.pCostume[1]);
         var lb:int = int(this._host.limbFoc);
         var cur:Number = 1.0;
         if (channelIdx == 1) cur = Number(this._host.charR[ch][cz][lb]);
         else if (channelIdx == 2) cur = Number(this._host.charG[ch][cz][lb]);
         else cur = Number(this._host.charB[ch][cz][lb]);
         var nextPct:int = Math.round(cur * 100) + deltaPct;
         if (nextPct < 5) nextPct = 5;
         if (nextPct > 200) nextPct = 200;
         if (channelIdx == 1) this._host.charR[ch][cz][lb] = nextPct / 100;
         else if (channelIdx == 2) this._host.charG[ch][cz][lb] = nextPct / 100;
         else this._host.charB[ch][cz][lb] = nextPct / 100;
         this._host.limbUpdate[lb] = 1;
         if (this._host.sBrowse != null) this._host.sBrowse.play();
      }

      private function setRgbFromMouse(channelIdx:int, localX:Number):void
      {
         var s:Object = this._sliders[channelIdx - 1];
         if (!s) return;
         var norm:Number = (localX - s.localTrackX) / s.trackW;
         if (norm < 0) norm = 0;
         if (norm > 1) norm = 1;
         var pct:int = Math.round((norm * 200) / 5) * 5;
         if (pct < 5) pct = 5;
         if (pct > 200) pct = 200;
         var ch:int = int(this._host.pChar[1]);
         var cz:int = int(this._host.pCostume[1]);
         var lb:int = int(this._host.limbFoc);
         if (channelIdx == 1) this._host.charR[ch][cz][lb] = pct / 100;
         else if (channelIdx == 2) this._host.charG[ch][cz][lb] = pct / 100;
         else this._host.charB[ch][cz][lb] = pct / 100;
         this._host.limbUpdate[lb] = 1;
      }

      private function onInputAction(act:String):void
      {
         if (!this._active) return;
         var page:int = int(this._host.screenPage);

         if (act == "back")
         {
            this._pendingBack = true;
            return;
         }

         if (page == -1)
         {
            var maxOpt:int = int(this._host.no_options);
            var f:int = int(this._host.foc);
            if (act == "up")
            {
               this._host.foc = (f > 0) ? (f - 1) : maxOpt;
               if (this._host.sBrowse != null) this._host.sBrowse.play();
               if (this._host.listReturnPage >= 151 && this._host.listReturnPage <= 156) this._host.pAnimTim[1] = 0;
            }
            else if (act == "down")
            {
               this._host.foc = (f < maxOpt) ? (f + 1) : 0;
               if (this._host.sBrowse != null) this._host.sBrowse.play();
               if (this._host.listReturnPage >= 151 && this._host.listReturnPage <= 156) this._host.pAnimTim[1] = 0;
            }
            else if (act == "select")
            {
               this._pendingAlphaSelect = true;
            }
            return;
         }

         var count:int = int(this._host.no_boxes);
         var maxFocus:int = this.hasRGBSliders(page) ? (count + 3) : count;
         if (maxFocus <= 0) return;

         var curFoc:int = int(this._host.foc);
         if (curFoc < 1 || curFoc > maxFocus) curFoc = 1;

         if (act == "up")
         {
            curFoc = (curFoc > 1) ? (curFoc - 1) : maxFocus;
            this._host.foc = curFoc;
            if (this._host.sBrowse != null) this._host.sBrowse.play();
         }
         else if (act == "down")
         {
            curFoc = (curFoc < maxFocus) ? (curFoc + 1) : 1;
            this._host.foc = curFoc;
            if (this._host.sBrowse != null) this._host.sBrowse.play();
         }
         else if (act == "left" || act == "right")
         {
            var dir:int = (act == "left") ? -1 : 1;
            if (curFoc > count)
            {
               this.adjustRgbChannel(curFoc - count, dir * 10);
            }
            else
            {
               this._pendingBox = curFoc;
               this._pendingDir = dir;
            }
         }
         else if (act == "select")
         {
            if (curFoc <= count)
            {
               this._pendingBox = curFoc;
               this._pendingDir = 1;
            }
         }
      }

      private function onRowHover(e:MouseEvent):void
      {
         if (!this._active) return;
         var bIdx:int = int((e.currentTarget as Sprite).name.substr(4));
         if (bIdx > 0 && bIdx != int(this._host.foc))
         {
            this._host.foc = bIdx;
            if (this._host.sBrowse != null) this._host.sBrowse.play();
         }
      }

      private function onRowClick(e:MouseEvent):void
      {
         if (!this._active) return;
         var sp:Sprite = e.currentTarget as Sprite;
         var bIdx:int = int(sp.name.substr(4));
         this._host.foc = bIdx;
         var dir:int = 1;
         for (var i:int = 0; i < this._rows.length; i++)
         {
            if (int(this._rows[i].boxIdx) == bIdx)
            {
               if (!this._rows[i].isAction && e.localX < this._rows[i].w * 0.72)
               {
                  dir = -1;
               }
               break;
            }
         }
         this._pendingBox = bIdx;
         this._pendingDir = dir;
      }

      private function onSliderDown(e:MouseEvent):void
      {
         if (!this._active) return;
         var sp:Sprite = e.currentTarget as Sprite;
         var chIdx:int = int(sp.name.substr(4));
         this._draggingSlider = chIdx;
         this._host.foc = int(this._host.no_boxes) + chIdx;
         this.setRgbFromMouse(chIdx, e.localX);
         if (this._host.sBrowse != null) this._host.sBrowse.play();
      }

      private function onStageMouseMove(e:MouseEvent):void
      {
         if (!this._active || this._draggingSlider <= 0) return;
         var s:Object = this._sliders[this._draggingSlider - 1];
         if (!s) return;
         var lx:Number = (s.sprite as Sprite).mouseX;
         this.setRgbFromMouse(this._draggingSlider, lx);
      }

      private function onStageMouseUp(e:MouseEvent):void
      {
         this._draggingSlider = 0;
      }

      private function onCopyClick(e:MouseEvent):void
      {
         if (!this._active) return;
         this._pendingCopyArrow = int((e.currentTarget as Sprite).name.substr(4));
      }

      private function onAlphaHover(e:MouseEvent):void
      {
         if (!this._active) return;
         var slot:int = int((e.currentTarget as Sprite).name.substr(4));
         var optIdx:int = int(this._alphaRows[slot].optIdx);
         if (optIdx >= 0 && optIdx != int(this._host.foc))
         {
            this._host.foc = optIdx;
            if (this._host.sBrowse != null) this._host.sBrowse.play();
            if (this._host.listReturnPage >= 151 && this._host.listReturnPage <= 156) this._host.pAnimTim[1] = 0;
         }
      }

      private function onAlphaClick(e:MouseEvent):void
      {
         if (!this._active) return;
         var slot:int = int((e.currentTarget as Sprite).name.substr(4));
         var optIdx:int = int(this._alphaRows[slot].optIdx);
         if (optIdx >= 0)
         {
            this._host.foc = optIdx;
            this._pendingAlphaSelect = true;
         }
      }

      private function onBackClick(e:MouseEvent):void
      {
         if (!this._active) return;
         this._pendingBack = true;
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
            this._host.stage.removeEventListener(MouseEvent.MOUSE_MOVE, this.onStageMouseMove);
            this._host.stage.removeEventListener(MouseEvent.MOUSE_UP, this.onStageMouseUp);
         }
         if (this.parent != null) this.parent.removeChild(this);
      }
   }
}
