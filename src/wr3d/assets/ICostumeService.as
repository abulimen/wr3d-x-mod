package wr3d.assets
{
   import flare.core.Pivot3D;
   import flare.core.Texture3D;
   import flare.materials.Shader3D;

   /**
    * Costume, texture, skin/hair shading, and facial expression contract for WR3D.
    */
   public interface ICostumeService
   {
      function LoadModelPaths():void;
      function LoadTextures():void;
      function CheckCostumeLimits(char:int, coz:int, limb:int):void;
      function ApplyTexture(model:Pivot3D, texture:Texture3D, transparent:int):void;
      function BrowsingCostumes():int;
      function SameTexture(char:int, coz:int, sourceLimb:int, targetLimb:int):int;
      function GetRace(char:int):int;
      function FindFlesh(char:int, coz:int, limb:int):int;
      function FindBareFeet(char:int, coz:int, limb:int):int;
      function RacialShade(char:int, coz:int, limb:int):int;
      function HairShade(hair:int):int;
      function ChangeFilter(material:Shader3D, layer:int, r:Number, g:Number, b:Number):void;
      function OffsetSkinTones(material:Shader3D, layer:int, char:int, coz:int):void;
      function OffsetSkinTone(materialValue:Number, skinValue:Number):Number;
      function ApplyFleshColour(material:Shader3D, layer:int, char:int, coz:int, flesh:int):void;
      function ApplyCostume(cyc:int, char:int, coz:int):void;
      function ApplyLimb(cyc:int, char:int, coz:int, limb:int):void;
      function ApplyFace(cyc:int, char:int):void;
      function MouthOffset(c:int):Number;
      function ApplyHair(cyc:int, char:int, coz:int):void;
      function ApplyHeadwear(cyc:int, char:int, coz:int):void;
      function BlackoutPortrait(char:int):int;
      function UpdateCostume(cyc:int, char:int, coz:int):void;
      function UpdateLimb(cyc:int, char:int, coz:int, limb:int):void;
      function UpdateHairstyle(cyc:int, char:int, coz:int):void;
      function UpdateHeadwear(cyc:int, char:int, coz:int):void;
      function UpdateModelVisibility(cyc:int, char:int, coz:int, limb:int):void;
      function ToggleClothing(cyc:int, parentLimb:String, optionLimb:String, useOption:int):void;
      function GrimaceViable(cyc:int):int;
      function FacialExpressions(cyc:int):void;
   }
}
