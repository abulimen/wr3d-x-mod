package
{
   /**
    * Desktop no-op stub for AdMob ANE.
    */
   public class AdMob
   {
      public static function showAd(adSize:*, alignX:*, alignY:*, adUnitId:String = null, xOffset:Number = 0, yOffset:Number = 0):void
      {
      }

      public static function setVisibility(visible:Boolean):void
      {
      }

      public static function destroyAd():void
      {
      }

      public static function isInterstitialReady():Boolean
      {
         return false;
      }

      public static function loadInterstitial(androidId:String = "", autoShow:Boolean = false, iosId:String = ""):void
      {
      }

      public static function showPendingInterstitial():void
      {
      }
   }
}
