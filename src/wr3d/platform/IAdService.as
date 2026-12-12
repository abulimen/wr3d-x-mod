package wr3d.platform
{
   import flash.events.Event;
   import flash.events.LocationChangeEvent;

   /**
    * Ad provider selection, banner, HTML, interstitial, video, and match ad contract.
    */
   public interface IAdService
   {
      function AdViable():int;
      function ChangeAdProvider():void;
      function ShowAd(startX:int, startY:int, bannerWidth:int, bannerHeight:int):void;
      function LoadedHTML(event:Event):void;
      function UpdateHTML(event:LocationChangeEvent):void;
      function MoveAd(newX:int, newY:int):void;
      function AdVisible(newState:Boolean):void;
      function CheckAdFailure():void;
      function RemoveAd():void;
      function PrepareInterstitial():void;
      function InterstitialReady():int;
      function DisplayInterstitial(wait:int):void;
      function PrepareVideoAd():void;
      function VideoReady():int;
      function DisplayVideoAd():void;
      function PrepareMatchAd():void;
   }
}
