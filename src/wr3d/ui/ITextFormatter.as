package wr3d.ui
{
   import flash.text.TextField;
   import flash.text.TextFormat;

   /**
    * Text formatting, dynamic textfield management, commentary banner,
    * string utilities, and localization hooks extracted from MainTimeline.
    */
   public interface ITextFormatter
   {
      function ChangeFont(textfield:TextField, font:TextFormat, size:int, bold:int, alignment:int):void;

      function LoadTextFields(newTextFields:int):void;

      function DisplayText(id:int, script:String, textX:int, textY:int, centred:int, font:TextFormat, size:int, bold:int, colour:*, outline:*, transparency:int):void;

      function ResetText():void;

      function SqueezeFont(string:String, defaultSize:int, maxSize:int):int;

      function SqueezeText(string:String, maxSize:int):Number;

      function ResizeTextfield(textfield:TextField, offsetX:Number, offsetY:Number, maxSize:Number):void;

      function OutlineTextfield(sourceField:TextField, outlineField:TextField, colour:*):void;

      function PostMessage(script:String):void;

      function AddTagline(char:int):void;

      function DisplayCommentary():void;

      function DescribeNumber(num:int):String;

      function DescribeHeight(scale:int):String;

      function Dig(num:int):String;

      function DisplayFigure(num:int):String;

      function RemoveSpaces(string:String):String;

      function FirstLetter(string:String):String;

      function LastLetter(string:String):String;

      function FirstWord(namer:String):String;

      function LastWord(namer:String):String;

      function Pluralize(string:String):String;

      function DescribeA(string:String):String;

      function ShortName(namer:String, detail:int):String;

      function GenerateName(char:int):String;

      function FindTeamName(cyc:int):String;

      function TranslateText():void;

      function TranslateMenus():void;
   }
}
