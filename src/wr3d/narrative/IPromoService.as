package wr3d.narrative
{
   /**
    * Promo, cutscene, tutorial, training script, and show angle subsystem contract for WR3D.
    */
   public interface IPromoService
   {
      function AssignPromo():*;
      function PromoUsed(promo:int):int;
      function CareerPromos():void;
      function LoadSpeechBubble():void;
      function ManagePromos():void;
      function DisplayPromo():void;
      function TriggerPromo(promo:int):void;
      function CastActors(promo:int):void;
      function FindActor(cyc:int):int;
      function MakeSpeech(cyc:int, v:int, expression:int, gesture:int):*;
      function GetNewPromoGesture():void;
      function SwitchAllegiance(char:int, newAllegiance:int):void;
      function RiskTurn(char:int, v:int):void;
      function FindStrength(char:int, v:int):int;
      function FindContractStrength(char:int, v:int):int;
      function TutorialTriggers():void;
      function TutorialPromos():void;
      function TrainingScripts():void;
      function TrainingEffects(char:int):void;
      function TrainingSideEffects(char:int, stat:int):void;
      function SpontaneousPromos():void;
      function PostMatchAngles():void;
      function ShowPromos():void;
   }
}
