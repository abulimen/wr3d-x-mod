package
{
   /**
    * Desktop no-op stub for AdinCube ANE.
    */
   public class AdinCube
   {
      public static const Banner:AdinCubeBannerStub = new AdinCubeBannerStub();
      public static const Interstitial:AdinCubeInterstitialStub = new AdinCubeInterstitialStub();
   }
}

class AdinCubeBannerStub
{
   public function show(size:*, position:*):void
   {
   }

   public function hide():void
   {
   }
}

class AdinCubeInterstitialStub
{
   public function init():void
   {
   }

   public function isReady():Boolean
   {
      return false;
   }

   public function show():void
   {
   }
}
