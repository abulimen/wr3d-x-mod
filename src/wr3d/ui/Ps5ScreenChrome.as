package wr3d.ui
{
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.text.AntiAliasType;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;

   /**
    * Lightweight static PS5 / WWE 2K26 broadcast chrome overlays for live 3D screens
    * (Roster Select, Character Select, Match Setup) — cachedAsBitmap for zero CPU overhead.
    */
   public class Ps5ScreenChrome
   {
      private static const COL_CRIMSON:uint = 0xE11924;
      private static const COL_OBSIDIAN:uint = 0x0A0B10;
      private static const COL_SLATE:uint = 0x1B1F2E;
      private static const COL_OFFWHITE:uint = 0xF4F5F7;

      /**
       * Creates sleek elevated brand cards behind all 12 FedClip logos on Roster Select
       * so dark logos (DIVAS, LEAD ACADEMY) pop with crisp contrast.
       */
      public static function createRosterGridChrome(w:Number, h:Number, resX:Number, resY:Number, optTV:int, noFeds:int):Sprite
      {
         var layer:Sprite = new Sprite();
         layer.mouseEnabled = false;
         layer.mouseChildren = false;

         var g:Graphics = layer.graphics;
         // Top broadcast bar
         g.beginFill(COL_OBSIDIAN, 0.82);
         g.drawRect(0, 0, w, Math.round(h * 0.165));
         g.endFill();
         g.beginFill(COL_CRIMSON, 1);
         g.drawRect(0, Math.round(h * 0.165) - 2, w, 2);
         g.endFill();

         // Subtle light-slate cards behind each brand logo (makes dark logos 100% visible!)
         var offset:Number = optTV > 0 ? 5 : 0;
         var listX:Number = 60 + offset;
         var listY:Number = 82 - offset;
         var cardW:Number = 172 * resX;
         var cardH:Number = 72 * resY;

         for (var cyc:int = 1; cyc <= noFeds; cyc++)
         {
            var cx:Number = (listX + 55) * resX;
            var cy:Number = (listY + 26) * resY;
            g.beginFill(0x282E42, 0.72);
            g.lineStyle(1.5, 0x454E6B, 0.65);
            g.drawRoundRect(cx - cardW * 0.5, cy - cardH * 0.5, cardW, cardH, 6, 6);
            g.endFill();

            listX += 195 - offset;
            if (listX > 600)
            {
               listY += 83 - offset;
               listX = 60 + offset;
            }
         }

         layer.cacheAsBitmap = true;
         return layer;
      }

      /**
       * Creates sleek top broadcast nav bar + match-card accent framing for Match Setup & Character Select.
       */
      public static function createBroadcastBarChrome(w:Number, h:Number, showBottomLine:Boolean = true):Sprite
      {
         var layer:Sprite = new Sprite();
         layer.mouseEnabled = false;
         layer.mouseChildren = false;

         var g:Graphics = layer.graphics;
         var barH:Number = Math.round(h * 0.145);
         g.beginFill(COL_OBSIDIAN, 0.84);
         g.drawRect(0, 0, w, barH);
         g.endFill();
         g.beginFill(COL_CRIMSON, 1);
         g.drawRect(0, barH - 2, w, 2);
         g.endFill();

         if (showBottomLine)
         {
            g.beginFill(COL_OBSIDIAN, 0.72);
            g.drawRect(0, h - Math.round(h * 0.11), w, Math.round(h * 0.11));
            g.endFill();
         }

         var mark:TextField = new TextField();
         mark.selectable = false;
         mark.mouseEnabled = false;
         mark.antiAliasType = AntiAliasType.ADVANCED;
         mark.autoSize = TextFieldAutoSize.LEFT;
         mark.defaultTextFormat = new TextFormat("_sans", Math.round(h * 0.030), COL_CRIMSON, true, true);
         mark.text = "W 2K26";
         mark.x = w - mark.width - Math.round(w * 0.03);
         mark.y = h - mark.height - Math.round(h * 0.025);
         layer.addChild(mark);

         layer.cacheAsBitmap = true;
         return layer;
      }
   }
}
