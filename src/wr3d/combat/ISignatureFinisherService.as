package wr3d.combat
{
   public interface ISignatureFinisherService
   {
      function resetMatch():void;
      function loadSavedConfigs():void;
      function saveConfigs():void;
      function setSignatureConfig(charId:int, moveType:int, moveId:int):void;
      function setFinisherConfig(charId:int, moveType:int, moveId:int):void;
      function getSignatureType(charId:int):int;
      function getSignatureMove(charId:int):int;
      function getFinisherType(charId:int):int;
      function getFinisherMove(charId:int):int;
      function tickWrestler(cyc:int):void;
      function isSignatureReady(cyc:int):Boolean;
      function isFinisherReady(cyc:int):Boolean;
      function getStoredFinishers(cyc:int):int;
      function getMomentumRatio(cyc:int):Number;
      function shouldTriggerSignatureOnInput(cyc:int, inputType:int):Boolean;
      function shouldTriggerFinisherOnInput(cyc:int, inputType:int):Boolean;
      function consumeSignature(cyc:int):Number;
      function consumeFinisher(cyc:int):Number;
   }
}
