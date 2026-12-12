package wr3d.audio
{
   import flash.media.Sound;

   /**
    * Audio, crowd ambience, and music playback contract for WR3D.
    */
   public interface IAudioMixer
   {
      function StopSounds():void;
      function RestoreSounds():void;
      function ProduceSound(sound:Sound, soundX:Number, soundZ:Number, vol:Number):void;
      function PainSound(cyc:int, vol:Number):void;
      function ChokeVoice(cyc:int, vol:Number):void;
      function AgonyVoice(cyc:int, style:int, vol:Number):void;
      function StepSound(cyc:int, vol:Number):void;
      function RopeSound(cyc:int, vol:Number):void;
      function LoadAtmos():void;
      function ManageCrowd():void;
      function ManageAtmos():void;
      function Pop(cyc:int, sound:int, minVol:Number):void;
      function PickDeviceSong():void;
      function PlayDeviceSong(songID:String, startTim:Number):void;
      function StopDeviceSong():void;
      function PlayTheme(theme:int, startTim:int, vol:Number):void;
      function PlayCharTheme(char:int):void;
      function ChangeMusicVol(vol:Number):void;
      function StopTheme():void;
      function RatingReaction(rating:int, vol:Number):void;
   }
}
