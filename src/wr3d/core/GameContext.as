package wr3d.core
{
   import Game_fla.MainTimeline;
   import wr3d.ai.ImmuneRepertoireService;
   import wr3d.ai.LadderMatchAIService;
   import wr3d.ai.SmartAIService;
   import wr3d.ai.TacticalAI;
   import wr3d.anim.AnimationService;
   import wr3d.arena.ArenaService;
   import wr3d.assets.CharacterGenerator;
   import wr3d.assets.CostumeService;
   import wr3d.audio.AudioEngine;
   import wr3d.career.CareerService;
   import wr3d.combat.BackGroundMmaService;
   import wr3d.combat.DualHandItemService;
   import wr3d.combat.FrontGrappleService;
   import wr3d.combat.HeavyFurnitureWeaponService;
   import wr3d.combat.LimbDamageService;
   import wr3d.combat.SignatureFinisherService;
   import wr3d.combat.StrikeAndAerialService;
   import wr3d.input.InputService;
   import wr3d.match.MatchService;
   import wr3d.narrative.MeetingService;
   import wr3d.narrative.PromoService;
   import wr3d.persistence.SaveManager;
   import wr3d.physics.PhysicsService;
   import wr3d.physics.WeightPhysicsService;
   import wr3d.platform.PlatformServices;
   import wr3d.render.RenderService;
   import wr3d.ui.ScreenService;
   import wr3d.ui.TextFormatter;

   /**
    * Composition root and typed service registry for WR3D Option A.
    * Wires all 19 SOLID domain services extracted from MainTimeline.as (772/772 methods).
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
      public var weightPhysics:WeightPhysicsService;
      public var anim:AnimationService;

      // Batch 4
      public var frontGrapple:FrontGrappleService;
      public var backGroundMma:BackGroundMmaService;
      public var strikes:StrikeAndAerialService;
      public var limbDamage:LimbDamageService;
      public var signatureFinisher:SignatureFinisherService;
      public var promos:PromoService;
      public var meetings:MeetingService;

      // Batch 5
      public var ai:TacticalAI;
      public var immuneAI:ImmuneRepertoireService;
      public var smartAI:SmartAIService;
      public var ladderAI:LadderMatchAIService;
      public var dualHand:DualHandItemService;
      public var heavyFurniture:HeavyFurnitureWeaponService;
      public var match:MatchService;
      public var career:CareerService;
      public var screens:ScreenService;
      public var boot:BootService;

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

         // Batch 5
         this.ai = new TacticalAI(root);
         this.match = new MatchService(root);
         this.career = new CareerService(root);
         this.screens = new ScreenService(root);
         this.boot = new BootService(root);
         this.limbDamage = new LimbDamageService(root);
         this.immuneAI = new ImmuneRepertoireService(root);
         this.smartAI = new SmartAIService(root);
         this.ladderAI = new LadderMatchAIService(root);
         this.dualHand = new DualHandItemService(root);
         this.heavyFurniture = new HeavyFurnitureWeaponService(root);
         this.weightPhysics = new WeightPhysicsService(root);
         this.signatureFinisher = new SignatureFinisherService(root);
         register("ai", this.ai);
         register("immuneAI", this.immuneAI);
         register("smartAI", this.smartAI);
         register("ladderAI", this.ladderAI);
         register("dualHand", this.dualHand);
         register("heavyFurniture", this.heavyFurniture);
         register("weightPhysics", this.weightPhysics);
         register("signatureFinisher", this.signatureFinisher);
         register("match", this.match);
         register("career", this.career);
         register("screens", this.screens);
         register("boot", this.boot);
         register("limbDamage", this.limbDamage);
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
