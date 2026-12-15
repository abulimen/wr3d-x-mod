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

   /**
    * Ground-up PS5 / WWE 2K26 Superstar Search screen (screen == 17, frame12).
    * Replaces WR3D's cartoon magnifying glass + floating orange alphabet with a
    * double-bezel obsidian directory, interactive A-Z pill bar, direct A-Z typing,
    * 2-column scrollable results grid with brand badges, and edge-triggered Ps5KeyInput.
    */
   public class Ps5SearchMenu extends Sprite
   {
      private static const COL_CRIMSON:uint = 0xE11924;
      private static const COL_OBSIDIAN:uint = 0x0A0B10;
      private static const COL_BEZEL:uint = 0x181C29;
      private static const COL_CORE:uint = 0x0D0F17;
      private static const COL_ROW_EVEN:uint = 0x141824;
      private static const COL_ROW_ODD:uint = 0x10131D;
      private static const COL_PILL_BG:uint = 0x1C2130;
      private static const COL_OFFWHITE:uint = 0xF4F5F7;
      private static const COL_MUTED:uint = 0x9AA5B8;

      private static const LETTERS:String = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";

      private var _host:Object;
      private var _w:Number;
      private var _h:Number;
      private var _active:Boolean;

      private var _letterPills:Array;
      private var _activeLetter:String;
      private var _results:Array;
      private var _cells:Array;
      private var _cols:int;
      private var _visibleRows:int;
      private var _scrollRow:int;
      private var _selectedIndex:int;

      private var _countTf:TextField;
      private var _emptyTf:TextField;
      private var _scrollThumb:Shape;
      private var _scrollTrackX:Number;
      private var _scrollTrackY:Number;
      private var _scrollTrackH:Number;

      private var _input:Ps5KeyInput;

      public function Ps5SearchMenu(host:Object)
      {
         super();
         this._host = host;
         this._w = (host.screenWidth > 0) ? Number(host.screenWidth) : 600 * Number(host.resX);
         this._h = (host.screenHeight > 0) ? Number(host.screenHeight) : 400 * Number(host.resY);
         if (this._w < 600) this._w = 600;
         if (this._h < 400) this._h = 400;

         this._active = true;
         this._letterPills = [];
         this._results = [];
         this._cells = [];
         this._cols = 2;
         this._visibleRows = 10;
         this._scrollRow = 0;
         this._selectedIndex = 0;
         this._activeLetter = (host.searchCriteria && String(host.searchCriteria).length == 1) ? String(host.searchCriteria).toUpperCase() : "A";

         this.buildUI();
         this.setLetter(this._activeLetter, false);

         if (this._host.stage != null)
         {
            this._host.stage.frameRate = 45;
            this._host.stage.addEventListener(KeyboardEvent.KEY_DOWN, this.onLetterKeyDown, false, 0, true);
         }
         this._input = new Ps5KeyInput(this._host.stage, this._host, this.onInputAction, false, true);
      }

      private function buildUI():void
      {
         // 1. Darkened 1080p HD backdrop
         var bg:Bitmap = MenuAssets.createCoverBitmap(MenuAssets.BG_CMPUNK_HERO, this._w, this._h);
         bg.transform.colorTransform = new ColorTransform(0.18, 0.20, 0.27, 1, 0, 0, 0, 0);
         bg.cacheAsBitmap = true;
         this.addChild(bg);

         var wash:Shape = new Shape();
         wash.graphics.beginFill(COL_OBSIDIAN, 0.62);
         wash.graphics.drawRect(0, 0, this._w, this._h);
         wash.graphics.endFill();
         wash.cacheAsBitmap = true;
         this.addChild(wash);

         var padX:Number = Math.round(this._w * 0.045);
         var panelW:Number = this._w - padX * 2;
         var panelY:Number = Math.round(this._h * 0.055);
         var panelH:Number = Math.round(this._h * 0.845);

         // 2. Double-Bezel Machined Obsidian Container
         var bezel:Shape = new Shape();
         var g:Graphics = bezel.graphics;
         // Outer shell
         g.beginFill(COL_BEZEL, 0.94);
         g.lineStyle(1, 0xFFFFFF, 0.11);
         g.drawRoundRect(padX, panelY, panelW, panelH, 16, 16);
         g.endFill();
         // Concentric inner core
         g.beginFill(COL_CORE, 0.98);
         g.lineStyle(1, 0xFFFFFF, 0.05);
         g.drawRoundRect(padX + 6, panelY + 6, panelW - 12, panelH - 12, 11, 11);
         g.endFill();
         bezel.cacheAsBitmap = true;
         this.addChild(bezel);

         var innerX:Number = padX + 24;
         var innerW:Number = panelW - 48;
         var curY:Number = panelY + 20;

         // 3. Header: Eyebrow + Title + Result Count Pill + Back Pill
         var accent:Shape = new Shape();
         accent.graphics.beginFill(COL_CRIMSON, 1);
         accent.graphics.drawRoundRect(innerX, curY + 2, 4, Math.round(this._h * 0.054), 2, 2);
         accent.graphics.endFill();
         this.addChild(accent);

         var eyeTf:TextField = this.makeText("ROSTER DIRECTORY", Math.max(9, Math.round(this._h * 0.014)), COL_CRIMSON, true, 2.0);
         eyeTf.x = innerX + 14;
         eyeTf.y = curY;
         this.addChild(eyeTf);

         var titleTf:TextField = this.makeText("Superstar Search", Math.round(this._h * 0.036), COL_OFFWHITE, true, 0.4);
         titleTf.x = innerX + 14;
         titleTf.y = curY + Math.round(this._h * 0.018);
         this.addChild(titleTf);

         this._countTf = this.makeText("", Math.max(10, Math.round(this._h * 0.017)), COL_MUTED, true, 0.8);
         this._countTf.x = titleTf.x + titleTf.width + 18;
         this._countTf.y = titleTf.y + Math.round((titleTf.height - this._countTf.height) * 0.6);
         this.addChild(this._countTf);

         // Back pill button
         var bh:Number = Math.round(this._h * 0.048);
         var bw:Number = Math.round(this._w * 0.115);
         var backBtn:Sprite = this.makePillButton("Back", bw, bh, true);
         backBtn.x = innerX + innerW - bw;
         backBtn.y = curY + 4;
         backBtn.addEventListener(MouseEvent.CLICK, this.onBackClick, false, 0, true);
         this.addChild(backBtn);

         // 4. Interactive A-Z Single-Row Letter Pill Strip
         var azY:Number = curY + Math.round(this._h * 0.075);
         var azGap:Number = 3;
         var pillW:Number = Math.floor((innerW - azGap * 25) / 26);
         var pillH:Number = Math.round(this._h * 0.052);
         var azFont:int = Math.max(10, Math.round(pillH * 0.46));

         for (var li:int = 0; li < 26; li++)
         {
            var ch:String = LETTERS.charAt(li);
            var pSp:Sprite = new Sprite();
            pSp.name = "let_" + ch;
            pSp.buttonMode = true;
            pSp.mouseChildren = false;
            pSp.x = innerX + li * (pillW + azGap);
            pSp.y = azY;

            var bgNorm:Shape = new Shape();
            bgNorm.graphics.beginFill(COL_PILL_BG, 0.9);
            bgNorm.graphics.drawRoundRect(0, 0, pillW, pillH, 5, 5);
            bgNorm.graphics.endFill();
            pSp.addChild(bgNorm);

            var bgAct:Shape = new Shape();
            bgAct.graphics.beginFill(COL_CRIMSON, 1);
            bgAct.graphics.drawRoundRect(0, 0, pillW, pillH, 5, 5);
            bgAct.graphics.endFill();
            bgAct.visible = false;
            pSp.addChild(bgAct);

            var lTf:TextField = this.makeText(ch, azFont, COL_MUTED, true, 0);
            lTf.x = Math.round((pillW - lTf.width) * 0.5);
            lTf.y = Math.round((pillH - lTf.height) * 0.5);
            pSp.addChild(lTf);

            pSp.addEventListener(MouseEvent.CLICK, this.onLetterClick, false, 0, true);
            this.addChild(pSp);
            this._letterPills.push({letter: ch, sprite: pSp, bgAct: bgAct, tf: lTf});
         }

         // Divider hairline under A-Z strip
         var divY:Number = azY + pillH + 12;
         var div:Shape = new Shape();
         div.graphics.beginFill(0xFFFFFF, 0.08);
         div.graphics.drawRect(innerX, divY, innerW, 1);
         div.graphics.endFill();
         this.addChild(div);

         // 5. 2-Column Scrollable Superstar Results Grid
         var gridY:Number = divY + 12;
         var gridH:Number = (panelY + panelH - 18) - gridY;
         var gridW:Number = innerW - 14;
         var colGap:Number = 10;
         var cellW:Number = Math.floor((gridW - colGap) / 2);
         var cellH:Number = Math.floor(gridH / this._visibleRows);
         var nameFont:int = Math.max(11, Math.round(cellH * 0.44));
         var fedFont:int = Math.max(9, Math.round(cellH * 0.31));

         for (var r:int = 0; r < this._visibleRows; r++)
         {
            for (var c:int = 0; c < this._cols; c++)
            {
               var slot:int = r * this._cols + c;
               var sp:Sprite = new Sprite();
               sp.name = "res_" + slot;
               sp.buttonMode = true;
               sp.mouseChildren = false;
               sp.x = innerX + c * (cellW + colGap);
               sp.y = gridY + r * cellH;

               var rNorm:Shape = new Shape();
               rNorm.graphics.beginFill((r % 2 == 0) ? COL_ROW_EVEN : COL_ROW_ODD, 0.92);
               rNorm.graphics.drawRoundRect(0, 1, cellW, cellH - 3, 5, 5);
               rNorm.graphics.endFill();
               sp.addChild(rNorm);

               var rAct:Shape = new Shape();
               rAct.graphics.beginFill(COL_OFFWHITE, 1);
               rAct.graphics.drawRoundRect(0, 1, cellW, cellH - 3, 5, 5);
               rAct.graphics.endFill();
               rAct.graphics.beginFill(COL_CRIMSON, 1);
               rAct.graphics.drawRect(0, 1, 5, cellH - 3);
               rAct.graphics.endFill();
               rAct.visible = false;
               sp.addChild(rAct);

               var nTf:TextField = this.makeText("", nameFont, COL_OFFWHITE, true, 0.2);
               nTf.x = 14;
               nTf.y = Math.round((cellH - 2 - nTf.height) * 0.5);
               sp.addChild(nTf);

               var fBadge:Shape = new Shape();
               sp.addChild(fBadge);

               var fTf:TextField = this.makeText("", fedFont, COL_MUTED, true, 0.6);
               fTf.y = Math.round((cellH - 2 - fTf.height) * 0.5);
               sp.addChild(fTf);

               sp.addEventListener(MouseEvent.MOUSE_OVER, this.onCellHover, false, 0, true);
               sp.addEventListener(MouseEvent.CLICK, this.onCellClick, false, 0, true);
               this.addChild(sp);

               this._cells.push({
                  sprite: sp,
                  bgAct: rAct,
                  nameTf: nTf,
                  fedBadge: fBadge,
                  fedTf: fTf,
                  w: cellW,
                  h: cellH,
                  resultIdx: -1
               });
            }
         }

         // Empty state text
         this._emptyTf = this.makeText("No superstars found for this letter.", Math.round(this._h * 0.025), COL_MUTED, true, 0.4);
         this._emptyTf.x = innerX + Math.round((gridW - this._emptyTf.width) * 0.5);
         this._emptyTf.y = gridY + Math.round((gridH - this._emptyTf.height) * 0.4);
         this._emptyTf.visible = false;
         this.addChild(this._emptyTf);

         // Vertical scrollbar
         this._scrollTrackX = innerX + innerW - 6;
         this._scrollTrackY = gridY + 2;
         this._scrollTrackH = gridH - 4;
         var track:Shape = new Shape();
         track.graphics.beginFill(0xFFFFFF, 0.07);
         track.graphics.drawRoundRect(this._scrollTrackX, this._scrollTrackY, 5, this._scrollTrackH, 3, 3);
         track.graphics.endFill();
         this.addChild(track);
         this._scrollThumb = new Shape();
         this.addChild(this._scrollThumb);

         // 6. Bottom console prompt bar
         this.buildPromptBar(padX, Math.round(this._h * 0.928));
      }

      private function makePillButton(label:String, w:Number, h:Number, primary:Boolean):Sprite
      {
         var sp:Sprite = new Sprite();
         sp.buttonMode = true;
         sp.mouseChildren = false;
         var bg:Shape = new Shape();
         bg.graphics.beginFill(primary ? COL_CRIMSON : COL_PILL_BG, 0.95);
         bg.graphics.lineStyle(1, 0xFFFFFF, primary ? 0.25 : 0.14);
         bg.graphics.drawRoundRect(0, 0, w, h, h * 0.5, h * 0.5);
         bg.graphics.endFill();
         sp.addChild(bg);
         var tf:TextField = this.makeText(label, Math.max(10, Math.round(h * 0.44)), COL_OFFWHITE, true, 0.5);
         tf.x = Math.round((w - tf.width) * 0.5);
         tf.y = Math.round((h - tf.height) * 0.5);
         sp.addChild(tf);
         return sp;
      }

      private function buildPromptBar(leftX:Number, yPos:Number):void
      {
         var bar:Sprite = new Sprite();
         var prompts:Array = [
            {key: "A-Z", label: "FILTER LETTER"},
            {key: "ARROWS", label: "NAVIGATE"},
            {key: "ENTER", label: "SELECT"},
            {key: "ESC", label: "BACK"}
         ];
         var cx:Number = leftX;
         var fSize:int = Math.max(10, Math.round(this._h * 0.018));
         for (var i:int = 0; i < prompts.length; i++)
         {
            var p:Object = prompts[i];
            var bTf:TextField = this.makeText(p.key, Math.max(9, fSize - 2), COL_OBSIDIAN, true, 0.6);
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
            var lTf:TextField = this.makeText(p.label, fSize, COL_OFFWHITE, true, 1.0);
            lTf.x = cx + bw + 7;
            lTf.y = yPos + 1;
            bar.addChild(lTf);
            cx = lTf.x + lTf.width + Math.round(this._w * 0.022);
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

      private function setLetter(letter:String, playSfx:Boolean):void
      {
         this._activeLetter = letter.toUpperCase();
         this._host.searchCriteria = this._activeLetter;
         this._host.oldCriteria = this._activeLetter;
         this._host.UpdateSearchResults();

         // Highlight active letter pill
         for (var i:int = 0; i < this._letterPills.length; i++)
         {
            var lp:Object = this._letterPills[i];
            var isAct:Boolean = (lp.letter == this._activeLetter);
            lp.bgAct.visible = isAct;
            var fmt:TextFormat = lp.tf.getTextFormat();
            fmt.color = isAct ? COL_OFFWHITE : COL_MUTED;
            lp.tf.setTextFormat(fmt);
         }

         // Build local results array from host.searchResult[1..no_results]
         this._results = [];
         var n:int = int(this._host.no_results);
         for (var k:int = 1; k <= n; k++)
         {
            var cid:int = int(this._host.searchResult[k]);
            if (cid > 0)
            {
               this._results.push(cid);
            }
         }

         this._countTf.text = this._results.length + (this._results.length == 1 ? " SUPERSTAR" : " SUPERSTARS");
         this._scrollRow = 0;
         this._selectedIndex = 0;
         this._emptyTf.visible = (this._results.length == 0);
         this.renderCells();

         if (playSfx && this._host.sBrowse != null)
         {
            this._host.sBrowse.play();
         }
      }

      private function renderCells():void
      {
         var total:int = this._results.length;
         var totalRows:int = Math.ceil(total / this._cols);
         var maxScroll:int = Math.max(0, totalRows - this._visibleRows);
         if (this._scrollRow > maxScroll) this._scrollRow = maxScroll;
         if (this._scrollRow < 0) this._scrollRow = 0;

         for (var i:int = 0; i < this._cells.length; i++)
         {
            var cell:Object = this._cells[i];
            var rIdx:int = this._scrollRow * this._cols + i;
            if (rIdx >= total)
            {
               cell.sprite.visible = false;
               cell.resultIdx = -1;
               continue;
            }
            cell.sprite.visible = true;
            cell.resultIdx = rIdx;
            var charId:int = int(this._results[rIdx]);
            var active:Boolean = (rIdx == this._selectedIndex);
            cell.bgAct.visible = active;

            var nameStr:String = (this._host.charName && this._host.charName[charId]) ? String(this._host.charName[charId]) : ("Superstar " + charId);
            var fedId:int = (this._host.charFed && this._host.charFed[charId]) ? int(this._host.charFed[charId]) : 0;
            var fedStr:String = (fedId > 0 && this._host.fedName && this._host.fedName[fedId]) ? String(this._host.fedName[fedId]).toUpperCase() : "FREE AGENT";

            cell.fedTf.text = fedStr;
            var fFmt:TextFormat = cell.fedTf.getTextFormat();
            fFmt.color = active ? COL_OFFWHITE : COL_MUTED;
            cell.fedTf.setTextFormat(fFmt);

            var badgeW:Number = Math.min(cell.w * 0.36, cell.fedTf.width + 12);
            if (cell.fedTf.width > badgeW - 8)
            {
               cell.fedTf.scaleX = (badgeW - 8) / cell.fedTf.width;
            }
            else
            {
               cell.fedTf.scaleX = 1;
            }
            var bx:Number = cell.w - badgeW - 10;
            var bh:Number = cell.fedTf.height + 4;
            var by:Number = Math.round((cell.h - 2 - bh) * 0.5);
            cell.fedBadge.graphics.clear();
            cell.fedBadge.graphics.beginFill(active ? COL_CRIMSON : COL_PILL_BG, 0.95);
            cell.fedBadge.graphics.drawRoundRect(bx, by, badgeW, bh, 4, 4);
            cell.fedBadge.graphics.endFill();
            cell.fedTf.x = Math.round(bx + (badgeW - cell.fedTf.width) * 0.5);
            cell.fedTf.y = by + 2;

            cell.nameTf.scaleX = 1;
            cell.nameTf.text = nameStr;
            var maxNameW:Number = bx - 22;
            if (cell.nameTf.width > maxNameW && maxNameW > 20)
            {
               cell.nameTf.scaleX = maxNameW / cell.nameTf.width;
            }
            var nFmt:TextFormat = cell.nameTf.getTextFormat();
            nFmt.color = active ? COL_OBSIDIAN : COL_OFFWHITE;
            cell.nameTf.setTextFormat(nFmt);
            cell.nameTf.y = Math.round((cell.h - 2 - cell.nameTf.height) * 0.5);
         }

         // Update scrollbar thumb
         this._scrollThumb.graphics.clear();
         if (totalRows > this._visibleRows)
         {
            var thumbH:Number = Math.max(24, this._scrollTrackH * (this._visibleRows / totalRows));
            var thumbY:Number = this._scrollTrackY + (this._scrollTrackH - thumbH) * (this._scrollRow / maxScroll);
            this._scrollThumb.graphics.beginFill(COL_CRIMSON, 0.9);
            this._scrollThumb.graphics.drawRoundRect(this._scrollTrackX, thumbY, 5, thumbH, 3, 3);
            this._scrollThumb.graphics.endFill();
         }
      }

      private function focusIndex(idx:int, playSfx:Boolean):void
      {
         if (this._results.length == 0) return;
         if (idx < 0) idx = 0;
         if (idx >= this._results.length) idx = this._results.length - 1;
         var changed:Boolean = (idx != this._selectedIndex);
         this._selectedIndex = idx;

         var row:int = Math.floor(idx / this._cols);
         if (row < this._scrollRow) this._scrollRow = row;
         else if (row >= this._scrollRow + this._visibleRows) this._scrollRow = row - this._visibleRows + 1;

         this.renderCells();
         if (changed && playSfx && this._host.sBrowse != null)
         {
            this._host.sBrowse.play();
         }
      }

      private function selectCurrent():void
      {
         if (this._results.length == 0 || this._selectedIndex < 0 || this._selectedIndex >= this._results.length) return;
         var charId:int = int(this._results[this._selectedIndex]);
         if (this._host.sProceed != null) this._host.sProceed.play();
         this._host.fed = this._host.charFed[charId];
         if (this._host.screenAgenda != 4)
         {
            this._host.searchChar = charId;
         }
         this._host.screen = 11;
      }

      private function goBack():void
      {
         if (this._host.sBack != null) this._host.sBack.play();
         this._host.screen = 10;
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
      }

      private function onLetterKeyDown(e:KeyboardEvent):void
      {
         if (!this._active) return;
         var code:uint = e.keyCode;
         // Direct A-Z typing jumps straight to that letter (except W/A/S/D aren't blocked here so user can search W, A, S, D!)
         if (code >= 65 && code <= 90)
         {
            var ch:String = String.fromCharCode(code);
            if (ch != this._activeLetter)
            {
               this.setLetter(ch, true);
            }
         }
      }

      public function tick():void
      {
         if (!this._active) return;
         if (this._input != null) this._input.tick();
      }

      private function onLetterClick(e:MouseEvent):void
      {
         if (!this._active) return;
         var ch:String = String((e.currentTarget as Sprite).name).substr(4);
         this.setLetter(ch, true);
      }

      private function onCellHover(e:MouseEvent):void
      {
         if (!this._active) return;
         var slot:int = int((e.currentTarget as Sprite).name.substr(4));
         var rIdx:int = int(this._cells[slot].resultIdx);
         if (rIdx >= 0 && rIdx != this._selectedIndex)
         {
            this.focusIndex(rIdx, true);
         }
      }

      private function onCellClick(e:MouseEvent):void
      {
         if (!this._active) return;
         var slot:int = int((e.currentTarget as Sprite).name.substr(4));
         var rIdx:int = int(this._cells[slot].resultIdx);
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
            this._host.stage.removeEventListener(KeyboardEvent.KEY_DOWN, this.onLetterKeyDown);
            this._host.stage.frameRate = (this._host.optFrameRate > 0) ? int(this._host.optFrameRate) : 15;
         }
         if (this.parent != null) this.parent.removeChild(this);
      }
   }
}
