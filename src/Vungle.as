package
{
   /**
    * Desktop no-op stub for Vungle ANE.
    */
   public class Vungle
   {
      private static var _instance:Vungle;

      public static function get vungle():Vungle
      {
         if (_instance == null)
         {
            _instance = new Vungle();
         }
         return _instance;
      }

      public function isAdAvailable():Boolean
      {
         return false;
      }

      public function playAd(options:Object = null):void
      {
      }
   }
}
