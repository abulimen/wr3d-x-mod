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
    * WWE 2K26 Broadcast-Style Superstar Creator UI (screen == 60, frame20).
    * Sharp broadcast geometry (zero bubbly SaaS cards, zero text collisions or clipping),
    * slate header bar, white/crimson active row highlight, precision RGB tint sliders,
    * tier-colored attribute bars, and full edge-triggered keyboard + mouse support.
    */
   public class Ps5EditorUI extends Sprite
   {
      private static const COL_CRIMSON:uint = 0xE11924;
      private static const COL_OBSIDIAN:uint = 0x0A0B10;
      private static const COL_HEADER:uint = 0x1E222E;
      private static const COL_PANEL:uint = 0x0D1018;
      private static const COL_ROW_A:uint = 0x151824;
      private static const COL_ROW_B:uint = 0x11141E;
      private static const COL_OFFWHITE:uint = 0xF4F5F7;
      private static const COL_MUTED:uint = 0x9BA6B8;
      private static const COL_GOLD:uint = 0xF5B324;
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
      private var _footH:Number;

      // Persistent chrome
      private var _headerTitle:TextField;
      private var _charNameTag:TextField;
      private var _warningTf:TextField;
      private var _contentLayer:Sprite;

      // Dynamic page cache
      private var _lastPage:int;
      private var _lastBoxCount:int;
      private var _rows:Array;
      private var _sliders:Array;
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
         var padX:Number = Math.round(this._w * 0.032);
         this._footH = Math.round(this._h * 0.072);

         // 1. Top-Left Sharp Broadcast Back Button (proper proportions, zero squished text)
         var backH:Number = Math.max(28, Math.round(this._h * 0.056));
         var backW:Number = Math.max(108, Math.round(this._w * 0.115));
         var backBtn:Sprite = new Sprite();
         backBtn.buttonMode = true;
         backBtn.mouseChildren = false;
         backBtn.x = padX;
         backBtn.y = Math.round(this._h * 0.04);

         var bBg:Shape = new Shape();
         bBg.graphics.beginFill(COL_OBSIDIAN, 0.90);
         bBg.graphics.lineStyle(1, 0x333A4E, 1);
         bBg.graphics.drawRect(0, 0, backW, backH);
         bBg.graphics.endFill();
         backBtn.addChild(bBg);

         var keyW:Number = Math.round(backW * 0.36);
         var kBg:Shape = new Shape();
         kBg.graphics.beginFill(COL_CRIMSON, 1);
         kBg.graphics.drawRect(0, 0, keyW, backH);
         kBg.graphics.endFill();
         backBtn.addChild(kBg);

         var escTf:TextField = this.makeText("ESC", Math.max(9, Math.round(backH * 0.36)), COL_OFFWHITE, true, 0.6);
         escTf.x = Math.round((keyW - escTf.textWidth) * 0.5) - 2;
         escTf.y = Math.round((backH - escTf.textHeight) * 0.5) - 2;
         backBtn.addChild(escTf);

         var bkTf:TextField = this.makeText("BACK", Math.max(10, Math.round(backH * 0.38)), COL_OFFWHITE, true, 1.2);
         bkTf.x = keyW + Math.round((backW - keyW - bkTf.textWidth) * 0.5) - 2;
         bkTf.y = Math.round((backH - bkTf.textHeight) * 0.5) - 2;
         backBtn.addChild(bkTf);

         backBtn.addEventListener(MouseEvent.CLICK, this.onBackClick, false, 0, true);
         this.addChild(backBtn);

         // 2. Right-Hand Sharp Broadcast Inspector Panel (WWE 2K26 Session Settings geometry)
         this._panelX = Math.round(this._w * 0.455);
         this._panelY = Math.round(this._h * 0.04);
         this._panelW = Math.round(this._w * 0.515);
         this._panelH = (this._h - this._footH - 14) - this._panelY;
         var hdrH:Number = Math.round(this._h * 0.072);

         var panelBg:Shape = new Shape();
         var g:Graphics = panelBg.graphics;
         g.beginFill(COL_PANEL, 0.95);
         g.lineStyle(1, 0x2B3144, 1);
         g.drawRect(this._panelX, this._panelY, this._panelW, this._panelH);
         g.endFill();
         // Slate header bar
         g.beginFill(COL_HEADER, 1);
         g.lineStyle(0, 0, 0);
         g.drawRect(this._panelX, this._panelY, this._panelW, hdrH);
         g.endFill();
         // Razor crimson top rule
         g.beginFill(COL_CRIMSON, 1);
         g.drawRect(this._panelX, this._panelY, this._panelW, 3);
         g.endFill();
         panelBg.cacheAsBitmap = true;
         this.addChild(panelBg);

         this._innerX = this._panelX + 12;
         this._innerW = this._panelW - 24;

         var eyeTf:TextField = this.makeText("SUPERSTAR CREATOR", Math.max(8, Math.round(hdrH * 0.22)), COL_CRIMSON, true, 1.6);
         eyeTf.x = this._innerX + 2;
         eyeTf.y = this._panelY + Math.round(hdrH * 0.14);
         this.addChild(eyeTf);

         this._headerTitle = this.makeText("OVERVIEW", Math.max(13, Math.round(hdrH * 0.36)), COL_OFFWHITE, true, 1.0);
         this._headerTitle.x = this._innerX + 2;
         this._headerTitle.y = this._panelY + Math.round(hdrH * 0.44);
         this.addChild(this._headerTitle);

         this._charNameTag = this.makeText("", Math.max(10, Math.round(hdrH * 0.27)), COL_MUTED, true, 1.0);
         this._charNameTag.y = this._panelY + Math.round((hdrH - this._charNameTag.textHeight) * 0.5) - 1;
         this.addChild(this._charNameTag);

         this._contentTop = this._panelY + hdrH + 10;
         this._contentBottom = this._panelY + this._panelH - 10;

         this._contentLayer = new Sprite();
         this.addChild(this._contentLayer);

         // Contract notice text (bottom-left above footer)
         this._warningTf = this.makeText("", Math.max(10, Math.round(this._h * 0.017)), COL_CRIMSON, true, 0.4);
         this._warningTf.x = padX;
         this._warningTf.y = this._h - this._footH - 26;
         this._warningTf.visible = false;
         this.addChild(this._warningTf);

         // 3. Full-Width High-Contrast Obsidian Footer Strip (NEVER clips off screen edge!)
         this.buildFooterBar(padX, this._h - this._footH, this._footH);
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
            {key: "UP / DOWN", label: "NAVIGATE"},
            {key: "LEFT / RIGHT", label: "ADJUST"},
            {key: "ENTER", label: "SELECT"},
            {key: "ESC", label: "BACK"}
         ];
         var cx:Number = leftX;
         var fSize:int = Math.max(9, Math.round(footH * 0.32));
         var pillH:Number = Math.round(footH * 0.54);
         var pillY:Number = yTop + Math.round((footH - pillH) * 0.5);

         for (var i:int = 0; i < prompts.length; i++)
         {
            var p:Object = prompts[i];
            var kTf:TextField = this.makeText(p.key, Math.max(8, fSize - 1), COL_OBSIDIAN, true, 0.5);
            var kw:Number = Math.max(24, Math.round(kTf.textWidth + 14));
            var kBg:Shape = new Shape();
            kBg.graphics.beginFill(COL_OFFWHITE, 0.94);
            kBg.graphics.drawRect(cx, pillY, kw, pillH);
            kBg.graphics.endFill();
            bar.addChild(kBg);

            kTf.x = Math.round(cx + (kw - kTf.textWidth) * 0.5) - 2;
            kTf.y = Math.round(pillY + (pillH - kTf.textHeight) * 0.5) - 2;
            bar.addChild(kTf);

            var lTf:TextField = this.makeText(p.label, fSize, COL_OFFWHITE, true, 0.9);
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
       * Fits a label cleanly inside maxW by reducing font size if needed (never clips or collides!).
       */
      private function fitText(tf:TextField, str:String, baseSize:int, color:uint, maxW:Number, spacing:Number):void
      {
         var sz:int = baseSize;
         var fmt:TextFormat = new TextFormat("_sans", sz, color, true, false);
         fmt.letterSpacing = spacing;
         tf.defaultTextFormat = fmt;
         tf.text = str;
         tf.setTextFormat(fmt);
         while (tf.textWidth + 6 > maxW && sz > 9)
         {
            sz--;
            fmt.size = sz;
            tf.setTextFormat(fmt);
         }
         tf.width = Math.min(maxW + 6, tf.textWidth + 8);
         tf.height = tf.textHeight + 6;
      }

      private function getSectionTitle(page:int):String
      {
         if (page == 0) return "OVERVIEW";
         if (page == 110) return "PROFILE";
         if (page == 120) return "ATTRIBUTES";
         if (page == 130) return "GESTURES";
         if (page == 140) return "ATTIRE SLOTS";
         if (page == 141) return "ATTIRE PARTS";
         if (page == 150) return "MOVESET";
         if (page == 151) return "STANDING ATTACKS";
         if (page == 152) return "AERIAL & CRUSH";
         if (page == 153) return "FRONT GRAPPLES";
         if (page == 154) return "POWER & SPECIAL";
         if (page == 155) return "REAR GRAPPLES";
         if (page == 156) return "AERIAL & CORNER";
         if (page == 157) return "GROUND MOVES";
         if (page == 160) return "RELATIONSHIPS";
         if (page == 170) return "ENTRANCE";
         if (page == -1) return "SELECT OPTION";
         if (page == 18) return "ATTIRE — HAIR";
         if (page == 3) return "ATTIRE — FACE";
         if (page == 2) return "ATTIRE — BODY";
         if (page == 8) return "ATTIRE — RIGHT SHOULDER";
         if (page == 11) return "ATTIRE — LEFT SHOULDER";
         if (page == 9) return "ATTIRE — RIGHT FOREARM";
         if (page == 12) return "ATTIRE — LEFT FOREARM";
         if (page == 1) return "ATTIRE — UPPER LEGS";
         if (page == 5) return "ATTIRE — LOWER LEGS";
         return "CUSTOMIZE";
      }

      private function cleanLabel(raw:String):String
      {
         if (raw == "<<< Save <<<") return "SAVE CHANGES";
         if (raw == ">>> Test >>>") return "TEST ENTRANCE";
         return raw.toUpperCase();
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

         if (page == -1)
         {
            this.buildAlphabetList(availH);
            return;
         }

         var curY:Number = this._contentTop;

         if (this.hasRGBSliders(page))
         {
            curY = this.buildRgbCard(curY);
         }

         if (count <= 0) return;

         var bottomReserve:Number = (page == 140) ? Math.round(this._h * 0.13) : 0;
         var rowsAvailH:Number = (this._contentBottom - bottomReserve) - curY;

         // Group paired 2-column buttons sharing menuY (e.g. Right/Left Shoulder)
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
         var gapY:Number = 3;
         var maxRowH:Number = Math.round(this._h * 0.082);
         var rowH:Number = Math.min(maxRowH, Math.floor((rowsAvailH - gapY * (lineCount - 1)) / Math.max(1, lineCount)));
         if (rowH < 24) rowH = 24;

         var colGap:Number = 6;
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
               this.createRowItem(boxIdx, rx, ry, cellW, rowH, li, isPair);
            }
         }

         if (page == 140)
         {
            this.buildCostumeCopyBar(this._contentBottom - bottomReserve + 10);
         }
      }

      private function buildRgbCard(startY:Number):Number
      {
         var cardH:Number = Math.round(this._h * 0.215);
         var bg:Shape = new Shape();
         bg.graphics.beginFill(COL_ROW_A, 0.96);
         bg.graphics.lineStyle(1, 0x282E40, 1);
         bg.graphics.drawRect(this._innerX, startY, this._innerW, cardH);
         bg.graphics.endFill();
         this._contentLayer.addChild(bg);

         var titleTf:TextField = this.makeText("COLOR TINT", Math.max(9, Math.round(this._h * 0.014)), COL_MUTED, true, 1.5);
         titleTf.x = this._innerX + 12;
         titleTf.y = startY + 7;
         this._contentLayer.addChild(titleTf);

         this._swatch = new Shape();
         this._swatch.x = this._innerX + this._innerW - 56;
         this._swatch.y = startY + 6;
         this._contentLayer.addChild(this._swatch);

         var channels:Array = [
            {idx: 1, lbl: "R", col: 0xEF4444},
            {idx: 2, lbl: "G", col: 0x22C55E},
            {idx: 3, lbl: "B", col: 0x3B82F6}
         ];
         var sTop:Number = startY + Math.round(cardH * 0.26);
         var sStep:Number = Math.floor((cardH * 0.70) / 3);
         var trackW:Number = this._innerW - 110;

         for (var ci:int = 0; ci < 3; ci++)
         {
            var ch:Object = channels[ci];
            var sy:Number = sTop + ci * sStep;

            var sp:Sprite = new Sprite();
            sp.name = "sld_" + ch.idx;
            sp.buttonMode = true;
            sp.x = this._innerX + 6;
            sp.y = sy;

            var hitBg:Shape = new Shape();
            hitBg.graphics.beginFill(0xFFFFFF, 0.001);
            hitBg.graphics.drawRect(0, 0, this._innerW - 12, sStep);
            hitBg.graphics.endFill();
            sp.addChild(hitBg);

            var activeGlow:Shape = new Shape();
            activeGlow.graphics.beginFill(0xFFFFFF, 0.09);
            activeGlow.graphics.lineStyle(1, COL_CRIMSON, 1);
            activeGlow.graphics.drawRect(0, 0, this._innerW - 12, sStep - 2);
            activeGlow.graphics.endFill();
            activeGlow.visible = false;
            sp.addChild(activeGlow);

            var lTf:TextField = this.makeText(ch.lbl, Math.max(10, Math.round(sStep * 0.48)), ch.col, true, 0);
            lTf.x = 8;
            lTf.y = Math.round((sStep - lTf.textHeight) * 0.5) - 2;
            sp.addChild(lTf);

            var localTrackX:Number = 30;
            var trackBg:Shape = new Shape();
            trackBg.graphics.beginFill(0x080A10, 1);
            trackBg.graphics.drawRect(localTrackX, Math.round(sStep * 0.5) - 3, trackW, 6);
            trackBg.graphics.endFill();
            sp.addChild(trackBg);

            var fill:Shape = new Shape();
            sp.addChild(fill);

            var thumb:Shape = new Shape();
            thumb.graphics.beginFill(COL_OFFWHITE, 1);
            thumb.graphics.drawRect(-3, -6, 6, 12);
            thumb.graphics.endFill();
            thumb.y = Math.round(sStep * 0.5);
            sp.addChild(thumb);

            var vTf:TextField = this.makeText("100%", Math.max(10, Math.round(sStep * 0.44)), COL_OFFWHITE, true, 0.3);
            vTf.x = localTrackX + trackW + 10;
            vTf.y = Math.round((sStep - vTf.textHeight) * 0.5) - 2;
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

         return startY + cardH + 8;
      }

      private function createRowItem(boxIdx:int, rx:Number, ry:Number, rw:Number, rh:Number, lineIdx:int, isPair:Boolean):void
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

         // Sharp flat broadcast row
         var bgNorm:Shape = new Shape();
         if (isPrimary)
         {
            bgNorm.graphics.beginFill(COL_CRIMSON, 0.94);
            bgNorm.graphics.drawRect(0, 0, rw, rh);
            bgNorm.graphics.endFill();
         }
         else
         {
            bgNorm.graphics.beginFill((lineIdx % 2 == 0) ? COL_ROW_A : COL_ROW_B, 0.96);
            bgNorm.graphics.drawRect(0, 0, rw, rh);
            bgNorm.graphics.endFill();
         }
         sp.addChild(bgNorm);

         // WWE 2K26 Sharp White Active Row with 2px Crimson Top & Bottom Edge
         var bgAct:Shape = new Shape();
         bgAct.graphics.beginFill(COL_OFFWHITE, 1);
         bgAct.graphics.drawRect(0, 0, rw, rh);
         bgAct.graphics.endFill();
         bgAct.graphics.beginFill(COL_CRIMSON, 1);
         bgAct.graphics.drawRect(0, 0, rw, 2);
         bgAct.graphics.drawRect(0, rh - 2, rw, 2);
         bgAct.graphics.endFill();
         bgAct.visible = false;
         sp.addChild(bgAct);

         var barFill:Shape = new Shape();
         sp.addChild(barFill);

         var baseFont:int = Math.max(11, Math.min(isPair ? 13 : 15, Math.round(rh * 0.40)));
         var lblTf:TextField = new TextField();
         lblTf.selectable = false;
         lblTf.mouseEnabled = false;
         lblTf.antiAliasType = AntiAliasType.ADVANCED;
         lblTf.autoSize = TextFieldAutoSize.NONE;
         lblTf.x = 14;
         var maxLblW:Number = isAction ? (rw - 42) : Math.round(rw * 0.44);
         this.fitText(lblTf, label, baseFont, isPrimary ? COL_OFFWHITE : (isAction ? COL_OFFWHITE : COL_MUTED), maxLblW, 0.6);
         lblTf.y = Math.round((rh - lblTf.textHeight) * 0.5) - 2;
         sp.addChild(lblTf);

         var valTf:TextField = new TextField();
         valTf.selectable = false;
         valTf.mouseEnabled = false;
         valTf.antiAliasType = AntiAliasType.ADVANCED;
         valTf.autoSize = TextFieldAutoSize.NONE;
         sp.addChild(valTf);

         var arrowL:TextField = this.makeText("<", baseFont, COL_OBSIDIAN, true, 0);
         arrowL.x = Math.round(rw * 0.50);
         arrowL.y = Math.round((rh - arrowL.textHeight) * 0.5) - 2;
         arrowL.visible = false;
         sp.addChild(arrowL);

         var arrowR:TextField = this.makeText(">", baseFont, COL_OBSIDIAN, true, 0);
         arrowR.x = rw - 20;
         arrowR.y = Math.round((rh - arrowR.textHeight) * 0.5) - 2;
         arrowR.visible = false;
         sp.addChild(arrowR);

         // Minimal razor chevron on right for action rows (zero bulky circles!)
         var chevTf:TextField = null;
         if (isAction)
         {
            chevTf = this.makeText(">", baseFont, isPrimary ? COL_OFFWHITE : COL_MUTED, true, 0);
            chevTf.x = rw - 22;
            chevTf.y = Math.round((rh - chevTf.textHeight) * 0.5) - 2;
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
            baseFont: baseFont,
            w: rw,
            h: rh,
            x: rx,
            y: ry
         });
      }

      private function buildCostumeCopyBar(yPos:Number):void
      {
         this._copyBar = new Sprite();
         var lbl:TextField = this.makeText("QUICK COPY ATTIRE", Math.max(9, Math.round(this._h * 0.014)), COL_MUTED, true, 1.4);
         lbl.x = this._innerX;
         lbl.y = yPos;
         this._copyBar.addChild(lbl);

         var items:Array = [
            {arrow: 1, text: "WRESTLING > CASUAL"},
            {arrow: 2, text: "CASUAL > WRESTLING"},
            {arrow: 3, text: "CASUAL > REFEREE"}
         ];
         var gap:Number = 6;
         var bw:Number = Math.floor((this._innerW - gap * 2) / 3);
         var bh:Number = Math.max(26, Math.round(this._h * 0.048));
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
            bg.graphics.beginFill(COL_HEADER, 0.96);
            bg.graphics.lineStyle(1, 0x343C52, 1);
            bg.graphics.drawRect(0, 0, bw, bh);
            bg.graphics.endFill();
            btn.addChild(bg);

            var tf:TextField = new TextField();
            tf.selectable = false;
            tf.mouseEnabled = false;
            tf.antiAliasType = AntiAliasType.ADVANCED;
            tf.autoSize = TextFieldAutoSize.NONE;
            this.fitText(tf, it.text, Math.max(9, Math.round(bh * 0.36)), COL_OFFWHITE, bw - 10, 0.4);
            tf.x = Math.round((bw - tf.textWidth) * 0.5) - 2;
            tf.y = Math.round((bh - tf.textHeight) * 0.5) - 2;
            btn.addChild(tf);

            btn.addEventListener(MouseEvent.CLICK, this.onCopyClick, false, 0, true);
            this._copyBar.addChild(btn);
         }
         this._contentLayer.addChild(this._copyBar);
      }

      private function buildAlphabetList(availH:Number):void
      {
         var listW:Number = this._innerW - 10;
         var rowH:Number = Math.floor(availH / this._alphaVisible);
         var fontSize:int = Math.max(11, Math.min(14, Math.round(rowH * 0.46)));

         for (var i:int = 0; i < this._alphaVisible; i++)
         {
            var sp:Sprite = new Sprite();
            sp.name = "alp_" + i;
            sp.buttonMode = true;
            sp.mouseChildren = false;
            sp.x = this._innerX;
            sp.y = this._contentTop + i * rowH;

            var rh:Number = rowH - 2;
            var bgNorm:Shape = new Shape();
            bgNorm.graphics.beginFill((i % 2 == 0) ? COL_ROW_A : COL_ROW_B, 0.96);
            bgNorm.graphics.drawRect(0, 0, listW, rh);
            bgNorm.graphics.endFill();
            sp.addChild(bgNorm);

            var bgAct:Shape = new Shape();
            bgAct.graphics.beginFill(COL_OFFWHITE, 1);
            bgAct.graphics.drawRect(0, 0, listW, rh);
            bgAct.graphics.endFill();
            bgAct.graphics.beginFill(COL_CRIMSON, 1);
            bgAct.graphics.drawRect(0, 0, listW, 2);
            bgAct.graphics.drawRect(0, rh - 2, listW, 2);
            bgAct.graphics.endFill();
            bgAct.visible = false;
            sp.addChild(bgAct);

            var tf:TextField = new TextField();
            tf.selectable = false;
            tf.mouseEnabled = false;
            tf.antiAliasType = AntiAliasType.ADVANCED;
            tf.autoSize = TextFieldAutoSize.NONE;
            tf.x = 14;
            sp.addChild(tf);

            sp.addEventListener(MouseEvent.MOUSE_OVER, this.onAlphaHover, false, 0, true);
            sp.addEventListener(MouseEvent.CLICK, this.onAlphaClick, false, 0, true);
            this._contentLayer.addChild(sp);
            this._alphaRows.push({sprite: sp, bgAct: bgAct, tf: tf, optIdx: -1, w: listW, rh: rh, baseFont: fontSize});
         }

         this._alphaTrackX = this._innerX + this._innerW - 4;
         this._alphaTrackY = this._contentTop;
         this._alphaTrackH = availH - 2;
         var track:Shape = new Shape();
         track.graphics.beginFill(0xFFFFFF, 0.08);
         track.graphics.drawRect(this._alphaTrackX, this._alphaTrackY, 3, this._alphaTrackH);
         track.graphics.endFill();
         this._contentLayer.addChild(track);
         this._alphaThumb = new Shape();
         this._contentLayer.addChild(this._alphaThumb);
      }

      public function applyPendingActions():void
      {
         if (!this._active) return;

         var typingName:Boolean = (this._host.stage != null && this._host.NameBox != null && this._host.stage.focus == this._host.NameBox);
         if (this._input != null)
         {
            this._input.setPaused(typingName);
            this._input.tick();
         }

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

      public function syncAndRender():void
      {
         if (!this._active) return;
         this.visible = true;

         if (this.parent == this._host)
         {
            this._host.setChildIndex(this, this._host.numChildren - 1);
         }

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

         var cid:int = int(this._host.editChar);
         var cName:String = (cid > 0 && this._host.charName && this._host.charName[cid]) ? String(this._host.charName[cid]) : "";
         this._charNameTag.text = cName.toUpperCase();
         this._charNameTag.x = this._innerX + this._innerW - this._charNameTag.textWidth - 6;

         if (this._host.stringer && String(this._host.stringer).length > 0 && String(this._host.stringer).indexOf("contract") >= 0)
         {
            this._warningTf.text = String(this._host.stringer);
            this._warningTf.visible = true;
         }
         else
         {
            this._warningTf.visible = false;
         }

         var foc:int = int(this._host.foc);

         if (page == -1)
         {
            this.syncAlphabetList(foc);
            return;
         }

         if (this._sliders.length == 3)
         {
            this.syncRgbSliders(foc);
         }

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

            var lblFmt:TextFormat = (r.lblTf as TextField).getTextFormat();
            lblFmt.color = active ? COL_OBSIDIAN : (r.isPrimary ? COL_OFFWHITE : (r.isAction ? COL_OFFWHITE : COL_MUTED));
            (r.lblTf as TextField).setTextFormat(lblFmt);

            if (r.chevTf != null)
            {
               var cFmt:TextFormat = (r.chevTf as TextField).getTextFormat();
               cFmt.color = active ? COL_OBSIDIAN : (r.isPrimary ? COL_OFFWHITE : COL_MUTED);
               (r.chevTf as TextField).setTextFormat(cFmt);
            }

            r.barFill.graphics.clear();
            if (page == 120 && rawVal.indexOf("%") >= 0)
            {
               var pct:int = int(rawVal.replace("%", ""));
               if (pct < 0) pct = 0;
               if (pct > 100) pct = 100;
               var bx:Number = Math.round(r.w * 0.46);
               var bwMax:Number = Math.round(r.w * 0.30);
               var bh:Number = 5;
               var by:Number = Math.round((r.h - bh) * 0.5);
               var tierCol:uint = (pct >= 90) ? COL_GOLD : ((pct >= 75) ? COL_EMERALD : 0x64748B);
               r.barFill.graphics.beginFill(active ? 0x1E293B : 0x090B12, active ? 0.25 : 0.9);
               r.barFill.graphics.drawRect(bx, by, bwMax, bh);
               r.barFill.graphics.endFill();
               r.barFill.graphics.beginFill(tierCol, 1);
               r.barFill.graphics.drawRect(bx, by, Math.max(4, bwMax * (pct / 100)), bh);
               r.barFill.graphics.endFill();
            }

            if (!r.isAction && !isNameRow)
            {
               var maxValW:Number = (page == 120) ? (r.w * 0.16) : (r.w * 0.38);
               var vtf:TextField = r.valTf as TextField;
               this.fitText(vtf, rawVal.toUpperCase(), int(r.baseFont), active ? COL_OBSIDIAN : COL_OFFWHITE, maxValW, 0.4);
               if (page == 120)
               {
                  vtf.x = r.w - vtf.textWidth - 28;
               }
               else
               {
                  vtf.x = Math.round(r.w * 0.73 - vtf.textWidth * 0.5) - 2;
               }
               vtf.y = Math.round((r.h - vtf.textHeight) * 0.5) - 2;
               r.arrowL.visible = active && enabled;
               r.arrowR.visible = active && enabled;
               if (page == 120) r.arrowL.x = Math.round(r.w * 0.41);
            }
            else
            {
               (r.valTf as TextField).text = "";
               r.arrowL.visible = false;
               r.arrowR.visible = false;
            }

            if (isNameRow && this._host.NameBox != null && this._host.NameBox.visible)
            {
               var nb:TextField = this._host.NameBox;
               nb.scaleX = 1;
               nb.scaleY = 1;
               nb.embedFonts = false;
               nb.width = Math.round(r.w * 0.50);
               nb.height = Math.max(22, Math.round(r.h * 0.68));
               nb.x = r.x + Math.round(r.w * 0.46);
               nb.y = r.y + Math.round((r.h - nb.height) * 0.5) + 1;
               var nbFmt:TextFormat = new TextFormat("_sans", Math.max(11, int(r.baseFont)), active ? COL_OBSIDIAN : COL_OFFWHITE, true);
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
            var fw:Number = Math.max(3, s.trackW * norm);

            s.fill.graphics.clear();
            s.fill.graphics.beginFill(s.col, 1);
            s.fill.graphics.drawRect(s.localTrackX, s.midY - 3, fw, 6);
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
            this._swatch.graphics.drawRect(0, 0, 44, 15);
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
            var tf:TextField = r.tf as TextField;
            this.fitText(tf, String(this._host.GetListName(idx)), int(r.baseFont), active ? COL_OBSIDIAN : COL_OFFWHITE, r.w - 28, 0.3);
            tf.y = Math.round((r.rh - tf.textHeight) * 0.5) - 2;
         }

         this._alphaThumb.graphics.clear();
         if (total > this._alphaVisible && maxScroll > 0)
         {
            var th:Number = Math.max(24, this._alphaTrackH * (this._alphaVisible / total));
            var ty:Number = this._alphaTrackY + (this._alphaTrackH - th) * (this._alphaScroll / maxScroll);
            this._alphaThumb.graphics.beginFill(COL_CRIMSON, 1);
            this._alphaThumb.graphics.drawRect(this._alphaTrackX, ty, 3, th);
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
