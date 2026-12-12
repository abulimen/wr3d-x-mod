package wr3d.platform
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;

   /**
    * Online configuration fetch and external store navigation contract.
    */
   public interface IOnlineService
   {
      function CheckOnline():void;
      function RetrievedOnlineData(event:Event):void;
      function OnlineFailed(e:IOErrorEvent):void;
      function VisitStore():void;
   }
}
