package
{
   /**
    * Desktop no-op stub for iAd ANE.
    */
   public class IAd
   {
      private static var _instance:IAd;

      public static function get iAd():IAd
      {
         if (_instance == null)
         {
            _instance = new IAd();
         }
         return _instance;
      }

      public function createBannerAd(alignment:*, contentSize:*):void
      {
      }

      public function setBannerVisibility(visible:Boolean, animated:Boolean = false):void
      {
      }

      public function destroyBannerAd():void
      {
      }

      public function isInterstitialReady():Boolean
      {
         return false;
      }

      public function loadInterstitial(autoShow:Boolean = false):void
      {
      }

      public function showPendingInterstitial():void
      {
      }
   }
}
