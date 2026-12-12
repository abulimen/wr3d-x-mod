package
{
   /**
    * Desktop no-op stub for SongPicker ANE.
    */
   public class SongPicker
   {
      private static var _instance:SongPicker;

      public static function get instance():SongPicker
      {
         if (_instance == null)
         {
            _instance = new SongPicker();
         }
         return _instance;
      }

      public function pickSong():void
      {
      }

      public function playSong(songID:String, startTim:Number = 0):void
      {
      }

      public function stopSong():void
      {
      }

      public function setVolume(vol:Number):void
      {
      }
   }
}
