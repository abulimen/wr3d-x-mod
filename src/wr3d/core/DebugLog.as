package wr3d.core
{
   import flash.display.LoaderInfo;
   import flash.events.UncaughtErrorEvent;
   import flash.filesystem.File;
   import flash.filesystem.FileMode;
   import flash.filesystem.FileStream;

   public class DebugLog
   {
      private static var _file:File = null;

      public static function init(loaderInfo:LoaderInfo):void
      {
         try
         {
            _file = File.applicationStorageDirectory.resolvePath("wr3d_debug.log");
            var fs:FileStream = new FileStream();
            fs.open(_file, FileMode.WRITE);
            fs.writeUTFBytes("=== WR3D Debug Log Started ===\n");
            fs.close();
         }
         catch (e:Error)
         {
         }
         if (loaderInfo != null && loaderInfo.uncaughtErrorEvents != null)
         {
            loaderInfo.uncaughtErrorEvents.addEventListener(UncaughtErrorEvent.UNCAUGHT_ERROR, onUncaughtError);
         }
      }

      public static function log(msg:String):void
      {
         if (_file == null)
         {
            return;
         }
         try
         {
            var fs:FileStream = new FileStream();
            fs.open(_file, FileMode.APPEND);
            fs.writeUTFBytes(msg + "\n");
            fs.close();
         }
         catch (e:Error)
         {
         }
      }

      private static function onUncaughtError(e:UncaughtErrorEvent):void
      {
         var err:Error = e.error as Error;
         if (err != null)
         {
            var st:String = err.getStackTrace();
            log("[UNCAUGHT ERROR] " + err.name + ": " + err.message + "\n" + (st != null ? st : "(no stack trace)"));
         }
         else
         {
            log("[UNCAUGHT ERROR] " + String(e.error));
         }
      }
   }
}
