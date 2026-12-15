package wr3d.ui
{
   import flash.desktop.NativeApplication;
   import flash.display.Bitmap;
   import flash.display.GradientType;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.filters.DropShadowFilter;
   import flash.filters.GlowFilter;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.text.AntiAliasType;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;

   /**
    * Complete ground-up PS5 / WWE 2K26 Main Menu for WR3D X MOD.
    * Renders native 1080p crossfading hero backdrops, custom vector WWE 2K26 lockup,
    * horizontal widescreen card carousel with spring/ease-out motion, and full mouse/keyboard/gamepad nav.
    */
   public class Ps5MainMenu extends Sprite
   {
      private static const COL_CRIMSON:uint = 0xE11924;
      private static const COL_OBSIDIAN:uint = 0x0A0B10;
      private static const COL_CARD_BAR:uint = 0x11131B;
      private static const COL_OFFWHITE:uint = 0xF4F5F7;
      private static const COL_MUTED:uint = 0xB8C0CC;

      private var _host:Object;
      private var _w:Number;
      private var _h:Number;
      private var _active:Boolean;

      // Backdrop layers
      private var _bgLayer:Sprite;
      private var _bgCurrent:Bitmap;
      private var _bgNext:Bitmap;
      private var _bgCurrentIdx:int;
      private var _bgFadeAlpha:Number;
      private var _kenBurnsPhase:Number;
      private var _idleCycleTicks:int;
      private var _scrim:Shape;

      // Header & brand layers
      private var _headerLayer:Sprite;
      private var _headerTitle:TextField;
      private var _versionTag:TextField;
      private var _backBtn:Sprite;

      private var _heroLayer:Sprite;
      private var _modeSubtitle:TextField;
      private var _modeDesc:TextField;
      private var _heroSlideOffset:Number;

      // Bottom PS5 card carousel
      private var _cardsLayer:Sprite;
      private var _cards:Array;
      private var _cardDefs:Array;
      private var _selectedIndex:int;
      private var _currentPage:int;
      private var _inputCooldown:int;
      private var _enterFrameCount:int;

      // Bottom console prompt bar
      private var _promptLayer:Sprite;

      public function Ps5MainMenu(host:Object)
      {
         super();
         this._host = host;
         this._w = (host.screenWidth > 0) ? Number(host.screenWidth) : 600 * Number(host.resX);
         this._h = (host.screenHeight > 0) ? Number(host.screenHeight) : 400 * Number(host.resY);
         if (this._w < 600) this._w = 600;
         if (this._h < 400) this._h = 400;

         this._active = true;
         this._bgCurrentIdx = -1;
         this._bgFadeAlpha = 1;
         this._kenBurnsPhase = 0;
         this._idleCycleTicks = 0;
         this._selectedIndex = 0;
         this._currentPage = -1;
         this._inputCooldown = 8;
         this._enterFrameCount = 0;
         this._heroSlideOffset = 0;
         this._cards = [];
         this._cardDefs = [];

         this.buildLayers();
         this.rebuildForPage(int(this._host.screenPage) > 0 ? int(this._host.screenPage) : 11);

         if (this._host.stage != null)
         {
            this._host.stage.addEventListener(KeyboardEvent.KEY_DOWN, this.onKeyDown, false, 0, true);
         }
      }

      private function buildLayers():void
      {
         // 1. Full-bleed 1080p Hero Backdrop container
         this._bgLayer = new Sprite();
         this._bgLayer.scrollRect = new Rectangle(0, 0, this._w, this._h);
         this.addChild(this._bgLayer);

         // 2. Cinematic Broadcast Vignette Scrim (left + bottom dark gradient for razor-sharp contrast)
         this._scrim = new Shape();
         var g:Graphics = this._scrim.graphics;
         var mLeft:Matrix = new Matrix();
         mLeft.createGradientBox(this._w * 0.72, this._h, 0, 0, 0);
         g.beginGradientFill(GradientType.LINEAR, [COL_OBSIDIAN, COL_OBSIDIAN, COL_OBSIDIAN], [0.88, 0.45, 0.0], [0, 145, 255], mLeft);
         g.drawRect(0, 0, this._w * 0.72, this._h);
         g.endFill();

         var mBot:Matrix = new Matrix();
         mBot.createGradientBox(this._w, this._h * 0.56, Math.PI * 0.5, 0, this._h * 0.44);
         g.beginGradientFill(GradientType.LINEAR, [COL_OBSIDIAN, COL_OBSIDIAN, COL_OBSIDIAN], [0.0, 0.72, 0.96], [0, 140, 255], mBot);
         g.drawRect(0, this._h * 0.44, this._w, this._h * 0.56);
         g.endFill();

         var mTop:Matrix = new Matrix();
         mTop.createGradientBox(this._w, this._h * 0.22, Math.PI * 0.5, 0, 0);
         g.beginGradientFill(GradientType.LINEAR, [COL_OBSIDIAN, COL_OBSIDIAN], [0.78, 0.0], [0, 255], mTop);
         g.drawRect(0, 0, this._w, this._h * 0.22);
         g.endFill();
         this.addChild(this._scrim);

         // 3. Top Broadcast Header Bar
         this._headerLayer = new Sprite();
         this.addChild(this._headerLayer);

         var padX:Number = Math.round(this._w * 0.045);
         var topY:Number = Math.round(this._h * 0.048);

         // Small crimson pill accent beside section title
         var accentBar:Shape = new Shape();
         accentBar.graphics.beginFill(COL_CRIMSON, 1);
         accentBar.graphics.drawRect(padX, topY + 3, 5, Math.round(this._h * 0.032));
         accentBar.graphics.endFill();
         this._headerLayer.addChild(accentBar);

         this._headerTitle = this.makeText("MAIN MENU", Math.round(this._h * 0.032), COL_OFFWHITE, true, false, 2.5);
         this._headerTitle.x = padX + 14;
         this._headerTitle.y = topY;
         this._headerLayer.addChild(this._headerTitle);

         this._versionTag = this.makeText("WR3D X MOD  |  2K26 EDITION", Math.round(this._h * 0.020), COL_MUTED, true, false, 1.5);
         this._versionTag.x = this._w - padX - this._versionTag.width;
         this._versionTag.y = topY + 4;
         this._headerLayer.addChild(this._versionTag);

         // Clickable Back button (shown on sub-pages)
         this._backBtn = new Sprite();
         this._backBtn.buttonMode = true;
         this._backBtn.mouseChildren = false;
         var backBg:Shape = new Shape();
         var bw:Number = Math.round(this._w * 0.11);
         var bh:Number = Math.round(this._h * 0.052);
         backBg.graphics.beginFill(COL_CARD_BAR, 0.9);
         backBg.graphics.lineStyle(1.5, COL_CRIMSON, 0.9);
         backBg.graphics.drawRoundRect(0, 0, bw, bh, 4, 4);
         backBg.graphics.endFill();
         this._backBtn.addChild(backBg);
         var backLbl:TextField = this.makeText("<  BACK", Math.round(this._h * 0.022), COL_OFFWHITE, true, false, 1.5);
         backLbl.x = (bw - backLbl.width) * 0.5;
         backLbl.y = (bh - backLbl.height) * 0.5;
         this._backBtn.addChild(backLbl);
         this._backBtn.x = this._w - padX - bw;
         this._backBtn.y = topY + Math.round(this._h * 0.045);
         this._backBtn.addEventListener(MouseEvent.CLICK, this.onBackClicked, false, 0, true);
         this._headerLayer.addChild(this._backBtn);

         // 4. Asymmetric Left-Center WWE 2K26 Brand Lockup + Dynamic Mode Info
         this._heroLayer = new Sprite();
         this.addChild(this._heroLayer);
         this.buildBrandLockup(padX, Math.round(this._h * 0.28));

         this._modeSubtitle = this.makeText("", Math.round(this._h * 0.030), COL_OFFWHITE, true, false, 1.8);
         this._modeSubtitle.x = padX;
         this._modeSubtitle.y = Math.round(this._h * 0.49);
         this._modeSubtitle.filters = [new DropShadowFilter(2, 90, 0x000000, 0.85, 6, 6, 1.4)];
         this._heroLayer.addChild(this._modeSubtitle);

         this._modeDesc = this.makeText("", Math.round(this._h * 0.022), COL_MUTED, false, false, 0.4);
         this._modeDesc.x = padX;
         this._modeDesc.y = Math.round(this._h * 0.545);
         this._modeDesc.filters = [new DropShadowFilter(1, 90, 0x000000, 0.8, 4, 4, 1.2)];
         this._heroLayer.addChild(this._modeDesc);

         // 5. Bottom PS5 Widescreen Card Carousel
         this._cardsLayer = new Sprite();
         this.addChild(this._cardsLayer);

         // 6. Bottom Console Prompt Bar
         this._promptLayer = new Sprite();
         this.addChild(this._promptLayer);
         this.buildPromptBar(padX, Math.round(this._h * 0.925));
      }

      private function buildBrandLockup(originX:Number, originY:Number):void
      {
         var lockup:Sprite = new Sprite();
         lockup.x = originX;
         lockup.y = originY;
         lockup.filters = [new DropShadowFilter(4, 90, 0x000000, 0.85, 14, 14, 1.5)];

         var s:Number = this._h / 400; // Clean scale factor relative to stage height

         // Sharp angular WWE-inspired W emblem in crisp white with crimson underline slash
         var wMark:Shape = new Shape();
         var g:Graphics = wMark.graphics;
         g.beginFill(COL_OFFWHITE, 1);
         // Outer W strokes
         g.moveTo(0, 0);
         g.lineTo(11 * s, 0);
         g.lineTo(24 * s, 44 * s);
         g.lineTo(35 * s, 14 * s);
         g.lineTo(44 * s, 14 * s);
         g.lineTo(55 * s, 44 * s);
         g.lineTo(68 * s, 0);
         g.lineTo(79 * s, 0);
         g.lineTo(60 * s, 60 * s);
         g.lineTo(49 * s, 60 * s);
         g.lineTo(39.5 * s, 32 * s);
         g.lineTo(30 * s, 60 * s);
         g.lineTo(19 * s, 60 * s);
         g.lineTo(0, 0);
         g.endFill();

         // Signature crimson underline slash
         g.beginFill(COL_CRIMSON, 1);
         g.moveTo(8 * s, 66 * s);
         g.lineTo(72 * s, 61 * s);
         g.lineTo(68 * s, 68 * s);
         g.lineTo(4 * s, 72 * s);
         g.lineTo(8 * s, 66 * s);
         g.endFill();
         lockup.addChild(wMark);

         // Heavy italic "2K" in Broadcast Crimson
         var tf2K:TextField = this.makeText("2K", Math.round(68 * s), COL_CRIMSON, true, true, -2);
         tf2K.x = Math.round(88 * s);
         tf2K.y = Math.round(-6 * s);
         lockup.addChild(tf2K);

         // Heavy italic "26" in Crisp Off-White
         var tf26:TextField = this.makeText("26", Math.round(68 * s), COL_OFFWHITE, true, true, -2);
         tf26.x = tf2K.x + tf2K.width - Math.round(6 * s);
         tf26.y = tf2K.y;
         lockup.addChild(tf26);

         this._heroLayer.addChild(lockup);
      }

      private function buildPromptBar(startX:Number, yPos:Number):void
      {
         var prompts:Array = [
            {key: "ENTER", label: "SELECT"},
            {key: "ESC", label: "BACK"},
            {key: "<  >", label: "NAVIGATE"},
            {key: "O", label: "OPTIONS"}
         ];
         var cx:Number = startX;
         var fontSize:int = Math.round(this._h * 0.020);
         for (var i:int = 0; i < prompts.length; i++)
         {
            var p:Object = prompts[i];
            var badgeTf:TextField = this.makeText(p.key, Math.max(10, fontSize - 2), COL_OBSIDIAN, true, false, 0.8);
            var bw:Number = badgeTf.width + 12;
            var bh:Number = badgeTf.height + 4;

            var pill:Shape = new Shape();
            pill.graphics.beginFill(COL_OFFWHITE, 0.92);
            pill.graphics.drawRoundRect(cx, yPos, bw, bh, 4, 4);
            pill.graphics.endFill();
            this._promptLayer.addChild(pill);

            badgeTf.x = cx + 6;
            badgeTf.y = yPos + 2;
            this._promptLayer.addChild(badgeTf);

            var lblTf:TextField = this.makeText(p.label, fontSize, COL_OFFWHITE, true, false, 1.2);
            lblTf.x = cx + bw + 7;
            lblTf.y = yPos + 1;
            this._promptLayer.addChild(lblTf);

            cx = lblTf.x + lblTf.width + Math.round(this._w * 0.028);
         }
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

      public function rebuildForPage(page:int):void
      {
         this._currentPage = page;
         this._selectedIndex = 0;
         this._enterFrameCount = 0;

         // Clear previous cards
         while (this._cardsLayer.numChildren > 0)
         {
            this._cardsLayer.removeChildAt(0);
         }
         this._cards = [];
         this._cardDefs = this.getCardDefsForPage(page);

         this._backBtn.visible = (page != 11 && page != 1);

         if (page == 11 || page == 1) this._headerTitle.text = "MAIN MENU";
         else if (page == 12) this._headerTitle.text = "PLAY MODES";
         else if (page == 15) this._headerTitle.text = "MY UNIVERSE";
         else if (page == 13) this._headerTitle.text = (this._host.gamMode == 2) ? "GM MODE" : "MY CAREER";
         else if (page == 14) this._headerTitle.text = "START NEW CAREER?";
         else if (page == 16) this._headerTitle.text = (this._host.screenAgenda == -4) ? "BACKUP ROSTERS" : "CONFIRM RESET";
         else if (page == 17) this._headerTitle.text = "LICENSE";

         var count:int = this._cardDefs.length;
         if (count == 0)
         {
            return;
         }

         var padX:Number = Math.round(this._w * 0.045);
         var gap:Number = Math.round(this._w * 0.016);
         var availW:Number = this._w - padX * 2;
         var maxCardW:Number = Math.round(this._w * 0.22);
         var cardW:Number = Math.min(maxCardW, Math.floor((availW - gap * (count - 1)) / count));
         var cardH:Number = Math.round(cardW * 0.62); // Sleek 16:10 widescreen console tile
         var footerH:Number = Math.round(cardH * 0.24);
         var baseY:Number = Math.round(this._h * 0.66);
         var totalW:Number = count * cardW + (count - 1) * gap;
         var startX:Number = (count >= 4) ? padX : Math.round((this._w - totalW) * 0.5);

         for (var i:int = 0; i < count; i++)
         {
            var def:Object = this._cardDefs[i];
            var card:Sprite = this.createCard(def, i, cardW, cardH, footerH);
            var targetX:Number = startX + i * (cardW + gap) + cardW * 0.5;
            var targetY:Number = baseY + cardH * 0.5;
            card.x = targetX;
            card.y = targetY + 26 + i * 8; // Staggered slide-up reveal
            card.alpha = 0;
            this._cardsLayer.addChild(card);

            this._cards.push({
               sprite: card,
               def: def,
               baseX: targetX,
               baseY: targetY,
               curScale: 0.96,
               curY: card.y,
               delay: i * 2
            });
         }

         this.focusCard(0, false);
      }

      private function createCard(def:Object, idx:int, w:Number, h:Number, footerH:Number):Sprite
      {
         var card:Sprite = new Sprite();
         card.buttonMode = true;
         card.mouseChildren = false;
         card.name = "card_" + idx;

         var halfW:Number = w * 0.5;
         var halfH:Number = h * 0.5;
         var imgH:Number = h - footerH;

         // Dark backing plate
         var plate:Shape = new Shape();
         plate.graphics.beginFill(COL_CARD_BAR, 1);
         plate.graphics.drawRect(-halfW, -halfH, w, h);
         plate.graphics.endFill();
         card.addChild(plate);

         // Masked 1080p thumbnail image
         var imgWrap:Sprite = new Sprite();
         imgWrap.x = -halfW;
         imgWrap.y = -halfH;
         var bmp:Bitmap = MenuAssets.createCoverBitmap(int(def.bg), w, imgH);
         imgWrap.addChild(bmp);
         var maskShape:Shape = new Shape();
         maskShape.graphics.beginFill(0xFFFFFF, 1);
         maskShape.graphics.drawRect(0, 0, w, imgH);
         maskShape.graphics.endFill();
         imgWrap.addChild(maskShape);
         imgWrap.mask = maskShape;
         card.addChild(imgWrap);

         // Dim overlay for unfocused state
         var dimOverlay:Shape = new Shape();
         dimOverlay.name = "dim";
         dimOverlay.graphics.beginFill(COL_OBSIDIAN, 0.38);
         dimOverlay.graphics.drawRect(-halfW, -halfH, w, imgH);
         dimOverlay.graphics.endFill();
         card.addChild(dimOverlay);

         // Footer strip (switches to Broadcast Crimson when focused!)
         var footerActive:Shape = new Shape();
         footerActive.name = "footerActive";
         footerActive.graphics.beginFill(COL_CRIMSON, 1);
         footerActive.graphics.drawRect(-halfW, halfH - footerH, w, footerH);
         footerActive.graphics.endFill();
         footerActive.alpha = 0;
         card.addChild(footerActive);

         // Crisp title inside footer
         var fontSize:int = Math.max(11, Math.round(footerH * 0.54));
         var lbl:TextField = this.makeText(String(def.title), fontSize, COL_OFFWHITE, true, false, 1.0);
         if (lbl.width > w - 12)
         {
            lbl.scaleX = (w - 12) / lbl.width;
         }
         lbl.x = -halfW + 8;
         lbl.y = halfH - footerH + (footerH - lbl.height) * 0.5;
         card.addChild(lbl);

         // Focus border (2px crisp white/crimson frame)
         var border:Shape = new Shape();
         border.name = "border";
         border.graphics.lineStyle(2, COL_OFFWHITE, 0.95);
         border.graphics.drawRect(-halfW, -halfH, w, h);
         border.alpha = 0;
         card.addChild(border);

         // Subtle drop shadow
         card.filters = [new DropShadowFilter(5, 90, 0x000000, 0.75, 14, 14, 1.2)];

         card.addEventListener(MouseEvent.MOUSE_OVER, this.onCardHover, false, 0, true);
         card.addEventListener(MouseEvent.CLICK, this.onCardClick, false, 0, true);
         return card;
      }

      private function getCardDefsForPage(page:int):Array
      {
         if (page == 11 || page == 1)
         {
            return [
               {title: "PLAY", sub: "ALL GAME MODES", desc: "Exhibition, Career Mode, GM Mode, Weekly Shows & Training.", bg: MenuAssets.BG_ROMAN, action: "go_play_modes"},
               {title: "EXHIBITION", sub: "INSTANT MATCH", desc: "One on One, Ladder Match, Elimination Chamber & Royal Rumble.", bg: MenuAssets.BG_BROCK_ENTRANCE, action: "go_exhibition"},
               {title: "MY CAREER", sub: "WRESTLING CAREER", desc: "Climb the ranks, win championships & headline the main event.", bg: MenuAssets.BG_CMPUNK_HERO, action: "go_career"},
               {title: "MY UNIVERSE", sub: "ROSTERS & BRANDS", desc: "Edit superstars, customize movesets, signatures & rosters.", bg: MenuAssets.BG_DREW, action: "go_universe"},
               {title: "OPTIONS", sub: "GAME SETTINGS", desc: "Legendary AI difficulty, controls, display, audio & match rules.", bg: MenuAssets.BG_CMPUNK_ALT, action: "go_options"}
            ];
         }
         if (page == 12)
         {
            return [
               {title: "EXHIBITION", sub: "CUSTOM MATCHUP", desc: "Pick any arena, stipulation, cast & ruleset.", bg: MenuAssets.BG_BROCK_ENTRANCE, action: "go_exhibition"},
               {title: "CAREER MODE", sub: "SUPERSTAR JOURNEY", desc: "Play as one wrestler across weekly shows & PPVs.", bg: MenuAssets.BG_CMPUNK_HERO, action: "go_career"},
               {title: "GM MODE", sub: "BOOKING CAREER", desc: "Book shows, manage contracts & win the ratings war.", bg: MenuAssets.BG_BROCK_OBAFEMI, action: "go_gm"},
               {title: "SHOWS", sub: "WEEKLY CARDS", desc: "Jump straight into pre-booked show cards.", bg: MenuAssets.BG_SETH_WM41, action: "go_shows"},
               {title: "TRAINING", sub: "PRACTICE RING", desc: "Practice reversals, mid-air counters & ground grapples.", bg: MenuAssets.BG_BROCK_RING, action: "go_training"}
            ];
         }
         if (page == 15)
         {
            return [
               {title: "EDIT ROSTERS", sub: "SUPERSTAR EDITOR", desc: "Customize attire, stats, signatures, finishers & moves.", bg: MenuAssets.BG_DREW, action: "go_edit_rosters"},
               {title: "GENERATE ROSTERS", sub: "FRESH UNIVERSE", desc: "Randomize brands, stables & title holders.", bg: MenuAssets.BG_FALLS_ANYWHERE, action: "go_gen_rosters"},
               {title: "BACKUP ROSTERS", sub: "SAVE SNAPSHOT", desc: "Store a backup copy of your current rosters.", bg: MenuAssets.BG_STEEL_CAGE, action: "go_backup_rosters"},
               {title: "RESTORE BACKUP", sub: "LOAD SNAPSHOT", desc: "Restore your previously backed-up roster data.", bg: MenuAssets.BG_TRAILER_ARENA, action: "go_restore_backup"},
               {title: "RESTORE DEFAULTS", sub: "FACTORY RESET", desc: "Reset all rosters back to default values.", bg: MenuAssets.BG_BROCK_RING, action: "go_restore_defaults"}
            ];
         }
         if (page == 13)
         {
            return [
               {title: "CONTINUE", sub: "RESUME PROGRESS", desc: "Pick up right where you left off.", bg: MenuAssets.BG_TRAILER_ARENA, action: "go_continue"},
               {title: "START NEW", sub: "NEW SAVE", desc: "Begin a brand-new career from week one.", bg: MenuAssets.BG_SETH_WM41, action: "go_start_new"}
            ];
         }
         if (page == 14)
         {
            return [
               {title: "RESTART", sub: "CONFIRM NEW CAREER", desc: "Your previous career save will be overwritten.", bg: MenuAssets.BG_STEEL_CAGE, action: "confirm_restart"},
               {title: "CANCEL", sub: "KEEP EXISTING SAVE", desc: "Return to the previous menu.", bg: MenuAssets.BG_ROMAN, action: "go_back"}
            ];
         }
         if (page == 16)
         {
            var actLbl:String = (this._host.screenAgenda == -4) ? "BACKUP NOW" : "CONFIRM RESET";
            return [
               {title: actLbl, sub: "ARE YOU SURE?", desc: (this._host.screenAgenda == -4) ? "Replace existing roster backup?" : "This will overwrite your current roster changes.", bg: MenuAssets.BG_FALLS_ANYWHERE, action: "confirm_roster_op"},
               {title: "CANCEL", sub: "GO BACK", desc: "Return to My Universe without making changes.", bg: MenuAssets.BG_DREW, action: "go_back"}
            ];
         }
         return [];
      }

      private function focusCard(idx:int, playSfx:Boolean):void
      {
         if (this._cards.length == 0)
         {
            return;
         }
         if (idx < 0) idx = this._cards.length - 1;
         if (idx >= this._cards.length) idx = 0;

         var changed:Boolean = (idx != this._selectedIndex) || (this._bgCurrentIdx < 0);
         this._selectedIndex = idx;
         this._host.foc = idx + 1;

         var def:Object = this._cardDefs[idx];
         this._modeSubtitle.text = String(def.sub);
         this._modeDesc.text = String(def.desc);
         this._heroSlideOffset = 14;
         this._modeSubtitle.alpha = 0;
         this._modeDesc.alpha = 0;

         // Bring focused card to front of z-order so its scale/glow overlaps neighbors cleanly
         var focusedSprite:Sprite = this._cards[idx].sprite as Sprite;
         if (focusedSprite && focusedSprite.parent == this._cardsLayer)
         {
            this._cardsLayer.setChildIndex(focusedSprite, this._cardsLayer.numChildren - 1);
         }

         if (changed)
         {
            this.switchBackdrop(int(def.bg));
            this._idleCycleTicks = 0;
            if (playSfx && this._host.sBrowse != null)
            {
               this._host.sBrowse.play();
            }
         }
      }

      private function switchBackdrop(bgIdx:int):void
      {
         if (bgIdx == this._bgCurrentIdx && this._bgCurrent != null)
         {
            return;
         }
         if (this._bgNext != null && this._bgNext.parent == this._bgLayer)
         {
            if (this._bgCurrent != null && this._bgCurrent.parent == this._bgLayer)
            {
               this._bgLayer.removeChild(this._bgCurrent);
            }
            this._bgCurrent = this._bgNext;
            this._bgCurrent.alpha = 1;
            this._bgNext = null;
         }

         this._bgNext = MenuAssets.createCoverBitmap(bgIdx, this._w * 1.06, this._h * 1.06);
         this._bgNext.x = -(this._w * 0.03);
         this._bgNext.y = -(this._h * 0.03);
         this._bgNext.alpha = (this._bgCurrent == null) ? 1 : 0;
         this._bgLayer.addChild(this._bgNext);

         if (this._bgCurrent == null)
         {
            this._bgCurrent = this._bgNext;
            this._bgNext = null;
            this._bgFadeAlpha = 1;
         }
         else
         {
            this._bgFadeAlpha = 0;
         }
         this._bgCurrentIdx = bgIdx;
      }

      public function tick():void
      {
         if (!this._active)
         {
            return;
         }
         this._enterFrameCount++;
         if (this._inputCooldown > 0)
         {
            this._inputCooldown--;
         }

         // 1. Sync if WR3D changed screenPage externally
         if (int(this._host.screenPage) != this._currentPage && int(this._host.screenPage) > 0)
         {
            this.rebuildForPage(int(this._host.screenPage));
         }

         // 2. Smooth 1080p backdrop crossfade & subtle Ken Burns drift
         this._kenBurnsPhase += 0.012;
         var panX:Number = Math.sin(this._kenBurnsPhase) * (this._w * 0.015);
         var panY:Number = Math.cos(this._kenBurnsPhase * 0.7) * (this._h * 0.012);
         if (this._bgCurrent != null)
         {
            this._bgCurrent.x = -(this._w * 0.03) + panX;
            this._bgCurrent.y = -(this._h * 0.03) + panY;
         }
         if (this._bgNext != null)
         {
            this._bgFadeAlpha += (1 - this._bgFadeAlpha) * 0.16;
            this._bgNext.alpha = this._bgFadeAlpha;
            this._bgNext.x = -(this._w * 0.03) + panX;
            this._bgNext.y = -(this._h * 0.03) + panY;
            if (this._bgFadeAlpha > 0.98)
            {
               if (this._bgCurrent != null && this._bgCurrent.parent == this._bgLayer)
               {
                  this._bgLayer.removeChild(this._bgCurrent);
               }
               this._bgCurrent = this._bgNext;
               this._bgCurrent.alpha = 1;
               this._bgNext = null;
            }
         }

         // Gently showcase all 11 HD images if player idles on the menu for ~7 seconds
         this._idleCycleTicks++;
         if (this._idleCycleTicks > 105)
         {
            this._idleCycleTicks = 0;
            this.switchBackdrop((this._bgCurrentIdx + 1) % MenuAssets.COUNT);
         }

         // 3. Smooth hero subtitle entrance
         if (this._heroSlideOffset > 0.2)
         {
            this._heroSlideOffset *= 0.74;
            var padX:Number = Math.round(this._w * 0.045);
            this._modeSubtitle.x = padX + this._heroSlideOffset;
            this._modeDesc.x = padX + this._heroSlideOffset * 1.2;
         }
         if (this._modeSubtitle.alpha < 1)
         {
            this._modeSubtitle.alpha = Math.min(1, this._modeSubtitle.alpha + 0.18);
            this._modeDesc.alpha = Math.min(1, this._modeDesc.alpha + 0.15);
         }

         // 4. Exponential ease-out card focus, lift, border & crimson footer animations
         for (var i:int = 0; i < this._cards.length; i++)
         {
            var c:Object = this._cards[i];
            var sp:Sprite = c.sprite as Sprite;
            if (this._enterFrameCount < int(c.delay))
            {
               continue;
            }
            var isFocused:Boolean = (i == this._selectedIndex);
            var targetScale:Number = isFocused ? 1.09 : 0.98;
            var targetY:Number = isFocused ? (c.baseY - 7) : c.baseY;

            c.curScale += (targetScale - c.curScale) * 0.24;
            c.curY += (targetY - c.curY) * 0.24;
            sp.scaleX = c.curScale;
            sp.scaleY = c.curScale;
            sp.y = c.curY;
            if (sp.alpha < 1)
            {
               sp.alpha = Math.min(1, sp.alpha + 0.2);
            }

            var dim:Shape = sp.getChildByName("dim") as Shape;
            var fAct:Shape = sp.getChildByName("footerActive") as Shape;
            var bdr:Shape = sp.getChildByName("border") as Shape;
            if (dim) dim.alpha += ((isFocused ? 0.0 : 0.42) - dim.alpha) * 0.22;
            if (fAct) fAct.alpha += ((isFocused ? 1.0 : 0.0) - fAct.alpha) * 0.25;
            if (bdr) bdr.alpha += ((isFocused ? 1.0 : 0.0) - bdr.alpha) * 0.25;
         }

         // 5. Gamepad / WR3D virtual input polling
         if (this._inputCooldown <= 0)
         {
            if (int(this._host.cLeft) > 0)
            {
               this.focusCard(this._selectedIndex - 1, true);
               this._inputCooldown = 6;
            }
            else if (int(this._host.cRight) > 0)
            {
               this.focusCard(this._selectedIndex + 1, true);
               this._inputCooldown = 6;
            }
            else if (int(this._host.cAction) > 0)
            {
               this.activateSelected();
               this._inputCooldown = 10;
            }
            else if (int(this._host.cExit) > 0)
            {
               this.handleBack();
               this._inputCooldown = 10;
            }
         }
      }

      private function onCardHover(e:MouseEvent):void
      {
         if (!this._active) return;
         var sp:Sprite = e.currentTarget as Sprite;
         if (!sp) return;
         var idx:int = int(sp.name.substr(5));
         if (idx != this._selectedIndex)
         {
            this.focusCard(idx, true);
         }
      }

      private function onCardClick(e:MouseEvent):void
      {
         if (!this._active || this._inputCooldown > 0) return;
         var sp:Sprite = e.currentTarget as Sprite;
         if (!sp) return;
         var idx:int = int(sp.name.substr(5));
         this._selectedIndex = idx;
         this.activateSelected();
      }

      private function onBackClicked(e:MouseEvent):void
      {
         if (!this._active || this._inputCooldown > 0) return;
         this.handleBack();
      }

      private function onKeyDown(e:KeyboardEvent):void
      {
         if (!this._active || this._inputCooldown > 0) return;
         if (e.keyCode == Keyboard.LEFT || e.keyCode == Keyboard.A)
         {
            this.focusCard(this._selectedIndex - 1, true);
            this._inputCooldown = 4;
         }
         else if (e.keyCode == Keyboard.RIGHT || e.keyCode == Keyboard.D)
         {
            this.focusCard(this._selectedIndex + 1, true);
            this._inputCooldown = 4;
         }
         else if (e.keyCode == Keyboard.ENTER || e.keyCode == Keyboard.SPACE)
         {
            this.activateSelected();
            this._inputCooldown = 8;
         }
         else if (e.keyCode == Keyboard.ESCAPE || e.keyCode == Keyboard.BACKSPACE)
         {
            this.handleBack();
            this._inputCooldown = 8;
         }
         else if (e.keyCode == Keyboard.O || e.keyCode == Keyboard.Y)
         {
            if (this._host.sProceed != null) this._host.sProceed.play();
            this._host.screen = 2;
            this._inputCooldown = 8;
         }
      }

      private function handleBack():void
      {
         if (this._host.sBack != null) this._host.sBack.play();
         this._inputCooldown = 8;
         if (this._currentPage == 11 || this._currentPage == 1)
         {
            NativeApplication.nativeApplication.exit(0);
            return;
         }
         if (this._currentPage == 12 || this._currentPage == 15 || this._currentPage == 17)
         {
            this._host.screenPage = 11;
         }
         else if (this._currentPage == 13)
         {
            this._host.screenPage = 12;
         }
         else if (this._currentPage == 14)
         {
            this._host.screenPage = 13;
         }
         else if (this._currentPage == 16)
         {
            this._host.screenPage = 15;
         }
         this.rebuildForPage(int(this._host.screenPage));
      }

      private function activateSelected():void
      {
         if (this._selectedIndex < 0 || this._selectedIndex >= this._cardDefs.length)
         {
            return;
         }
         var act:String = String(this._cardDefs[this._selectedIndex].action);
         this._inputCooldown = 10;

         if (act == "go_back")
         {
            this.handleBack();
            return;
         }
         if (act == "go_play_modes")
         {
            if (this._host.sBrowse != null) this._host.sBrowse.play();
            this._host.screenPage = 12;
            this.rebuildForPage(12);
            return;
         }
         if (act == "go_universe")
         {
            if (this._host.sBrowse != null) this._host.sBrowse.play();
            this._host.screenPage = 15;
            this.rebuildForPage(15);
            return;
         }
         if (act == "go_options")
         {
            if (this._host.sProceed != null) this._host.sProceed.play();
            this._host.screen = 2;
            return;
         }
         if (act == "go_exhibition")
         {
            if (this._host.sProceed != null) this._host.sProceed.play();
            this._host.gamMode = 0;
            this._host.gamCard = 0;
            this._host.gamTutorial = 0;
            this._host.screen = 14;
            this._host.screenAgenda = 2;
            return;
         }
         if (act == "go_shows")
         {
            if (this._host.sProceed != null) this._host.sProceed.play();
            this._host.screen = 12;
            this._host.gamMode = 0;
            this._host.screenAgenda = 0;
            return;
         }
         if (act == "go_training")
         {
            if (this._host.sProceed != null) this._host.sProceed.play();
            this._host.screen = 13;
            this._host.gamCard = -1;
            this._host.gamMode = 0;
            this._host.screenAgenda = 0;
            return;
         }
         if (act == "go_career" || act == "go_gm")
         {
            var mode:int = (act == "go_gm") ? 2 : 1;
            this._host.gamMode = mode;
            this._host.gamCard = 0;
            this._host.gamMeetings = 4;
            this._host.gamChar = (mode == 1) ? this._host.gamWrestler : this._host.gamBooker;
            this._host.LoadProgress();
            if (this._host.gamChar > 0)
            {
               if (this._host.sBrowse != null) this._host.sBrowse.play();
               this._host.screenPage = 13;
               this.rebuildForPage(13);
            }
            else
            {
               if (this._host.sProceed != null) this._host.sProceed.play();
               this._host.screen = 10;
               this._host.screenAgenda = 3;
            }
            return;
         }
         if (act == "go_continue")
         {
            if (this._host.sProceed != null) this._host.sProceed.play();
            this._host.screen = 20;
            return;
         }
         if (act == "go_start_new")
         {
            if (this._host.sBrowse != null) this._host.sBrowse.play();
            this._host.screenPage = 14;
            this.rebuildForPage(14);
            return;
         }
         if (act == "confirm_restart")
         {
            if (this._host.sTrash != null) this._host.sTrash.play();
            this._host.screen = 10;
            this._host.screenAgenda = 3;
            return;
         }
         if (act == "go_edit_rosters")
         {
            if (this._host.sProceed != null) this._host.sProceed.play();
            this._host.screen = 10;
            this._host.screenAgenda = 1;
            this._host.gamMode = 0;
            return;
         }
         if (act == "go_gen_rosters" || act == "go_backup_rosters" || act == "go_restore_backup" || act == "go_restore_defaults")
         {
            if (this._host.sBrowse != null) this._host.sBrowse.play();
            if (act == "go_gen_rosters") this._host.screenAgenda = -1;
            else if (act == "go_backup_rosters") this._host.screenAgenda = -4;
            else if (act == "go_restore_backup") this._host.screenAgenda = -3;
            else this._host.screenAgenda = -2;
            this._host.screenPage = 16;
            this.rebuildForPage(16);
            return;
         }
         if (act == "confirm_roster_op")
         {
            if (this._host.sProceed != null) this._host.sProceed.play();
            if (this._host.screenAgenda == -1)
            {
               this._host.GenerateRosters();
               if (this._host.optRestore > 0)
               {
                  this._host.SaveDeviceChars(0);
                  this._host.SaveDeviceRosters();
               }
            }
            else if (this._host.screenAgenda == -4)
            {
               this._host.SaveDeviceChars(0);
               this._host.SaveDeviceRosters();
            }
            else if (this._host.screenAgenda == -3)
            {
               this._host.LoadDeviceChars(0);
               this._host.LoadDeviceRosters();
            }
            else
            {
               this._host.LoadDefaultChars();
               this._host.LoadDefaultRosters();
            }
            this._host.screen = 10;
            this._host.screenAgenda = 1;
            return;
         }
      }

      public function destroy():void
      {
         this._active = false;
         if (this._host && this._host.stage != null)
         {
            this._host.stage.removeEventListener(KeyboardEvent.KEY_DOWN, this.onKeyDown);
         }
         if (this.parent != null)
         {
            this.parent.removeChild(this);
         }
      }
   }
}
