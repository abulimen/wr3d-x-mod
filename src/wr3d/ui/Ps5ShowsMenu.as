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
    * Ground-up PS5 / WWE 2K26 Shows & PPV Event Card Grid (screen == 12, frame7).
    * Replaces WR3D's vertical gold button stack with a 2x4 widescreen 1080p event showcase.
    */
   public class Ps5ShowsMenu extends Sprite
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

      private var _cards:Array;
      private var _selectedIndex:int;
      private var _inputCooldown:int;

      public function Ps5ShowsMenu(host:Object)
      {
         super();
         this._host = host;
         this._w = (host.screenWidth > 0) ? Number(host.screenWidth) : 600 * Number(host.resX);
         this._h = (host.screenHeight > 0) ? Number(host.screenHeight) : 400 * Number(host.resY);
         if (this._w < 600) this._w = 600;
         if (this._h < 400) this._h = 400;

         this._active = true;
         this._cards = [];
         this._selectedIndex = 0;
         this._inputCooldown = 8;

         this.buildUI();
         this.focusCard(0, false);

         if (this._host.stage != null)
         {
            this._host.stage.frameRate = 45;
            this._host.stage.addEventListener(KeyboardEvent.KEY_DOWN, this.onKeyDown, false, 0, true);
         }
      }

      private function buildUI():void
      {
         var bg:Bitmap = MenuAssets.createCoverBitmap(MenuAssets.BG_SETH_WM41, this._w, this._h);
         bg.transform.colorTransform = new ColorTransform(0.22, 0.24, 0.32, 1, 0, 0, 0, 0);
         bg.cacheAsBitmap = true;
         this.addChild(bg);

         var wash:Shape = new Shape();
         wash.graphics.beginFill(COL_OBSIDIAN, 0.56);
         wash.graphics.drawRect(0, 0, this._w, this._h);
         wash.graphics.endFill();
         wash.cacheAsBitmap = true;
         this.addChild(wash);

         var padX:Number = Math.round(this._w * 0.05);
         var topY:Number = Math.round(this._h * 0.055);

         // Header
         var hdrLayer:Sprite = new Sprite();
         var accent:Shape = new Shape();
         accent.graphics.beginFill(COL_CRIMSON, 1);
         accent.graphics.drawRect(padX, topY + 2, 5, Math.round(this._h * 0.036));
         accent.graphics.endFill();
         hdrLayer.addChild(accent);

         var titleTf:TextField = this.makeText("SHOWS & PPV EVENTS", Math.round(this._h * 0.034), COL_OFFWHITE, true, false, 2.4);
         titleTf.x = padX + 14;
         titleTf.y = topY;
         hdrLayer.addChild(titleTf);

         var subTf:TextField = this.makeText("SELECT A SPECIAL EVENT CARD TO PLAY", Math.round(this._h * 0.018), COL_MUTED, true, false, 1.4);
         subTf.x = padX + 14;
         subTf.y = topY + Math.round(this._h * 0.044);
         hdrLayer.addChild(subTf);
         hdrLayer.cacheAsBitmap = true;
         this.addChild(hdrLayer);

         // Back button
         var backBtn:Sprite = new Sprite();
         backBtn.buttonMode = true;
         backBtn.mouseChildren = false;
         var bw:Number = Math.round(this._w * 0.11);
         var bh:Number = Math.round(this._h * 0.052);
         var bBg:Shape = new Shape();
         bBg.graphics.beginFill(COL_CARD_BAR, 0.92);
         bBg.graphics.lineStyle(1.5, COL_CRIMSON, 0.9);
         bBg.graphics.drawRoundRect(0, 0, bw, bh, 4, 4);
         bBg.graphics.endFill();
         backBtn.addChild(bBg);
         var bLbl:TextField = this.makeText("<  BACK", Math.round(this._h * 0.021), COL_OFFWHITE, true, false, 1.4);
         bLbl.x = Math.round((bw - bLbl.width) * 0.5);
         bLbl.y = Math.round((bh - bLbl.height) * 0.5);
         backBtn.addChild(bLbl);
         backBtn.x = this._w - padX - bw;
         backBtn.y = topY;
         backBtn.addEventListener(MouseEvent.CLICK, this.onBackClick, false, 0, true);
         this.addChild(backBtn);

         // 2x4 Event Card Grid
         var shows:Array = [
            {id: 1, title: "THE REVOLUTION BEGINS", bg: MenuAssets.BG_ROMAN},
            {id: 2, title: "WAR GAMES", bg: MenuAssets.BG_STEEL_CAGE},
            {id: 3, title: "JAPAN TOUR", bg: MenuAssets.BG_CMPUNK_HERO},
            {id: 4, title: "USA TOUR", bg: MenuAssets.BG_BROCK_ENTRANCE},
            {id: 5, title: "6 SIDES OF STEAL", bg: MenuAssets.BG_FALLS_ANYWHERE},
            {id: 6, title: "UK TOUR", bg: MenuAssets.BG_DREW},
            {id: 7, title: "SATIRE SERIES", bg: MenuAssets.BG_SETH_WM41},
            {id: 8, title: "MEXICO TOUR", bg: MenuAssets.BG_BROCK_OBAFEMI}
         ];

         var cols:int = 4;
         var rows:int = 2;
         var gapX:Number = Math.round(this._w * 0.02);
         var gapY:Number = Math.round(this._h * 0.04);
         var gridTop:Number = Math.round(this._h * 0.18);
         var availW:Number = this._w - padX * 2;
         var availH:Number = this._h * 0.68;
         var cardW:Number = Math.floor((availW - gapX * (cols - 1)) / cols);
         var cardH:Number = Math.floor((availH - gapY * (rows - 1)) / rows);
         var footerH:Number = Math.round(cardH * 0.25);

         for (var i:int = 0; i < shows.length; i++)
         {
            var r:int = int(i / cols);
            var col:int = i % cols;
            var cx:Number = padX + col * (cardW + gapX) + cardW * 0.5;
            var cy:Number = gridTop + r * (cardH + gapY) + cardH * 0.5;
            var sp:Sprite = this.createCard(shows[i], i, cardW, cardH, footerH);
            sp.x = cx;
            sp.y = cy;
            this.addChild(sp);
            this._cards.push({sprite: sp, show: shows[i], baseY: cy, curScale: 0.98, curY: cy});
         }

         // Bottom prompt bar
         var markTf:TextField = this.makeText("W 2K26", Math.round(this._h * 0.036), COL_CRIMSON, true, true, -1);
         markTf.x = this._w - padX - markTf.width;
         markTf.y = Math.round(this._h * 0.90);
         this.addChild(markTf);
      }

      private function createCard(show:Object, idx:int, w:Number, h:Number, footerH:Number):Sprite
      {
         var sp:Sprite = new Sprite();
         sp.buttonMode = true;
         sp.mouseChildren = false;
         sp.name = "show_" + idx;

         var hw:Number = w * 0.5;
         var hh:Number = h * 0.5;
         var imgH:Number = h - footerH;

         var plate:Shape = new Shape();
         plate.graphics.beginFill(0x000000, 0.55);
         plate.graphics.drawRect(-hw + 4, -hh + 6, w, h);
         plate.graphics.endFill();
         plate.graphics.beginFill(COL_CARD_BAR, 1);
         plate.graphics.drawRect(-hw, -hh, w, h);
         plate.graphics.endFill();
         sp.addChild(plate);

         var imgWrap:Sprite = new Sprite();
         imgWrap.x = -hw;
         imgWrap.y = -hh;
         imgWrap.addChild(MenuAssets.createCoverBitmap(int(show.bg), w, imgH));
         var maskShape:Shape = new Shape();
         maskShape.graphics.beginFill(0xFFFFFF, 1);
         maskShape.graphics.drawRect(0, 0, w, imgH);
         maskShape.graphics.endFill();
         imgWrap.addChild(maskShape);
         imgWrap.mask = maskShape;
         sp.addChild(imgWrap);

         var dim:Shape = new Shape();
         dim.name = "dim";
         dim.graphics.beginFill(COL_OBSIDIAN, 0.36);
         dim.graphics.drawRect(-hw, -hh, w, imgH);
         dim.graphics.endFill();
         sp.addChild(dim);

         var fAct:Shape = new Shape();
         fAct.name = "fAct";
         fAct.graphics.beginFill(COL_CRIMSON, 1);
         fAct.graphics.drawRect(-hw, hh - footerH, w, footerH);
         fAct.graphics.endFill();
         fAct.alpha = 0;
         sp.addChild(fAct);

         var lbl:TextField = this.makeText(String(show.title), Math.max(10, Math.round(footerH * 0.44)), COL_OFFWHITE, true, false, 0.8);
         if (lbl.width > w - 12) lbl.scaleX = (w - 12) / lbl.width;
         lbl.x = -hw + 7;
         lbl.y = hh - footerH + (footerH - lbl.height) * 0.5;
         sp.addChild(lbl);

         var bdr:Shape = new Shape();
         bdr.name = "bdr";
         bdr.graphics.lineStyle(2, COL_OFFWHITE, 0.95);
         bdr.graphics.drawRect(-hw, -hh, w, h);
         bdr.alpha = 0;
         sp.addChild(bdr);

         sp.addEventListener(MouseEvent.MOUSE_OVER, this.onHover, false, 0, true);
         sp.addEventListener(MouseEvent.CLICK, this.onClick, false, 0, true);
         return sp;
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

      private function focusCard(idx:int, playSfx:Boolean):void
      {
         if (idx < 0) idx = this._cards.length - 1;
         if (idx >= this._cards.length) idx = 0;
         var changed:Boolean = (idx != this._selectedIndex);
         this._selectedIndex = idx;
         var sp:Sprite = this._cards[idx].sprite as Sprite;
         if (sp && sp.parent == this) this.setChildIndex(sp, this.numChildren - 1);
         if (changed && playSfx && this._host.sBrowse != null) this._host.sBrowse.play();
      }

      private function launchSelected():void
      {
         var cardId:int = int(this._cards[this._selectedIndex].show.id);
         if (this._host.sProceed != null) this._host.sProceed.play();
         this._host.screen = 13;
         this._host.gamCard = cardId;
         this._host.gamDate = 36 + cardId;
         this._host.gamMode = 0;
         this._host.screenAgenda = 0;
      }

      private function goBack():void
      {
         if (this._host.sBack != null) this._host.sBack.play();
         this._host.screen = 1;
      }

      public function tick():void
      {
         if (!this._active) return;
         if (this._inputCooldown > 0) this._inputCooldown--;

         for (var i:int = 0; i < this._cards.length; i++)
         {
            var c:Object = this._cards[i];
            var sp:Sprite = c.sprite as Sprite;
            var foc:Boolean = (i == this._selectedIndex);
            var tScale:Number = foc ? 1.07 : 0.98;
            var tY:Number = foc ? (c.baseY - 5) : c.baseY;
            c.curScale += (tScale - c.curScale) * 0.25;
            c.curY += (tY - c.curY) * 0.25;
            sp.scaleX = c.curScale;
            sp.scaleY = c.curScale;
            sp.y = c.curY;
            var dim:Shape = sp.getChildByName("dim") as Shape;
            var fAct:Shape = sp.getChildByName("fAct") as Shape;
            var bdr:Shape = sp.getChildByName("bdr") as Shape;
            if (dim) dim.alpha += ((foc ? 0 : 0.38) - dim.alpha) * 0.25;
            if (fAct) fAct.alpha += ((foc ? 1 : 0) - fAct.alpha) * 0.25;
            if (bdr) bdr.alpha += ((foc ? 1 : 0) - bdr.alpha) * 0.25;
         }

         if (this._inputCooldown <= 0)
         {
            if (int(this._host.cLeft) > 0) { this.focusCard(this._selectedIndex - 1, true); this._inputCooldown = 6; }
            else if (int(this._host.cRight) > 0) { this.focusCard(this._selectedIndex + 1, true); this._inputCooldown = 6; }
            else if (int(this._host.cUp) > 0) { this.focusCard(this._selectedIndex - 4, true); this._inputCooldown = 6; }
            else if (int(this._host.cDown) > 0) { this.focusCard(this._selectedIndex + 4, true); this._inputCooldown = 6; }
            else if (int(this._host.cAction) > 0) { this.launchSelected(); this._inputCooldown = 10; }
            else if (int(this._host.cExit) > 0) { this.goBack(); this._inputCooldown = 10; }
         }
      }

      private function onHover(e:MouseEvent):void
      {
         if (!this._active) return;
         var idx:int = int((e.currentTarget as Sprite).name.substr(5));
         if (idx != this._selectedIndex) this.focusCard(idx, true);
      }

      private function onClick(e:MouseEvent):void
      {
         if (!this._active || this._inputCooldown > 0) return;
         var idx:int = int((e.currentTarget as Sprite).name.substr(5));
         this._selectedIndex = idx;
         this.launchSelected();
      }

      private function onBackClick(e:MouseEvent):void
      {
         if (!this._active || this._inputCooldown > 0) return;
         this.goBack();
      }

      private function onKeyDown(e:KeyboardEvent):void
      {
         if (!this._active || this._inputCooldown > 0) return;
         if (e.keyCode == Keyboard.LEFT || e.keyCode == Keyboard.A) { this.focusCard(this._selectedIndex - 1, true); this._inputCooldown = 4; }
         else if (e.keyCode == Keyboard.RIGHT || e.keyCode == Keyboard.D) { this.focusCard(this._selectedIndex + 1, true); this._inputCooldown = 4; }
         else if (e.keyCode == Keyboard.UP || e.keyCode == Keyboard.W) { this.focusCard(this._selectedIndex - 4, true); this._inputCooldown = 4; }
         else if (e.keyCode == Keyboard.DOWN || e.keyCode == Keyboard.S) { this.focusCard(this._selectedIndex + 4, true); this._inputCooldown = 4; }
         else if (e.keyCode == Keyboard.ENTER || e.keyCode == Keyboard.SPACE) { this.launchSelected(); this._inputCooldown = 8; }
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
