package wr3d.platform
{
   import com.milkmangames.nativeextensions.android.events.AndroidBillingEvent;

   /**
    * In-app billing, inventory, subscription, and purchase display contract.
    */
   public interface IBillingService
   {
      function onServiceReady(e:AndroidBillingEvent):void;
      function onServiceUnsupported(e:AndroidBillingEvent):void;
      function onInventoryLoaded(e:AndroidBillingEvent):void;
      function onInventoryFailed(e:AndroidBillingEvent):void;
      function onItemDetails(e:AndroidBillingEvent):void;
      function onDetailsFailed(e:AndroidBillingEvent):void;
      function onPurchaseSuccess(e:AndroidBillingEvent):void;
      function onPurchaseFailed(e:AndroidBillingEvent):void;
      function BuySubscription(productID:String):void;
      function BuyProduct(productID:String):void;
      function RestorePurchases():void;
      function UpdatePurchaseDisplay():void;
   }
}
