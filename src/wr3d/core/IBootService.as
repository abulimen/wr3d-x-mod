package wr3d.core
{
   import flash.events.Event;

   /**
    * Contract for timeline frame scripts, initial boot configuration,
    * resource loading progress, and global XML config ingestion.
    */
   public interface IBootService
   {
      function frame1():*;
      function frame2():*;
      function frame3():*;
      function frame4():*;
      function frame5():*;
      function frame6():*;
      function frame7():*;
      function frame8():*;
      function frame9():*;
      function frame10():*;
      function frame11():*;
      function frame12():*;
      function frame13():*;
      function frame14():*;
      function frame15():*;
      function frame16():*;
      function frame17():*;
      function frame18():*;
      function frame19():*;
      function frame20():*;
      function frame21():*;
      function frame22():*;
      function frame23():*;
      function frame24():*;
      function frame25():*;
      function frame26():*;
      function frame27():*;
      function MaskLoading(messageText:String):void;
      function LoadingProgress(e:Event):void;
      function ResourcesLoaded(e:Event):void;
      function LoadXMLData():void;
      function onXMLLoadComplete(event:Event):void;
   }
}
