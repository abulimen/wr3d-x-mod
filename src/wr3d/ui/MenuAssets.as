package wr3d.ui
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.PixelSnapping;

   /**
    * High-definition (1920x1080) embedded WWE 2K26 menu artwork registry.
    * Uses baseline non-progressive JPEGs for mxmlc compatibility and zero-latency display.
    */
   public class MenuAssets
   {
      public static const BG_ROMAN:int = 0;
      public static const BG_SETH_WM41:int = 1;
      public static const BG_CMPUNK_HERO:int = 2;
      public static const BG_CMPUNK_ALT:int = 3;
      public static const BG_BROCK_ENTRANCE:int = 4;
      public static const BG_BROCK_RING:int = 5;
      public static const BG_BROCK_OBAFEMI:int = 6;
      public static const BG_DREW:int = 7;
      public static const BG_FALLS_ANYWHERE:int = 8;
      public static const BG_STEEL_CAGE:int = 9;
      public static const BG_TRAILER_ARENA:int = 10;
      public static const COUNT:int = 11;

      [Embed(source="../../../assets/menu_hd/bg_roman.jpg")]
      private static var ImgRoman:Class;

      [Embed(source="../../../assets/menu_hd/bg_seth_wm41.jpg")]
      private static var ImgSeth:Class;

      [Embed(source="../../../assets/menu_hd/bg_cmpunk_hero.jpg")]
      private static var ImgCmPunkHero:Class;

      [Embed(source="../../../assets/menu_hd/bg_cmpunk_alt.jpg")]
      private static var ImgCmPunkAlt:Class;

      [Embed(source="../../../assets/menu_hd/bg_brock_entrance.jpg")]
      private static var ImgBrockEntrance:Class;

      [Embed(source="../../../assets/menu_hd/bg_brock_ring.jpg")]
      private static var ImgBrockRing:Class;

      [Embed(source="../../../assets/menu_hd/bg_brock_obafemi.jpg")]
      private static var ImgBrockObafemi:Class;

      [Embed(source="../../../assets/menu_hd/bg_drew.jpg")]
      private static var ImgDrew:Class;

      [Embed(source="../../../assets/menu_hd/bg_falls_anywhere.jpg")]
      private static var ImgFallsAnywhere:Class;

      [Embed(source="../../../assets/menu_hd/bg_steel_cage.jpg")]
      private static var ImgSteelCage:Class;

      [Embed(source="../../../assets/menu_hd/bg_trailer_arena.jpg")]
      private static var ImgTrailerArena:Class;

      private static var _cache:Array = null;

      private static function ensureCache():void
      {
         if (_cache != null)
         {
            return;
         }
         _cache = [
            (new ImgRoman() as Bitmap).bitmapData,
            (new ImgSeth() as Bitmap).bitmapData,
            (new ImgCmPunkHero() as Bitmap).bitmapData,
            (new ImgCmPunkAlt() as Bitmap).bitmapData,
            (new ImgBrockEntrance() as Bitmap).bitmapData,
            (new ImgBrockRing() as Bitmap).bitmapData,
            (new ImgBrockObafemi() as Bitmap).bitmapData,
            (new ImgDrew() as Bitmap).bitmapData,
            (new ImgFallsAnywhere() as Bitmap).bitmapData,
            (new ImgSteelCage() as Bitmap).bitmapData,
            (new ImgTrailerArena() as Bitmap).bitmapData
         ];
      }

      public static function getBitmapData(index:int):BitmapData
      {
         ensureCache();
         var safeIdx:int = index % COUNT;
         if (safeIdx < 0)
         {
            safeIdx += COUNT;
         }
         return _cache[safeIdx] as BitmapData;
      }

      /**
       * Creates a crisp, smoothed Bitmap scaled to cover targetW x targetH while preserving 16:9 aspect ratio.
       */
      public static function createCoverBitmap(index:int, targetW:Number, targetH:Number):Bitmap
      {
         var bd:BitmapData = getBitmapData(index);
         var bmp:Bitmap = new Bitmap(bd, PixelSnapping.AUTO, true);
         var scaleX:Number = targetW / bd.width;
         var scaleY:Number = targetH / bd.height;
         var sc:Number = scaleX > scaleY ? scaleX : scaleY;
         bmp.scaleX = sc;
         bmp.scaleY = sc;
         bmp.x = (targetW - bd.width * sc) * 0.5;
         bmp.y = (targetH - bd.height * sc) * 0.5;
         return bmp;
      }
   }
}
