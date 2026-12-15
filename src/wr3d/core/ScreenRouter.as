package wr3d.core
{
   import Game_fla.MainTimeline;
   import flash.events.Event;

   /**
    * Pure-AS3 scene router replacing Flash IDE's 27-scene timeline and
    * addFrameScript / gotoAndStop(1, "<Scene>") navigation.
    */
   public class ScreenRouter
   {
      private var _root:MainTimeline;
      private var _scenes:Object;
      private var _currentScene:String = "";
      private var _sceneCount:int = 0;

      public function ScreenRouter(root:MainTimeline)
      {
         this._root = root;
         this._scenes = {};
         this.registerDefaultScenes();
      }

      private function registerDefaultScenes():void
      {
         this.register("Loader", this._root.frame1);
         this.register("Titles", this._root.frame2);
         this.register("Options", this._root.frame3);
         this.register("Display", this._root.frame4);
         this.register("Purchases", this._root.frame5);
         this.register("Crossover", this._root.frame6);
         this.register("Card Select", this._root.frame7);
         this.register("Card", this._root.frame8);
         this.register("Roster Select", this._root.frame9);
         this.register("Character Select", this._root.frame10);
         this.register("Match Setup", this._root.frame11);
         this.register("Search", this._root.frame12);
         this.register("New Date", this._root.frame13);
         this.register("News", this._root.frame14);
         this.register("Calendar", this._root.frame15);
         this.register("Reviews", this._root.frame16);
         this.register("Finances", this._root.frame17);
         this.register("Charts", this._root.frame18);
         this.register("Game", this._root.frame19);
         this.register("Editor", this._root.frame20);
         this.register("Training", this._root.frame21);
         this.register("Meeting", this._root.frame22);
         this.register("Negotiations", this._root.frame23);
         this.register("Arrange Match", this._root.frame24);
         this.register("Framer", this._root.frame25);
         this.register("Delay", this._root.frame26);
         this.register("Redirect", this._root.frame27);
      }

      public function register(sceneName:String, handler:Function):void
      {
         if (!this._scenes.hasOwnProperty(sceneName))
         {
            this._sceneCount++;
         }
         this._scenes[sceneName] = handler;
      }

      public function boot():void
      {
         if (this._root.stage != null)
         {
            this.go("Loader");
         }
         else
         {
            this._root.addEventListener(Event.ADDED_TO_STAGE, this.onAddedToStage);
         }
      }

      private function onAddedToStage(event:Event):void
      {
         this._root.removeEventListener(Event.ADDED_TO_STAGE, this.onAddedToStage);
         this.go("Loader");
      }

      public function go(sceneName:String):void
      {
         if (this._currentScene == "Editor" && sceneName != "Editor")
         {
            this.cleanupEditorFields();
         }
         if (this._root.ps5Chrome != null && this._root.ps5Chrome.parent != null)
         {
            this._root.ps5Chrome.parent.removeChild(this._root.ps5Chrome);
            this._root.ps5Chrome = null;
         }

         var handler:Function = this._scenes[sceneName] as Function;
         if (handler == null)
         {
            trace("[ScreenRouter] Unknown scene: " + sceneName);
            return;
         }

         this._currentScene = sceneName;
         DebugLog.log("[ScreenRouter.go] " + sceneName + " (screen=" + this._root.screen + ", screenLoaded=" + this._root.screenLoaded + ")");
         handler();
      }

      private function cleanupEditorFields():void
      {
         if (this._root.NameBox != null)
         {
            this._root.NameBox.visible = false;
            this._root.NameBox.selectable = false;
            if (this._root.NameBox.parent == this._root)
            {
               this._root.removeChild(this._root.NameBox);
            }
         }
         if (this._root.NameOutline != null)
         {
            this._root.NameOutline.visible = false;
            this._root.NameOutline.selectable = false;
            if (this._root.NameOutline.parent == this._root)
            {
               this._root.removeChild(this._root.NameOutline);
            }
         }
      }

      public function hasScene(sceneName:String):Boolean
      {
         return this._scenes.hasOwnProperty(sceneName);
      }

      public function get currentScene():String
      {
         return this._currentScene;
      }

      public function get sceneCount():int
      {
         return this._sceneCount;
      }
   }
}
