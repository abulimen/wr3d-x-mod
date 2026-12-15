package wr3d.ui
{
   import flash.display.Bitmap;
   import flash.display.Graphics;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Rectangle;
   import flash.text.AntiAliasType;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;

   /**
    * Ground-up WWE 2K26 Broadcast Match Setup UI (screen == 14, frame11).
    * Replaces WR3D's floating fountain pen, invisible black checkboxes, and overlapping
    * raw text across CAST, SCRIPT, RULES, and ARENA with a sharp broadcast tab bar,
    * high-contrast obsidian panels, ON/OFF toggle badges, and full keyboard + mouse control.
    */
   public class Ps5MatchSetupUI extends Sprite
   {
      private static const COL_CRIMSON:uint = 0xE11924;
      private static const COL_OBSIDIAN:uint = 0x0A0B10;
      private static const COL_HEADER:uint = 0x1E222E;
      private static const COL_PANEL:uint = 0x0D1018;
      private static const COL_ROW_A:uint = 0x151824;
      private static const COL_ROW_B:uint = 0x11141E;
      private static const COL_OFFWHITE:uint = 0xF4F5F7;
      private static const COL_MUTED:uint = 0x9CA7BA;
      private static const COL_GOLD:uint = 0xF5B324;
      private static const COL_EMERALD:uint = 0x22C55E;

      private var _host:Object;
      private var _w:Number;
      private var _h:Number;
      private var _active:Boolean;

      private var _topH:Number;
      private var _footH:Number;
      private var _panelX:Number;
      private var _panelY:Number;
      private var _panelW:Number;
      private var _panelH:Number;
      private var _contentTop:Number;
      private var _contentBottom:Number;

      private var _tabBtns:Array;
      private var _sectionTitle:TextField;
      private var _sectionSub:TextField;
      private var _contentLayer:Sprite;
      private var _descBarBg:Shape;
      private var _descTf:TextField;

      private var _lastPage:int;
      private var _lastCount:int;
      private var _rows:Array;       // for SCRIPT / RULES / ARENA
      private var _castCards:Array;  // for CAST

      private var _pendingTab:int;
      private var _pendingBox:int;
      private var _pendingDir:int;
      private var _pendingCastSlot:int;

      private var _input:Ps5KeyInput;

      public function Ps5MatchSetupUI(host:Object)
      {
         super();
         this._host = host;
         this._w = (host.screenWidth > 0) ? Number(host.screenWidth) : 600 * Number(host.resX);
         this._h = (host.screenHeight > 0) ? Number(host.screenHeight) : 400 * Number(host.resY);
         if (this._w < 600) this._w = 600;
         if (this._h < 400) this._h = 400;

         this._active = true;
         this._tabBtns = [];
         this._rows = [];
         this._castCards = [];
         this._lastPage = -999;
         this._lastCount = -1;
         this._pendingTab = 0;
         this._pendingBox = 0;
         this._pendingDir = 0;
         this._pendingCastSlot = 0;

         this.buildChrome();

         if (this._host.stage != null)
         {
            this._host.stage.frameRate = 45;
            this._host.stage.addEventListener(KeyboardEvent.KEY_DOWN, this.onShortcutKeyDown, false, 0, true);
         }
         this._input = new Ps5KeyInput(this._host.stage, this._host, this.onInputAction, false, true);
      }

      private function buildChrome():void
      {
         // 1. Darkened 1080p HD backdrop with deep obsidian scrim
         var bg:Bitmap = MenuAssets.createCoverBitmap(MenuAssets.BG_BROCK_ENTRANCE, this._w, this._h);
         bg.transform.colorTransform = new ColorTransform(0.20, 0.21, 0.27, 1, 0, 0, 0, 0);
         bg.cacheAsBitmap = true;
         this.addChild(bg);

         var wash:Shape = new Shape();
         wash.graphics.beginFill(COL_OBSIDIAN, 0.65);
         wash.graphics.drawRect(0, 0, this._w, this._h);
         wash.graphics.endFill();
         wash.cacheAsBitmap = true;
         this.addChild(wash);

         var padX:Number = Math.round(this._w * 0.036);
         this._topH = Math.round(this._h * 0.11);
         this._footH = Math.round(this._h * 0.072);

         // 2. Top Broadcast Tab Bar: EXIT | CAST | SCRIPT | RULES | ARENA | PLAY MATCH
         var topBar:Shape = new Shape();
         topBar.graphics.beginFill(COL_OBSIDIAN, 0.96);
         topBar.graphics.drawRect(0, 0, this._w, this._topH);
         topBar.graphics.endFill();
         topBar.graphics.beginFill(COL_CRIMSON, 1);
         topBar.graphics.drawRect(0, this._topH - 2, this._w, 2);
         topBar.graphics.endFill();
         topBar.cacheAsBitmap = true;
         this.addChild(topBar);

         var btnH:Number = Math.round(this._topH * 0.56);
         var btnY:Number = Math.round((this._topH - btnH) * 0.5);

         var exitW:Number = Math.round(this._w * 0.095);
         var exitBtn:Sprite = this.makeTabButton(1, "EXIT", exitW, btnH, false, false);
         exitBtn.x = padX;
         exitBtn.y = btnY;
         this.addChild(exitBtn);

         var playLabel:String = (int(this._host.optControl) == 0) ? "WATCH MATCH" : "PLAY MATCH";
         var playW:Number = Math.round(this._w * 0.155);
         var playBtn:Sprite = this.makeTabButton(6, playLabel, playW, btnH, true, false);
         playBtn.x = this._w - padX - playW;
         playBtn.y = btnY;
         this.addChild(playBtn);

         // Centered 4 navigation tabs
         var navDefs:Array = [
            {tab: 2, label: "CAST"},
            {tab: 3, label: "SCRIPT"},
            {tab: 4, label: "RULES"},
            {tab: 5, label: "ARENA"}
         ];
         var tabW:Number = Math.round(this._w * 0.125);
         var tabGap:Number = 8;
         var totalNavW:Number = navDefs.length * tabW + (navDefs.length - 1) * tabGap;
         var navStartX:Number = Math.round((this._w - totalNavW) * 0.5);

         for (var ti:int = 0; ti < navDefs.length; ti++)
         {
            var nd:Object = navDefs[ti];
            var tBtn:Sprite = this.makeTabButton(int(nd.tab), String(nd.label), tabW, this._topH - 2, false, true);
            tBtn.x = navStartX + ti * (tabW + tabGap);
            tBtn.y = 0;
            this.addChild(tBtn);
         }

         // 3. Centered Sharp Broadcast Content Panel
         this._panelX = padX;
         this._panelY = this._topH + 14;
         this._panelW = this._w - padX * 2;
         this._panelH = (this._h - this._footH - 14) - this._panelY;
         var hdrH:Number = Math.round(this._h * 0.062);

         var panelBg:Shape = new Shape();
         var pg:Graphics = panelBg.graphics;
         pg.beginFill(COL_PANEL, 0.94);
         pg.lineStyle(1, 0x2B3144, 1);
         pg.drawRect(this._panelX, this._panelY, this._panelW, this._panelH);
         pg.endFill();
         pg.beginFill(COL_HEADER, 1);
         pg.lineStyle(0, 0, 0);
         pg.drawRect(this._panelX, this._panelY, this._panelW, hdrH);
         pg.endFill();
         panelBg.cacheAsBitmap = true;
         this.addChild(panelBg);

         this._sectionTitle = this.makeText("MATCH CARD", Math.max(13, Math.round(hdrH * 0.44)), COL_OFFWHITE, true, 1.4);
         this._sectionTitle.x = this._panelX + 18;
         this._sectionTitle.y = this._panelY + Math.round((hdrH - this._sectionTitle.textHeight) * 0.5) - 2;
         this.addChild(this._sectionTitle);

         this._sectionSub = this.makeText("", Math.max(10, Math.round(hdrH * 0.32)), COL_GOLD, true, 1.0);
         this._sectionSub.y = this._panelY + Math.round((hdrH - this._sectionSub.textHeight) * 0.5) - 2;
         this.addChild(this._sectionSub);

         this._contentTop = this._panelY + hdrH + 12;
         this._contentBottom = this._panelY + this._panelH - 12;

         this._contentLayer = new Sprite();
         this.addChild(this._contentLayer);

         // Rule description bar (shown on RULES tab)
         var descH:Number = Math.round(this._h * 0.068);
         this._descBarBg = new Shape();
         this._descBarBg.graphics.beginFill(COL_HEADER, 0.96);
         this._descBarBg.graphics.lineStyle(1, 0x2E354A, 1);
         this._descBarBg.graphics.drawRect(this._panelX + 14, this._panelY + this._panelH - descH - 10, this._panelW - 28, descH);
         this._descBarBg.graphics.endFill();
         this._descBarBg.visible = false;
         this.addChild(this._descBarBg);

         this._descTf = new TextField();
         this._descTf.selectable = false;
         this._descTf.mouseEnabled = false;
         this._descTf.wordWrap = true;
         this._descTf.multiline = true;
         this._descTf.antiAliasType = AntiAliasType.ADVANCED;
         this._descTf.x = this._panelX + 24;
         this._descTf.y = this._panelY + this._panelH - descH - 5;
         this._descTf.width = this._panelW - 48;
         this._descTf.height = descH - 8;
         var dFmt:TextFormat = new TextFormat("_sans", Math.max(10, Math.round(this._h * 0.0185)), COL_OFFWHITE, true);
         dFmt.align = "center";
         this._descTf.defaultTextFormat = dFmt;
         this._descTf.visible = false;
         this.addChild(this._descTf);

         // 4. Full-Width Obsidian Footer Strip
         this.buildFooterBar(padX, this._h - this._footH, this._footH);
      }

      private function makeTabButton(tabId:int, label:String, w:Number, h:Number, isPrimary:Boolean, isCenterNav:Boolean):Sprite
      {
         var sp:Sprite = new Sprite();
         sp.name = "tab_" + tabId;
         sp.buttonMode = true;
         sp.mouseChildren = false;

         var bg:Shape = new Shape();
         if (isPrimary)
         {
            bg.graphics.beginFill(COL_CRIMSON, 1);
            bg.graphics.drawRect(0, 0, w, h);
            bg.graphics.endFill();
         }
         else if (!isCenterNav)
         {
            bg.graphics.beginFill(COL_HEADER, 0.96);
            bg.graphics.lineStyle(1, 0x3A4258, 1);
            bg.graphics.drawRect(0, 0, w, h);
            bg.graphics.endFill();
         }
         else
         {
            bg.graphics.beginFill(0xFFFFFF, 0.001);
            bg.graphics.drawRect(0, 0, w, h);
            bg.graphics.endFill();
         }
         sp.addChild(bg);

         var activeBar:Shape = new Shape();
         activeBar.graphics.beginFill(COL_CRIMSON, 1);
         activeBar.graphics.drawRect(0, h - 4, w, 4);
         activeBar.graphics.endFill();
         activeBar.graphics.beginFill(0xFFFFFF, 0.08);
         activeBar.graphics.drawRect(0, 0, w, h - 4);
         activeBar.graphics.endFill();
         activeBar.visible = false;
         sp.addChild(activeBar);

         var fSize:int = Math.max(11, Math.round((isCenterNav ? h * 0.34 : h * 0.42)));
         var tf:TextField = this.makeText(label, fSize, isPrimary ? COL_OFFWHITE : (isCenterNav ? COL_MUTED : COL_OFFWHITE), true, 1.2);
         tf.x = Math.round((w - tf.textWidth) * 0.5) - 2;
         tf.y = Math.round((h - tf.textHeight) * 0.5) - 2;
         sp.addChild(tf);

         sp.addEventListener(MouseEvent.CLICK, this.onTabClick, false, 0, true);
         this._tabBtns.push({tabId: tabId, sprite: sp, activeBar: activeBar, tf: tf, isCenterNav: isCenterNav});
         return sp;
      }

      private function buildFooterBar(leftX:Number, yTop:Number, footH:Number):void
      {
         var bar:Sprite = new Sprite();
         var bg:Shape = new Shape();
         bg.graphics.beginFill(COL_OBSIDIAN, 0.94);
         bg.graphics.drawRect(0, yTop, this._w, footH);
         bg.graphics.endFill();
         bg.graphics.beginFill(0xFFFFFF, 0.08);
         bg.graphics.drawRect(0, yTop, this._w, 1);
         bg.graphics.endFill();
         bar.addChild(bg);

         var prompts:Array = [
            {key: "Q / E", label: "SWITCH TAB"},
            {key: "ARROWS", label: "NAV / ADJUST"},
            {key: "ENTER", label: "SELECT"},
            {key: "P", label: "PLAY"},
            {key: "ESC", label: "EXIT"}
         ];
         var cx:Number = leftX;
         var fSize:int = Math.max(9, Math.round(footH * 0.32));
         var pillH:Number = Math.round(footH * 0.54);
         var pillY:Number = yTop + Math.round((footH - pillH) * 0.5);

         for (var i:int = 0; i < prompts.length; i++)
         {
            var p:Object = prompts[i];
            var kTf:TextField = this.makeText(p.key, Math.max(8, fSize - 1), COL_OBSIDIAN, true, 0.5);
            var kw:Number = Math.max(22, Math.round(kTf.textWidth + 14));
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

            cx = lTf.x + lTf.textWidth + 20;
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

      private function computeOvr(charId:int):int
      {
         if (charId <= 0 || !this._host.charStat || !this._host.charStat[charId]) return 0;
         var sum:int = 0;
         for (var s:int = 1; s <= 6; s++) sum += int(this._host.charStat[charId][s]);
         return Math.round(sum / 6);
      }

      private function rebuildTabContent():void
      {
         while (this._contentLayer.numChildren > 0) this._contentLayer.removeChildAt(0);
         this._rows = [];
         this._castCards = [];

         var page:int = int(this._host.screenPage);
         this._lastPage = page;
         this._lastCount = (page == 2) ? int(this._host.no_plays) : int(this._host.no_boxes);

         // Update active tab highlight
         for (var ti:int = 0; ti < this._tabBtns.length; ti++)
         {
            var tb:Object = this._tabBtns[ti];
            if (tb.isCenterNav)
            {
               var isAct:Boolean = (int(tb.tabId) == page);
               tb.activeBar.visible = isAct;
               var tfFmt:TextFormat = (tb.tf as TextField).getTextFormat();
               tfFmt.color = isAct ? COL_OFFWHITE : COL_MUTED;
               (tb.tf as TextField).setTextFormat(tfFmt);
            }
         }

         this._descBarBg.visible = (page == 4);
         this._descTf.visible = (page == 4);

         if (page == 2)
         {
            this._sectionTitle.text = "MATCH CARD — CAST";
            this.buildCastTab();
         }
         else if (page == 3)
         {
            this._sectionTitle.text = "MATCH SCRIPT & PROMOS";
            this.buildOptionsGrid(1);
         }
         else if (page == 4)
         {
            this._sectionTitle.text = "MATCH RULES & STIPULATIONS";
            this.buildOptionsGrid(2);
         }
         else if (page == 5)
         {
            this._sectionTitle.text = "ARENA, RING & WEAPONS";
            this.buildOptionsGrid(2);
         }
      }

      private function buildCastTab():void
      {
         var noWrestlers:int = int(this._host.no_wrestlers);
         var noPlays:int = int(this._host.no_plays);
         var innerX:Number = this._panelX + 18;
         var innerW:Number = this._panelW - 36;
         var availH:Number = this._contentBottom - this._contentTop;

         var cols:int = (noWrestlers <= 2) ? 2 : ((noWrestlers <= 6) ? 2 : 3);
         var wrestlerRows:int = Math.ceil(noWrestlers / cols);
         var hasRef:Boolean = (noPlays > noWrestlers);
         var refH:Number = hasRef ? Math.round(this._h * 0.115) : 0;
         var gapX:Number = 12;
         var gapY:Number = 10;
         var gridH:Number = availH - refH - (hasRef ? 18 : 0);
         var cardW:Number = Math.floor((innerW - gapX * (cols - 1)) / cols);
         var cardH:Number = Math.min(Math.round(this._h * 0.155), Math.floor((gridH - gapY * (wrestlerRows - 1)) / Math.max(1, wrestlerRows)));
         if (cardH < 36) cardH = 36;

         var totalGridH:Number = wrestlerRows * cardH + (wrestlerRows - 1) * gapY;
         var startY:Number = this._contentTop + Math.max(0, Math.round((gridH - totalGridH) * 0.42));

         for (var i:int = 1; i <= noWrestlers; i++)
         {
            var r:int = Math.floor((i - 1) / cols);
            var c:int = (i - 1) % cols;
            var cx:Number = innerX + c * (cardW + gapX);
            var cy:Number = startY + r * (cardH + gapY);
            var roleLbl:String = (i == 1) ? "PLAYER 1" : ("COMPETITOR " + i);
            this.createCastCard(i, roleLbl, cx, cy, cardW, cardH);
         }

         if (hasRef)
         {
            var refCount:int = noPlays - noWrestlers;
            var refW:Number = Math.min(Math.round(innerW * 0.5), Math.floor((innerW - gapX * (refCount - 1)) / refCount));
            var refStartX:Number = innerX + Math.round((innerW - (refCount * refW + (refCount - 1) * gapX)) * 0.5);
            var refY:Number = this._contentBottom - refH;
            for (var ri:int = 1; ri <= refCount; ri++)
            {
               var slotId:int = noWrestlers + ri;
               this.createCastCard(slotId, (refCount > 1 ? ("REFEREE " + ri) : "OFFICIAL REFEREE"), refStartX + (ri - 1) * (refW + gapX), refY, refW, refH);
            }
         }
      }

      private function createCastCard(slotId:int, roleLabel:String, x:Number, y:Number, w:Number, h:Number):void
      {
         var sp:Sprite = new Sprite();
         sp.name = "cst_" + slotId;
         sp.buttonMode = true;
         sp.mouseChildren = false;
         sp.x = x;
         sp.y = y;

         var bgNorm:Shape = new Shape();
         bgNorm.graphics.beginFill(COL_ROW_A, 0.96);
         bgNorm.graphics.lineStyle(1, 0x2B3246, 1);
         bgNorm.graphics.drawRect(0, 0, w, h);
         bgNorm.graphics.endFill();
         sp.addChild(bgNorm);

         var bgAct:Shape = new Shape();
         bgAct.graphics.beginFill(COL_OFFWHITE, 1);
         bgAct.graphics.drawRect(0, 0, w, h);
         bgAct.graphics.endFill();
         bgAct.graphics.beginFill(COL_CRIMSON, 1);
         bgAct.graphics.drawRect(0, 0, w, 3);
         bgAct.graphics.drawRect(0, h - 3, w, 3);
         bgAct.graphics.endFill();
         bgAct.visible = false;
         sp.addChild(bgAct);

         var roleTf:TextField = this.makeText(roleLabel, Math.max(9, Math.round(h * 0.17)), COL_CRIMSON, true, 1.2);
         roleTf.x = 14;
         roleTf.y = Math.round(h * 0.14);
         sp.addChild(roleTf);

         var nameTf:TextField = new TextField();
         nameTf.selectable = false;
         nameTf.mouseEnabled = false;
         nameTf.antiAliasType = AntiAliasType.ADVANCED;
         nameTf.autoSize = TextFieldAutoSize.NONE;
         nameTf.x = 14;
         sp.addChild(nameTf);

         var fedTf:TextField = this.makeText("", Math.max(9, Math.round(h * 0.16)), COL_MUTED, true, 0.8);
         fedTf.x = 14;
         fedTf.y = Math.round(h * 0.72);
         sp.addChild(fedTf);

         var ovrTf:TextField = this.makeText("", Math.max(12, Math.round(h * 0.28)), COL_GOLD, true, 0.5);
         sp.addChild(ovrTf);

         sp.addEventListener(MouseEvent.MOUSE_OVER, this.onCastHover, false, 0, true);
         sp.addEventListener(MouseEvent.CLICK, this.onCastClick, false, 0, true);
         this._contentLayer.addChild(sp);

         this._castCards.push({
            slotId: slotId,
            sprite: sp,
            bgAct: bgAct,
            roleTf: roleTf,
            nameTf: nameTf,
            fedTf: fedTf,
            ovrTf: ovrTf,
            w: w,
            h: h
         });
      }

      private function buildOptionsGrid(cols:int):void
      {
         var count:int = int(this._host.no_boxes);
         if (count <= 0) return;

         var innerX:Number = this._panelX + 14;
         var innerW:Number = this._panelW - 28;
         var bottomPad:Number = (int(this._host.screenPage) == 4) ? (Math.round(this._h * 0.068) + 18) : 0;
         var availH:Number = (this._contentBottom - bottomPad) - this._contentTop;

         var rowsPerCol:int = Math.ceil(count / cols);
         var gapX:Number = 10;
         var gapY:Number = 3;
         var cellW:Number = Math.floor((innerW - gapX * (cols - 1)) / cols);
         var rowH:Number = Math.min(Math.round(this._h * 0.072), Math.floor((availH - gapY * (rowsPerCol - 1)) / Math.max(1, rowsPerCol)));
         if (rowH < 22) rowH = 22;

         var baseFont:int = Math.max(10, Math.min(14, Math.round(rowH * 0.43)));

         for (var i:int = 1; i <= count; i++)
         {
            var r:int = Math.floor((i - 1) / cols);
            var c:int = (i - 1) % cols;
            var rx:Number = innerX + c * (cellW + gapX);
            var ry:Number = this._contentTop + r * (rowH + gapY);

            var sp:Sprite = new Sprite();
            sp.name = "opt_" + i;
            sp.buttonMode = true;
            sp.mouseChildren = false;
            sp.x = rx;
            sp.y = ry;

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

            var lblTf:TextField = new TextField();
            lblTf.selectable = false;
            lblTf.mouseEnabled = false;
            lblTf.antiAliasType = AntiAliasType.ADVANCED;
            lblTf.autoSize = TextFieldAutoSize.NONE;
            lblTf.x = 12;
            sp.addChild(lblTf);

            var valTf:TextField = new TextField();
            valTf.selectable = false;
            valTf.mouseEnabled = false;
            valTf.antiAliasType = AntiAliasType.ADVANCED;
            valTf.autoSize = TextFieldAutoSize.NONE;
            sp.addChild(valTf);

            var togglePill:Shape = new Shape();
            sp.addChild(togglePill);

            var arrowL:TextField = this.makeText("<", baseFont, COL_OBSIDIAN, true, 0);
            arrowL.x = Math.round(cellW * 0.48);
            arrowL.y = Math.round((rowH - arrowL.textHeight) * 0.5) - 2;
            arrowL.visible = false;
            sp.addChild(arrowL);

            var arrowR:TextField = this.makeText(">", baseFont, COL_OBSIDIAN, true, 0);
            arrowR.x = cellW - 18;
            arrowR.y = Math.round((rowH - arrowR.textHeight) * 0.5) - 2;
            arrowR.visible = false;
            sp.addChild(arrowR);

            sp.addEventListener(MouseEvent.MOUSE_OVER, this.onOptHover, false, 0, true);
            sp.addEventListener(MouseEvent.CLICK, this.onOptClick, false, 0, true);
            this._contentLayer.addChild(sp);

            this._rows.push({
               boxIdx: i,
               sprite: sp,
               bgAct: bgAct,
               lblTf: lblTf,
               valTf: valTf,
               togglePill: togglePill,
               arrowL: arrowL,
               arrowR: arrowR,
               w: cellW,
               h: rowH,
               baseFont: baseFont
            });
         }
      }

      private function getRowLabel(page:int, boxIdx:int):String
      {
         var raw:String = (this._host.menuTitle && this._host.menuTitle[boxIdx]) ? String(this._host.menuTitle[boxIdx]) : "";
         raw = raw.replace(":", "");
         if (raw.length > 0) return raw.toUpperCase();
         if (page == 5)
         {
            if (boxIdx == 16) return "FURNITURE QTY";
            if (boxIdx == 17) return "FURNITURE TYPE";
            if (boxIdx == 18) return "FURNITURE ZONE";
            if (boxIdx == 19) return "WEAPONS QTY";
            if (boxIdx == 20) return "WEAPON TYPE";
            if (boxIdx == 21) return "WEAPON ZONE";
         }
         return "OPTION " + boxIdx;
      }

      private function isRuleToggle(page:int, boxIdx:int):Boolean
      {
         return (page == 4 && boxIdx >= 8 && boxIdx <= 11);
      }

      private function getRuleToggleState(boxIdx:int):Boolean
      {
         if (boxIdx == 8) return int(this._host.matchPins) > 0;
         if (boxIdx == 9) return int(this._host.matchSubs) > 0;
         if (boxIdx == 10) return int(this._host.matchSmash) > 0;
         if (boxIdx == 11) return int(this._host.matchBlood) > 0;
         return false;
      }

      public function applyPendingActions():void
      {
         if (!this._active) return;
         if (this._input != null) this._input.tick();

         // Clear legacy invisible menuBox clicks so only PS5 UI controls fire
         for (var k:int = 1; k <= int(this._host.no_boxes); k++)
         {
            this._host.menuClicked[k] = 0;
         }

         if (this._pendingTab > 0)
         {
            var t:int = this._pendingTab;
            this._pendingTab = 0;
            this._host.ChangeTab(t);
            return;
         }

         if (this._pendingCastSlot > 0 && int(this._host.screenPage) == 2)
         {
            var slot:int = this._pendingCastSlot;
            this._pendingCastSlot = 0;
            if (this._host.sProceed != null) this._host.sProceed.play();
            this._host.foc = slot;
            this._host.matchCastSlot = slot;
            this._host.go = 3;
            return;
         }

         if (this._pendingBox > 0 && this._pendingBox <= int(this._host.no_boxes))
         {
            this._host.foc = this._pendingBox;
            this._host.menuClicked[this._pendingBox] = this._pendingDir;
            this._host.keytim = 0;
            this._pendingBox = 0;
            this._pendingDir = 0;
         }
      }

      public function syncAndRender():void
      {
         if (!this._active) return;

         if (this.parent == this._host)
         {
            this._host.setChildIndex(this, this._host.numChildren - 1);
         }

         // Hide ALL legacy Match Setup visuals (fountain pen, tabs, floating text, invisible checkboxes!)
         if (this._host.gTabs != null) this._host.gTabs.visible = false;
         if (this._host.gPen != null) this._host.gPen.visible = false;
         if (this._host.gCash != null) this._host.gCash.visible = false;
         if (this._host.ps5Chrome != null) this._host.ps5Chrome.visible = false;
         var i:int = 0;
         for (i = 1; i <= int(this._host.no_names); i++)
         {
            if (this._host.nameBox && this._host.nameBox[i]) this._host.nameBox[i].visible = false;
         }
         for (i = 1; i <= int(this._host.no_boxes); i++)
         {
            if (this._host.menuBox && this._host.menuBox[i]) this._host.menuBox[i].visible = false;
         }
         for (i = 0; i <= int(this._host.no_textfields); i++)
         {
            if (this._host.textMessage && this._host.textMessage[i]) this._host.textMessage[i].visible = false;
            if (this._host.textOutline && this._host.textOutline[i]) this._host.textOutline[i].visible = false;
         }

         var page:int = int(this._host.screenPage);
         var curCount:int = (page == 2) ? int(this._host.no_plays) : int(this._host.no_boxes);
         if (page != this._lastPage || curCount != this._lastCount)
         {
            this.rebuildTabContent();
         }

         // Update right-hand subtitle with current Match Preset + Venue
         var presetName:String = (this._host.textPreset && this._host.textPreset[this._host.matchPreset]) ? String(this._host.textPreset[this._host.matchPreset]).toUpperCase() : "EXHIBITION";
         var venueName:String = (this._host.textVenue && this._host.textVenue[this._host.arenaVenue]) ? String(this._host.textVenue[this._host.arenaVenue]).toUpperCase() : "";
         this._sectionSub.text = (venueName.length > 0) ? (presetName + "  •  " + venueName) : presetName;
         this._sectionSub.x = (this._panelX + this._panelW) - this._sectionSub.textWidth - 18;

         var foc:int = int(this._host.foc);

         if (page == 2)
         {
            this.syncCastTab(foc);
         }
         else
         {
            this.syncOptionsGrid(page, foc);
         }
      }

      private function syncCastTab(foc:int):void
      {
         for (var i:int = 0; i < this._castCards.length; i++)
         {
            var c:Object = this._castCards[i];
            var slot:int = int(c.slotId);
            var active:Boolean = (foc == slot);
            c.bgAct.visible = active;

            var charId:int = (this._host.matchCast && this._host.matchCast[slot]) ? int(this._host.matchCast[slot]) : 0;
            var cName:String = (charId > 0 && this._host.charName && this._host.charName[charId]) ? String(this._host.charName[charId]).toUpperCase() : "SELECT SUPERSTAR";
            var fedId:int = (charId > 0 && this._host.charFed) ? int(this._host.charFed[charId]) : 0;
            var fedStr:String = (fedId > 0 && this._host.fedName && this._host.fedName[fedId]) ? String(this._host.fedName[fedId]).toUpperCase() : "CLICK OR PRESS ENTER";
            var ovr:int = this.computeOvr(charId);

            var ntf:TextField = c.nameTf as TextField;
            this.fitText(ntf, cName, Math.max(12, Math.round(c.h * 0.25)), active ? COL_OBSIDIAN : COL_OFFWHITE, c.w - 86, 0.5);
            ntf.y = Math.round((c.h - ntf.textHeight) * 0.5) - 2;

            var ftf:TextField = c.fedTf as TextField;
            ftf.text = fedStr;
            var fFmt:TextFormat = ftf.getTextFormat();
            fFmt.color = active ? 0x334155 : COL_MUTED;
            ftf.setTextFormat(fFmt);

            var otf:TextField = c.ovrTf as TextField;
            otf.text = (ovr > 0) ? ("OVR " + ovr) : "PICK";
            var oFmt:TextFormat = otf.getTextFormat();
            oFmt.color = active ? COL_CRIMSON : ((ovr >= 90) ? COL_GOLD : COL_OFFWHITE);
            otf.setTextFormat(oFmt);
            otf.x = c.w - otf.textWidth - 14;
            otf.y = Math.round((c.h - otf.textHeight) * 0.5) - 2;
         }
      }

      private function syncOptionsGrid(page:int, foc:int):void
      {
         for (var i:int = 0; i < this._rows.length; i++)
         {
            var r:Object = this._rows[i];
            var bIdx:int = int(r.boxIdx);
            var active:Boolean = (foc == bIdx);
            var enabled:Boolean = (this._host.menuActive == null || this._host.menuActive[bIdx] != 0);

            r.sprite.alpha = enabled ? 1.0 : 0.38;
            r.bgAct.visible = active;

            var lbl:String = this.getRowLabel(page, bIdx);
            var ltf:TextField = r.lblTf as TextField;
            this.fitText(ltf, lbl, int(r.baseFont), active ? COL_OBSIDIAN : COL_MUTED, Math.round(r.w * 0.44), 0.5);
            ltf.y = Math.round((r.h - ltf.textHeight) * 0.5) - 2;

            var vtf:TextField = r.valTf as TextField;
            var tPill:Shape = r.togglePill as Shape;
            tPill.graphics.clear();

            if (this.isRuleToggle(page, bIdx))
            {
               var on:Boolean = this.getRuleToggleState(bIdx);
               var pw:Number = 54;
               var ph:Number = Math.min(r.h - 6, 20);
               var px:Number = Math.round(r.w * 0.74 - pw * 0.5);
               var py:Number = Math.round((r.h - ph) * 0.5);
               tPill.graphics.beginFill(on ? COL_EMERALD : 0x334155, 1);
               tPill.graphics.drawRect(px, py, pw, ph);
               tPill.graphics.endFill();

               this.fitText(vtf, on ? "ON" : "OFF", Math.max(9, int(r.baseFont) - 1), COL_OFFWHITE, pw - 6, 0.8);
               vtf.x = Math.round(px + (pw - vtf.textWidth) * 0.5) - 2;
               vtf.y = Math.round(py + (ph - vtf.textHeight) * 0.5) - 2;
               r.arrowL.visible = false;
               r.arrowR.visible = false;
            }
            else
            {
               var valStr:String = (this._host.menuVariable && this._host.menuVariable[bIdx] != null) ? String(this._host.menuVariable[bIdx]).toUpperCase() : "";
               this.fitText(vtf, valStr, int(r.baseFont), active ? COL_OBSIDIAN : COL_OFFWHITE, Math.round(r.w * 0.40), 0.4);
               vtf.x = Math.round(r.w * 0.73 - vtf.textWidth * 0.5) - 2;
               vtf.y = Math.round((r.h - vtf.textHeight) * 0.5) - 2;
               r.arrowL.visible = active && enabled;
               r.arrowR.visible = active && enabled;
            }
         }

         if (page == 4)
         {
            var desc:String = (this._host.stringer && String(this._host.stringer).length > 0) ? String(this._host.stringer) : "Configure match format, rules, win conditions, and championship stakes.";
            this._descTf.text = desc;
         }
      }

      private function onShortcutKeyDown(e:KeyboardEvent):void
      {
         if (!this._active) return;
         var page:int = int(this._host.screenPage);
         if (e.keyCode == Keyboard.Q)
         {
            var prev:int = (page > 2) ? (page - 1) : 5;
            this._pendingTab = prev;
         }
         else if (e.keyCode == Keyboard.E)
         {
            var next:int = (page < 5) ? (page + 1) : 2;
            this._pendingTab = next;
         }
         else if (e.keyCode == Keyboard.P)
         {
            this._pendingTab = 6;
         }
      }

      private function onInputAction(act:String):void
      {
         if (!this._active) return;
         var page:int = int(this._host.screenPage);

         if (act == "back")
         {
            this._pendingTab = 1;
            return;
         }

         if (page == 2)
         {
            var total:int = int(this._host.no_plays);
            if (total <= 0) return;
            var cf:int = int(this._host.foc);
            if (cf < 1 || cf > total) cf = 1;
            if (act == "left" || act == "up")
            {
               this._host.foc = (cf > 1) ? (cf - 1) : total;
               if (this._host.sBrowse != null) this._host.sBrowse.play();
            }
            else if (act == "right" || act == "down")
            {
               this._host.foc = (cf < total) ? (cf + 1) : 1;
               if (this._host.sBrowse != null) this._host.sBrowse.play();
            }
            else if (act == "select")
            {
               this._pendingCastSlot = cf;
            }
            return;
         }

         var count:int = int(this._host.no_boxes);
         if (count <= 0) return;
         var foc:int = int(this._host.foc);
         if (foc < 1 || foc > count) foc = 1;

         if (act == "up")
         {
            this._host.foc = (foc > 1) ? (foc - 1) : count;
            if (this._host.sBrowse != null) this._host.sBrowse.play();
         }
         else if (act == "down")
         {
            this._host.foc = (foc < count) ? (foc + 1) : 1;
            if (this._host.sBrowse != null) this._host.sBrowse.play();
         }
         else if (act == "left")
         {
            this._pendingBox = foc;
            this._pendingDir = -1;
         }
         else if (act == "right" || act == "select")
         {
            this._pendingBox = foc;
            this._pendingDir = 1;
         }
      }

      private function onTabClick(e:MouseEvent):void
      {
         if (!this._active) return;
         this._pendingTab = int((e.currentTarget as Sprite).name.substr(4));
      }

      private function onCastHover(e:MouseEvent):void
      {
         if (!this._active) return;
         var slot:int = int((e.currentTarget as Sprite).name.substr(4));
         if (slot != int(this._host.foc))
         {
            this._host.foc = slot;
            if (this._host.sBrowse != null) this._host.sBrowse.play();
         }
      }

      private function onCastClick(e:MouseEvent):void
      {
         if (!this._active) return;
         this._pendingCastSlot = int((e.currentTarget as Sprite).name.substr(4));
      }

      private function onOptHover(e:MouseEvent):void
      {
         if (!this._active) return;
         var bIdx:int = int((e.currentTarget as Sprite).name.substr(4));
         if (bIdx != int(this._host.foc))
         {
            this._host.foc = bIdx;
            if (this._host.sBrowse != null) this._host.sBrowse.play();
         }
      }

      private function onOptClick(e:MouseEvent):void
      {
         if (!this._active) return;
         var sp:Sprite = e.currentTarget as Sprite;
         var bIdx:int = int(sp.name.substr(4));
         this._host.foc = bIdx;
         var dir:int = 1;
         if (!this.isRuleToggle(int(this._host.screenPage), bIdx))
         {
            for (var i:int = 0; i < this._rows.length; i++)
            {
               if (int(this._rows[i].boxIdx) == bIdx)
               {
                  if (e.localX < this._rows[i].w * 0.72) dir = -1;
                  break;
               }
            }
         }
         this._pendingBox = bIdx;
         this._pendingDir = dir;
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
            this._host.stage.removeEventListener(KeyboardEvent.KEY_DOWN, this.onShortcutKeyDown);
            this._host.stage.frameRate = (this._host.optFrameRate > 0) ? int(this._host.optFrameRate) : 15;
         }
         if (this.parent != null) this.parent.removeChild(this);
      }
   }
}
