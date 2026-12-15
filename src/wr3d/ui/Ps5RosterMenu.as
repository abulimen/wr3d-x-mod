package wr3d.ui
{
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Rectangle;
   import flash.text.AntiAliasType;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;

   /**
    * Ground-up PS5 / WWE 2K26 Roster Select screen (screen == 10, frame9).
    * Replaces WR3D's raw floating logos, cartoon magnifying glass & red arrow with
    * a 4x3 elevated brand card grid, clean 4px rhythm, and full 4-way arrow-key navigation.
    */
   public class Ps5RosterMenu extends Sprite
   {
      private static const COL_CRIMSON:uint = 0xE11924;
      private static const COL_OBSIDIAN:uint = 0x0A0B10;
      private static const COL_CARD_BG:uint = 0x252B3D;
      private static const COL_CARD_BORDER:uint = 0x3D4663;
      private static const COL_FOOTER_BG:uint = 0x131620;
      private static const COL_OFFWHITE:uint = 0xF4F5F7;
      private static const COL_MUTED:uint = 0xA8B2C2;

      private var _host:Object;
      private var _w:Number;
      private var _h:Number;
      private var _active:Boolean;

      private var _cards:Array;
      private var _selectedIndex:int;
      private var _noFeds:int;
      private var _input:Ps5KeyInput;

      public function Ps5RosterMenu(host:Object)
      {
         super();
         this._host = host;
         this._w = (host.screenWidth > 0) ? Number(host.screenWidth) : 600 * Number(host.resX);
         this._h = (host.screenHeight > 0) ? Number(host.screenHeight) : 400 * Number(host.resY);
         if (this._w < 600) this._w = 600;
         if (this._h < 400) this._h = 400;

         this._active = true;
         this._cards = [];
         this._noFeds = int(host.no_feds) > 0 ? int(host.no_feds) : 12;
         this._selectedIndex = (int(host.fed) >= 1 && int(host.fed) <= this._noFeds) ? (int(host.fed) - 1) : 0;

         this.buildUI();
         this.focusCard(this._selectedIndex, false);

         if (this._host.stage != null)
         {
            this._host.stage.frameRate = 45;
         }
         this._input = new Ps5KeyInput(this._host.stage, this._host, this.onInputAction, true);
      }

      private function buildUI():void
      {
         // 1. Darkened 1080p HD backdrop
         var bg:Bitmap = MenuAssets.createCoverBitmap(MenuAssets.BG_DREW, this._w, this._h);
         bg.transform.colorTransform = new ColorTransform(0.20, 0.22, 0.29, 1, 0, 0, 0, 0);
         bg.cacheAsBitmap = true;
         this.addChild(bg);

         var wash:Shape = new Shape();
         wash.graphics.beginFill(COL_OBSIDIAN, 0.56);
         wash.graphics.drawRect(0, 0, this._w, this._h);
         wash.graphics.endFill();
         wash.cacheAsBitmap = true;
         this.addChild(wash);

         var padX:Number = Math.round(this._w * 0.045);
         var topY:Number = Math.round(this._h * 0.048);

         // 2. Clean Top Header Bar (no cartoon magnifying glass, no ugly red arrow)
         var hdrLayer:Sprite = new Sprite();
         var accent:Shape = new Shape();
         accent.graphics.beginFill(COL_CRIMSON, 1);
         accent.graphics.drawRect(padX, topY + 2, 4, Math.round(this._h * 0.036));
         accent.graphics.endFill();
         hdrLayer.addChild(accent);

         var hdrStr:String = (int(this._host.screenAgenda) == 1 && int(this._host.moveFoc) > 0) ? "Move Superstar to Roster" : "Select Roster";
         var titleTf:TextField = this.makeText(hdrStr, Math.round(this._h * 0.036), COL_OFFWHITE, true, 0.4);
         titleTf.x = padX + 12;
         titleTf.y = topY;
         hdrLayer.addChild(titleTf);
         hdrLayer.cacheAsBitmap = true;
         this.addChild(hdrLayer);

         // Top-right action buttons (Search & Back)
         var bh:Number = Math.round(this._h * 0.052);
         var bw:Number = Math.round(this._w * 0.105);
         var backBtn:Sprite = this.makePillButton("Back", bw, bh, true);
         backBtn.x = this._w - padX - bw;
         backBtn.y = topY;
         backBtn.addEventListener(MouseEvent.CLICK, this.onBackClick, false, 0, true);
         this.addChild(backBtn);

         if (int(this._host.screenAgenda) != 3)
         {
            var searchBtn:Sprite = this.makePillButton("Search", bw, bh, false);
            searchBtn.x = backBtn.x - bw - 12;
            searchBtn.y = topY;
            searchBtn.addEventListener(MouseEvent.CLICK, this.onSearchClick, false, 0, true);
            this.addChild(searchBtn);
         }

         // 3. 4x3 Brand Card Grid on strict 4px rhythm
         var cols:int = 4;
         var rows:int = Math.ceil(this._noFeds / cols);
         var gapX:Number = Math.round(this._w * 0.018);
         var gapY:Number = Math.round(this._h * 0.028);
         var gridTop:Number = Math.round(this._h * 0.145);
         var availW:Number = this._w - padX * 2;
         var availH:Number = this._h * 0.72;
         var cardW:Number = Math.floor((availW - gapX * (cols - 1)) / cols);
         var cardH:Number = Math.floor((availH - gapY * (rows - 1)) / rows);
         var footerH:Number = Math.round(cardH * 0.24);

         for (var i:int = 0; i < this._noFeds; i++)
         {
            var fedId:int = i + 1;
            var r:int = int(i / cols);
            var c:int = i % cols;
            var cx:Number = padX + c * (cardW + gapX) + cardW * 0.5;
            var cy:Number = gridTop + r * (cardH + gapY) + cardH * 0.5;
            var blocked:Boolean = this.isFedBlocked(fedId);

            var card:Sprite = this.createBrandCard(fedId, i, cardW, cardH, footerH, blocked);
            card.x = cx;
            card.y = cy;
            this.addChild(card);

            this._cards.push({
               sprite: card,
               fedId: fedId,
               blocked: blocked,
               fAct: card.getChildByName("fAct") as Shape,
               bdr: card.getChildByName("bdr") as Shape,
               dim: card.getChildByName("dim") as Shape
            });
         }

         // 4. Quiet bottom keycap legend
         this.buildPromptBar(padX, Math.round(this._h * 0.915));
      }

      private function isFedBlocked(fedId:int):Boolean
      {
         if (int(this._host.screenAgenda) == 3)
         {
            if (fedId == 8) return true;
            if (int(this._host.gamMode) == 1 && int(this._host.gamPaid[1]) == 0 && fedId != 7) return true;
            if (int(this._host.gamMode) == 2 && int(this._host.gamPaid[1]) == 0 && fedId != 1) return true;
         }
         return false;
      }

      private function createBrandCard(fedId:int, idx:int, w:Number, h:Number, footerH:Number, blocked:Boolean):Sprite
      {
         var sp:Sprite = new Sprite();
         sp.buttonMode = !blocked;
         sp.mouseChildren = false;
         sp.name = "fed_" + idx;

         var hw:Number = w * 0.5;
         var hh:Number = h * 0.5;
         var logoAreaH:Number = h - footerH;

         // Elevated slate card surface (light enough that dark logos like DIVAS / LEAD ACADEMY pop cleanly!)
         var plate:Shape = new Shape();
         plate.graphics.beginFill(COL_CARD_BG, 0.94);
         plate.graphics.lineStyle(1, COL_CARD_BORDER, 0.85);
         plate.graphics.drawRoundRect(-hw, -hh, w, h, 8, 8);
         plate.graphics.endFill();

         // Dark footer bar
         plate.graphics.beginFill(COL_FOOTER_BG, 1);
         plate.graphics.lineStyle(0, 0, 0);
         plate.graphics.drawRect(-hw + 1, hh - footerH, w - 2, footerH - 1);
         plate.graphics.endFill();
         sp.addChild(plate);

         // Fit FedClip logo mathematically inside card's inner padding!
         var logo:MovieClip = new FedClip();
         logo.gotoAndStop(fedId);
         var bounds:Rectangle = logo.getBounds(logo);
         if (bounds.width > 0 && bounds.height > 0)
         {
            var maxW:Number = w * 0.78;
            var maxH:Number = logoAreaH * 0.74;
            var sc:Number = Math.min(maxW / bounds.width, maxH / bounds.height);
            logo.scaleX = sc;
            logo.scaleY = sc;
            logo.x = -(bounds.x + bounds.width * 0.5) * sc;
            logo.y = -hh + logoAreaH * 0.5 - (bounds.y + bounds.height * 0.5) * sc;
         }
         if (blocked)
         {
            logo.alpha = 0.28;
         }
         sp.addChild(logo);

         // Active crimson footer highlight
         var fAct:Shape = new Shape();
         fAct.name = "fAct";
         fAct.graphics.beginFill(COL_CRIMSON, 1);
         fAct.graphics.drawRect(-hw + 1, hh - footerH, w - 2, footerH - 1);
         fAct.graphics.endFill();
         fAct.visible = false;
         sp.addChild(fAct);

         // Brand name & count in footer
         var fName:String = (this._host.fedName && this._host.fedName[fedId]) ? String(this._host.fedName[fedId]) : ("Roster " + fedId);
         var fCount:int = (this._host.fedSize && this._host.fedSize[fedId]) ? int(this._host.fedSize[fedId]) : 0;
         var lblStr:String = fCount > 0 ? (fName + "  (" + fCount + ")") : fName;
         var lbl:TextField = this.makeText(lblStr, Math.max(10, Math.round(footerH * 0.44)), blocked ? 0x606878 : COL_OFFWHITE, true, 0.2);
         if (lbl.width > w - 14) lbl.scaleX = (w - 14) / lbl.width;
         lbl.x = -hw + 8;
         lbl.y = hh - footerH + Math.round((footerH - lbl.height) * 0.5);
         sp.addChild(lbl);

         // Unfocused subtle dim overlay
         var dim:Shape = new Shape();
         dim.name = "dim";
         dim.graphics.beginFill(COL_OBSIDIAN, 0.22);
         dim.graphics.drawRoundRect(-hw, -hh, w, h, 8, 8);
         dim.graphics.endFill();
         sp.addChild(dim);

         // Crisp 2px off-white focus border
         var bdr:Shape = new Shape();
         bdr.name = "bdr";
         bdr.graphics.lineStyle(2, COL_OFFWHITE, 0.98);
         bdr.graphics.drawRoundRect(-hw, -hh, w, h, 8, 8);
         bdr.visible = false;
         sp.addChild(bdr);

         sp.addEventListener(MouseEvent.MOUSE_OVER, this.onHover, false, 0, true);
         sp.addEventListener(MouseEvent.CLICK, this.onClick, false, 0, true);
         return sp;
      }

      private function makePillButton(label:String, w:Number, h:Number, crimsonBorder:Boolean):Sprite
      {
         var sp:Sprite = new Sprite();
         sp.buttonMode = true;
         sp.mouseChildren = false;
         var bg:Shape = new Shape();
         bg.graphics.beginFill(COL_FOOTER_BG, 0.94);
         bg.graphics.lineStyle(1.5, crimsonBorder ? COL_CRIMSON : COL_CARD_BORDER, 0.95);
         bg.graphics.drawRoundRect(0, 0, w, h, 6, 6);
         bg.graphics.endFill();
         sp.addChild(bg);
         var tf:TextField = this.makeText(label, Math.round(this._h * 0.021), COL_OFFWHITE, true, 0.4);
         tf.x = Math.round((w - tf.width) * 0.5);
         tf.y = Math.round((h - tf.height) * 0.5);
         sp.addChild(tf);
         return sp;
      }

      private function buildPromptBar(leftX:Number, yPos:Number):void
      {
         var bar:Sprite = new Sprite();
         var items:Array = [
            {k: "Arrows", l: "Navigate"},
            {k: "Enter", l: "Open Roster"},
            {k: "S", l: "Search"},
            {k: "Esc", l: "Back"}
         ];
         var cx:Number = leftX;
         var fSize:int = Math.round(this._h * 0.019);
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
            cx = lTf.x + lTf.width + Math.round(this._w * 0.024);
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

      private function focusCard(idx:int, playSfx:Boolean):void
      {
         if (this._cards.length == 0) return;
         if (idx < 0) idx = this._cards.length - 1;
         if (idx >= this._cards.length) idx = 0;
         var changed:Boolean = (idx != this._selectedIndex);
         this._selectedIndex = idx;
         this._host.foc = idx + 1;

         for (var i:int = 0; i < this._cards.length; i++)
         {
            var c:Object = this._cards[i];
            var active:Boolean = (i == idx);
            c.fAct.visible = active;
            c.bdr.visible = active;
            c.dim.visible = !active;
         }
         if (changed && playSfx && this._host.sBrowse != null)
         {
            this._host.sBrowse.play();
         }
      }

      private function selectCurrent():void
      {
         var c:Object = this._cards[this._selectedIndex];
         if (c.blocked)
         {
            if (this._host.sBlock != null) this._host.sBlock.play();
            return;
         }
         this._host.SelectFed(c.fedId);
         this._host.screen = 11;
      }

      private function goBack():void
      {
         if (this._host.sBack != null) this._host.sBack.play();
         if (this._host.screenAgenda == 1 && int(this._host.moveFoc) > 0)
         {
            this._host.screen = 11;
         }
         else if (this._host.screenAgenda == 2)
         {
            this._host.screen = 14;
         }
         else if (this._host.screenAgenda == 7)
         {
            this._host.cueChar[this._host.matchCastSlot] = 0;
            this._host.screen = 14;
         }
         else if (this._host.screenAgenda == 4)
         {
            this._host.screen = 60;
         }
         else if (this._host.screenAgenda == 5 || this._host.screenAgenda == 6 || this._host.screenAgenda == 8 || (this._host.screenAgenda == 1 && this._host.gamMode == 2))
         {
            this._host.screen = 20;
         }
         else
         {
            this._host.screen = 1;
         }
      }

      private function onInputAction(act:String):void
      {
         if (!this._active) return;
         if (act == "left") this.focusCard(this._selectedIndex - 1, true);
         else if (act == "right") this.focusCard(this._selectedIndex + 1, true);
         else if (act == "up") this.focusCard(this._selectedIndex - 4, true);
         else if (act == "down") this.focusCard(this._selectedIndex + 4, true);
         else if (act == "select") this.selectCurrent();
         else if (act == "back") this.goBack();
         else if (act == "search" && int(this._host.screenAgenda) != 3)
         {
            if (this._host.sProceed != null) this._host.sProceed.play();
            this._host.screen = 17;
         }
      }

      public function tick():void
      {
         if (!this._active) return;
         this._input.tick();
      }

      private function onHover(e:MouseEvent):void
      {
         if (!this._active) return;
         var idx:int = int((e.currentTarget as Sprite).name.substr(4));
         if (idx != this._selectedIndex) this.focusCard(idx, true);
      }

      private function onClick(e:MouseEvent):void
      {
         if (!this._active) return;
         var idx:int = int((e.currentTarget as Sprite).name.substr(4));
         this._selectedIndex = idx;
         this.selectCurrent();
      }

      private function onBackClick(e:MouseEvent):void
      {
         if (!this._active) return;
         this.goBack();
      }

      private function onSearchClick(e:MouseEvent):void
      {
         if (!this._active) return;
         if (this._host.sProceed != null) this._host.sProceed.play();
         this._host.screen = 17;
      }

      public function destroy():void
      {
         this._active = false;
         if (this._input != null) this._input.destroy();
         if (this._host && this._host.stage != null)
         {
            this._host.stage.frameRate = (this._host.optFrameRate > 0) ? int(this._host.optFrameRate) : 15;
         }
         if (this.parent != null) this.parent.removeChild(this);
      }
   }
}
