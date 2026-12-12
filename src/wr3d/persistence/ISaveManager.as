package wr3d.persistence
{
   import flash.events.Event;

   /**
    * Persistence, SharedObject storage, and default file I/O contract for WR3D.
    */
   public interface ISaveManager
   {
      function LoadSystem():void;
      function SaveSystem():void;
      function LoadOptions():void;
      function SaveOptions():void;
      function LoadProgress():void;
      function SaveProgress():void;
      function SaveArena():void;
      function RestoreArena():void;
      function BackupArena():void;
      function SaveCard():void;
      function SaveCharts():void;
      function SaveDefaultChars():void;
      function LoadDefaultChars():void;
      function LoadedDefaultChars(event:Event):void;
      function LoadDeviceChars():void;
      function SaveDeviceChars(char:int):void;
      function SaveDeviceChar(char:int):void;
      function SaveDefaultRosters():void;
      function LoadDefaultRosters():void;
      function LoadedDefaultRosters(event:Event):void;
      function LoadDeviceRosters():void;
      function SaveDeviceRosters():void;
   }
}
