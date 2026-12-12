package wr3d.core
{
   import Game_fla.MainTimeline;
   import wr3d.anim.AnimationService;
   import wr3d.arena.ArenaService;
   import wr3d.assets.CharacterGenerator;
   import wr3d.assets.CostumeService;
   import wr3d.audio.AudioEngine;
   import wr3d.combat.BackGroundMmaService;
   import wr3d.combat.FrontGrappleService;
   import wr3d.combat.StrikeAndAerialService;
   import wr3d.input.InputService;
   import wr3d.narrative.MeetingService;
   import wr3d.narrative.PromoService;
   import wr3d.persistence.SaveManager;
   import wr3d.physics.PhysicsService;
   import wr3d.platform.PlatformServices;
   import wr3d.render.RenderService;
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

      // Batch 1
      public var platform:PlatformServices;
      public var audio:AudioEngine;
      public var text:TextFormatter;

      // Batch 2
      public var persistence:SaveManager;
      public var costumes:CostumeService;
      public var charGen:CharacterGenerator;
      public var input:InputService;
      public var render:RenderService;

      // Batch 3
      public var arena:ArenaService;
      public var physics:PhysicsService;
      public var anim:AnimationService;

      // Batch 4
      public var frontGrapple:FrontGrappleService;
      public var backGroundMma:BackGroundMmaService;
      public var strikes:StrikeAndAerialService;
      public var promos:PromoService;
      public var meetings:MeetingService;

      public function GameContext(root:MainTimeline)
      {
         this._root = root;
         this._services = {};

         // Batch 1
         this.platform = new PlatformServices(root);
         this.audio = new AudioEngine(root);
         this.text = new TextFormatter(root);
         register("platform", this.platform);
         register("audio", this.audio);
         register("text", this.text);

         // Batch 2
         this.persistence = new SaveManager(root);
         this.costumes = new CostumeService(root);
         this.charGen = new CharacterGenerator(root);
         this.input = new InputService(root);
         this.render = new RenderService(root);
         register("persistence", this.persistence);
         register("costumes", this.costumes);
         register("charGen", this.charGen);
         register("input", this.input);
         register("render", this.render);

         // Batch 3
         this.arena = new ArenaService(root);
         this.physics = new PhysicsService(root);
         this.anim = new AnimationService(root);
         register("arena", this.arena);
         register("physics", this.physics);
         register("anim", this.anim);

         // Batch 4
         this.frontGrapple = new FrontGrappleService(root);
         this.backGroundMma = new BackGroundMmaService(root);
         this.strikes = new StrikeAndAerialService(root);
         this.promos = new PromoService(root);
         this.meetings = new MeetingService(root);
         register("frontGrapple", this.frontGrapple);
         register("backGroundMma", this.backGroundMma);
         register("strikes", this.strikes);
         register("promos", this.promos);
         register("meetings", this.meetings);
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
