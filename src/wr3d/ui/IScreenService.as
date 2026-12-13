package wr3d.ui
{
   import flash.events.Event;
   import flash.text.TextField;

   /**
    * UI, menus, profiles, and *Screen(Event) handler subsystem contract for WR3D.
    */
   public interface IScreenService
   {
      function LoadMenuBoxes(newMenuBoxes:int):void;
      function MenuCycle():void;
      function BrowseOption(startValue:Number, menuID:int, increment:Number, delay:int, min:Number, max:Number, cycle:int):Number;
      function PauseProcess():void;
      function TogglePauseMenu():void;
      function ChangeMenu():void;
      function CreateAlphabet():void;
      function GetListName(cyc:int):String;
      function FindAlphabetMatch(char:int):void;
      function ApplyListSelection(char:int):void;
      function LoadProfile(char:int, displayX:int, displayY:int, includeFed:int, includePortrait:int, includeContract:int):void;
      function UpdateProfile(char:int):void;
      function UpdateProfilePortrait(cyc:int, newChar:int):void;
      function DisplayContractVariable(id:int, clip:TextField, offsetY:Number):void;
      function LoaderScreen(event:Event):*;
      function TitleScreen(event:Event):void;
      function OptionsScreen(event:Event):void;
      function DisplayScreen(event:Event):void;
      function PurchaseScreen(event:Event):void;
      function CrossoverScreen(event:Event):void;
      function CardSelectScreen(event:Event):void;
      function CardScreen(event:Event):void;
      function AddRow(size:int):void;
      function RosterSelectScreen(event:Event):void;
      function SelectFed(cyc:int):void;
      function CharSelectScreen(event:Event):void;
      function BindChampIcons(char:int, displayX:int, displayY:int):*;
      function SelectCharacter(char:int):void;
      function MatchSetupScreen(event:Event):void;
      function ChangeTab(newPage:int):void;
      function UpdateTabs():void;
      function DrawMatchText():void;
      function SearchScreen(event:Event):void;
      function UpdateSearchResults():void;
      function NewDateScreen(event:Event):void;
      function NewsScreen(event:Event):void;
      function CalendarScreen(event:Event):void;
      function ReviewScreen(event:Event):void;
      function FinanceScreen(event:Event):void;
      function ChartsScreen(event:Event):void;
      function GameScreen(event:Event):void;
      function EditScreen(event:Event):void;
      function TrainingScreen(event:Event):void;
      function MeetingScreen(event:Event):void;
      function ContractScreen(event:Event):void;
      function ArrangeMatchScreen(event:Event):void;
      function FramerScreen(event:Event):void;
      function DelayScreen(event:Event):void;
   }
}
