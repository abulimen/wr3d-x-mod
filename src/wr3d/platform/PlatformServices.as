package wr3d.platform
{
   import com.adcolony.airadc.*;
   import com.milkmangames.nativeextensions.android.*;
   import com.milkmangames.nativeextensions.android.events.*;
   import flash.events.*;
   import flash.geom.Rectangle;
   import flash.media.StageWebView;
   import flash.net.*;

   /**
    * Consolidated platform services implementation covering billing/IAP,
    * online configuration/store links, and ad provider integrations.
    *
    * Bridges to MainTimeline state via host:Object during the Option A migration
    * to preserve 100% behavioral parity.
    */
   public class PlatformServices implements IAdService, IBillingService, IOnlineService
   {
      private var _host:Object;

      public function PlatformServices(host:Object)
      {
         this._host = host;
      }

      // ------------------------------------------------------------------
      // IBillingService
      // ------------------------------------------------------------------

      public function onServiceReady(e:AndroidBillingEvent):void
      {
         trace("Activating billing");
         if (this._host.optPurchases == 0)
         {
            this._host.optPurchases = 1;
         }
      }

      public function onServiceUnsupported(e:AndroidBillingEvent):void
      {
         this._host.optPurchases = -1;
      }

      public function onInventoryLoaded(e:AndroidBillingEvent):void
      {
         var purchase:AndroidPurchase = null;
         this._host.gamPaid[0] = this._host.gamPaid[1] + this._host.gamPaid[2];
         for each (purchase in e.purchases)
         {
            if (purchase.itemId == this._host.productUpgrade)
            {
               this._host.gamPaid[1] = 1;
            }
            if (purchase.itemId == this._host.productBackstage)
            {
               this._host.gamPaid[2] = 1;
            }
         }
         if (this._host.gamPaid[1] + this._host.gamPaid[2] != this._host.gamPaid[0])
         {
            this._host.sCash.play();
            this._host.SaveSystem();
         }
      }

      public function onInventoryFailed(e:AndroidBillingEvent):void
      {
         trace("Something went wrong loading inventory: " + e.text);
      }

      public function onItemDetails(e:AndroidBillingEvent):void
      {
         var item:AndroidItemDetails = null;
         for each (item in e.itemDetails)
         {
            trace("item id:" + item.itemId);
            trace("title:" + item.title);
            trace("description:" + item.description);
            trace("price:" + item.price);
         }
      }

      public function onDetailsFailed(e:AndroidBillingEvent):void
      {
         trace("Something went wrong loading details: " + e.text);
      }

      public function onPurchaseSuccess(e:AndroidBillingEvent):void
      {
         var purchase:AndroidPurchase = e.purchases[0];
         trace("you purchased the item " + purchase.itemId);
         AndroidIAB.androidIAB.loadPlayerInventory();
      }

      public function onPurchaseFailed(e:AndroidBillingEvent):void
      {
         trace("Something went wrong with the purchase of " + e.itemId + ": " + e.text);
      }

      public function BuySubscription(productID:String):void
      {
         if (this._host.optPurchases > 0)
         {
            if (AndroidIAB.androidIAB.areSubscriptionsSupported())
            {
               AndroidIAB.androidIAB.purchaseSubscriptionItem(productID);
            }
         }
      }

      public function BuyProduct(productID:String):void
      {
         if (this._host.optPurchases > 0)
         {
            AndroidIAB.androidIAB.purchaseItem(productID);
         }
      }

      public function RestorePurchases():void
      {
         if (this._host.optPurchases > 0)
         {
            AndroidIAB.androidIAB.loadPlayerInventory();
         }
      }

      public function UpdatePurchaseDisplay():void
      {
         if (this._host.gamPaid[1] > 0)
         {
            this._host.ChangeColour(this._host.gPurchase[0].License, 1, 1, 1);
            this._host.gPurchase[0].License.alpha = 1;
         }
         else
         {
            this._host.ChangeColour(this._host.gPurchase[0].License, 1, 0.1, 0.1);
            this._host.gPurchase[0].License.alpha = 0.5;
         }
         if (this._host.gamPaid[2] > 0)
         {
            this._host.ChangeColour(this._host.gPurchase[0].Pass, 1, 1, 1);
            this._host.gPurchase[0].Pass.alpha = 1;
         }
         else
         {
            this._host.ChangeColour(this._host.gPurchase[0].Pass, 1, 0.1, 0.1);
            this._host.gPurchase[0].Pass.alpha = 0.5;
         }
         this._host.gamPaid[0] = this._host.gamPaid[1] + this._host.gamPaid[2];
      }

      // ------------------------------------------------------------------
      // IOnlineService
      // ------------------------------------------------------------------

      public function CheckOnline():void
      {
         this._host.url = "http://www.mdickie.com/ads/wr3d_instruction.txt";
         this._host.onlineFile = new URLLoader(new URLRequest(this._host.url));
         this._host.onlineFile.addEventListener(Event.COMPLETE, this.RetrievedOnlineData);
         this._host.onlineFile.addEventListener(IOErrorEvent.IO_ERROR, this.OnlineFailed);
      }

      public function RetrievedOnlineData(event:Event):void
      {
         this._host.onlineData = this._host.onlineFile.data.split("|");
         trace("Retrieved data from online: " + this._host.onlineData);
         if (this._host.onlineData[5] > 0)
         {
            this._host.productPrice = this._host.onlineData[5];
         }
         this._host.gamOnline = 1;
      }

      public function OnlineFailed(e:IOErrorEvent):void
      {
         trace("Failed to locate file online");
         this._host.gamOnline = 0;
      }

      public function VisitStore():void
      {
         this._host.url = "http://www.MDickie.com/mobile.htm";
         if (this._host.optDevice == 2 || this._host.optDevice == 5)
         {
            this._host.url = "https://play.google.com/store/apps/developer?id=MDickie";
         }
         if (this._host.optDevice == 3)
         {
            this._host.url = "http://itunes.com/apps/MDickie";
         }
         if (this._host.optDevice == 4)
         {
            this._host.url = "http://www.amazon.com/s/ref=bl_sr_mobile-apps?_encoding=UTF8&field-brandtextbin=MDickie&node=2350149011";
         }
         navigateToURL(new URLRequest(this._host.url), "_blank");
      }

      // ------------------------------------------------------------------
      // IAdService
      // ------------------------------------------------------------------

      public function AdViable():int
      {
         var viable:int = 0;
         if (this._host.optAds > 0)
         {
            if (this._host.gamMode == 0 && this._host.gamCard >= 0 && this._host.gamPaid[1] + this._host.gamPaid[2] == 0)
            {
               viable = 1;
            }
            if (this._host.gamMode > 0 && this._host.gamPaid[1] == 0)
            {
               viable = 1;
            }
         }
         return viable;
      }

      public function ChangeAdProvider():void
      {
         var randy:int = 0;
         if (this._host.optDevice == 2 || this._host.optDevice == 4)
         {
            if (this._host.onlineData[1] >= 1 && this._host.onlineData[1] <= 9)
            {
               if (this._host.adCompatible[this._host.onlineData[1]] > 0)
               {
                  this._host.adType = this._host.onlineData[1];
               }
            }
            if (this._host.onlineData[1] >= 10)
            {
               this._host.adAlternate = this._host.onlineData[1];
            }
         }
         if (this._host.optDevice == 3)
         {
            if (this._host.onlineData[0] >= 1 && this._host.onlineData[0] <= 9)
            {
               if (this._host.adCompatible[this._host.onlineData[0]] > 0)
               {
                  this._host.adType = this._host.onlineData[0];
               }
            }
            if (this._host.onlineData[0] >= 10)
            {
               this._host.adAlternate = this._host.onlineData[0];
            }
         }
         if (this._host.adAlternate == 12)
         {
            if (this._host.Rnd(0, 2) == 0 && this._host.adCompatible[2] > 0)
            {
               this._host.adType = 2;
            }
            else
            {
               this._host.adType = 1;
            }
         }
         if (this._host.adAlternate == 21)
         {
            if (this._host.Rnd(0, 2) > 0 && this._host.adCompatible[2] > 0)
            {
               this._host.adType = 2;
            }
            else
            {
               this._host.adType = 1;
            }
         }
         if (this._host.adAlternate == 13)
         {
            if (this._host.adCompatible[3] > 0 && this._host.Rnd(0, 2) == 0)
            {
               this._host.adType = 3;
            }
            else
            {
               this._host.adType = 1;
            }
         }
         if (this._host.adAlternate == 31)
         {
            if (this._host.adCompatible[3] > 0 && this._host.Rnd(0, 2) > 0)
            {
               this._host.adType = 3;
            }
            else
            {
               this._host.adType = 1;
            }
         }
         if (this._host.adAlternate == 23 && this._host.adCompatible[2] > 0 && this._host.adCompatible[3] > 0)
         {
            if (this._host.Rnd(0, 2) == 0)
            {
               this._host.adType = 3;
            }
            else
            {
               this._host.adType = 2;
            }
         }
         if (this._host.adAlternate == 32 && this._host.adCompatible[2] > 0 && this._host.adCompatible[3] > 0)
         {
            if (this._host.Rnd(0, 2) == 0)
            {
               this._host.adType = 2;
            }
            else
            {
               this._host.adType = 3;
            }
         }
         if (this._host.adAlternate == 123)
         {
            this._host.adType = 1;
            randy = this._host.Rnd(1, 3);
            if (randy >= 2 && randy <= 3 && this._host.adCompatible[randy] > 0)
            {
               this._host.adType = randy;
            }
         }
         if (this._host.adType >= 2 && this._host.adType <= 4)
         {
            if (this._host.adCompatible[this._host.adType] == 0)
            {
               this._host.adType = 1;
            }
         }
      }

      public function ShowAd(startX:int, startY:int, bannerWidth:int, bannerHeight:int):void
      {
         if (this._host.adType != 4)
         {
            this.ChangeAdProvider();
         }
         if (this._host.adType == 2)
         {
            if (startY > this._host.screenHeight / 2)
            {
               this._host.alignY = AdMobAlignment.BOTTOM;
               this._host.adShowing = 1;
            }
            else
            {
               this._host.alignY = AdMobAlignment.TOP;
               this._host.adShowing = 2;
            }
            this._host.alignX = AdMobAlignment.CENTER;
            if (startX == 0)
            {
               this._host.alignX = AdMobAlignment.LEFT;
            }
            if (startX == this._host.screenWidth - this._host.adWidth)
            {
               this._host.alignX = AdMobAlignment.RIGHT;
            }
            if (bannerHeight > 100)
            {
               AdMob.showAd(AdMobAdType.IAB_MRECT, AdMobAlignment.LEFT, AdMobAlignment.TOP, null, this._host.screenDeviceWidth / 2 - bannerWidth / 2, this._host.screenDeviceHeight / 2 - bannerHeight / 2);
            }
            else
            {
               this._host.adSize = AdMobAdType.BANNER;
               if (this._host.screenSize >= 5)
               {
                  this._host.adSize = AdMobAdType.IAB_BANNER;
               }
               if (this._host.screen != 13 && this._host.screenSize >= 7 && this._host.Rnd(0, 1) == 0)
               {
                  this._host.adSize = AdMobAdType.IAB_LEADERBOARD;
               }
               AdMob.showAd(this._host.adSize, this._host.alignX, this._host.alignY);
            }
            this._host.adLoaded = 1;
            this._host.adLinked = 0;
            this._host.adClicked = 0;
            this._host.adTim = 0;
         }
         if (this._host.adType == 3)
         {
            if (startY > this._host.screenHeight / 2)
            {
               IAd.iAd.createBannerAd(IAdBannerAlignment.BOTTOM, IAdContentSize.LANDSCAPE);
               this._host.adLoaded = 1;
            }
            else
            {
               IAd.iAd.createBannerAd(IAdBannerAlignment.TOP, IAdContentSize.LANDSCAPE);
               this._host.adLoaded = 2;
            }
            IAd.iAd.setBannerVisibility(true, true);
            this._host.adShown = 0;
            this._host.adLinked = 0;
            this._host.adClicked = 0;
            this._host.adTim = 0;
         }
         if (this._host.adType == 4)
         {
            if (startY > this._host.screenHeight / 2)
            {
               this._host.align = BannerPosition.BOTTOM;
               if (startX == 0)
               {
                  this._host.align = BannerPosition.BOTTOM_LEFT;
               }
               if (startX == this._host.screenWidth - this._host.adWidth)
               {
                  this._host.align = BannerPosition.BOTTOM_RIGHT;
               }
               this._host.adShowing = 1;
            }
            else
            {
               this._host.align = BannerPosition.TOP;
               if (startX == 0)
               {
                  this._host.align = BannerPosition.TOP_LEFT;
               }
               if (startX == this._host.screenWidth - this._host.adWidth)
               {
                  this._host.align = BannerPosition.TOP_RIGHT;
               }
               this._host.adShowing = 2;
            }
            if (this._host.screenSize >= 7)
            {
               AdinCube.Banner.show(BannerSize.BANNER_728x90, this._host.align);
            }
            else
            {
               AdinCube.Banner.show(BannerSize.BANNER_320x50, this._host.align);
            }
            this._host.adLoaded = 1;
            this._host.adLinked = 0;
            this._host.adClicked = 0;
            this._host.adTim = 0;
         }
      }

      public function LoadedHTML(event:Event):void
      {
         this._host.adLoaded += 1;
         if (this._host.optDevice <= 1 && this._host.adLoaded >= 2 && this._host.adLinked == 0)
         {
            this._host.adClicked = 1;
            this._host.adLinked = 1;
            this.RemoveAd();
         }
      }

      public function UpdateHTML(event:LocationChangeEvent):void
      {
         if (this._host.adLoaded > 0 && event.location != this._host.adURL && event.location != this._host.adPassback && this._host.adLinked == 0)
         {
            this._host.sBrowse.play();
            navigateToURL(new URLRequest(event.location));
            this._host.adClicked = 1;
            this._host.adLinked = 1;
            this.RemoveAd();
         }
      }

      public function MoveAd(newX:int, newY:int):void
      {
         var webView:StageWebView = null;
         if (this._host.adType <= 1)
         {
            webView = this._host.adWindow as StageWebView;
            if (newY < 0)
            {
               webView.viewPort = new Rectangle((this._host.screenWidth - this._host.adWidth) / 2, 0, this._host.adWidth, this._host.adHeight);
            }
            if (newY > 0)
            {
               webView.viewPort = new Rectangle((this._host.screenWidth - this._host.adWidth) / 2, this._host.screenHeight - this._host.adHeight, this._host.adWidth, this._host.adHeight);
            }
         }
         if (this._host.adType == 2)
         {
            if (newX < 0)
            {
               this._host.alignX = AdMobAlignment.LEFT;
            }
            if (newX == 0)
            {
               this._host.alignX = AdMobAlignment.CENTER;
            }
            if (newX > 0)
            {
               this._host.alignX = AdMobAlignment.RIGHT;
            }
            if (newY < 0)
            {
               this._host.alignY = AdMobAlignment.TOP;
               AdMob.showAd(this._host.adSize, this._host.alignX, this._host.alignY);
            }
            if (newY > 0)
            {
               this._host.alignY = AdMobAlignment.BOTTOM;
               AdMob.showAd(this._host.adSize, this._host.alignX, this._host.alignY);
            }
         }
         this._host.adShowing = this._host.newPosition;
      }

      public function AdVisible(newState:Boolean):void
      {
         if (this._host.adLoaded > 0)
         {
            if (this._host.adType == 2)
            {
               try
               {
                  AdMob.setVisibility(newState);
               }
               catch (e:Error)
               {
                  trace("Visibility cannot be changed");
               }
            }
            if (this._host.adType == 3)
            {
               IAd.iAd.setBannerVisibility(newState, true);
            }
         }
      }

      public function CheckAdFailure():void
      {
         if (this._host.optAds > 0 && this._host.gamOnline > 0 && this._host.adLoaded > 0 && this._host.adShown == 0)
         {
            if (this._host.adType == 3)
            {
               this._host.adCompatible[3] = 0;
               if (this._host.adAlternate == 0)
               {
                  if (this._host.adCompatible[2] > 0)
                  {
                     this._host.adType = 2;
                  }
                  else
                  {
                     this._host.adType = 1;
                  }
               }
            }
         }
      }

      public function RemoveAd():void
      {
         var webView:StageWebView = null;
         if (this._host.adType <= 1)
         {
            trace("Removing ad");
            webView = this._host.adWindow as StageWebView;
            webView.removeEventListener(Event.COMPLETE, this.LoadedHTML);
            webView.removeEventListener(LocationChangeEvent.LOCATION_CHANGING, this.UpdateHTML);
            webView.stage = null;
            webView.viewPort = null;
            webView.dispose();
            this._host.adWindow = null;
         }
         if (this._host.adType == 2)
         {
            try
            {
               AdMob.destroyAd();
            }
            catch (e:Error)
            {
               trace("Error: " + e.message);
            }
         }
         if (this._host.adType == 3)
         {
            IAd.iAd.destroyBannerAd();
         }
         if (this._host.adType == 4)
         {
            try
            {
               AdinCube.Banner.hide();
            }
            catch (e:Error)
            {
               trace("Error: " + e.message);
            }
         }
         this._host.adLoaded = 0;
         this._host.adShowing = 0;
      }

      public function PrepareInterstitial():void
      {
         if (this._host.adInters == 2)
         {
            if (AdMob.isInterstitialReady() == false)
            {
               try
               {
                  AdMob.loadInterstitial(this._host.adAndroidInterID, false, this._host.adiOSInterID);
               }
               catch (e:Error)
               {
                  trace("Cannot preload multiple interstitials");
               }
            }
         }
         if (this._host.adInters == 3)
         {
            if (IAd.iAd.isInterstitialReady() == false)
            {
               try
               {
                  IAd.iAd.loadInterstitial(false);
               }
               catch (e:Error)
               {
                  trace("Cannot preload multiple interstitials");
               }
            }
         }
         if (this._host.adInters == 4)
         {
            AdinCube.Interstitial.init();
         }
      }

      public function InterstitialReady():int
      {
         var ready:int = 0;
         if (this._host.adInters == 2)
         {
            if (AdMob.isInterstitialReady())
            {
               ready = this._host.adInters;
            }
         }
         if (this._host.adInters == 3)
         {
            if (IAd.iAd.isInterstitialReady())
            {
               ready = this._host.adInters;
            }
         }
         if (this._host.adInters == 4)
         {
            AdinCube.Interstitial.init();
         }
         return ready;
      }

      public function DisplayInterstitial(wait:int):void
      {
         if (this._host.adInters == 2)
         {
            if (wait == 0)
            {
               try
               {
                  AdMob.loadInterstitial(this._host.adAndroidInterID, true, this._host.adiOSInterID);
               }
               catch (e:Error)
               {
                  trace("Cannot preload multiple interstitials");
               }
            }
            if (wait > 0 && Boolean(AdMob.isInterstitialReady()))
            {
               try
               {
                  AdMob.showPendingInterstitial();
               }
               catch (e:Error)
               {
                  trace("Cannot preload multiple interstitials");
               }
            }
         }
         if (this._host.adInters == 3)
         {
            if (wait == 0)
            {
               try
               {
                  IAd.iAd.loadInterstitial(true);
               }
               catch (e:Error)
               {
                  trace("Cannot preload multiple interstitials");
               }
            }
            if (wait > 0 && Boolean(IAd.iAd.isInterstitialReady()))
            {
               try
               {
                  IAd.iAd.showPendingInterstitial();
               }
               catch (e:Error)
               {
                  trace("Cannot preload multiple interstitials");
               }
            }
         }
         if (this._host.adInters == 4)
         {
            if (AdinCube.Interstitial.isReady())
            {
               AdinCube.Interstitial.show();
            }
         }
      }

      public function PrepareVideoAd():void
      {
      }

      public function VideoReady():int
      {
         var ready:int = 0;
         if (this._host.optVideoAds == 1 || this._host.optVideoAds == 3)
         {
            if (Vungle.vungle.isAdAvailable())
            {
               ready += 1;
            }
         }
         if (this._host.optVideoAds == 2 || this._host.optVideoAds == 3)
         {
            if (Boolean(AdColony.isVideoAvailable(this._host.adColonyZone)) && this._host.optGamepad <= 0)
            {
               ready += 2;
            }
         }
         if (this._host.optVideoAds == 4)
         {
            if (AdinCube.Interstitial.isReady())
            {
               ready = 4;
            }
         }
         return ready;
      }

      public function DisplayVideoAd():void
      {
         var ready:int = this.VideoReady();
         if (ready == 3)
         {
            if (this._host.Rnd(0, 2) == 0)
            {
               ready = 1;
            }
            else
            {
               ready = 2;
            }
         }
         if (ready == 1)
         {
            Vungle.vungle.playAd();
         }
         if (ready == 2)
         {
            try
            {
               AdColony.showVideoAd(this._host.adColonyZone);
            }
            catch (e:Error)
            {
               trace("Could not show video!");
            }
         }
         if (ready == 4)
         {
            AdinCube.Interstitial.show();
         }
         if (ready > 0)
         {
            this._host.adBreak += 1;
         }
      }

      public function PrepareMatchAd():void
      {
         var oldRequest:int = this._host.adRequest;
         var chance:int = 1;
         this._host.adRequest = 0;
         if (this.AdViable())
         {
            chance = 1;
            if (this._host.gamMode == 2)
            {
               chance *= 2;
            }
            if (this._host.Rnd(0, chance) == 0 && this.VideoReady() && oldRequest != 1)
            {
               this._host.adRequest = 1;
            }
            if (this._host.adRequest > 0)
            {
               if (this._host.gamMode == 1 && this._host.gamPromo[this._host.gamDate] > 0 && this._host.Rnd(0, 1) == 0)
               {
                  this._host.adRequest = 0;
               }
               if (this._host.gamMode == 2 && this._host.matchStartPromo > 0 && this._host.Rnd(0, 1) == 0)
               {
                  this._host.adRequest = 0;
               }
            }
            if (this._host.adRequest > 0)
            {
               this._host.matchStartPromo = this._host.Rnd(93, 99);
            }
         }
      }
   }
}
