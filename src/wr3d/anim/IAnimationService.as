package wr3d.anim
{
   /**
    * Animation, rigging, and actor lifecycle service contract for WR3D.
    */
   public interface IAnimationService
   {
      function CageClimbingAnims(cyc:int):void;
      function TrainingAnims(cyc:int):void;
      function UpdateTrainingSpeed(transition:int):int;
      function LoadPlayers():void;
      function LoadPlayer(cyc:int):void;
      function SetupPlayers(no_entitys:int):void;
      function SetupPlayer(cyc:int):void;
      function PlayerCycle(init:int):void;
      function PointHead(cyc:int, v:int):void;
      function Counterpart(cyc:int):int;
      function RemovePlayer(cyc:int):void;
      function LoadAnimations():void;
      function TranslateAnimFileID(fileNumber:int):int;
      function LoadTauntData():void;
      function ManageAnimations(cyc:int):void;
      function ChangeAnim(cyc:int, anim:int):void;
      function TranslateTransition(transition:int):int;
      function TurnViable(cyc:int):int;
      function TauntViable(cyc:int):int;
      function TriggerTaunt(cyc:int, requestAnim:int):void;
      function ApplyTauntToLimb(cyc:int, limb:int, anim:int, transition:int):void;
      function GetTaunt(array:Array):int;
      function CorrectPosture(cyc:int, stance:int):int;
      function GetWalk(cyc:int):void;
      function ChangeMeetingPosture(cyc:int):void;
      function ChangeSittingPosture(cyc:int):void;
      function ClimbingAnims(cyc:int):void;
      function ShadowTransition(cyc:int, startTim:int, transition:int):void;
      function FindCornerClimbing(cyc:int):void;
      function FindCornerDismounts(cyc:int):void;
      function DismountToRightApron(cyc:int, corner:int):void;
      function DismountToLeftApron(cyc:int, corner:int):void;
      function FindRollOuts(cyc:int):void;
      function CreateSpace(cyc:int, plat:int, travelA:Number, range:Number):void;
      function KnockOffPlatform(cyc:int, plat:int):void;
      function FallAnims(cyc:int):void;
      function LandingAnims(cyc:int):void;
      function LyingStates(cyc:int):void;
      function CollapseViable(cyc:int):int;
      function TriggerFall(cyc:int):void;
      function SellBackFall(cyc:int):void;
      function SellFrontFall(cyc:int):void;
      function SellBackLanding(seller:int):int;
      function ChangePose(cyc:int, anim:int):void;
      function SellViable(cyc:int, side:int):int;
      function SellPain(cyc:int, area:int):void;
      function RemoveSelling(cyc:int, risk:int):void;
      function GetUp(cyc:int, prefer:int):void;
      function TriggerGroundTaunt(cyc:int):void;
      function FindFallOuts(cyc:int, travelA:Number, startTim:int, chance:int):void;
   }
}
