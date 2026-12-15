package mx.core
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.PixelSnapping;

   /**
    * Minimal pure-AS3 BitmapAsset base class for mxmlc [Embed] image transcoding without Flex framework.swc.
    */
   public class BitmapAsset extends Bitmap
   {
      public function BitmapAsset(bitmapData:BitmapData = null, pixelSnapping:String = "auto", smoothing:Boolean = false)
      {
         super(bitmapData, pixelSnapping, smoothing);
      }
   }
}
