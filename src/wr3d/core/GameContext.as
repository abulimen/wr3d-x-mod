package wr3d.core
{
   import Game_fla.MainTimeline;

   /**
    * Composition root and lightweight service registry for WR3D Option A.
    *
    * Phase B waves attach extracted subsystems (data stores, audio, input,
    * simulation clock, texture cache, screen controllers) here without
    * coupling MainTimeline to concrete implementations.
    */
   public class GameContext
   {
      private var _root:MainTimeline;
      private var _services:Object;

      public function GameContext(root:MainTimeline)
      {
         this._root = root;
         this._services = {};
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
