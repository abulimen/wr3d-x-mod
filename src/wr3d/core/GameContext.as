package wr3d.core
{
   import Game_fla.MainTimeline;
   import wr3d.audio.AudioEngine;
   import wr3d.platform.PlatformServices;
   import wr3d.ui.TextFormatter;

   /**
    * Composition root and typed service registry for WR3D Option A.
    *
    * Phase B waves attach extracted SOLID subsystems here so MainTimeline
    * shrinks incrementally from 182k LOC down to a thin bootstrapper.
    */
   public class GameContext
   {
      private var _root:MainTimeline;
      private var _services:Object;

      public var platform:PlatformServices;
      public var audio:AudioEngine;
      public var text:TextFormatter;

      public function GameContext(root:MainTimeline)
      {
         this._root = root;
         this._services = {};
         this.platform = new PlatformServices(root);
         this.audio = new AudioEngine(root);
         this.text = new TextFormatter(root);
         register("platform", this.platform);
         register("audio", this.audio);
         register("text", this.text);
      }

      public function get root():MainTimeline
      {
         return this._root;
      }

      public function register(key:String, service:Object):void
      {
         this._services[key] = service;
      }

      public function get(key:String):*
      {
         return this._services[key];
      }

      public function has(key:String):Boolean
      {
         return this._services.hasOwnProperty(key);
      }

      public function unregister(key:String):void
      {
         delete this._services[key];
      }
   }
}
