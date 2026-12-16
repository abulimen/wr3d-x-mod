package wr3d.arena
{
   import flare.core.Pivot3D;
   import flare.core.Texture3D;
   import flare.materials.Shader3D;
   import flare.materials.filters.AlphaMaskFilter;
   import flare.materials.filters.ColorFilter;
   import flare.materials.filters.TextureMapFilter;
   import flash.display.BlendMode;
   import wr3d.combat.DualHandItemService;
   import wr3d.combat.HeavyFurnitureWeaponService;
   import wr3d.combat.IHeavyFurnitureWeaponService;

   /**
    * Concrete arena, ring, ropes, cage, props/items, and weapons subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving exact gameplay behavior.
    */
   public class ArenaService implements IArenaService
   {
      private var _host:Object;

      public function ArenaService(host:Object)
      {
         this._host = host;
      }

      public function GenerateArena(fed:int):void
      {
         trace("Generating arena for fed " + fed);
         this._host.arenaShape = 1;
         this._host.arenaDecor = 0;
         this._host.arenaCurtain = 0;
         this._host.arenaBarriers = this._host.Rnd(1, 2);
         this._host.arenaCrowd = this._host.Rnd(0, 10) * 10;
         this._host.ringShape = 1;
         this._host.ringSize = 0.9;
         this._host.arenaPosts = 1;
         this._host.arenaPads = 1;
         this._host.arenaApron = 1;
         this._host.arenaCanvas = this._host.Rnd(1, this._host.no_canvases);
         this._host.arenaTrim = 1;
         this._host.arenaMat = this._host.Rnd(0, this._host.no_mats);
         this._host.arenaRopes = this._host.Rnd(1, this._host.no_rope_colours);
         if (this._host.Rnd(0, 3) == 0)
         {
            this._host.arenaRopes = 1 + this._host.Rnd(0, 1) * 3;
         }
         if (this._host.Rnd(0, 2) == 0 && this._host.optRopes > 0)
         {
            this._host.arenaRopes = this._host.no_rope_colours + this._host.Rnd(1, 4);
         }
         if (fed == 1)
         {
            this._host.arenaPosts = 1;
            this._host.arenaPads = 5;
            this._host.arenaApron = 2;
            this._host.arenaCanvas = 1;
            this._host.arenaMat = 1;
            this._host.arenaRopes = 1;
         }
         if (fed == 2)
         {
            this._host.arenaPosts = 1;
            this._host.arenaPads = 5;
            this._host.arenaApron = 2;
            this._host.arenaCanvas = 1;
            this._host.arenaMat = 1;
            this._host.arenaRopes = 1;
         }
         if (fed == 3)
         {
            this._host.arenaPosts = 1;
            this._host.arenaPads = 3;
            this._host.arenaApron = 2;
            this._host.arenaCanvas = 6;
            this._host.arenaMat = 1;
            this._host.arenaRopes = 2;
         }
         if (fed == 4)
         {
            this._host.arenaPosts = 1;
            this._host.arenaPads = 2;
            this._host.arenaApron = 2;
            this._host.arenaCanvas = 4;
            this._host.arenaMat = 1;
            this._host.arenaRopes = 4;
         }
         if (fed == 5)
         {
            this._host.arenaPosts = 1;
            this._host.arenaPads = 4;
            this._host.arenaApron = 2;
            this._host.arenaCanvas = 2;
            this._host.arenaMat = 1;
            this._host.arenaRopes = 4;
         }
         if (fed == 6)
         {
            this._host.arenaPosts = 1;
            this._host.arenaPads = 5;
            this._host.arenaApron = 2;
            this._host.arenaCanvas = 1;
            this._host.arenaMat = 1;
            this._host.arenaRopes = 1;
         }
         if (fed == 7)
         {
            this._host.ringShape = 1;
            this._host.arenaBarriers = 2;
            this._host.arenaPosts = 1;
            this._host.arenaPads = 1;
            this._host.arenaApron = 2;
            this._host.arenaMat = 1;
            this._host.arenaCanvas = 2;
            this._host.arenaRopes = 1;
         }
         if (fed == 9)
         {
            this._host.arenaPosts = 1;
            this._host.arenaPads = 4;
            this._host.arenaApron = 2;
            this._host.arenaCanvas = 2;
            this._host.arenaMat = 1;
            this._host.arenaRopes = 1;
         }
         if (fed == 10)
         {
            this._host.arenaPosts = 1;
            this._host.arenaPads = 5;
            this._host.arenaApron = 2;
            this._host.arenaCanvas = 1;
            this._host.arenaMat = 1;
            this._host.arenaRopes = 4;
         }
         if (fed == 11)
         {
            this._host.arenaPosts = 1;
            this._host.arenaPads = 5;
            this._host.arenaApron = 2;
            this._host.arenaCanvas = 1;
            this._host.arenaMat = 1;
            this._host.arenaRopes = 1;
         }
         if (fed == 12)
         {
            this._host.arenaPosts = 1;
            this._host.arenaPads = 6;
            this._host.arenaApron = 2;
            this._host.arenaCanvas = 1;
            this._host.arenaMat = 1;
            this._host.arenaRopes = 4;
         }
         if (this._host.gamSchedule[this._host.gamDate] == 2)
         {
            if (this._host.fed >= 1 && this._host.fed <= 2 || this._host.fed == 8 || this._host.fed == 11)
            {
               this._host.arenaCanvas = 8;
            }
         }
         if (this._host.gamMode > 0)
         {
            this._host.gamCity[this._host.gamDate] = this._host.Rnd(1, 15);
            this._host.gamAttendance = this._host.GenerateAttendance(fed);
            this._host.gamDraw[this._host.gamDate] = this._host.gamAttendance;
            this._host.SaveArena();
         }
         trace("Arena " + this._host.arenaShape + " decor on leaving is " + this._host.arenaDecor);
      }

      public function GenerateAttendance(fed:int):int
      {
         var attendance:int = 0;
         var fedFactor:int = 0;
         var champFactor:int = 0;
         attendance = 0;
         fedFactor = 0;
         champFactor = 0;
         fedFactor = this._host.fedPop[fed] - 40;
         champFactor = fedFactor;
         if (this._host.fedChamp[fed][1] > 0)
         {
            champFactor = this._host.charStat[this._host.fedChamp[fed][1]][1] - 40;
         }
         if (this._host.gamSchedule[this._host.gamDate] == 6 && this._host.fedSize[0] > 0)
         {
            fedFactor = champFactor = this._host.charStat[this._host.fedRoster[0][this._host.fedSize[0]]][1] - 40;
         }
         attendance = fedFactor * champFactor;
         attendance *= (fedFactor + champFactor) / 20;
         attendance *= this._host.RndDec(0.75, 1);
         if (this._host.gamSchedule[this._host.gamDate] > 1)
         {
            attendance *= 1.5;
         }
         if (fed == 7 && this._host.gamSchedule[this._host.gamDate] == 1)
         {
            attendance = 0;
         }
         return attendance;
      }

      public function ArenaCosts():int
      {
         var cost:int = 0;
         cost = 0;
         if (this._host.arenaShape != this._host.gamArena[1])
         {
            cost += 1000;
         }
         if (this._host.arenaDecor != this._host.gamArena[0])
         {
            cost += 1000;
         }
         if (this._host.arenaShape > 0 && this._host.arenaBarriers != this._host.gamArena[2])
         {
            cost += 100;
         }
         if (this._host.ringShape > 0)
         {
            if (this._host.ringShape != this._host.gamArena[3])
            {
               cost += this._host.ringShape * 500;
            }
            if (this._host.ringSize != this._host.gamArena[4])
            {
               cost += Math.abs(this._host.ringSize - this._host.gamArena[4]) * 1000;
            }
            if (this._host.arenaRopes != 0)
            {
               if (this._host.arenaRopes != this._host.gamArena[5])
               {
                  cost += 100;
               }
               if (this._host.arenaPosts != this._host.gamArena[6])
               {
                  cost += 100;
               }
               if (this._host.arenaPads != this._host.gamArena[7])
               {
                  cost += 100;
               }
            }
            if (this._host.arenaApron != this._host.gamArena[8])
            {
               cost += 100;
            }
            if (this._host.arenaCanvas != this._host.gamArena[11])
            {
               cost += 100;
            }
            if (this._host.arenaMat > 0 && this._host.arenaMat != this._host.gamArena[12])
            {
               cost += 100;
            }
         }
         if (this._host.arenaCage > 0)
         {
            cost += 1000;
         }
         if (this._host.no_items > 0)
         {
            cost += this._host.no_items * 20;
         }
         if (this._host.no_weaps > 0)
         {
            cost += this._host.no_weaps * 10;
         }
         return cost;
      }

      public function LoadArena():void
      {
         if (this._host.arenaShape == -4)
         {
            this._host.arena = this._host.scene.addChildFromFile("arenas/backstage/press_conference.zf3d");
            this._host.arenaWidth = 200;
            this._host.arenaDepth = 200;
            this._host.arenaCeiling = 115;
         }
         if (this._host.arenaShape == -3)
         {
            this._host.arena = this._host.scene.addChildFromFile("arenas/backstage/Bar.zf3d");
            this._host.arenaWidth = 200;
            this._host.arenaDepth = 200;
            this._host.arenaCeiling = 115;
         }
         if (this._host.arenaShape == -2)
         {
            this._host.arena = this._host.scene.addChildFromFile("arenas/backstage/gym.zf3d");
            this._host.arenaWidth = 200;
            this._host.arenaDepth = 150;
            this._host.arenaCeiling = 115;
         }
         if (this._host.arenaShape == -1)
         {
            this._host.arena = this._host.scene.addChildFromFile("arenas/backstage/office.zf3d");
            this._host.arenaWidth = 104;
            this._host.arenaDepth = 110;
            this._host.arenaCeiling = 77;
            this._host.tWindow = new Shader3D();
            this._host.tWindow.filters.push(new TextureMapFilter(new Texture3D("arenas/backstage/window.jpg")));
            this._host.tWindow.filters[0].alpha = 0.25;
            this._host.tWindow.transparent = true;
            this._host.tWindow.build();
            if (this._host.screen == 50 && this._host.tBrokenWindow == null)
            {
               this._host.tBrokenWindow = this._host.scene.addTextureFromFile("arenas/backstage/window_broken.png");
            }
         }
         if (this._host.arenaShape == 0)
         {
            this._host.arena = this._host.scene.addChildFromFile("arenas/backstage/backstage.zf3d");
            this._host.arenaWidth = 395;
            this._host.arenaDepth = 245;
            this._host.arenaCeiling = 145;
         }
         if (this._host.arenaShape > 0)
         {
            this._host.arenaWidth = 2000;
            this._host.arenaDepth = 2000;
            this._host.arenaCeiling = 500;
            if (this._host.ringShape == 4)
            {
               this._host.arenaShape = 4;
               this._host.no_rings = 2;
               if (this._host.optCrowd <= 1)
               {
                  this._host.arena = this._host.scene.addChildFromFile("arenas/arena_wargames_basic.zf3d");
               }
               if (this._host.optCrowd >= 2)
               {
                  this._host.arena = this._host.scene.addChildFromFile("arenas/arena_wargames.zf3d");
               }
            }
            else
            {
               if (this._host.arenaShape == 4)
               {
                  this._host.arenaShape = 1;
               }
               this._host.no_rings = 1;
               if (this._host.arenaShape == 2)
               {
                  this._host.arena = this._host.scene.addChildFromFile("arenas/hall.zf3d");
               }
               else
               {
                  if (this._host.optCrowd > 0 && this._host.optCrowd <= this._host.no_arenas)
                  {
                     this._host.arena = this._host.scene.addChildFromFile("arenas/23 By Sepker/" + this._host.textCrowdQuality[this._host.optCrowd] + ".zf3d");
                  }
                  if (this._host.optCrowd > this._host.no_arenas)
                  {
                     if (this._host.gamSchedule[this._host.gamDate] == 1 || this._host.gamSchedule[this._host.gamDate] == 2)
                     {
                        this._host.arena = this._host.scene.addChildFromFile("arenas/23 By Sepker/" + this._host.textCrowdQuality[this._host.GetNoArena()] + ".zf3d");
                     }
                     if (this._host.gamSchedule[this._host.gamDate] == 4)
                     {
                        this._host.arena = this._host.scene.addChildFromFile("arenas/23 By Sepker/IPC.zf3d");
                     }
                     if (this._host.gamSchedule[this._host.gamDate] == 5)
                     {
                        this._host.arena = this._host.scene.addChildFromFile("arenas/23 By Sepker/Charity.zf3d");
                     }
                     if (this._host.gamSchedule[this._host.gamDate] == 6)
                     {
                        this._host.arena = this._host.scene.addChildFromFile("arenas/23 By Sepker/Memorial.zf3d");
                     }
                  }
               }
            }
            this._host.a_backstage = this._host.scene.addChildFromFile("arenas/backstage/arena_backstage.zf3d");
            this._host.pyro = this._host.scene.addChildFromFile("arenas/pyro/pyro.zf3d");
         }
         if (this._host.ringShape == 1)
         {
            this._host.ring = this._host.scene.addChildFromFile("arenas/rings/square.zf3d");
         }
         if (this._host.ringShape == 2)
         {
            this._host.ring = this._host.scene.addChildFromFile("arenas/rings/hexagon.zf3d");
         }
         if (this._host.ringShape == 3)
         {
            this._host.ring = this._host.scene.addChildFromFile("arenas/rings/octogon.zf3d");
         }
         if (this._host.ringShape == 4)
         {
            this._host.ring = this._host.scene.addChildFromFile("arenas/rings/double.zf3d");
         }
         this._host.no_ropes = 0;
         this._host.no_sides = 0;
         if (this._host.ringShape == 1)
         {
            this._host.no_sides = 4;
         }
         if (this._host.ringShape == 2)
         {
            this._host.no_sides = 6;
         }
         if (this._host.ringShape >= 3)
         {
            this._host.no_sides = 8;
         }
         if (this._host.ringShape > 0 && this._host.arenaRopes > 0)
         {
            this._host.no_ropes = this._host.no_sides;
            if (this._host.optRopes == 0)
            {
               this._host.ropes[1] = this._host.scene.addChildFromFile("arenas/ropes/static.zf3d");
            }
            else
            {
               this._host.ropes[1] = this._host.scene.addChildFromFile("arenas/ropes/animated.zf3d");
            }
         }
         if (this._host.ringShape > 0 && this._host.arenaCage > 0)
         {
            this._host.cyc = 1;
            while (this._host.cyc <= this._host.no_sides)
            {
               this._host.cageDoor[this._host.cyc] = 0;
               ++this._host.cyc;
            }
            if (this._host.arenaCage == 3 || this._host.arenaCage == 4)
            {
               this._host.cageDoor[1] = 1;
               this._host.cage[1] = this._host.scene.addChildFromFile("arenas/cages/octogon_door.zf3d");
               this._host.cage[2] = this._host.scene.addChildFromFile("arenas/cages/octogon.zf3d");
            }
            else
            {
               this._host.cageDoor[1] = 1;
               this._host.cage[1] = this._host.scene.addChildFromFile("arenas/cages/cage_door.zf3d");
               this._host.cage[2] = this._host.scene.addChildFromFile("arenas/cages/cage.zf3d");
            }
            if (this._host.ringShape == 4)
            {
               this._host.cageDoor[5] = 1;
            }
         }
         if (this._host.screen == 50 || this._host.screen == -1)
         {
            this._host.MeasureBlocks();
            this._host.MeasureCorners();
            this._host.MeasureRopes();
         }
      }

      public function SetupArena():void
      {
         var shower:int = 0;
         var population:int = 0;
         trace("Setting up arena");
         if (this._host.arenaShape == 1)
         {
            this._host.pyro.gotoAndStop(0);
            this._host.pyro.setShadowsProperties(false, true, true);
            this._host.a_backstage.setShadowsProperties(false, true, true);
            this._host.a_backstage.frameSpeed = 0.5;
            this._host.a_backstage.gotoAndPlay(0, 0, 0, 0);
         }
         this._host.arena.gotoAndStop(0);
         this._host.arena.setShadowsProperties(false, true, true);
         if (this._host.arena.getChildByName("Logo") != null)
         {
            if (this._host.fed == 0)
            {
               this._host.ApplyTexture(this._host.arena.getChildByName("Logo"), new Texture3D(new FedLogo00()), 1);
            }
            if (this._host.fed == 1)
            {
               this._host.ApplyTexture(this._host.arena.getChildByName("Logo"), new Texture3D(new FedLogo01()), 1);
            }
            if (this._host.fed == 2)
            {
               this._host.ApplyTexture(this._host.arena.getChildByName("Logo"), new Texture3D(new FedLogo02()), 1);
            }
            if (this._host.fed == 3)
            {
               this._host.ApplyTexture(this._host.arena.getChildByName("Logo"), new Texture3D(new FedLogo03()), 1);
            }
            if (this._host.fed == 4)
            {
               this._host.ApplyTexture(this._host.arena.getChildByName("Logo"), new Texture3D(new FedLogo04()), 1);
            }
            if (this._host.fed == 5)
            {
               this._host.ApplyTexture(this._host.arena.getChildByName("Logo"), new Texture3D(new FedLogo05()), 1);
            }
            if (this._host.fed == 6)
            {
               this._host.ApplyTexture(this._host.arena.getChildByName("Logo"), new Texture3D(new FedLogo06()), 1);
            }
            if (this._host.fed == 7)
            {
               this._host.ApplyTexture(this._host.arena.getChildByName("Logo"), new Texture3D(new FedLogo07()), 1);
            }
            if (this._host.fed == 8)
            {
               this._host.ApplyTexture(this._host.arena.getChildByName("Logo"), new Texture3D(new FedLogo08()), 1);
            }
            if (this._host.fed == 9)
            {
               this._host.ApplyTexture(this._host.arena.getChildByName("Logo"), new Texture3D(new FedLogo09()), 1);
            }
            this._host.arena.getChildByName("Logo").setLayer(1);
         }
         if (this._host.arena.getChildByName("CompanyLogo") != null)
         {
            this._host.ApplyTexture(this._host.arena.getChildByName("CompanyLogo"), new Texture3D("arenas/backstage/logos/comlogo" + this._host.Dig(this._host.GetArenaCompany()) + ".jpg"), 0);
            this._host.arena.getChildByName("CompanyLogo").setLayer(1);
         }
         if (this._host.arena.getChildByName("ShowLogo") != null)
         {
            if (this._host.optCrowd <= this._host.no_arenas)
            {
               this._host.ApplyTexture(this._host.arena.getChildByName("ShowLogo"), new Texture3D("arenas/backstage/logos/showlogo" + this._host.Dig(this._host.optCrowd) + ".jpg"), 0);
            }
            else if (this._host.optCrowd > this._host.no_arenas)
            {
               this._host.ApplyTexture(this._host.arena.getChildByName("ShowLogo"), new Texture3D("arenas/backstage/logos/showlogo" + this._host.Dig(this._host.GetNoArena()) + ".jpg"), 0);
            }
            this._host.arena.getChildByName("ShowLogo").setLayer(1);
         }
         if (this._host.arenaShape == -2)
         {
            if (this._host.screen == 50)
            {
               this._host.arena.getChildByName("Dumbbells").visible = false;
            }
            this._host.arena.getChildByName("Ball").visible = false;
            this._host.arena.play();
         }
         if (this._host.arenaShape == -1)
         {
            this._host.arena.getChildByName("Window").setMaterial(this._host.tWindow);
            this._host.arena.getChildByName("Window").setLayer(10);
            if (this._host.screen == 50)
            {
               this._host.arena.getChildByName("Chair01").parent = null;
               this._host.arena.getChildByName("Chair02").parent = null;
            }
            if (this._host.Rnd(0, 1) == 0 || this._host.ringShape > 0)
            {
               this._host.arena.getChildByName("Laptop").parent = null;
            }
            if (this._host.ringShape > 0)
            {
               this._host.arena.getChildByName("Desk").parent = null;
               this._host.arena.getChildByName("Papers").parent = null;
            }
         }
         if (this._host.arenaShape > 0)
         {
            if (this._host.arena.getChildByName("BarricadeCornerA") != null && this._host.arena.getChildByName("BarricadeCornerB") != null)
            {
               this._host.arena.getChildByName("BarricadeCornerA").parent = null;
               this._host.arena.getChildByName("BarricadeCornerB").parent = null;
            }
            if (this._host.wrestlemaniaLogo > 0)
            {
               this._host.a_backstage.getChildByName("WMLogo").visible = true;
            }
            else
            {
               this._host.a_backstage.getChildByName("WMLogo").visible = false;
            }
            this._host.count = 1;
            while (this._host.count <= this._host.no_crowders)
            {
               this._host.matArray[this._host.count] = new Shader3D();
               this._host.matArray[this._host.count].filters.push(new TextureMapFilter(this._host.tCrowd[this._host.count]));
               this._host.matArray[this._host.count].twoSided = true;
               this._host.matArray[this._host.count].transparent = true;
               this._host.matArray[this._host.count].build();
               ++this._host.count;
            }
            if (this._host.optCrowd <= 1)
            {
               this._host.max = 2;
            }
            else
            {
               this._host.max = 33;
            }
            if (this._host.arenaShape == 2)
            {
               this._host.max = 5;
            }
            this._host.count = 1;
            while (this._host.count <= this._host.max)
            {
               this._host.stringer = "Crowd" + this._host.Dig(this._host.count);
               if (this._host.arena.getChildByName(this._host.stringer) != null)
               {
                  shower = 0;
                  if (this._host.arenaShape == 2)
                  {
                     if (this._host.count == 1 && this._host.arenaCrowd > 0)
                     {
                        shower = 1;
                     }
                     if (this._host.count >= 2 && this._host.count <= 3 && this._host.arenaCrowd >= 25)
                     {
                        shower = 1;
                     }
                     if (this._host.count >= 4 && this._host.count <= 5 && this._host.arenaCrowd >= 50)
                     {
                        shower = 1;
                     }
                  }
                  else
                  {
                     if (this._host.optCrowd == 1 && this._host.arenaCrowd > 0)
                     {
                        shower = 1;
                     }
                     if (this._host.optCrowd >= 2 && this._host.count <= this._host.PercentOf(this._host.max, this._host.arenaCrowd))
                     {
                        shower = 1;
                     }
                  }
                  if (shower > 0)
                  {
                     this._host.arena.getChildByName(this._host.stringer).setMaterial(this._host.matArray[this._host.Rnd(1, this._host.no_crowders)]);
                     this._host.arena.getChildByName(this._host.stringer).setLayer(100 - this._host.count);
                     this._host.arena.getChildByName(this._host.stringer).setShadowsProperties(false, false, false);
                  }
                  else
                  {
                     this._host.arena.getChildByName(this._host.stringer).parent = null;
                  }
               }
               ++this._host.count;
            }
            if (this._host.optCrowd <= 1 && this._host.arenaShape != 2)
            {
               population = 0;
               if (this._host.arenaCrowd > 25)
               {
                  population = 1;
               }
               if (this._host.arenaCrowd >= 70)
               {
                  population = 2;
               }
               this._host.ApplyTexture(this._host.arena.getChildByName("Crowd"), this._host.tCrowdTier[population], 0);
            }
         }
      }

      public function SetupRing():void
      {
         trace("Setting up ring");
         this._host.ring.gotoAndStop(0);
         this._host.ring.setScale(this._host.ringSize, 1, this._host.ringSize);
         this._host.ring.setShadowsProperties(false, true, true);
         if (this._host.arenaPads >= 4)
         {
            this._host.arenaSupports = this._host.arenaPads - 3;
         }
         else
         {
            this._host.arenaSupports = this._host.arenaPads;
         }
         if (this._host.ringShape > 0 && this._host.GetArenaType() == 1)
         {
            if (this._host.no_ropes > 0)
            {
               this._host.material = new Shader3D();
               if (this._host.optCrowd <= this._host.no_arenas)
               {
                  this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/corners/ledpost" + this._host.Dig(this._host.optCrowd) + ".jpg")));
               }
               else
               {
                  this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/corners/ledpost" + this._host.Dig(this._host.GetNoArena()) + ".jpg")));
               }
               this._host.material.enableLights = false;
               this._host.material.build();
               this._host.ring.getChildByName("LedPosts").setMaterial(this._host.material);
               this._host.ring.getChildByName("TitanPosts").setMaterial(this._host.material);
            }
            this._host.material = new Shader3D();
            if (this._host.optCrowd <= this._host.no_arenas)
            {
               this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/aprons/ledapron" + this._host.Dig(this._host.optCrowd) + ".jpg")));
            }
            else
            {
               this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/aprons/ledapron" + this._host.Dig(this._host.GetNoArena()) + ".jpg")));
            }
            this._host.material.enableLights = false;
            this._host.material.build();
            this._host.ring.getChildByName("LedApron").setMaterial(this._host.material);
            this._host.ring.getChildByName("TitanApron").setMaterial(this._host.material);
         }
         else
         {
            this._host.ring.getChildByName("LedPosts").visible = false;
            this._host.ring.getChildByName("LedApron").visible = false;
            this._host.ring.getChildByName("TitanPosts").visible = false;
            this._host.ring.getChildByName("TitanApron").visible = false;
         }
         if (this._host.no_ropes > 0)
         {
            this._host.ApplyTexture(this._host.ring.getChildByName("Posts"), new Texture3D("arenas/corners/post" + this._host.Dig(this._host.arenaPosts) + ".jpg"), 0);
            this._host.ApplyTexture(this._host.ring.getChildByName("Supports"), new Texture3D("arenas/corners/support" + this._host.Dig(this._host.arenaSupports) + ".jpg"), 0);
            this._host.ApplyTexture(this._host.ring.getChildByName("Pads"), new Texture3D("arenas/corners/pad" + this._host.Dig(this._host.arenaPads) + ".jpg"), 0);
         }
         else
         {
            this._host.ring.getChildByName("Posts").parent = null;
            this._host.ring.getChildByName("Supports").parent = null;
            this._host.ring.getChildByName("Pads").parent = null;
         }
         this._host.namer = "square";
         if (this._host.ringShape == 2)
         {
            this._host.namer = "hexagon";
         }
         if (this._host.ringShape == 3)
         {
            this._host.namer = "octogon";
         }
         if (this._host.arenaApron >= 4 || this._host.ringShape >= 2 && this._host.ringShape <= 3 && this._host.arenaApron > 1)
         {
            this._host.arenaTrim = 0;
         }
         this._host.material = new Shader3D();
         this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/canvases/canvas" + this._host.Dig(this._host.arenaCanvas) + ".jpg")));
         if (this._host.arenaTrim > 0)
         {
            this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/canvases/" + this._host.namer + "/underlay.jpg"), 0, BlendMode.SCREEN));
            this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/canvases/" + this._host.namer + "/trim" + this._host.Dig(this._host.arenaApron) + ".jpg"), 0, BlendMode.MULTIPLY));
         }
         if (this._host.no_ropes > 0)
         {
            this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/canvases/" + this._host.namer + "/shadows.jpg"), 0, BlendMode.MULTIPLY));
         }
         this._host.material.build();
         this._host.ring.getChildByName("Canvas").setMaterial(this._host.material);
         this._host.material = new Shader3D();
         if (this._host.optCrowd <= this._host.no_arenas)
         {
            this._host.ApplyTexture(this._host.ring.getChildByName("NApron"), new Texture3D("arenas/aprons/apron" + this._host.Dig(this._host.optCrowd) + ".jpg"), 0);
            this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/aprons/apron" + this._host.Dig(this._host.optCrowd) + ".jpg")));
         }
         else if (this._host.optCrowd > this._host.no_arenas)
         {
            this._host.ApplyTexture(this._host.ring.getChildByName("NApron"), new Texture3D("arenas/aprons/apron" + this._host.Dig(this._host.GetNoArena()) + ".jpg"), 0);
            this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/aprons/apron" + this._host.Dig(this._host.GetNoArena()) + ".jpg")));
         }
         this._host.material.build();
         this._host.ring.getChildByName("Apron").setMaterial(this._host.material);
         if (this._host.arenaMat > 0)
         {
            this._host.ApplyTexture(this._host.ring.getChildByName("Matting"), new Texture3D("arenas/matting/mat" + this._host.Dig(this._host.arenaMat) + ".jpg"), 0);
         }
         else
         {
            this._host.ring.getChildByName("Matting").parent = null;
         }
         if (this._host.ringShape == 1)
         {
            if (this._host.matchPreset == 26)
            {
               this._host.ring.getChildByName("CHAMBER").setLayer(1);
            }
            else
            {
               this._host.ring.getChildByName("CHAMBER").parent = null;
            }
            if (this._host.matchPreset == 28)
            {
               this._host.ring.getChildByName("HIAC").setLayer(1);
            }
            else
            {
               this._host.ring.getChildByName("HIAC").parent = null;
            }
            if (this._host.matchPreset == 27)
            {
               this._host.ring.getChildByName("MITB").setLayer(1);
            }
            else
            {
               this._host.ring.getChildByName("MITB").parent = null;
            }
            if (this._host.matchPreset == 29)
            {
               this._host.ring.getChildByName("FightPit").setLayer(1);
            }
            else
            {
               this._host.ring.getChildByName("FightPit").parent = null;
            }
            if (this._host.GetNoArena() == 32 || this._host.GetNoArena() == 33 && this._host.ringShape == 1)
            {
               this._host.ring.getChildByName("NJPWPads").setLayer(1);
            }
            else
            {
               this._host.ring.getChildByName("NJPWPads").parent = null;
            }
         }
         if (this._host.no_ropes > 0)
         {
            this._host.SetupRopes();
         }
         if (this._host.arenaCage > 0)
         {
            this._host.SetupCage();
         }
      }

      public function ManageRing():void
      {
         this._host.ringAnimTim += 1;
         if (this._host.ringAnim == 0)
         {
            this._host.ringFrame = 0;
            this._host.ringTransition = 50;
         }
         if (this._host.ringAnim > 0)
         {
            this._host.animTim = this._host.ringAnimTim;
            if (this._host.animTim <= 5)
            {
               this._host.ringFrame = 1;
               this._host.ringTransition = 10;
            }
            if (this._host.animTim >= 6 && this._host.animTim <= 11)
            {
               this._host.ringFrame = 3;
               this._host.ringTransition = 10;
            }
            if (this._host.animTim >= 12 && this._host.animTim <= 17)
            {
               this._host.ringFrame = 1;
               this._host.ringTransition = 20;
            }
            if (this._host.animTim >= 18 && this._host.animTim <= 24)
            {
               this._host.ringFrame = 3;
               this._host.ringTransition = 20;
            }
            if (this._host.animTim >= 25 && this._host.animTim <= 31)
            {
               this._host.ringFrame = 1;
               this._host.ringTransition = 40;
            }
            if (this._host.animTim >= 32 && this._host.animTim <= 39)
            {
               this._host.ringFrame = 3;
               this._host.ringTransition = 40;
            }
            if (this._host.animTim >= 40 && this._host.animTim <= 47)
            {
               this._host.ringFrame = 1;
               this._host.ringTransition = 80;
            }
            if (this._host.animTim >= 48 && this._host.animTim <= 56)
            {
               this._host.ringFrame = 3;
               this._host.ringTransition = 80;
            }
            if (this._host.animTim >= 57 && this._host.animTim <= 65)
            {
               this._host.ringFrame = 1;
               this._host.ringTransition = 160;
            }
            if (this._host.animTim >= 66 && this._host.animTim <= 74)
            {
               this._host.ringFrame = 3;
               this._host.ringTransition = 160;
            }
            if (this._host.animTim > 74)
            {
               this._host.ringAnim = 0;
            }
         }
         if (this._host.ringFrame != this._host.ringOldFrame)
         {
            this._host.ring.gotoAndStop(this._host.ringFrame, this._host.ringTransition);
            this._host.ringOldFrame = this._host.ringFrame;
         }
      }

      public function ShakeRing(cyc:int, level:int):void
      {
         if (this._host.optRopes > 0)
         {
            if (this._host.pGround[cyc] == this._host.ringGround || cyc == 0)
            {
               if (level == 1)
               {
                  this._host.ringAnim = 1;
                  this._host.ringAnimTim = 25;
               }
               if (level == 2)
               {
                  this._host.ringAnim = 1;
                  this._host.ringAnimTim = 12;
               }
               if (level == 3)
               {
                  this._host.ringAnim = 1;
                  this._host.ringAnimTim = 0;
               }
            }
         }
      }

      public function MeasureCorners():void
      {
         this._host.cornerX[0] = -18;
         this._host.cornerZ[0] = 50;
         this._host.cornerA[0] = 135;
         if (this._host.ringShape == 1)
         {
            this._host.range = 68 * this._host.ringSize;
            this._host.cornerX[1] = this._host.range;
            this._host.cornerZ[1] = this._host.range;
            this._host.cornerA[1] = 225;
            this._host.cornerX[2] = this._host.range;
            this._host.cornerZ[2] = -this._host.range;
            this._host.cornerA[2] = 315;
            this._host.cornerX[3] = -this._host.range;
            this._host.cornerZ[3] = -this._host.range;
            this._host.cornerA[3] = 45;
            this._host.cornerX[4] = -this._host.range;
            this._host.cornerZ[4] = this._host.range;
            this._host.cornerA[4] = 135;
            this._host.no_corners = 4;
         }
         if (this._host.ringShape == 2)
         {
            this._host.cornerX[1] = 38 * this._host.ringSize;
            this._host.cornerZ[1] = 66 * this._host.ringSize;
            this._host.cornerA[1] = 210;
            this._host.cornerX[2] = 75 * this._host.ringSize;
            this._host.cornerZ[2] = 0;
            this._host.cornerA[2] = 270;
            this._host.cornerX[3] = this._host.cornerX[1];
            this._host.cornerZ[3] = -this._host.cornerZ[1];
            this._host.cornerA[3] = 330;
            this._host.cornerX[4] = -this._host.cornerX[1];
            this._host.cornerZ[4] = -this._host.cornerZ[1];
            this._host.cornerA[4] = 30;
            this._host.cornerX[5] = -this._host.cornerX[2];
            this._host.cornerZ[5] = 0;
            this._host.cornerA[5] = 90;
            this._host.cornerX[6] = -this._host.cornerX[1];
            this._host.cornerZ[6] = this._host.cornerZ[1];
            this._host.cornerA[6] = 150;
            this._host.no_corners = 6;
         }
         if (this._host.ringShape == 3)
         {
            this._host.cornerX[1] = 25 * this._host.ringSize;
            this._host.cornerZ[1] = 65 * this._host.ringSize;
            this._host.cornerA[1] = 203;
            this._host.cornerX[2] = 65 * this._host.ringSize;
            this._host.cornerZ[2] = 25 * this._host.ringSize;
            this._host.cornerA[2] = 258;
            this._host.cornerX[3] = this._host.cornerX[2];
            this._host.cornerZ[3] = -this._host.cornerZ[2];
            this._host.cornerA[3] = 292;
            this._host.cornerX[4] = this._host.cornerX[1];
            this._host.cornerZ[4] = -this._host.cornerZ[1];
            this._host.cornerA[4] = 337;
            this._host.cornerX[5] = -this._host.cornerX[1];
            this._host.cornerZ[5] = -this._host.cornerZ[1];
            this._host.cornerA[5] = 23;
            this._host.cornerX[6] = -this._host.cornerX[2];
            this._host.cornerZ[6] = -this._host.cornerZ[2];
            this._host.cornerA[6] = 68;
            this._host.cornerX[7] = -this._host.cornerX[2];
            this._host.cornerZ[7] = this._host.cornerZ[2];
            this._host.cornerA[7] = 112;
            this._host.cornerX[8] = -this._host.cornerX[1];
            this._host.cornerZ[8] = this._host.cornerZ[1];
            this._host.cornerA[8] = 158;
            this._host.no_corners = 8;
         }
         if (this._host.ringShape == 4)
         {
            this._host.range = 68 * this._host.ringSize;
            this._host.offsetX = 77 * this._host.ringSize;
            this._host.cornerX[1] = this._host.range - this._host.offsetX;
            this._host.cornerZ[1] = this._host.range;
            this._host.cornerA[1] = 225;
            this._host.cornerX[2] = this._host.range - this._host.offsetX;
            this._host.cornerZ[2] = -this._host.range;
            this._host.cornerA[2] = 315;
            this._host.cornerX[3] = -this._host.range - this._host.offsetX;
            this._host.cornerZ[3] = -this._host.range;
            this._host.cornerA[3] = 45;
            this._host.cornerX[4] = -this._host.range - this._host.offsetX;
            this._host.cornerZ[4] = this._host.range;
            this._host.cornerA[4] = 135;
            this._host.cornerX[5] = this._host.range + this._host.offsetX;
            this._host.cornerZ[5] = this._host.range;
            this._host.cornerA[5] = 225;
            this._host.cornerX[6] = this._host.range + this._host.offsetX;
            this._host.cornerZ[6] = -this._host.range;
            this._host.cornerA[6] = 315;
            this._host.cornerX[7] = -this._host.range + this._host.offsetX;
            this._host.cornerZ[7] = -this._host.range;
            this._host.cornerA[7] = 45;
            this._host.cornerX[8] = -this._host.range + this._host.offsetX;
            this._host.cornerZ[8] = this._host.range;
            this._host.cornerA[8] = 135;
            this._host.no_corners = 8;
         }
      }

      public function TouchingCorner(checkX:Number, checkZ:Number, range:Number):int
      {
         var touching:int = 0;
         var v:int = 0;
         touching = 0;
         if (this._host.no_corners > 0)
         {
            for (v = 1; v <= this._host.no_corners; v++)
            {
               if (this._host.ReachedCord(checkX, checkZ, this._host.cornerX[v], this._host.cornerZ[v], range))
               {
                  touching = v;
               }
            }
         }
         return touching;
      }

      public function NearestCorner(checkX:Number, checkZ:Number):int
      {
         var nearest:int = 0;
         var hi:int = 0;
         var v:int = 0;
         nearest = 0;
         hi = 9999;
         if (this._host.no_corners > 0)
         {
            for (v = 1; v <= this._host.no_corners; v++)
            {
               this._host.distance = this._host.GetDistance(checkX, checkZ, this._host.cornerX[v], this._host.cornerZ[v]);
               if (this._host.distance < hi)
               {
                  nearest = v;
                  hi = this._host.distance;
               }
            }
         }
         return nearest;
      }

      public function NearestOfCorners(optionA:int, optionB:int, optionC:int, checkX:Number, checkZ:Number):int
      {
         var nearest:int = 0;
         nearest = 0;
         var hi:int = 9999;
         if (this._host.no_corners > 0)
         {
            if (optionA < 1)
            {
               optionA = this._host.no_corners;
            }
            if (optionA > this._host.no_corners)
            {
               optionA = 1;
            }
            if (optionB < 1)
            {
               optionB = this._host.no_corners;
            }
            if (optionB > this._host.no_corners)
            {
               optionB = 1;
            }
            if (this._host.GetDistance(checkX, checkZ, this._host.cornerX[optionA], this._host.cornerZ[optionA]) < this._host.GetDistance(checkX, checkZ, this._host.cornerX[optionB], this._host.cornerZ[optionB]))
            {
               nearest = optionA;
            }
            else
            {
               nearest = optionB;
            }
            if (optionC > 0)
            {
               if (this._host.GetDistance(checkX, checkZ, this._host.cornerX[optionC], this._host.cornerZ[optionC]) < this._host.GetDistance(checkX, checkZ, this._host.cornerX[nearest], this._host.cornerZ[nearest]))
               {
                  nearest = optionC;
               }
            }
         }
         return nearest;
      }

      public function TranslateDoubleCorner(oldCorner:int):int
      {
         var newCorner:int = 0;
         newCorner = oldCorner;
         if (oldCorner == 1)
         {
            newCorner = 4;
         }
         if (oldCorner == 2)
         {
            newCorner = 3;
         }
         if (oldCorner == 8)
         {
            newCorner = 5;
         }
         if (oldCorner == 7)
         {
            newCorner = 6;
         }
         return newCorner;
      }

      public function FindCornerSlumps(cyc:int, angle:Number):void
      {
         var checkX:Number = NaN;
         var checkZ:Number = NaN;
         var cornX:Number = NaN;
         var cornZ:Number = NaN;
         var contact:int = 0;
         checkX = Number(this._host.pX[cyc]);
         checkZ = Number(this._host.pZ[cyc]);
         cornX = 0;
         cornZ = 0;
         contact = 0;
         if (this._host.pGround[cyc] == this._host.ringGround && this._host.pPlatform[cyc] == 0 && this._host.no_ropes > 0 && this._host.pOldAnim[cyc] < 500)
         {
            if (this._host.ringShape == 1 || this._host.ringShape == 4)
            {
               for (this._host.count = 1; this._host.count <= this._host.no_rings; ++this._host.count)
               {
                  if (this._host.no_rings > 1)
                  {
                     if (this._host.count == 1)
                     {
                        this._host.offsetX = -77 * this._host.ringSize;
                     }
                     if (this._host.count == 2)
                     {
                        this._host.offsetX = 77 * this._host.ringSize;
                     }
                  }
                  if (this._host.InsideRing(checkX, checkZ, -15) == this._host.count)
                  {
                     this._host.range = 10 * this._host.ringSize;
                     cornX = 60 * this._host.ringSize + this._host.offsetX;
                     cornZ = 60 * this._host.ringSize;
                     if (checkX >= cornX - this._host.range && checkZ >= cornZ - this._host.range)
                     {
                        contact = 1;
                        this._host.pPlatformX[cyc] = cornX;
                        this._host.pPlatformZ[cyc] = cornZ;
                        this._host.pPlatformA[cyc] = 225;
                     }
                     cornX = 60 * this._host.ringSize + this._host.offsetX;
                     cornZ = -(60 * this._host.ringSize);
                     if (checkX >= cornX - this._host.range && checkZ <= cornZ + this._host.range)
                     {
                        contact = 1;
                        this._host.pPlatformX[cyc] = cornX;
                        this._host.pPlatformZ[cyc] = cornZ;
                        this._host.pPlatformA[cyc] = 315;
                     }
                     cornX = -60 * this._host.ringSize + this._host.offsetX;
                     cornZ = -(60 * this._host.ringSize);
                     if (checkX <= cornX + this._host.range && checkZ <= cornZ + this._host.range)
                     {
                        contact = 1;
                        this._host.pPlatformX[cyc] = cornX;
                        this._host.pPlatformZ[cyc] = cornZ;
                        this._host.pPlatformA[cyc] = 45;
                     }
                     cornX = -60 * this._host.ringSize + this._host.offsetX;
                     cornZ = 60 * this._host.ringSize;
                     if (checkX <= cornX + this._host.range && checkZ >= cornZ - this._host.range)
                     {
                        contact = 1;
                        this._host.pPlatformX[cyc] = cornX;
                        this._host.pPlatformZ[cyc] = cornZ;
                        this._host.pPlatformA[cyc] = 135;
                     }
                  }
               }
            }
            if (this._host.ringShape == 2)
            {
               this._host.range = 5 * this._host.ringSize;
               cornX = 35 * this._host.ringSize;
               cornZ = 59 * this._host.ringSize;
               if (checkX >= cornX - this._host.range && checkZ >= cornZ - this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 210;
               }
               cornX = 67 * this._host.ringSize;
               cornZ = 0;
               if (checkX >= cornX - this._host.range && checkZ >= cornZ - this._host.range && checkZ <= cornZ + this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 270;
               }
               cornX = 35 * this._host.ringSize;
               cornZ = -59 * this._host.ringSize;
               if (checkX >= cornX - this._host.range && checkZ <= cornZ + this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 330;
               }
               cornX = -35 * this._host.ringSize;
               cornZ = -59 * this._host.ringSize;
               if (checkX <= cornX + this._host.range && checkZ <= cornZ + this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 30;
               }
               cornX = -67 * this._host.ringSize;
               cornZ = 0;
               if (checkX <= cornX + this._host.range && checkZ >= cornZ - this._host.range && checkZ <= cornZ + this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 90;
               }
               cornX = -35 * this._host.ringSize;
               cornZ = 59 * this._host.ringSize;
               if (checkX <= cornX + this._host.range && checkZ >= cornZ - this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 150;
               }
            }
            if (this._host.ringShape == 3)
            {
               this._host.range = 5 * this._host.ringSize;
               cornX = 23 * this._host.ringSize;
               cornZ = 57 * this._host.ringSize;
               if (checkX >= cornX - this._host.range && checkZ >= cornZ - this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 203;
               }
               cornX = 57 * this._host.ringSize;
               cornZ = 23 * this._host.ringSize;
               if (checkX >= cornX - this._host.range && checkZ >= cornZ - this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 258;
               }
               cornX = 57 * this._host.ringSize;
               cornZ = -23 * this._host.ringSize;
               if (checkX >= cornX - this._host.range && checkZ <= cornZ + this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 292;
               }
               cornX = 23 * this._host.ringSize;
               cornZ = -57 * this._host.ringSize;
               if (checkX >= cornX - this._host.range && checkZ <= cornZ + this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 337;
               }
               cornX = -23 * this._host.ringSize;
               cornZ = -57 * this._host.ringSize;
               if (checkX <= cornX + this._host.range && checkZ <= cornZ + this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 23;
               }
               cornX = -57 * this._host.ringSize;
               cornZ = -23 * this._host.ringSize;
               if (checkX <= cornX + this._host.range && checkZ <= cornZ + this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 68;
               }
               cornX = -57 * this._host.ringSize;
               cornZ = 23 * this._host.ringSize;
               if (checkX <= cornX + this._host.range && checkZ >= cornZ - this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 112;
               }
               cornX = -23 * this._host.ringSize;
               cornZ = 57 * this._host.ringSize;
               if (checkX <= cornX + this._host.range && checkZ >= cornZ - this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 158;
               }
            }
         }
         if (this._host.arenaShape >= 1 && this._host.arenaShape <= 4 && this._host.pGround[cyc] == this._host.arenaGround && this._host.pPlatform[cyc] == 0)
         {
            this._host.rangeX = 114;
            this._host.rangeZ = 114;
            if (this._host.arenaShape == 4)
            {
               this._host.rangeX += 76;
            }
            if (this._host.pOldX[cyc] >= -this._host.rangeX && this._host.pOldX[cyc] <= this._host.rangeX && this._host.pOldZ[cyc] >= -this._host.rangeZ && this._host.pOldZ[cyc] <= this._host.rangeZ)
            {
               this._host.range = 10;
               cornX = this._host.rangeX;
               cornZ = this._host.rangeZ;
               if (checkX >= cornX - this._host.range && checkZ >= cornZ - this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 225;
               }
               cornX = this._host.rangeX;
               cornZ = -this._host.rangeZ;
               if (checkX >= cornX - this._host.range && checkZ <= cornZ + this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 315;
               }
               cornX = -this._host.rangeX;
               cornZ = -this._host.rangeZ;
               if (checkX <= cornX + this._host.range && checkZ <= cornZ + this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 45;
               }
               cornX = -this._host.rangeX;
               cornZ = this._host.rangeZ;
               if (checkX <= cornX + this._host.range && checkZ >= cornZ - this._host.range)
               {
                  contact = 1;
                  this._host.pPlatformX[cyc] = cornX;
                  this._host.pPlatformZ[cyc] = cornZ;
                  this._host.pPlatformA[cyc] = 135;
               }
            }
         }
         if (contact > 0)
         {
            if (this._host.AngleDistance(angle, this._host.pPlatformA[cyc] + 180) <= 45)
            {
               this._host.ChangeAnim(cyc, 500);
               if (this._host.AngleDistance(this._host.pA[cyc], this._host.pPlatformA[cyc]) <= 45)
               {
                  this._host.pAnimTim[cyc] = 4;
               }
               if (this._host.pGrappler[cyc] > 0)
               {
                  this._host.pGrappling[this._host.pGrappler[cyc]] = 0;
                  this._host.pGrappler[cyc] = 0;
               }
            }
         }
      }

      public function MeasureRopes():void
      {
         if (this._host.ringShape == 1 || this._host.ringShape == 4)
         {
            this._host.range = 66 * this._host.ringSize;
            this._host.ropeX[1] = 0;
            this._host.ropeZ[1] = this._host.range;
            this._host.ropeA[1] = 0;
            this._host.ropeX[2] = this._host.range;
            this._host.ropeZ[2] = 0;
            this._host.ropeA[2] = 90;
            this._host.ropeX[3] = 0;
            this._host.ropeZ[3] = -this._host.range;
            this._host.ropeA[3] = 180;
            this._host.ropeX[4] = -this._host.range;
            this._host.ropeZ[4] = 0;
            this._host.ropeA[4] = 270;
            if (this._host.ringShape == 4)
            {
               for (this._host.count = 1; this._host.count <= 4; ++this._host.count)
               {
                  this._host.ropeX[this._host.count + 4] = this._host.ropeX[this._host.count];
                  this._host.ropeZ[this._host.count + 4] = this._host.ropeZ[this._host.count];
                  this._host.ropeA[this._host.count + 4] = this._host.ropeA[this._host.count];
                  this._host.ropeX[this._host.count] -= 77 * this._host.ringSize;
                  this._host.ropeX[this._host.count + 4] += 77 * this._host.ringSize;
               }
            }
         }
         if (this._host.ringShape == 2)
         {
            this._host.ropeX[1] = 0;
            this._host.ropeZ[1] = 65 * this._host.ringSize;
            this._host.ropeA[1] = 0;
            this._host.ropeX[2] = 56.5 * this._host.ringSize;
            this._host.ropeZ[2] = 32.5 * this._host.ringSize;
            this._host.ropeA[2] = 60;
            this._host.ropeX[3] = 56.5 * this._host.ringSize;
            this._host.ropeZ[3] = -32.5 * this._host.ringSize;
            this._host.ropeA[3] = 120;
            this._host.ropeX[4] = 0;
            this._host.ropeZ[4] = -65 * this._host.ringSize;
            this._host.ropeA[4] = 180;
            this._host.ropeX[5] = -56.5 * this._host.ringSize;
            this._host.ropeZ[5] = -32.5 * this._host.ringSize;
            this._host.ropeA[5] = -120;
            this._host.ropeX[6] = -56.5 * this._host.ringSize;
            this._host.ropeZ[6] = 32.5 * this._host.ringSize;
            this._host.ropeA[6] = -60;
         }
         if (this._host.ringShape == 3)
         {
            this._host.ropeX[1] = 0;
            this._host.ropeZ[1] = 63 * this._host.ringSize;
            this._host.ropeA[1] = 0;
            this._host.ropeX[2] = 44.5 * this._host.ringSize;
            this._host.ropeZ[2] = 44.5 * this._host.ringSize;
            this._host.ropeA[2] = 45;
            this._host.ropeX[3] = 63 * this._host.ringSize;
            this._host.ropeZ[3] = 0;
            this._host.ropeA[3] = 90;
            this._host.ropeX[4] = 44.5 * this._host.ringSize;
            this._host.ropeZ[4] = -44.5 * this._host.ringSize;
            this._host.ropeA[4] = 135;
            this._host.ropeX[5] = 0;
            this._host.ropeZ[5] = -63 * this._host.ringSize;
            this._host.ropeA[5] = 180;
            this._host.ropeX[6] = -44.5 * this._host.ringSize;
            this._host.ropeZ[6] = -44.5 * this._host.ringSize;
            this._host.ropeA[6] = 225;
            this._host.ropeX[7] = -63 * this._host.ringSize;
            this._host.ropeZ[7] = 0;
            this._host.ropeA[7] = 270;
            this._host.ropeX[8] = -44.5 * this._host.ringSize;
            this._host.ropeZ[8] = 44.5 * this._host.ringSize;
            this._host.ropeA[8] = 315;
         }
      }

      public function SetupRopes():void
      {
         var topColour:int = 0;
         var midColour:int = 0;
         var botColour:int = 0;
         topColour = 1;
         midColour = 1;
         botColour = 1;
         if (this._host.arenaRopes >= 1 && this._host.arenaRopes <= this._host.no_rope_colours)
         {
            topColour = this._host.arenaRopes;
            midColour = this._host.arenaRopes;
            botColour = this._host.arenaRopes;
         }
         if (this._host.arenaRopes == this._host.no_rope_colours + 1)
         {
            topColour = this._host.Rnd(1, this._host.no_rope_colours);
            midColour = this._host.Rnd(1, this._host.no_rope_colours);
            botColour = this._host.Rnd(1, this._host.no_rope_colours);
         }
         if (this._host.arenaRopes == this._host.no_rope_colours + 2)
         {
            topColour = 2;
            midColour = 1;
            botColour = 3;
         }
         if (this._host.arenaRopes == this._host.no_rope_colours + 3)
         {
            topColour = 5;
            midColour = 7;
            botColour = 2;
         }
         if (this._host.arenaRopes == this._host.no_rope_colours + 4)
         {
            topColour = 3;
            midColour = 4;
            botColour = 5;
         }
         if (this._host.arenaRopes == this._host.no_rope_colours + 5)
         {
            topColour = 2;
            midColour = 7;
            botColour = 1;
         }
         if (this._host.arenaRopes == this._host.no_rope_colours + 6)
         {
            topColour = 9;
            midColour = 1;
            botColour = 2;
         }
         for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
         {
            if (this._host.count == 1 || this._host.optRopes > 0)
            {
               if (midColour != topColour || this._host.count != 2)
               {
                  if (botColour != topColour || this._host.count != 3)
                  {
                     this._host.matArray[this._host.count] = new Shader3D();
                     if (this._host.count == 1)
                     {
                        this._host.matArray[this._host.count].filters.push(new TextureMapFilter(new Texture3D("arenas/ropes/rope" + this._host.Dig(topColour) + ".jpg")));
                     }
                     if (this._host.count == 2)
                     {
                        this._host.matArray[this._host.count].filters.push(new TextureMapFilter(new Texture3D("arenas/ropes/rope" + this._host.Dig(midColour) + ".jpg")));
                     }
                     if (this._host.count == 3)
                     {
                        this._host.matArray[this._host.count].filters.push(new TextureMapFilter(new Texture3D("arenas/ropes/rope" + this._host.Dig(botColour) + ".jpg")));
                     }
                     this._host.matArray[this._host.count].build();
                  }
               }
            }
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_ropes; ++this._host.cyc)
         {
            if (this._host.cyc > 1)
            {
               this._host.ropes[this._host.cyc] = this._host.ropes[1].clone() as Pivot3D;
            }
            this._host.scene.addChild(this._host.ropes[this._host.cyc]);
            this._host.ropes[this._host.cyc].setScale(this._host.ringSize, 1, 1);
            if (this._host.ringShape == 2)
            {
               this._host.ropes[this._host.cyc].setScale(0.55 * this._host.ringSize, 1, 1);
            }
            if (this._host.ringShape == 3)
            {
               this._host.ropes[this._host.cyc].setScale(0.4 * this._host.ringSize, 1, 1);
            }
            this._host.ropes[this._host.cyc].setRotation(0, this._host.ropeA[this._host.cyc], 0);
            this._host.ropes[this._host.cyc].setPosition(this._host.ropeX[this._host.cyc], 41, this._host.ropeZ[this._host.cyc]);
            this._host.ropes[this._host.cyc].gotoAndStop(0);
            this._host.ropeAnim[this._host.cyc] = 0;
            this._host.ropeAnimTim[this._host.cyc] = 0;
            this._host.ropeTransition[this._host.cyc] = 0;
            this._host.ropeFrame[this._host.cyc] = 0;
            this._host.ropeOldFrame[this._host.cyc] = 0;
            this._host.ropes[this._host.cyc].setShadowsProperties(false, true, true);
            this._host.ropes[this._host.cyc].setMaterial(this._host.matArray[1]);
            if (this._host.optRopes > 0 && midColour != topColour)
            {
               this._host.ropes[this._host.cyc].getChildByName("Middle01").setMaterial(this._host.matArray[2]);
            }
            if (this._host.optRopes > 0 && botColour != topColour)
            {
               this._host.ropes[this._host.cyc].getChildByName("Bottom01").setMaterial(this._host.matArray[3]);
            }
         }
      }

      public function ManageRopes():void
      {
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_ropes; ++this._host.cyc)
         {
            this._host.ropeAnimTim[this._host.cyc] += 1;
            if (this._host.ropeAnim[this._host.cyc] == 0)
            {
               this._host.ropeFrame[this._host.cyc] = 0;
               this._host.ropeTransition[this._host.cyc] = 50;
            }
            if (this._host.ropeAnim[this._host.cyc] >= 11 && this._host.ropeAnim[this._host.cyc] <= 13)
            {
               this._host.animTim = this._host.ropeAnimTim[this._host.cyc];
               this._host.startFrame = 41;
               if (this._host.ropeAnim[this._host.cyc] == 11)
               {
                  this._host.startFrame = 46;
               }
               if (this._host.ropeAnim[this._host.cyc] == 13)
               {
                  this._host.startFrame = 47;
               }
               if (this._host.animTim <= 5)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 8;
               }
               if (this._host.animTim >= 6)
               {
                  this._host.ropeAnim[this._host.cyc] += 30;
                  this._host.ropeAnimTim[this._host.cyc] = 1;
               }
            }
            if (this._host.ropeAnim[this._host.cyc] >= 21 && this._host.ropeAnim[this._host.cyc] <= 23)
            {
               this._host.animTim = this._host.ropeAnimTim[this._host.cyc];
               this._host.startFrame = 41;
               if (this._host.ropeAnim[this._host.cyc] == 21)
               {
                  this._host.startFrame = 46;
               }
               if (this._host.ropeAnim[this._host.cyc] == 23)
               {
                  this._host.startFrame = 47;
               }
               if (this._host.animTim <= 5)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 8;
               }
               if (this._host.animTim >= 6)
               {
                  this._host.ropeAnim[this._host.cyc] += 10;
                  this._host.ropeAnimTim[this._host.cyc] = 12;
               }
            }
            if (this._host.ropeAnim[this._host.cyc] >= 31 && this._host.ropeAnim[this._host.cyc] <= 33)
            {
               this._host.animTim = this._host.ropeAnimTim[this._host.cyc];
               this._host.startFrame = 39;
               if (this._host.ropeAnim[this._host.cyc] == 31)
               {
                  this._host.startFrame = 42;
               }
               if (this._host.ropeAnim[this._host.cyc] == 33)
               {
                  this._host.startFrame = 44;
               }
               if (this._host.animTim <= 5)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 6 && this._host.animTim <= 11)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame + 1;
                  this._host.ropeTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 12 && this._host.animTim <= 17)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim >= 18 && this._host.animTim <= 24)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame + 1;
                  this._host.ropeTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim >= 25 && this._host.animTim <= 31)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 40;
               }
               if (this._host.animTim >= 32 && this._host.animTim <= 39)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame + 1;
                  this._host.ropeTransition[this._host.cyc] = 40;
               }
               if (this._host.animTim >= 40 && this._host.animTim <= 47)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 80;
               }
               if (this._host.animTim >= 48 && this._host.animTim <= 56)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame + 1;
                  this._host.ropeTransition[this._host.cyc] = 80;
               }
               if (this._host.animTim >= 57 && this._host.animTim <= 65)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 160;
               }
               if (this._host.animTim >= 66 && this._host.animTim <= 74)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame + 1;
                  this._host.ropeTransition[this._host.cyc] = 160;
               }
               if (this._host.animTim > 74)
               {
                  this._host.ropeAnim[this._host.cyc] = 0;
               }
            }
            if (this._host.ropeAnim[this._host.cyc] >= 41 && this._host.ropeAnim[this._host.cyc] <= 43)
            {
               this._host.animTim = this._host.ropeAnimTim[this._host.cyc];
               this._host.startFrame = 40;
               if (this._host.ropeAnim[this._host.cyc] == 41)
               {
                  this._host.startFrame = 43;
               }
               if (this._host.ropeAnim[this._host.cyc] == 43)
               {
                  this._host.startFrame = 45;
               }
               if (this._host.animTim <= 5)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 6 && this._host.animTim <= 10)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame - 1;
                  this._host.ropeTransition[this._host.cyc] = 30;
               }
               if (this._host.animTim >= 11 && this._host.animTim <= 16)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim >= 17 && this._host.animTim <= 21)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame - 1;
                  this._host.ropeTransition[this._host.cyc] = 50;
               }
               if (this._host.animTim >= 22 && this._host.animTim <= 28)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 40;
               }
               if (this._host.animTim >= 29 && this._host.animTim <= 34)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame - 1;
                  this._host.ropeTransition[this._host.cyc] = 100;
               }
               if (this._host.animTim >= 35 && this._host.animTim <= 42)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 80;
               }
               if (this._host.animTim >= 43 && this._host.animTim <= 49)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame - 1;
                  this._host.ropeTransition[this._host.cyc] = 200;
               }
               if (this._host.animTim >= 50 && this._host.animTim <= 58)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 160;
               }
               if (this._host.animTim >= 59 && this._host.animTim <= 67)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame - 1;
                  this._host.ropeTransition[this._host.cyc] = 200;
               }
               if (this._host.animTim > 67)
               {
                  this._host.ropeAnim[this._host.cyc] = 0;
               }
            }
            if (this._host.ropeAnim[this._host.cyc] >= 51 && this._host.ropeAnim[this._host.cyc] <= 53)
            {
               this._host.animTim = this._host.ropeAnimTim[this._host.cyc];
               this._host.startFrame = 50;
               if (this._host.ropeAnim[this._host.cyc] == 51)
               {
                  this._host.startFrame = 52;
               }
               if (this._host.ropeAnim[this._host.cyc] == 53)
               {
                  this._host.startFrame = 54;
               }
               if (this._host.animTim <= 5)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 6 && this._host.animTim <= 11)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame + 1;
                  this._host.ropeTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 12 && this._host.animTim <= 17)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim >= 18 && this._host.animTim <= 24)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame + 1;
                  this._host.ropeTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim >= 25 && this._host.animTim <= 31)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 40;
               }
               if (this._host.animTim >= 32 && this._host.animTim <= 39)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame + 1;
                  this._host.ropeTransition[this._host.cyc] = 40;
               }
               if (this._host.animTim >= 40 && this._host.animTim <= 47)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 80;
               }
               if (this._host.animTim >= 48 && this._host.animTim <= 56)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame + 1;
                  this._host.ropeTransition[this._host.cyc] = 80;
               }
               if (this._host.animTim >= 57 && this._host.animTim <= 65)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 160;
               }
               if (this._host.animTim > 65)
               {
                  this._host.ropeAnim[this._host.cyc] = 0;
               }
            }
            if (this._host.ropeAnim[this._host.cyc] >= 61 && this._host.ropeAnim[this._host.cyc] <= 63)
            {
               this._host.animTim = this._host.ropeAnimTim[this._host.cyc];
               this._host.startFrame = 56;
               if (this._host.ropeAnim[this._host.cyc] == 61)
               {
                  this._host.startFrame = 58;
               }
               if (this._host.ropeAnim[this._host.cyc] == 63)
               {
                  this._host.startFrame = 60;
               }
               if (this._host.animTim <= 7)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 12;
               }
               if (this._host.animTim >= 8 && this._host.animTim <= 14)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame + 1;
                  this._host.ropeTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim >= 15 && this._host.animTim <= 24)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 30;
               }
               if (this._host.animTim >= 25)
               {
                  this._host.ropeAnim[this._host.cyc] -= 30;
                  this._host.ropeAnimTim[this._host.cyc] = 17;
               }
            }
            if (this._host.ropeAnim[this._host.cyc] >= 71 && this._host.ropeAnim[this._host.cyc] <= 73)
            {
               this._host.animTim = this._host.ropeAnimTim[this._host.cyc];
               this._host.startFrame = 57;
               if (this._host.ropeAnim[this._host.cyc] == 61)
               {
                  this._host.startFrame = 59;
               }
               if (this._host.ropeAnim[this._host.cyc] == 63)
               {
                  this._host.startFrame = 61;
               }
               if (this._host.animTim <= 7)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 12;
               }
               if (this._host.animTim >= 8 && this._host.animTim <= 14)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame - 1;
                  this._host.ropeTransition[this._host.cyc] = 30;
               }
               if (this._host.animTim >= 15 && this._host.animTim <= 20)
               {
                  this._host.ropeFrame[this._host.cyc] = this._host.startFrame;
                  this._host.ropeTransition[this._host.cyc] = 30;
               }
               if (this._host.animTim >= 20)
               {
                  this._host.ropeAnim[this._host.cyc] -= 30;
                  this._host.ropeAnimTim[this._host.cyc] = 17;
               }
            }
            if (this._host.ropeAnim[this._host.cyc] == 0 || this._host.ropeTransition[this._host.cyc] > 50)
            {
               if (this._host.ringFrame == 1)
               {
                  this._host.ropeFrame[this._host.cyc] = 48;
                  this._host.ropeTransition[this._host.cyc] = this._host.ringTransition * 2;
               }
               if (this._host.ringFrame == 3)
               {
                  this._host.ropeFrame[this._host.cyc] = 49;
                  this._host.ropeTransition[this._host.cyc] = this._host.ringTransition * 2;
               }
            }
            if (this._host.ropeFrame[this._host.cyc] != this._host.ropeOldFrame[this._host.cyc])
            {
               this._host.ropes[this._host.cyc].gotoAndStop(this._host.ropeFrame[this._host.cyc], this._host.ropeTransition[this._host.cyc]);
               this._host.ropeOldFrame[this._host.cyc] = this._host.ropeFrame[this._host.cyc];
            }
         }
      }

      public function InRopes(checkX:Number, checkZ:Number, range:Number):int
      {
         var rope:int = 0;
         rope = 0;
         if (this._host.no_ropes > 0)
         {
            if (this._host.InsideRing(checkX, checkZ, 0))
            {
               if (this._host.InsideRing(checkX, checkZ, -(23 + range)) == 0)
               {
                  rope = this._host.NearestRopes(checkX, checkZ);
               }
            }
         }
         return rope;
      }

      public function TouchingRopes(cyc:int):int
      {
         var rope:int = 0;
         rope = 0;
         if (this._host.no_ropes > 0 && this._host.pGround[cyc] == this._host.ringGround)
         {
            if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -24) == 0)
            {
               rope = 1;
               trace("Body touching ropes");
            }
            this._host.range = 20;
            if (rope == 0)
            {
               if (this._host.InsideRing(this._host.LimbX(cyc, 3), this._host.LimbZ(cyc, 3), -this._host.range) == 0)
               {
                  rope = 1;
                  trace("Head touching ropes");
               }
            }
            if (rope == 0)
            {
               if (this._host.InsideRing(this._host.LimbX(cyc, 10), this._host.LimbZ(cyc, 10), -this._host.range) == 0)
               {
                  rope = 1;
                  trace("Right hand touching ropes");
               }
            }
            if (rope == 0)
            {
               if (this._host.InsideRing(this._host.LimbX(cyc, 13), this._host.LimbZ(cyc, 13), -this._host.range) == 0)
               {
                  rope = 1;
                  trace("Left hand touching ropes");
               }
            }
            if (rope == 0)
            {
               if (this._host.InsideRing(this._host.LimbX(cyc, 14), this._host.LimbZ(cyc, 14), -this._host.range) == 0)
               {
                  rope = 1;
                  trace("Right foot touching ropes");
               }
            }
            if (rope == 0)
            {
               if (this._host.InsideRing(this._host.LimbX(cyc, 15), this._host.LimbZ(cyc, 15), -this._host.range) == 0)
               {
                  rope = 1;
                  trace("Left foot touching ropes");
               }
            }
         }
         return rope;
      }

      public function NearestRopes(checkX:Number, checkZ:Number):int
      {
         var nearest:int = 0;
         var hi:int = 0;
         var v:int = 0;
         nearest = 0;
         hi = 9999;
         for (v = 1; v <= this._host.no_sides; v++)
         {
            this._host.distance = this._host.GetDistance(checkX, checkZ, this._host.ropeX[v], this._host.ropeZ[v]);
            if (this._host.distance < hi)
            {
               nearest = v;
               hi = this._host.distance;
            }
         }
         return nearest;
      }

      public function RopeSegment(cyc:int, checkX:Number, checkZ:Number):int
      {
         var segment:int = 0;
         segment = 2;
         if (this._host.ringShape == 1)
         {
            this._host.range = 20 * this._host.ringSize;
            if (cyc == 1)
            {
               if (checkX < -this._host.range)
               {
                  segment = 1;
               }
               if (checkX > this._host.range)
               {
                  segment = 3;
               }
            }
            if (cyc == 2)
            {
               if (checkZ > this._host.range)
               {
                  segment = 1;
               }
               if (checkZ < -this._host.range)
               {
                  segment = 3;
               }
            }
            if (cyc == 3)
            {
               if (checkX < -this._host.range)
               {
                  segment = 3;
               }
               if (checkX > this._host.range)
               {
                  segment = 1;
               }
            }
            if (cyc == 4)
            {
               if (checkZ > this._host.range)
               {
                  segment = 3;
               }
               if (checkZ < -this._host.range)
               {
                  segment = 1;
               }
            }
         }
         if (this._host.ringShape == 2)
         {
            this._host.range = 11 * this._host.ringSize;
            if (cyc == 1)
            {
               if (checkX < -this._host.range)
               {
                  segment = 1;
               }
               if (checkX > this._host.range)
               {
                  segment = 3;
               }
            }
            if (cyc == 2)
            {
               if (checkZ > 40 * this._host.ringSize)
               {
                  segment = 1;
               }
               if (checkZ < 20 * this._host.ringSize)
               {
                  segment = 3;
               }
            }
            if (cyc == 3)
            {
               if (checkZ > -(20 * this._host.ringSize))
               {
                  segment = 1;
               }
               if (checkZ < -(40 * this._host.ringSize))
               {
                  segment = 3;
               }
            }
            if (cyc == 4)
            {
               if (checkX < -this._host.range)
               {
                  segment = 3;
               }
               if (checkX > this._host.range)
               {
                  segment = 1;
               }
            }
            if (cyc == 5)
            {
               if (checkZ > -(20 * this._host.ringSize))
               {
                  segment = 3;
               }
               if (checkZ < -(40 * this._host.ringSize))
               {
                  segment = 1;
               }
            }
            if (cyc == 6)
            {
               if (checkZ > 40 * this._host.ringSize)
               {
                  segment = 3;
               }
               if (checkZ < 20 * this._host.ringSize)
               {
                  segment = 1;
               }
            }
         }
         if (this._host.ringShape == 3)
         {
            if (cyc == 1)
            {
               if (checkX < -5 * this._host.ringSize)
               {
                  segment = 1;
               }
               if (checkX > 5 * this._host.ringSize)
               {
                  segment = 3;
               }
            }
            if (cyc == 2)
            {
               if (checkZ > 47 * this._host.ringSize)
               {
                  segment = 1;
               }
               if (checkZ < 37 * this._host.ringSize)
               {
                  segment = 3;
               }
            }
            if (cyc == 3)
            {
               if (checkZ > 5 * this._host.ringSize)
               {
                  segment = 1;
               }
               if (checkZ < -5 * this._host.ringSize)
               {
                  segment = 3;
               }
            }
            if (cyc == 4)
            {
               if (checkZ > -37 * this._host.ringSize)
               {
                  segment = 1;
               }
               if (checkZ < -47 * this._host.ringSize)
               {
                  segment = 3;
               }
            }
            if (cyc == 5)
            {
               if (checkX < -5 * this._host.ringSize)
               {
                  segment = 3;
               }
               if (checkX > 5 * this._host.ringSize)
               {
                  segment = 1;
               }
            }
            if (cyc == 6)
            {
               if (checkZ > -37 * this._host.ringSize)
               {
                  segment = 3;
               }
               if (checkZ < -47 * this._host.ringSize)
               {
                  segment = 1;
               }
            }
            if (cyc == 7)
            {
               if (checkZ > 5 * this._host.ringSize)
               {
                  segment = 3;
               }
               if (checkZ < -5 * this._host.ringSize)
               {
                  segment = 1;
               }
            }
            if (cyc == 8)
            {
               if (checkZ > 47 * this._host.ringSize)
               {
                  segment = 3;
               }
               if (checkZ < 37 * this._host.ringSize)
               {
                  segment = 1;
               }
            }
         }
         if (this._host.ringShape == 4)
         {
            this._host.range = 20 * this._host.ringSize;
            if (cyc == 1)
            {
               if (checkX < -77 * this._host.ringSize - this._host.range)
               {
                  segment = 1;
               }
               if (checkX > -77 * this._host.ringSize + this._host.range)
               {
                  segment = 3;
               }
            }
            if (cyc == 3)
            {
               if (checkX < -77 * this._host.ringSize - this._host.range)
               {
                  segment = 3;
               }
               if (checkX > -77 * this._host.ringSize + this._host.range)
               {
                  segment = 1;
               }
            }
            if (cyc == 5)
            {
               if (checkX < 77 * this._host.ringSize - this._host.range)
               {
                  segment = 1;
               }
               if (checkX > 77 * this._host.ringSize + this._host.range)
               {
                  segment = 3;
               }
            }
            if (cyc == 7)
            {
               if (checkX < 77 * this._host.ringSize - this._host.range)
               {
                  segment = 3;
               }
               if (checkX > 77 * this._host.ringSize + this._host.range)
               {
                  segment = 1;
               }
            }
            if (cyc == 2 || cyc == 6)
            {
               if (checkZ > this._host.range)
               {
                  segment = 1;
               }
               if (checkZ < -this._host.range)
               {
                  segment = 3;
               }
            }
            if (cyc == 4 || cyc == 8)
            {
               if (checkZ > this._host.range)
               {
                  segment = 3;
               }
               if (checkZ < -this._host.range)
               {
                  segment = 1;
               }
            }
         }
         return segment;
      }

      public function SetupCage():void
      {
         this._host.mag = 1.1675;
         this._host.cageScale = this._host.ringSize;
         if (this._host.arenaCage >= 3 && this._host.arenaCage <= 4)
         {
            if (this._host.ringShape >= 2 && this._host.ringShape <= 3)
            {
               this._host.cageScale *= 1 - (this._host.ringSize - 0.9) * 1;
            }
            if (this._host.ringShape == 1 || this._host.ringShape == 4)
            {
               this._host.cageScale *= 0.8;
            }
         }
         if (this._host.ringShape == 2)
         {
            this._host.mag = 1.2;
            this._host.cageScale *= 0.8;
         }
         if (this._host.ringShape == 3)
         {
            this._host.mag = 1.245;
            this._host.cageScale *= 0.7;
         }
         this._host.cageTop = this._host.ringGround + 59.5 * this._host.cageScale;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_sides; ++this._host.cyc)
         {
            trace("Loading cage side " + this._host.cyc + " of " + this._host.no_sides);
            if (this._host.cyc > 2)
            {
               if (this._host.cageDoor[this._host.cyc] > 0)
               {
                  this._host.cage[this._host.cyc] = this._host.cage[1].clone() as Pivot3D;
                  trace("Loading cage side " + this._host.cyc + " as a clone of 1");
               }
               else
               {
                  this._host.cage[this._host.cyc] = this._host.cage[2].clone() as Pivot3D;
                  trace("Loading cage side " + this._host.cyc + " as a clone of 2");
               }
            }
            this._host.scene.addChild(this._host.cage[this._host.cyc]);
            if (this._host.ringShape == 1 || this._host.ringShape == 4)
            {
               this._host.cage[this._host.cyc].setScale(this._host.ringSize, this._host.cageScale, this._host.ringSize);
            }
            if (this._host.ringShape == 2)
            {
               this._host.cage[this._host.cyc].setScale(0.58 * this._host.ringSize, this._host.cageScale, this._host.ringSize);
            }
            if (this._host.ringShape == 3)
            {
               this._host.cage[this._host.cyc].setScale(0.419 * this._host.ringSize, this._host.cageScale, this._host.ringSize);
            }
            this._host.cage[this._host.cyc].setRotation(0, this._host.ropeA[this._host.cyc], 0);
            if (this._host.ringShape == 4)
            {
               this._host.cage[this._host.cyc].setPosition(this._host.ropeX[this._host.cyc], this._host.ringGround, this._host.ropeZ[this._host.cyc]);
               if (this._host.cyc == 1 || this._host.cyc == 5)
               {
                  this._host.cage[this._host.cyc].z += 11 * this._host.ringSize;
               }
               if (this._host.cyc == 2 || this._host.cyc == 6)
               {
                  this._host.cage[this._host.cyc].x += 11 * this._host.ringSize;
               }
               if (this._host.cyc == 3 || this._host.cyc == 7)
               {
                  this._host.cage[this._host.cyc].z -= 11 * this._host.ringSize;
               }
               if (this._host.cyc == 4 || this._host.cyc == 8)
               {
                  this._host.cage[this._host.cyc].x -= 11 * this._host.ringSize;
               }
               if (this._host.cyc == 3)
               {
                  this._host.cage[this._host.cyc].z -= 0.1;
               }
               if (this._host.cyc == 5)
               {
                  this._host.cage[this._host.cyc].z += 0.1;
               }
            }
            else
            {
               this._host.cage[this._host.cyc].setPosition(this._host.ropeX[this._host.cyc] * this._host.mag, this._host.ringGround, this._host.ropeZ[this._host.cyc] * this._host.mag);
            }
            this._host.cage[this._host.cyc].gotoAndStop(0);
            this._host.cageAnim[this._host.cyc] = 0;
            this._host.cageAnimTim[this._host.cyc] = 0;
            this._host.cageTransition[this._host.cyc] = 0;
            this._host.cageFrame[this._host.cyc] = 0;
            this._host.cageOldFrame[this._host.cyc] = 0;
            this._host.material = new Shader3D();
            if (this._host.arenaCage >= 2 && this._host.arenaCage <= 3)
            {
               this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/cages/cage02.png")));
            }
            else
            {
               this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/cages/cage01.png")));
            }
            if (this._host.arenaCage == 3 || this._host.arenaCage == 4)
            {
               this._host.material.filters.push(new ColorFilter(2236962, 1, BlendMode.MULTIPLY));
            }
            if (this._host.arenaCage == 5)
            {
               this._host.material.filters.push(new ColorFilter(14544639, 1, BlendMode.MULTIPLY));
            }
            this._host.material.transparent = true;
            this._host.material.build();
            this._host.cage[this._host.cyc].getChildByName("Wall").setMaterial(this._host.material);
            if (this._host.cage[this._host.cyc].getChildByName("DoorWall") != null)
            {
               this._host.cage[this._host.cyc].getChildByName("DoorWall").setMaterial(this._host.material);
            }
            this._host.cage[this._host.cyc].setShadowsProperties(false, true, true);
         }
         if (this._host.ringShape == 4)
         {
            this._host.cage[2].getChildByName("Border").visible = false;
            this._host.cage[2].getChildByName("Wall").visible = false;
            this._host.cage[8].getChildByName("Border").visible = false;
            this._host.cage[8].getChildByName("Wall").visible = false;
         }
         this._host.ReorderCage(this._host.no_sides);
      }

      public function ReorderCage(side:int):void
      {
         trace("Changing cage order to face " + side);
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_sides; ++this._host.cyc)
         {
            if (this._host.ringShape == 4 && this._host.cyc >= 5)
            {
               this._host.cage[this._host.cyc].setLayer(1000 + (this._host.cyc - 4));
            }
            else
            {
               this._host.cage[this._host.cyc].setLayer(1000 + this._host.cyc);
            }
         }
         this._host.cage[side].setLayer(1010);
         this._host.cageOrder = side;
      }

      public function ManageCage():void
      {
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_sides; ++this._host.cyc)
         {
            if (this._host.matchState > 0 && this._host.matchEnter == 0 && this._host.cageDoor[this._host.cyc] == 2)
            {
               if (this._host.matchCountOuts == 4)
               {
                  this._host.chance = 50;
               }
               else
               {
                  this._host.chance = 100;
               }
               if (this._host.Rnd(0, this._host.chance) == 0)
               {
                  this._host.cageDoor[this._host.cyc] = 1;
                  this._host.cageAnim[this._host.cyc] = 11;
                  this._host.cageAnimTim[this._host.cyc] = 0;
               }
            }
            this._host.cageAnimTim[this._host.cyc] += 1;
            if (this._host.cageAnim[this._host.cyc] == 0)
            {
               this._host.cageFrame[this._host.cyc] = 0;
               this._host.cageTransition[this._host.cyc] = 50;
            }
            if (this._host.cageAnim[this._host.cyc] == 1)
            {
               this._host.animTim = this._host.cageAnimTim[this._host.cyc];
               if (this._host.animTim <= 5)
               {
                  this._host.cageFrame[this._host.cyc] = 5;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 6 && this._host.animTim <= 11)
               {
                  this._host.cageFrame[this._host.cyc] = 6;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 12 && this._host.animTim <= 17)
               {
                  this._host.cageFrame[this._host.cyc] = 3;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 18 && this._host.animTim <= 24)
               {
                  this._host.cageFrame[this._host.cyc] = 4;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 25 && this._host.animTim <= 31)
               {
                  this._host.cageFrame[this._host.cyc] = 1;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 32 && this._host.animTim <= 39)
               {
                  this._host.cageFrame[this._host.cyc] = 2;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 40 && this._host.animTim <= 47)
               {
                  this._host.cageFrame[this._host.cyc] = 1;
                  this._host.cageTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim >= 48 && this._host.animTim <= 56)
               {
                  this._host.cageFrame[this._host.cyc] = 2;
                  this._host.cageTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim > 56)
               {
                  this._host.cageAnim[this._host.cyc] = 0;
               }
            }
            if (this._host.cageAnim[this._host.cyc] == 2)
            {
               this._host.animTim = this._host.cageAnimTim[this._host.cyc];
               if (this._host.animTim <= 5)
               {
                  this._host.cageFrame[this._host.cyc] = 6;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 6 && this._host.animTim <= 11)
               {
                  this._host.cageFrame[this._host.cyc] = 5;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 12 && this._host.animTim <= 17)
               {
                  this._host.cageFrame[this._host.cyc] = 4;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 18 && this._host.animTim <= 24)
               {
                  this._host.cageFrame[this._host.cyc] = 3;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 25 && this._host.animTim <= 31)
               {
                  this._host.cageFrame[this._host.cyc] = 2;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 32 && this._host.animTim <= 39)
               {
                  this._host.cageFrame[this._host.cyc] = 1;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 40 && this._host.animTim <= 47)
               {
                  this._host.cageFrame[this._host.cyc] = 2;
                  this._host.cageTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim >= 48 && this._host.animTim <= 56)
               {
                  this._host.cageFrame[this._host.cyc] = 1;
                  this._host.cageTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim > 56)
               {
                  this._host.cageAnim[this._host.cyc] = 0;
               }
            }
            if (this._host.cageAnim[this._host.cyc] == 11)
            {
               this._host.animTim = this._host.cageAnimTim[this._host.cyc];
               if (this._host.animTim <= 4)
               {
                  this._host.cageFrame[this._host.cyc] = 0;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim == 4)
               {
                  this._host.ProduceSound(this._host.sCageSmash, this._host.cage[this._host.cyc].x, this._host.cage[this._host.cyc].z, this._host.RndDec(0.1, 0.3));
               }
               if (this._host.animTim >= 5 && this._host.animTim <= 9)
               {
                  this._host.cageFrame[this._host.cyc] = 10;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 10 && this._host.animTim <= 14)
               {
                  this._host.cageFrame[this._host.cyc] = 11;
                  this._host.cageTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim >= 15 && this._host.animTim <= 19)
               {
                  this._host.cageFrame[this._host.cyc] = 10;
                  this._host.cageTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim >= 20 && this._host.animTim <= 24)
               {
                  this._host.cageFrame[this._host.cyc] = 11;
                  this._host.cageTransition[this._host.cyc] = 40;
               }
               if (this._host.animTim >= 25 && this._host.animTim <= 29)
               {
                  this._host.cageFrame[this._host.cyc] = 10;
                  this._host.cageTransition[this._host.cyc] = 40;
               }
               if (this._host.animTim >= 29)
               {
                  this._host.cageAnim[this._host.cyc] = 0;
               }
            }
            if (this._host.cageAnim[this._host.cyc] == 12)
            {
               this._host.animTim = this._host.cageAnimTim[this._host.cyc];
               if (this._host.animTim <= 4)
               {
                  this._host.cageFrame[this._host.cyc] = 7;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim == 4)
               {
                  this._host.ProduceSound(this._host.sCageSmash, this._host.cage[this._host.cyc].x, this._host.cage[this._host.cyc].z, this._host.RndDec(0.1, 0.3));
               }
               if (this._host.animTim >= 5 && this._host.animTim <= 9)
               {
                  this._host.cageFrame[this._host.cyc] = 8;
                  this._host.cageTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 10 && this._host.animTim <= 14)
               {
                  this._host.cageFrame[this._host.cyc] = 9;
                  this._host.cageTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim >= 15 && this._host.animTim <= 19)
               {
                  this._host.cageFrame[this._host.cyc] = 8;
                  this._host.cageTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim >= 20 && this._host.animTim <= 24)
               {
                  this._host.cageFrame[this._host.cyc] = 9;
                  this._host.cageTransition[this._host.cyc] = 40;
               }
               if (this._host.animTim >= 25 && this._host.animTim <= 29)
               {
                  this._host.cageFrame[this._host.cyc] = 8;
                  this._host.cageTransition[this._host.cyc] = 40;
               }
               if (this._host.animTim >= 29)
               {
                  this._host.cageAnim[this._host.cyc] = 0;
               }
            }
            if (this._host.cageAnim[this._host.cyc] == 0 || this._host.cageTransition[this._host.cyc] > 50)
            {
               if (this._host.ringFrame == 1)
               {
                  this._host.cageFrame[this._host.cyc] = 1;
                  this._host.cageTransition[this._host.cyc] = this._host.ringTransition * 2;
               }
               if (this._host.ringFrame == 3)
               {
                  this._host.cageFrame[this._host.cyc] = 2;
                  this._host.cageTransition[this._host.cyc] = this._host.ringTransition * 2;
               }
            }
            if (this._host.cageDoor[this._host.cyc] == 2)
            {
               if (this._host.cageFrame[this._host.cyc] == 0)
               {
                  this._host.cageFrame[this._host.cyc] = 7;
               }
               if (this._host.cageFrame[this._host.cyc] == 1 || this._host.cageFrame[this._host.cyc] == 3 || this._host.cageFrame[this._host.cyc] == 5)
               {
                  this._host.cageFrame[this._host.cyc] = 9;
               }
               if (this._host.cageFrame[this._host.cyc] == 2 || this._host.cageFrame[this._host.cyc] == 4 || this._host.cageFrame[this._host.cyc] == 6)
               {
                  this._host.cageFrame[this._host.cyc] = 8;
               }
            }
            if (this._host.cageFrame[this._host.cyc] != this._host.cageOldFrame[this._host.cyc])
            {
               this._host.cage[this._host.cyc].gotoAndStop(this._host.cageFrame[this._host.cyc], this._host.cageTransition[this._host.cyc]);
               this._host.cageOldFrame[this._host.cyc] = this._host.cageFrame[this._host.cyc];
            }
         }
      }

      public function ShakeCage(cyc:int, dir:int, level:int):void
      {
         if (cyc >= 31 && cyc <= 38)
         {
            cyc -= 30;
         }
         if (cyc >= 41 && cyc <= 48)
         {
            cyc -= 40;
         }
         if (cyc >= 51 && cyc <= 58)
         {
            cyc -= 50;
         }
         if (dir == 0)
         {
            this._host.cageAnim[cyc] = this._host.Rnd(1, 2);
         }
         if (dir < 0)
         {
            this._host.cageAnim[cyc] = 1;
         }
         if (dir > 0)
         {
            this._host.cageAnim[cyc] = 2;
         }
         this._host.cageAnimTim[cyc] = 0;
         if (level == 2)
         {
            this._host.cageAnimTim[cyc] = 12;
         }
         if (level == 1)
         {
            this._host.cageAnimTim[cyc] = 25;
         }
         if (level == 0)
         {
            this._host.cageAnimTim[cyc] = this._host.Rnd(0, 25);
         }
      }

      public function RiskCageFall(cyc:int, chance:int):void
      {
         var fall:int = 0;
         fall = 0;
         if (this._host.matchState != 0 && cyc != this._host.matchEnter)
         {
            if (this._host.matchCountOuts == 4 && this._host.LegalMan(cyc) && this._host.pControl[cyc] > 0)
            {
               chance /= 2;
            }
            this._host.randy = this._host.Rnd(0, chance);
            if (this._host.pPlatform[cyc] >= 31 && this._host.pPlatform[cyc] <= 38)
            {
               if (this._host.EntryBlock(cyc) == 2)
               {
                  this._host.randy = -1;
               }
            }
            if (this._host.randy == 0)
            {
               fall = 1;
            }
         }
         if (this._host.arenaCage > 0)
         {
            if (this._host.FindCageGap(cyc, this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc])))
            {
               fall = 1;
            }
         }
         if (fall > 0)
         {
            this._host.PainSound(cyc, 0.5);
            this._host.pHP[cyc] = 0;
            if (this._host.matchState > 0 && this._host.matchCountOuts == 4 && Boolean(this._host.LegalMan(cyc)))
            {
               this._host.Pop(cyc, -1, 1);
               this._host.entScore += this._host.pPop[cyc];
            }
         }
      }

      public function CageDivide(cyc:int, v:int):int
      {
         var divided:int = 0;
         divided = 0;
         if (this._host.arenaCage > 0)
         {
            if (this._host.pGround[cyc] != this._host.pGround[v])
            {
               if ((this._host.pPlatform[cyc] < 40 || this._host.pPlatform[cyc] >= 50) && (this._host.pPlatform[v] < 40 || this._host.pPlatform[v] >= 50))
               {
                  divided = 1;
               }
            }
         }
         return divided;
      }

      public function FindCageGap(cyc:int, side:int):int
      {
         var gap:int = 0;
         gap = 0;
         if (this._host.arenaCage > 0)
         {
            if (this._host.cageDoor[side] == 2)
            {
               this._host.range = 25 * this._host.ringSize;
               if (this._host.ringShape == 2)
               {
                  this._host.range = 15 * this._host.ringSize;
               }
               if (this._host.ringShape == 3)
               {
                  this._host.range = 10 * this._host.ringSize;
               }
               if (this._host.arenaCage != 3 && this._host.arenaCage != 4)
               {
                  this._host.range /= 2;
               }
               this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.cage[side].x, this._host.cage[side].z);
               trace("Distance from cage centre = " + this._host.distance);
               if (this._host.distance < this._host.range)
               {
                  gap = 1;
               }
            }
         }
         return gap;
      }

      public function ChangeCageDoors(newState:int):void
      {
         var cyc:int = 0;
         if (this._host.arenaCage > 0)
         {
            for (cyc = 1; cyc <= this._host.no_sides; cyc++)
            {
               if (this._host.cageDoor[cyc] > 0)
               {
                  this._host.cageDoor[cyc] = newState;
                  this._host.cageAnim[cyc] = 10 + newState;
                  this._host.cageAnimTim[cyc] = 0;
               }
            }
         }
      }

      public function LoadItems():void
      {
         var gotDesk:int = 0;
         var possibleValues:Array = [2, 3, 5, 6, 7, 8, 9, 10, 11, 13, 15, 18, 19, 20, 21];
         var randomIndex:int = Math.floor(Math.random() * possibleValues.length);
         var randomIndex2:int = 1 + Math.floor(Math.random() * (possibleValues.length - 1));
         this._host.iCarrier[0] = 0;
         this._host.iRider[0] = 0;
         this._host.cyc = 1;
         while (this._host.cyc <= this._host.no_itemtypes)
         {
            this._host.iMould[this._host.cyc] = 0;
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 18)
         {
            this._host.iCornerTaken[this._host.cyc] = 0;
            ++this._host.cyc;
         }
         gotDesk = 0;
         this._host.cyc = 1;
         while (this._host.cyc <= this._host.no_items)
         {
            trace("Loading item " + this._host.cyc + " of " + this._host.no_items);
            this._host.iType[this._host.cyc] = possibleValues[randomIndex];
            if (gotDesk >= 2 || gotDesk == 1 && this._host.Rnd(0, 1) == 0 || this._host.arenaShape <= 0)
            {
               this._host.iType[this._host.cyc] = possibleValues[randomIndex2];
            }
            if (this._host.Rnd(0, 2) == 0)
            {
               this._host.iType[this._host.cyc] = 3;
            }
            if (this._host.itemSelection > 0)
            {
               this._host.iType[this._host.cyc] = this._host.itemSelection;
            }
            if (this._host.cyc == 1 && this._host.Rnd(0, 1) == 0)
            {
               this._host.iType[this._host.cyc] = 1;
            }
            if (this._host.cyc == 2 && this._host.Rnd(0, 1) == 0)
            {
               this._host.iType[this._host.cyc] = 4;
            }
            if (this._host.cyc == 3 && this._host.Rnd(0, 1) == 0)
            {
               this._host.iType[this._host.cyc] = 5;
            }
            if (this._host.cyc == 1 && this._host.arenaShape == 1)
            {
               this._host.iType[this._host.cyc] = 1;
            }
            if (this._host.cyc == 2 && this._host.arenaShape == 1)
            {
               this._host.iType[this._host.cyc] = 4;
            }
            if (this._host.cyc == 3 && this._host.arenaShape == 1)
            {
               this._host.iType[this._host.cyc] = 5;
            }
            if (this._host.cyc == 4 && this._host.arenaShape == 1 && this._host.GetArenaType() <= 2)
            {
               this._host.iType[this._host.cyc] = 12;
            }
            if (this._host.cyc == 5 && this._host.arenaShape == 1 && this._host.GetArenaType() <= 2)
            {
               this._host.iType[this._host.cyc] = 12;
            }
            if (this._host.arenaShape == 0)
            {
               if (this._host.cyc == 1)
               {
                  this._host.iType[this._host.cyc] = 3;
               }
               if (this._host.cyc == 2)
               {
                  this._host.iType[this._host.cyc] = 9;
               }
               if (this._host.cyc == 3)
               {
                  this._host.iType[this._host.cyc] = 7;
               }
               if (this._host.cyc == 4)
               {
                  this._host.iType[this._host.cyc] = 2;
               }
               if (this._host.cyc == 5)
               {
                  this._host.iType[this._host.cyc] = 11;
               }
            }
            if (this._host.cyc <= 2 && this._host.arenaShape == -1)
            {
               this._host.iType[this._host.cyc] = 4;
            }
            if (this._host.iType[this._host.cyc] == 1)
            {
               gotDesk += 1;
            }
            if (this._host.iMould[this._host.iType[this._host.cyc]] == 0)
            {
               this._host.iModel[this._host.cyc] = this._host.scene.addChildFromFile("items/" + this._host.iFile[this._host.iType[this._host.cyc]] + ".zf3d");
               this._host.iMould[this._host.iType[this._host.cyc]] = this._host.cyc;
            }
            this._host.rangeX = 114;
            this._host.rangeZ = 114;
            if (this._host.ringShape == 4)
            {
               this._host.rangeX += 76;
            }
            if (this._host.arenaShape <= 0)
            {
               this._host.rangeX = this._host.arenaWidth;
               this._host.rangeZ = this._host.arenaDepth;
            }
            this._host.its = this._host.Rnd(0, 3);
            if (this._host.iType[this._host.cyc] == 5 && this._host.ringShape > 0)
            {
               this._host.its = this._host.Rnd(1, this._host.no_corners) - 1;
            }
            do
            {
               trace(this._host.its + ". Positioning item " + this._host.cyc + " (" + this._host.iType[this._host.cyc] + ")");
               this._host.iX[this._host.cyc] = this._host.Rnd(-this._host.rangeX, this._host.rangeX);
               this._host.iZ[this._host.cyc] = this._host.Rnd(-this._host.rangeZ, this._host.rangeZ);
               this._host.iA[this._host.cyc] = this._host.Rnd(0, 359);
               this._host.satisfied = 1;
               this._host.its += 1;
               if (this._host.ringShape > 0)
               {
                  if (Boolean(this._host.InsideRing(this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc], 0)) && this._host.InsideRing(this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc], -this._host.iMeasure[this._host.iType[this._host.cyc]]) == 0)
                  {
                     this._host.satisfied = 0;
                  }
                  if (this._host.itemLayout == 1 && Boolean(this._host.InsideRing(this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc], 0)))
                  {
                     this._host.satisfied = 0;
                  }
                  if (this._host.itemLayout == 2 && this._host.InsideRing(this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc], -this._host.iMeasure[this._host.iType[this._host.cyc]]) == 0)
                  {
                     this._host.satisfied = 0;
                  }
               }
               if (this._host.arenaShape == -1 && this._host.ringShape == 0)
               {
                  if (this._host.InsideBlock(1, this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc], 10))
                  {
                     this._host.satisfied = 0;
                  }
               }
               if (this._host.arenaShape == -1 && this._host.cyc == 1 && this._host.iType[this._host.cyc] == 4)
               {
                  this._host.iX[this._host.cyc] = 0;
                  this._host.iZ[this._host.cyc] = 65;
                  this._host.iA[this._host.cyc] = 3 * 60;
               }
               if (this._host.arenaShape == -1 && this._host.cyc == 2 && this._host.iType[this._host.cyc] == 4)
               {
                  this._host.iX[this._host.cyc] = 0;
                  this._host.iZ[this._host.cyc] = 10;
                  this._host.iA[this._host.cyc] = 0;
               }
               if (this._host.arenaShape == 1 && this._host.ringShape == 0)
               {
                  if (this._host.InsideBlock(1, this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc], 10))
                  {
                     this._host.satisfied = 0;
                  }
               }
               if (this._host.arenaShape == 1 && this._host.cyc == 1 && this._host.iType[this._host.cyc] == 1)
               {
                  this._host.iX[this._host.cyc] = 0;
                  this._host.iZ[this._host.cyc] = -130;
                  this._host.iA[this._host.cyc] = 0;
               }
               if (this._host.arenaShape == 1 && this._host.cyc == 2 && this._host.iType[this._host.cyc] == 4)
               {
                  this._host.iX[this._host.cyc] = 0;
                  this._host.iZ[this._host.cyc] = -140;
                  this._host.iA[this._host.cyc] = 0;
               }
               if (this._host.arenaShape == 1 && this._host.cyc == 3 && this._host.iType[this._host.cyc] == 5)
               {
                  this._host.iX[this._host.cyc] = 80;
                  this._host.iZ[this._host.cyc] = 80;
                  this._host.iA[this._host.cyc] = 45;
               }
               if (this._host.arenaShape == 1 && this._host.cyc == 4 && this._host.iType[this._host.cyc] == 12 && this._host.GetArenaType() <= 2)
               {
                  this._host.iX[this._host.cyc] = -107;
                  this._host.iZ[this._host.cyc] = -107;
                  this._host.iA[this._host.cyc] = 45;
               }
               if (this._host.arenaShape == 1 && this._host.cyc == 5 && this._host.iType[this._host.cyc] == 12 && this._host.GetArenaType() <= 2)
               {
                  this._host.iX[this._host.cyc] = -107;
                  this._host.iZ[this._host.cyc] = 107;
                  this._host.iA[this._host.cyc] = 140;
               }
               if (this._host.arenaShape == 0)
               {
                  if (this._host.cyc == 1 && this._host.iType[this._host.cyc] == 3)
                  {
                     this._host.iX[this._host.cyc] = -100;
                     this._host.iZ[this._host.cyc] = 50;
                     this._host.iA[this._host.cyc] = 90;
                  }
                  if (this._host.cyc == 2 && this._host.iType[this._host.cyc] == 9)
                  {
                     this._host.iX[this._host.cyc] = 75;
                     this._host.iZ[this._host.cyc] = 190;
                     this._host.iA[this._host.cyc] = 0;
                  }
                  if (this._host.cyc == 3 && this._host.iType[this._host.cyc] == 7)
                  {
                     this._host.iX[this._host.cyc] = -125;
                     this._host.iZ[this._host.cyc] = 50;
                     this._host.iA[this._host.cyc] = 270;
                  }
                  if (this._host.cyc == 4 && this._host.iType[this._host.cyc] == 2)
                  {
                     this._host.iX[this._host.cyc] = -380;
                     this._host.iZ[this._host.cyc] = -60;
                     this._host.iA[this._host.cyc] = 0;
                  }
                  if (this._host.cyc == 5 && this._host.iType[this._host.cyc] == 11)
                  {
                     this._host.iX[this._host.cyc] = -380;
                     this._host.iZ[this._host.cyc] = -105;
                     this._host.iA[this._host.cyc] = 0;
                  }
               }
            }
            while (this._host.its < 100 && this._host.satisfied == 0);

            if (this._host.InsideRing(this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc], -10))
            {
               this._host.iGround[this._host.cyc] = this._host.ringGround;
            }
            else
            {
               this._host.iGround[this._host.cyc] = this._host.arenaGround;
            }
            this._host.iY[this._host.cyc] = this._host.iGround[this._host.cyc];
            this._host.iOldX[this._host.cyc] = 0;
            this._host.iOldY[this._host.cyc] = 0;
            this._host.iOldZ[this._host.cyc] = 0;
            this._host.iOldA[this._host.cyc] = -1;
            this._host.iAnim[this._host.cyc] = 0;
            this._host.iAnimTim[this._host.cyc] = 0;
            this._host.iSell[this._host.cyc] = 0;
            this._host.iFrame[this._host.cyc] = 0;
            this._host.iOldFrame[this._host.cyc] = -1;
            this._host.iTransition[this._host.cyc] = 1;
            this._host.iStacked[this._host.cyc] = 0;
            this._host.iCarrier[this._host.cyc] = 0;
            this._host.iRider[this._host.cyc] = 0;
            this._host.iTravel[this._host.cyc] = 0;
            this._host.iTravelA[this._host.cyc] = 0;
            this._host.iBroken[this._host.cyc] = 0;
            this._host.iFire[this._host.cyc] = 0;
            this._host.iRockX[this._host.cyc] = 0;
            this._host.iRockTX[this._host.cyc] = 0;
            this._host.iRockSpeedX[this._host.cyc] = 0;
            this._host.iRockZ[this._host.cyc] = 0;
            this._host.iRockTZ[this._host.cyc] = 0;
            this._host.iRockSpeedZ[this._host.cyc] = 0;
            this._host.iPointX[this._host.cyc] = new Array();
            this._host.iPointZ[this._host.cyc] = new Array();
            this._host.MeasureItem(this._host.cyc);
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= this._host.no_items)
         {
            if (this._host.iCornerTaken[1] != this._host.cyc && this._host.iCornerTaken[2] != this._host.cyc && this._host.iCornerTaken[3] != this._host.cyc && this._host.iCornerTaken[4] != this._host.cyc)
            {
               this._host.StackItem(this._host.cyc, 0);
            }
            this._host.v = this._host.iStacked[this._host.cyc];
            if (this._host.v > 0)
            {
               this._host.iY[this._host.cyc] = this._host.iY[this._host.v] + this._host.iHeight[this._host.iType[this._host.v]];
            }
            if (this._host.iSeat[this._host.iType[this._host.cyc]] > 0 && this._host.iStacked[this._host.cyc] == 0)
            {
               this._host.v = this._host.Rnd(0, this._host.no_items);
               if (this._host.iType[this._host.v] == 1 || this._host.iType[this._host.v] == 3)
               {
                  trace("Binding chair " + this._host.cyc + " to table " + this._host.v);
                  this._host.iY[this._host.cyc] = this._host.iY[this._host.v];
                  this._host.iGround[this._host.cyc] = this._host.iGround[this._host.v];
                  this._host.iA[this._host.cyc] = this._host.iA[this._host.v] + this._host.Rnd(-45, 45);
                  this._host.range = 7;
                  this._host.iX[this._host.cyc] = this._host.iX[this._host.v] + this._host.AdvanceX(this._host.iA[this._host.v], -this._host.range);
                  this._host.iZ[this._host.cyc] = this._host.iZ[this._host.v] + this._host.AdvanceZ(this._host.iA[this._host.v], -this._host.range);
                  this._host.iX[this._host.v] += this._host.AdvanceX(this._host.iA[this._host.v], this._host.range);
                  this._host.iZ[this._host.v] += this._host.AdvanceZ(this._host.iA[this._host.v], this._host.range);
               }
            }
            ++this._host.cyc;
         }
      }

      public function SetupItems():void
      {
         this._host.iCarrier[0] = 0;
         this._host.iRider[0] = 0;
         this._host.cyc = 1;
         while (this._host.cyc <= this._host.no_items)
         {
            trace("Setting up item " + this._host.cyc + " of " + this._host.no_items);
            if (this._host.iMould[this._host.iType[this._host.cyc]] != this._host.cyc)
            {
               this._host.iModel[this._host.cyc] = this._host.iModel[this._host.iMould[this._host.iType[this._host.cyc]]].clone() as Pivot3D;
               trace("Cloning i" + this._host.iMould[this._host.iType[this._host.cyc]] + " for i" + this._host.cyc);
            }
            this._host.scene.addChild(this._host.iModel[this._host.cyc]);
            this._host.iModel[this._host.cyc].setShadowsProperties(false, true, true);
            this._host.iModel[this._host.cyc].setScale(0.4, 0.4, 0.4);
            ++this._host.cyc;
         }
         if (this._host.arenaShape == 1 && this._host.no_items > 0)
         {
            this._host.ApplyTexture(this._host.iModel[1].getChildByName("DeskLogo"), new Texture3D("items/desklogos/desk" + this._host.Dig(this._host.GetNoArena()) + ".jpg"), 0);
         }
         this._host.ItemCycle();
      }

      public function ItemCycle():void
      {
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_items; ++this._host.cyc)
         {
            this._host.iAnimTim[this._host.cyc] += 1;
            if (this._host.iAnim[this._host.cyc] == 10)
            {
               this._host.animTim = this._host.iAnimTim[this._host.cyc];
               if (this._host.animTim <= 0)
               {
                  this._host.iFrame[this._host.cyc] = 0;
                  this._host.iTransition[this._host.cyc] = 3;
               }
               if (this._host.animTim == 1)
               {
                  this._host.iSell[this._host.cyc] = this._host.Rnd(1, 4);
               }
               if (this._host.animTim >= 1 && this._host.animTim <= 2)
               {
                  this._host.iFrame[this._host.cyc] = this._host.iSell[this._host.cyc];
                  this._host.iTransition[this._host.cyc] = 3;
               }
               if (this._host.animTim == 3)
               {
                  this._host.iSell[this._host.cyc] = 5;
               }
               if (this._host.animTim >= 3 && this._host.animTim <= 5)
               {
                  this._host.iFrame[this._host.cyc] = this._host.iSell[this._host.cyc];
                  this._host.iTransition[this._host.cyc] = 4;
               }
               if (this._host.animTim == 6)
               {
                  this._host.iSell[this._host.cyc] = this._host.Rnd(6, 9);
               }
               if (this._host.animTim >= 6)
               {
                  this._host.iFrame[this._host.cyc] = this._host.iSell[this._host.cyc];
                  this._host.iTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim >= 10)
               {
                  this._host.iBroken[this._host.cyc] = 1;
                  this._host.iAnim[this._host.cyc] = 0;
                  this._host.iAnimTim[this._host.cyc] = 0;
                  this._host.MeasureItem(this._host.cyc);
               }
            }
            if (this._host.iAnim[this._host.cyc] == 11)
            {
               this._host.animTim = this._host.iAnimTim[this._host.cyc];
               if (this._host.animTim == 1)
               {
                  this._host.iSell[this._host.cyc] = 5;
               }
               if (this._host.animTim <= 5)
               {
                  this._host.iFrame[this._host.cyc] = this._host.iSell[this._host.cyc];
                  this._host.iTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim == 6)
               {
                  this._host.iSell[this._host.cyc] = this._host.Rnd(6, 9);
               }
               if (this._host.animTim >= 6)
               {
                  this._host.iFrame[this._host.cyc] = this._host.iSell[this._host.cyc];
                  this._host.iTransition[this._host.cyc] = 20;
               }
               if (this._host.animTim >= 15)
               {
                  this._host.iAnim[this._host.cyc] = 0;
                  this._host.iAnimTim[this._host.cyc] = 0;
               }
            }
            if (this._host.iAnim[this._host.cyc] == 20)
            {
               this._host.animTim = this._host.iAnimTim[this._host.cyc];
               if (this._host.animTim == 1)
               {
                  this._host.iSell[this._host.cyc] = this._host.Rnd(1, 4);
               }
               if (this._host.animTim <= 5)
               {
                  this._host.iFrame[this._host.cyc] = this._host.iSell[this._host.cyc];
                  this._host.iTransition[this._host.cyc] = 10;
               }
               if (this._host.animTim == 1)
               {
                  this._host.ProduceSound(this._host.iSound[this._host.iType[this._host.cyc]], this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc], 0.5);
               }
               if (this._host.animTim >= 6)
               {
                  this._host.iFrame[this._host.cyc] = 0;
                  this._host.iTransition[this._host.cyc] = 5;
               }
               if (this._host.animTim >= 9)
               {
                  this._host.iBroken[this._host.cyc] = 0;
                  this._host.iAnim[this._host.cyc] = 0;
                  this._host.iAnimTim[this._host.cyc] = 0;
                  this._host.MeasureItem(this._host.cyc);
                  this._host.RockItem(this._host.cyc, this._host.Rnd(-5, 5), this._host.Rnd(-5, 5));
               }
            }
            if (this._host.iFrame[this._host.cyc] != this._host.iOldFrame[this._host.cyc])
            {
               this._host.iModel[this._host.cyc].gotoAndStop(this._host.iFrame[this._host.cyc], this._host.iTransition[this._host.cyc]);
            }
            this._host.iOldFrame[this._host.cyc] = this._host.iFrame[this._host.cyc];
            this._host.v = this._host.iCarrier[this._host.cyc];
            if (this._host.v > 0)
            {
               if (this._host.pAnimTim[this._host.v] >= 0 || this._host.pAnim[this._host.v] != 141)
               {
                  this._host.tA = this._host.pA[this._host.v] + this._host.iCarryA[this._host.iType[this._host.cyc]];
                  if (this._host.AngleDistance(this._host.iA[this._host.cyc], this._host.tA) <= 90)
                  {
                     this._host.iA[this._host.cyc] = this._host.tA;
                  }
                  else
                  {
                     this._host.iA[this._host.cyc] = this._host.tA + 180;
                  }
                  this._host.tY = this._host.iCarryHeight[this._host.iType[this._host.cyc]];
                  this._host.range = this._host.iCarryDepth[this._host.iType[this._host.cyc]];
                  if (this._host.iBroken[this._host.cyc] > 0)
                  {
                     this._host.tY = this._host.iBrokenHeight[this._host.iType[this._host.cyc]];
                     this._host.range = this._host.iBrokenDepth[this._host.iType[this._host.cyc]];
                  }
                  this._host.iX[this._host.cyc] = this._host.pX[this._host.v] + this._host.AdvanceX(this._host.pA[this._host.v], this._host.range);
                  this._host.iZ[this._host.cyc] = this._host.pZ[this._host.v] + this._host.AdvanceZ(this._host.pA[this._host.v], this._host.range);
                  this._host.iY[this._host.cyc] = this._host.SmoothTransition(this._host.iY[this._host.cyc], this._host.pY[this._host.v] + this._host.tY * this._host.pScale[this._host.v], 3);
                  this._host.iGround[this._host.cyc] = this._host.pGround[this._host.v];
               }
            }
            this._host.v = this._host.iStacked[this._host.cyc];
            if (this._host.v > 0)
            {
               this._host.iX[this._host.cyc] = this._host.SmoothTransition(this._host.iX[this._host.cyc], this._host.iX[this._host.v], 3);
               this._host.iZ[this._host.cyc] = this._host.SmoothTransition(this._host.iZ[this._host.cyc], this._host.iZ[this._host.v], 3);
               this._host.iY[this._host.cyc] = this._host.SmoothTransition(this._host.iY[this._host.cyc], this._host.iY[this._host.v] + this._host.iHeight[this._host.iType[this._host.v]], 3);
               this._host.iGround[this._host.cyc] = this._host.iGround[this._host.v];
               if (this._host.AngleDistance(this._host.iA[this._host.cyc], this._host.iA[this._host.v]) < 90)
               {
                  this._host.tA = this._host.iA[this._host.v];
               }
               else
               {
                  this._host.tA = this._host.iA[this._host.v] + 180;
               }
               this._host.iA[this._host.cyc] = this._host.PursueAngle(this._host.iA[this._host.cyc], this._host.tA, 3);
               if (this._host.iRockX[this._host.v] != 0 && this._host.iRockZ[this._host.v] != 0)
               {
                  if (this._host.iRockZ[this._host.cyc] == 0 && this._host.iRockZ[this._host.cyc] == 0)
                  {
                     this._host.RockItem(this._host.cyc, this._host.Rnd(-2, 2), this._host.Rnd(-2, 2));
                  }
               }
               if (this._host.iBroken[this._host.v] > 0)
               {
                  this._host.iStacked[this._host.cyc] = 0;
                  this._host.StackItem(this._host.cyc, 1);
               }
            }
            if (this._host.iTravel[this._host.cyc] > 0 && this._host.iCarrier[this._host.cyc] == 0 && this._host.iStacked[this._host.cyc] == 0)
            {
               this._host.iX[this._host.cyc] += this._host.AdvanceX(this._host.iTravelA[this._host.cyc], this._host.iTravel[this._host.cyc]);
               this._host.iZ[this._host.cyc] += this._host.AdvanceZ(this._host.iTravelA[this._host.cyc], this._host.iTravel[this._host.cyc]);
               this._host.iTravel[this._host.cyc] -= this._host.iTravel[this._host.cyc] / 5;
               if (this._host.iTravel[this._host.cyc] <= 0.1)
               {
                  this._host.iTravel[this._host.cyc] = 0;
               }
            }
            if (this._host.iRockX[this._host.cyc] != this._host.iRockTX[this._host.cyc] && this._host.iRockSpeedX[this._host.cyc] != 0)
            {
               this._host.iRockX[this._host.cyc] += this._host.iRockSpeedX[this._host.cyc];
               if (this._host.iRockSpeedX[this._host.cyc] > 0 && this._host.iRockX[this._host.cyc] >= this._host.iRockTX[this._host.cyc] || this._host.iRockSpeedX[this._host.cyc] < 0 && this._host.iRockX[this._host.cyc] <= this._host.iRockTX[this._host.cyc])
               {
                  if (this._host.iRockTX[this._host.cyc] == 0)
                  {
                     this._host.iRockX[this._host.cyc] = 0;
                  }
                  else
                  {
                     this._host.iRockTX[this._host.cyc] = -this._host.iRockTX[this._host.cyc] / 2;
                  }
                  if (this._host.iRockTX[this._host.cyc] >= -0.1 && this._host.iRockTX[this._host.cyc] <= 0.1)
                  {
                     this._host.iRockTX[this._host.cyc] = 0;
                  }
                  this._host.iRockSpeedX[this._host.cyc] = (this._host.iRockTX[this._host.cyc] - this._host.iRockX[this._host.cyc]) / 4;
               }
            }
            if (this._host.iRockZ[this._host.cyc] != this._host.iRockTZ[this._host.cyc] && this._host.iRockSpeedZ[this._host.cyc] != 0)
            {
               this._host.iRockZ[this._host.cyc] += this._host.iRockSpeedZ[this._host.cyc];
               if (this._host.iRockSpeedZ[this._host.cyc] > 0 && this._host.iRockZ[this._host.cyc] >= this._host.iRockTZ[this._host.cyc] || this._host.iRockSpeedZ[this._host.cyc] < 0 && this._host.iRockZ[this._host.cyc] <= this._host.iRockTZ[this._host.cyc])
               {
                  if (this._host.iRockTZ[this._host.cyc] == 0)
                  {
                     this._host.iRockZ[this._host.cyc] = 0;
                  }
                  else
                  {
                     this._host.iRockTZ[this._host.cyc] = -this._host.iRockTZ[this._host.cyc] / 2;
                  }
                  if (this._host.iRockTZ[this._host.cyc] >= -0.1 && this._host.iRockTZ[this._host.cyc] <= 0.1)
                  {
                     this._host.iRockTZ[this._host.cyc] = 0;
                  }
                  this._host.iRockSpeedZ[this._host.cyc] = (this._host.iRockTZ[this._host.cyc] - this._host.iRockZ[this._host.cyc]) / 4;
               }
            }
            if (this._host.iOldX[this._host.cyc] != this._host.iX[this._host.cyc] || this._host.iOldZ[this._host.cyc] != this._host.iZ[this._host.cyc])
            {
               this._host.offsetX = this._host.RingCentre(this._host.iX[this._host.cyc]);
               if (this._host.InsideRing(this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc], -10))
               {
                  if (this._host.iGround[this._host.cyc] != this._host.ringGround && this._host.iCarrier[this._host.cyc] == 0 && this._host.iStacked[this._host.cyc] == 0)
                  {
                     this._host.iTravelA[this._host.cyc] = this._host.LookAngle(this._host.offsetX, 0, this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc]);
                     this._host.iTravel[this._host.cyc] = 2;
                  }
                  if (this._host.iCarrier[this._host.cyc] > 0)
                  {
                     this._host.iGround[this._host.cyc] = this._host.ringGround;
                  }
               }
               else
               {
                  if (this._host.iGround[this._host.cyc] != this._host.arenaGround && this._host.iCarrier[this._host.cyc] == 0 && this._host.iStacked[this._host.cyc] == 0)
                  {
                     if (this._host.arenaCage > 0)
                     {
                        this._host.iTravelA[this._host.cyc] = this._host.LookAngle(this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc], this._host.offsetX, 0);
                     }
                     else
                     {
                        this._host.iTravelA[this._host.cyc] = this._host.LookAngle(this._host.offsetX, 0, this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc]);
                     }
                     this._host.iTravel[this._host.cyc] = 2;
                  }
                  if (this._host.arenaCage == 0)
                  {
                     this._host.iGround[this._host.cyc] = this._host.arenaGround;
                  }
               }
               if (this._host.arenaShape <= 0)
               {
                  if (this._host.iX[this._host.cyc] < -this._host.arenaWidth || this._host.iX[this._host.cyc] > this._host.arenaWidth || this._host.iZ[this._host.cyc] > this._host.arenaDepth || this._host.iZ[this._host.cyc] < -this._host.arenaDepth && this._host.arenaShape != 0)
                  {
                     this._host.iTravelA[this._host.cyc] = this._host.LookAngle(this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc], 0, 0);
                     this._host.iTravel[this._host.cyc] = 2;
                  }
               }
            }
            if (this._host.iY[this._host.cyc] > this._host.iGround[this._host.cyc] && this._host.iStacked[this._host.cyc] == 0 && this._host.iCarrier[this._host.cyc] == 0 && this._host.iRider[this._host.cyc] == 0)
            {
               this._host.faller = (this._host.iY[this._host.cyc] - this._host.iGround[this._host.cyc]) / 5;
               if (this._host.faller < 1)
               {
                  this._host.faller = 1;
               }
               this._host.iY[this._host.cyc] -= this._host.faller;
               if (this._host.iY[this._host.cyc] <= this._host.iGround[this._host.cyc])
               {
                  this._host.ProduceSound(this._host.sItem, this._host.iX[this._host.cyc], this._host.iZ[this._host.cyc], Math.random() / 2);
                  this._host.iY[this._host.cyc] = this._host.iGround[this._host.cyc];
                  this._host.RockItem(this._host.cyc, this._host.Rnd(-5, 5), this._host.Rnd(-5, 5));
               }
            }
            this._host.v = this._host.iCarrier[this._host.cyc];
            if (this._host.v == 0 || this._host.pAnim[this._host.v] != 141)
            {
               if (this._host.iY[this._host.cyc] < this._host.iGround[this._host.cyc])
               {
                  this._host.iY[this._host.cyc] = this._host.SmoothTransition(this._host.iY[this._host.cyc], this._host.iGround[this._host.cyc], 3);
               }
            }
            if (this._host.iOldX[this._host.cyc] != this._host.iX[this._host.cyc] || this._host.iOldZ[this._host.cyc] != this._host.iZ[this._host.cyc])
            {
               for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
               {
                  if (this._host.pPlatform[this._host.v] == 100 + this._host.cyc)
                  {
                     this._host.pX[this._host.v] += this._host.iX[this._host.cyc] - this._host.iOldX[this._host.cyc];
                     this._host.pZ[this._host.v] += this._host.iZ[this._host.cyc] - this._host.iOldZ[this._host.cyc];
                     if (this._host.pAnim[this._host.v] == 45 && this._host.pAnimTim[this._host.v] >= 8 || this._host.pAnim[this._host.v] == 47 && this._host.pStep[this._host.v] >= 2)
                     {
                        this._host.PainSound(this._host.v, 0.5);
                        this._host.pHP[this._host.v] = 0;
                     }
                  }
               }
               if (this._host.no_weaps > 0)
               {
                  for (this._host.v = 1; this._host.v <= this._host.no_weaps; ++this._host.v)
                  {
                     if (this._host.weapStacked[this._host.v] == this._host.cyc)
                     {
                        this._host.weapX[this._host.v] += this._host.iX[this._host.cyc] - this._host.iOldX[this._host.cyc];
                        this._host.weapZ[this._host.v] += this._host.iZ[this._host.cyc] - this._host.iOldZ[this._host.cyc];
                     }
                  }
               }
            }
            if (this._host.iOldX[this._host.cyc] != this._host.iX[this._host.cyc] || this._host.iOldY[this._host.cyc] != this._host.iY[this._host.cyc] || this._host.iOldZ[this._host.cyc] != this._host.iZ[this._host.cyc])
            {
               this._host.iModel[this._host.cyc].setPosition(this._host.iX[this._host.cyc], this._host.iY[this._host.cyc], this._host.iZ[this._host.cyc]);
            }
            if (this._host.iA[this._host.cyc] != this._host.iOldA[this._host.cyc] || this._host.iRockSpeedX[this._host.cyc] != 0 || this._host.iRockSpeedZ[this._host.cyc] != 0)
            {
               this._host.iModel[this._host.cyc].setRotation(this._host.iRockX[this._host.cyc], this._host.iA[this._host.cyc], this._host.iRockZ[this._host.cyc]);
            }
            if (this._host.iOldX[this._host.cyc] != this._host.iX[this._host.cyc] || this._host.iOldZ[this._host.cyc] != this._host.iZ[this._host.cyc] || this._host.iA[this._host.cyc] != this._host.iOldA[this._host.cyc])
            {
               this._host.MeasureItem(this._host.cyc);
            }
            this._host.iOldX[this._host.cyc] = this._host.iX[this._host.cyc];
            this._host.iOldY[this._host.cyc] = this._host.iY[this._host.cyc];
            this._host.iOldZ[this._host.cyc] = this._host.iZ[this._host.cyc];
            this._host.iOldA[this._host.cyc] = this._host.iA[this._host.cyc];
         }
      }

      public function MountItem(cyc:int, plat:int):void
      {
         var v:int = 0;
         var rightX:Number = NaN;
         var rightZ:Number = NaN;
         var leftX:Number = NaN;
         var leftZ:Number = NaN;
         var oldPlat:int = 0;
         plat = this._host.TopOfStack(plat);
         if (this._host.iType[plat] == 2 && this._host.iStacked[plat] > 0 && this._host.pPlatform[cyc] != 100 + this._host.iStacked[plat])
         {
            plat = int(this._host.iStacked[plat]);
         }
         if (plat > 0 && this._host.pPlatform[cyc] != 100 + plat && this._host.iBroken[plat] == 0)
         {
            trace("Mounting item " + plat + " from " + this._host.pPlatform[cyc]);
            v = int(this._host.pGrappling[cyc]);
            this._host.pPlatformX[cyc] = (this._host.iX[plat] + this._host.pX[cyc]) / 2;
            this._host.pPlatformZ[cyc] = (this._host.iZ[plat] + this._host.pZ[cyc]) / 2;
            this._host.pPlatformX[cyc] = this._host.SmoothTransition(this._host.pPlatformX[cyc], this._host.iX[plat], 4);
            this._host.pPlatformZ[cyc] = this._host.SmoothTransition(this._host.pPlatformZ[cyc], this._host.iZ[plat], 4);
            if (v > 0)
            {
               this._host.pPlatform[v] = 100 + plat;
               this._host.pPlatformY[v] = this._host.pPlatformY[cyc];
               if (this._host.pAnim[cyc] == 301)
               {
                  this._host.range = 5;
               }
               else
               {
                  this._host.range = 10;
               }
               rightX = this._host.iX[plat] + this._host.AdvanceX(this._host.iA[plat] + 90, this._host.range);
               rightZ = this._host.iZ[plat] + this._host.AdvanceZ(this._host.iA[plat] + 90, this._host.range);
               leftX = this._host.iX[plat] + this._host.AdvanceX(this._host.iA[plat] - 90, this._host.range);
               leftZ = this._host.iZ[plat] + this._host.AdvanceZ(this._host.iA[plat] - 90, this._host.range);
               if (this._host.AngleDistance(this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[v], this._host.pZ[v]), this._host.LookAngle(rightX, rightZ, leftX, leftZ)) < 90)
               {
                  this._host.pPlatformX[v] = leftX;
                  this._host.pPlatformZ[v] = leftZ;
                  this._host.pPlatformX[cyc] = rightX;
                  this._host.pPlatformZ[cyc] = rightZ;
               }
               else
               {
                  this._host.pPlatformX[v] = rightX;
                  this._host.pPlatformZ[v] = rightZ;
                  this._host.pPlatformX[cyc] = leftX;
                  this._host.pPlatformZ[cyc] = leftZ;
               }
            }
            this._host.abort = 0;
            if (this._host.InsideRing(this._host.pPlatformX[cyc], this._host.pPlatformZ[cyc], 0))
            {
               if (this._host.pGround[cyc] == this._host.arenaGround)
               {
                  this._host.abort = 1;
               }
            }
            else if (this._host.pGround[cyc] == this._host.ringGround)
            {
               this._host.abort = 1;
            }
            if (v > 0)
            {
               if (this._host.InsideRing(this._host.pPlatformX[v], this._host.pPlatformZ[v], 0))
               {
                  if (this._host.pGround[cyc] == this._host.arenaGround)
                  {
                     this._host.abort = 1;
                  }
               }
               else if (this._host.pGround[cyc] == this._host.ringGround)
               {
                  this._host.abort = 1;
               }
            }
            if (this._host.pAnim[cyc] == 201 || this._host.pAnim[cyc] == 301)
            {
               if (this._host.iStacked[plat] > 0 || this._host.iType[plat] == 2)
               {
                  this._host.abort = 1;
               }
            }
            if (this._host.abort == 0)
            {
               oldPlat = int(this._host.pPlatform[cyc]);
               this._host.pPlatform[cyc] = 100 + plat;
               this._host.pPlatformY[cyc] = this._host.iY[plat] + this._host.iHeight[this._host.iType[plat]];
               this._host.pPlatformA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.iX[plat], this._host.iZ[plat]);
               this._host.ChangeAnim(cyc, 33);
               if (v > 0)
               {
                  this._host.pPlatform[v] = 100 + plat;
                  this._host.pPlatformY[v] = this._host.pPlatformY[cyc];
                  this._host.pPlatformA[v] = this._host.LookAngle(this._host.pX[v], this._host.pZ[v], this._host.iX[plat], this._host.iZ[plat]);
                  this._host.ChangeAnim(v, 33);
               }
               if (this._host.iStacked[plat] > 0 && this._host.pPlatformY[cyc] > this._host.pGround[cyc] + 30)
               {
                  this._host.pPlatformX[cyc] = this._host.iX[plat];
                  this._host.pPlatformZ[cyc] = this._host.iZ[plat];
                  this._host.pPlatformA[cyc] = this._host.SnapAngle(this._host.iA[plat], this._host.pPlatformA[cyc]);
                  this._host.ChangeAnim(cyc, 45);
               }
               if (this._host.iType[plat] == 2)
               {
                  if (this._host.iStacked[plat] == 0 && oldPlat < 100 || oldPlat == 100 + this._host.iStacked[plat])
                  {
                     this._host.ChangeAnim(cyc, 47);
                     this._host.pStep[cyc] = 0;
                     trace("Nearest side of ladder = " + this._host.NearestItemSide(plat, this._host.pX[cyc], this._host.pZ[cyc], 0));
                     this._host.pPlatformA[cyc] = this._host.CleanAngle(this._host.iA[plat] + this._host.NearestItemSide(plat, this._host.pX[cyc], this._host.pZ[cyc], 0) + 180);
                  }
               }
            }
         }
      }

      public function DropItem(cyc:int, angle:Number, travel:Number):void
      {
         var v:int = 0;
         v = int(this._host.pCarrying[cyc]);
         if (v > 0)
         {
            this._host.iCarrier[v] = 0;
            this._host.pCarrying[cyc] = 0;
            if (this._host.iStacked[v] == 0)
            {
               this._host.iTravelA[v] = angle;
               this._host.iTravel[v] = travel;
            }
            this._host.KnockOffPlatform(0, 100 + v);
         }
      }

      public function StackItem(cyc:int, ontop:int):void
      {
         var v:int = 0;
         for (v = 1; v <= this._host.no_items; v++)
         {
            if (this._host.GetLadderAI() && (this._host.GetLadderAI().isLadderItem(cyc) || this._host.GetLadderAI().isLadderItem(v)))
            {
               continue;
            }
            if (cyc != v && this._host.iGround[cyc] == this._host.iGround[v] && this._host.iStacked[cyc] == 0 && this._host.iStacked[v] == 0 && this._host.iBroken[v] == 0)
            {
               if (this._host.iSeat[this._host.iType[cyc]] == 0 && this._host.iSeat[this._host.iType[v]] == 0 || this._host.gotim > 0)
               {
                  if (this._host.iType[v] != 2 && this._host.iSeat[this._host.iType[v]] == 0 || this._host.iType[cyc] != 3)
                  {
                     if (this._host.iY[v] < this._host.iY[cyc] || ontop == 0)
                     {
                        this._host.range = this._host.iMeasure[this._host.iType[cyc]] / 4;
                        if (this._host.InsideItem(v, this._host.iX[cyc], this._host.iZ[cyc], this._host.range))
                        {
                           if (this._host.gotim > 0)
                           {
                              this._host.ProduceSound(this._host.sItem, this._host.iX[cyc], this._host.iZ[cyc], Math.random() / 2);
                           }
                           if (ontop > 0 || this._host.iType[cyc] == 2)
                           {
                              this._host.iStacked[cyc] = this._host.TopOfStack(v);
                           }
                           else
                           {
                              this._host.iStacked[cyc] = v;
                              if (this._host.iBroken[cyc] == 0)
                              {
                                 for (this._host.count = 1; this._host.count <= this._host.no_items; ++this._host.count)
                                 {
                                    if (this._host.count != cyc && this._host.iStacked[this._host.count] == v)
                                    {
                                       this._host.iStacked[this._host.count] = cyc;
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
      }

      public function TopOfStack(cyc:int):int
      {
         var top:int = 0;
         var stacked:int = 0;
         var v:int = 0;
         top = cyc;
         do
         {
            stacked = 0;
            for (v = 1; v <= this._host.no_items; v++)
            {
               if (top != v && this._host.iBroken[v] == 0 && this._host.iStacked[v] == top)
               {
                  top = v;
                  stacked = 1;
                  trace("Identifying " + v + " as top of the stack");
               }
            }
         }
         while (stacked > 0);

         return top;
      }

      public function BaseOfStack(cyc:int):int
      {
         var base:int = 0;
         var v:int = 0;
         base = 0;
         for (v = 1; v <= this._host.no_items; v++)
         {
            if (this._host.iStacked[v] == cyc)
            {
               base = v;
            }
         }
         return base;
      }

      public function ResetItemStings(cyc:int):void
      {
         var v:int = 0;
         if (this._host.no_items > 0)
         {
            for (v = 1; v <= this._host.no_items; this._host.pItemSting[cyc][v] = 1, v++)
            {
            }
         }
         if (this._host.no_weaps > 0)
         {
            for (v = 1; v <= this._host.no_weaps; this._host.pWeapSting[cyc][v] = 1, v++)
            {
            }
         }
         if (this._host.arenaCage > 0)
         {
            for (v = 1; v <= this._host.no_sides; this._host.pCageSting[cyc][v] = 1, v++)
            {
            }
         }
      }

      public function ShakePlatform(cyc:int, risk:int):void
      {
         var v:int = 0;
         if (this._host.pPlatform[cyc] > 100 && this._host.pPlatform[cyc] < 1000)
         {
            v = this._host.pPlatform[cyc] - 100;
            this._host.randy = this._host.Rnd(0, 1);
            if (this._host.randy == 0 && risk > 0)
            {
               this._host.BreakItem(cyc, v);
               this._host.pPlatform[cyc] = 0;
               this._host.pPlatform[this._host.pGrappler[cyc]] = 0;
               this._host.pain = this._host.iDamage[this._host.iType[v]] * 2;
               this._host.RiskInjury(cyc, 0, 1);
               this._host.RiskHeadDamage(cyc, 1);
            }
            else
            {
               this._host.ProduceSound(this._host.sItem, this._host.iX[v], this._host.iZ[v], 1);
               this._host.pain = this._host.iDamage[this._host.iType[v]];
               this._host.RiskInjury(cyc, 0, 0);
            }
            this._host.RockItem(v, this._host.Rnd(-5, 5), this._host.Rnd(-5, 5));
            if (this._host.iCarrier[v] > 0)
            {
               this._host.pCarrying[this._host.iCarrier[v]] = 0;
               this._host.iCarrier[v] = 0;
            }
            this._host.pHealth[cyc] - this._host.pain;
            if (this._host.AttackViable(cyc) <= 2)
            {
               this._host.pDT[cyc] += this._host.AddDT(this._host.iDamage[this._host.iType[v]] * 2);
            }
            this._host.pItemSting[cyc][v] = 0;
         }
      }

      public function BreakItem(cyc:int, v:int):void
      {
         var lem:int = 0;
         if (this._host.GetLadderAI() && this._host.GetLadderAI().isLadderItem(v))
         {
            if (!this._host.GetLadderAI().processLadderImpact(v))
            {
               // 10x harder-to-break ladders: loud metal clang + shake without snapping!
               this._host.ProduceSound(this._host.iSound[this._host.iType[v]], this._host.iX[v], this._host.iZ[v], this._host.RndDec(0.5, 1));
               this._host.RockItem(v, this._host.Rnd(-8, 8), this._host.Rnd(-8, 8));
               this._host.entHardcore += this._host.iDamage[this._host.iType[v]] * 0.5;
               return;
            }
         }
         this._host.ProduceSound(this._host.iSound[this._host.iType[v]], this._host.iX[v], this._host.iZ[v], this._host.RndDec(0.5, 1));
         this._host.iAnim[v] = 10;
         this._host.iAnimTim[v] = 0;
         this._host.iBroken[v] = 1;
         this._host.entHardcore += this._host.iDamage[this._host.iType[v]];
         if (this._host.matchState > 0 && this._host.matchSmashes > 0)
         {
            lem = cyc;
            if (this._host.pGrappling[cyc] > 0)
            {
               lem = int(this._host.pGrappling[cyc]);
               this._host.pAttacker[lem] = cyc;
            }
            if (this._host.LegalMan(lem))
            {
               this._host.pDeclare[lem] = 7;
               this._host.pDeclareDelay[lem] = 0;
               this._host.pRefAward[lem] = this._host.pAttacker[lem];
            }
         }
         this._host.pItemVictim[cyc] = v;
         if (this._host.gamTutorial == 26 && this._host.matchPromo == 0)
         {
            this._host.TriggerPromo(100 + this._host.gamTutorial);
         }
      }

      public function RockItem(cyc:int, rockX:Number, rockZ:Number):void
      {
         this._host.iRockTX[cyc] = rockX;
         this._host.iRockSpeedX[cyc] = (this._host.iRockTX[cyc] - this._host.iRockX[cyc]) / 4;
         this._host.iRockTZ[cyc] = rockZ;
         this._host.iRockSpeedZ[cyc] = (this._host.iRockTZ[cyc] - this._host.iRockZ[cyc]) / 4;
      }

      public function ItemInteraction(cyc:int):void
      {
         if (this._host.pAnim[cyc] == 140)
         {
            this._host.v = this._host.pPickUp[cyc];
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 71;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.1 + Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 72;
            }
            if (this._host.v > 0)
            {
               this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.iX[this._host.v], this._host.iZ[this._host.v]);
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 3);
               if (this._host.iCarrier[this._host.v] == 0 && this._host.pCarrying[cyc] == 0 && this._host.pPlatform[cyc] <= 8 && this._host.iStacked[this._host.v] == 0 && this._host.pGround[cyc] == this._host.iGround[this._host.v])
               {
                  if (this._host.animTim == 7 || this._host.iBroken[this._host.v] == 0 && this._host.iHeight[this._host.iType[this._host.v]] > 10)
                  {
                     if (this._host.iBroken[this._host.v] > 0)
                     {
                        this._host.range = 10;
                     }
                     else
                     {
                        this._host.range = 5;
                     }
                     if (this._host.InsideItem(this._host.v, this._host.pX[cyc], this._host.pZ[cyc], this._host.range))
                     {
                        var hfw:IHeavyFurnitureWeaponService = this._host.GetHeavyFurniture();
                        if (hfw != null && (hfw.getCarryTier(cyc, this._host.v) == HeavyFurnitureWeaponService.TIER_BLOCKED || hfw.isProjectileLocked(this._host.v)))
                        {
                           this._host.pPickUp[cyc] = 0;
                        }
                        else
                        {
                           this._host.ProduceSound(this._host.sItem, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
                           this._host.ChangeAnim(cyc, 141);
                           this._host.pAnimTim[cyc] = -5;
                           if (this._host.iBroken[this._host.v] > 0)
                           {
                              this._host.pAnimTim[cyc] = -10;
                           }
                           this._host.RockItem(this._host.v, this._host.Rnd(-2, 2), this._host.Rnd(-2, 2));
                           this._host.pCarrying[cyc] = this._host.v;
                           this._host.iCarrier[this._host.v] = cyc;
                           this._host.pPickUp[cyc] = 0;
                        }
                     }
                     else
                     {
                        trace("Not inside item?!");
                     }
                  }
               }
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 73;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.Advance(cyc, this._host.pA[cyc], this._host.pTravel[cyc]);
               this._host.pTravel[cyc] -= this._host.pTravel[cyc] / this._host.s;
            }
         }
         if (this._host.pAnim[cyc] == 141)
         {
            this._host.v = this._host.pCarrying[cyc];
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 0 && this._host.v > 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 45;
               this._host.pTransition[cyc] = 10;
               this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.iX[this._host.v], this._host.iZ[this._host.v]);
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 2);
               if (this._host.AngleDistance(this._host.iA[this._host.v], this._host.tA + this._host.iCarryA[this._host.iType[this._host.v]]) <= 90)
               {
                  this._host.iA[this._host.v] = this._host.PursueAngle(this._host.iA[this._host.v], this._host.tA + this._host.iCarryA[this._host.iType[this._host.v]], 2);
               }
               else
               {
                  this._host.iA[this._host.v] = this._host.PursueAngle(this._host.iA[this._host.v], this._host.tA + this._host.iCarryA[this._host.iType[this._host.v]] + 180, 2);
               }
               this._host.tY = this._host.iCarryHeight[this._host.iType[this._host.v]];
               this._host.range = this._host.iCarryDepth[this._host.iType[this._host.v]];
               this._host.s = 3;
               if (this._host.iBroken[this._host.v] > 0)
               {
                  this._host.tY = this._host.iBrokenHeight[this._host.iType[this._host.v]];
                  this._host.range = this._host.iBrokenDepth[this._host.iType[this._host.v]];
                  this._host.s = 4;
               }
               if (this._host.animTim < -5)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 105;
                  this._host.range *= 1.3;
                  this._host.tY = 8;
                  this._host.s = 3;
               }
               this._host.projectX = this._host.pX[cyc] + this._host.AdvanceX(this._host.tA, this._host.range);
               this._host.projectZ = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.tA, this._host.range);
               this._host.iX[this._host.v] = this._host.SmoothTransition(this._host.iX[this._host.v], this._host.projectX, this._host.s);
               this._host.iZ[this._host.v] = this._host.SmoothTransition(this._host.iZ[this._host.v], this._host.projectZ, this._host.s);
               this._host.tY = this._host.pY[cyc] + this._host.tY * this._host.pScale[cyc];
               if (this._host.animTim >= -5)
               {
                  this._host.iY[this._host.v] = this._host.SmoothTransition(this._host.iY[this._host.v], this._host.tY, 3 - this._host.animTim);
               }
               else
               {
                  this._host.iY[this._host.v] = this._host.SmoothTransition(this._host.iY[this._host.v], this._host.tY, this._host.s);
               }
               if (this._host.iY[this._host.v] > this._host.tY)
               {
                  this._host.iY[this._host.v] = this._host.tY;
               }
               if (Math.abs(this._host.iX[this._host.v] - this._host.projectX) < 1 && Math.abs(this._host.iZ[this._host.v] - this._host.projectZ) < 1 && Math.abs(this._host.iY[this._host.v] - this._host.tY) < 1)
               {
                  if (this._host.AngleDistance(this._host.pA[cyc], this._host.tA) < 5 && (this._host.AngleDistance(this._host.iA[this._host.v], this._host.tA) < 5 || this._host.AngleDistance(this._host.iA[this._host.v], this._host.tA + 180) < 5))
                  {
                     this._host.animTim = 0;
                     this._host.pAnimTim[cyc] = this._host.animTim;
                  }
               }
            }
            if (this._host.animTim >= 0 && this._host.v > 0 && !(this._host.GetHeavyFurniture != null && this._host.GetHeavyFurniture().isRamming(cyc)))
            {
               this._host.pTransition[cyc] = this._host.pBreathe[cyc];
               if (this._host.pAnimTim[cyc] < 10 && this._host.pTransition[cyc] > 20)
               {
                  this._host.pTransition[cyc] = 20;
               }
               if (this._host.pBreatheTim[cyc] <= this._host.pTransition[cyc] / 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 46;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 45;
               }
               if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], 5) == 0)
               {
                  var carryRunning:Boolean = (this._host.pRun[cyc] > 0) || (this._host.pControl[cyc] > 0 && (this._host.keyShift > 0 || this._host.keyR > 0 || this._host.keyZ > 0));
                  this._host.speeder = 0.85 + this._host.pStat[cyc][2] / 120;
                  if (this._host.GetHeavyFurniture != null && this._host.GetHeavyFurniture() != null)
                  {
                     this._host.speeder *= this._host.GetHeavyFurniture().getCarrySpeedMultiplier(cyc, this._host.v);
                     if (carryRunning)
                     {
                        this._host.speeder *= 1.75;
                        this._host.pRun[cyc] = 1;
                     }
                  }
                  if (this._host.pGamepad[cyc] > 0)
                  {
                     this._host.speeder *= this._host.GetAnalog(this._host.pGamepad[cyc]);
                  }
                  this._host.pTravelA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
                  // Face forward naturally while walking/running with furniture, just like carrying a weapon
                  this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc], carryRunning ? 6 : 10);
                  this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.speeder);
                  this._host.animTim = this._host.pWalkTim[cyc];
                  this._host.pTransition[cyc] = Math.round(this._host.speeder * 20);
                  this._host.s = Math.round(this._host.pTransition[cyc] / 2);
                  if (this._host.animTim <= this._host.s)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[9] + 47;
                  }
                  if (this._host.animTim > this._host.s && this._host.animTim <= this._host.s * 2)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[9] + 48;
                  }
                  if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 3)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[9] + 49;
                  }
                  if (this._host.animTim > this._host.s * 3 && this._host.animTim <= this._host.s * 4)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[9] + 50;
                  }
                  if (this._host.animTim >= this._host.s * 4)
                  {
                     this._host.pWalkTim[cyc] = 0;
                  }
                  if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2 || this._host.animTim == this._host.s * 3 || this._host.animTim == this._host.s * 4)
                  {
                     this._host.StepSound(cyc, Math.random() / 4);
                     this._host.RockItem(this._host.v, this._host.Rnd(-2, 2), this._host.Rnd(-2, 2));
                  }
                  this._host.pWalkTim[cyc] += 1;
               }
            }
            if (this._host.iMeasure[this._host.iType[this._host.v]] <= 20)
            {
               this._host.limb = 10;
               this._host.pLimbFrame[cyc][this._host.limb] = this._host.animID[9] + 51;
               this._host.pLimbTransition[cyc][this._host.limb] = this._host.pTransition[cyc];
               this._host.limb = 13;
               this._host.pLimbFrame[cyc][this._host.limb] = this._host.animID[9] + 51;
               this._host.pLimbTransition[cyc][this._host.limb] = this._host.pTransition[cyc];
            }
            if (this._host.v == 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAnimTim[cyc] = -3;
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 142)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 29;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 79;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 8;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
               this._host.pPickUp[cyc] = 0;
            }
            this._host.v = this._host.pPickUp[cyc];
            if (this._host.v > 0)
            {
               if (this._host.iStacked[this._host.v] > 0)
               {
                  this._host.v = this._host.iStacked[this._host.v];
                  this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.iX[this._host.v], this._host.iZ[this._host.v]);
                  this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 3);
                  if (this._host.animTim < this._host.s * 2)
                  {
                     this._host.Advance(cyc, this._host.tA, 1);
                  }
               }
            }
         }
         if (this._host.pAnim[cyc] == 143)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 71;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 3)
            {
               this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
            }
            if (this._host.animTim >= 3 && this._host.animTim <= 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 72;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 6)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= 7)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 8;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 10)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 144)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 1)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 105;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 8;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 5)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
      }

      public function LoadWeapons():void
      {
         var newWeapon:int = 0;
         if (this._host.no_weaps > 100 - this._host.no_plays)
         {
            this._host.no_weaps = 100 - this._host.no_plays;
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_weaptypes; this._host.weapMould[this._host.cyc] = 0, ++this._host.cyc)
         {
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_weaps; this._host.LoadWeapon(this._host.cyc, 0), ++this._host.cyc)
         {
         }
         newWeapon = 0;
         this._host.matchTrophy = 0;
         this._host.matchTeamTrophy = 0;
         if (this._host.matchPreset != 27)
         {
            if (this._host.matchReward >= 1 && this._host.matchReward <= 3)
            {
               newWeapon = this._host.matchReward;
            }
         }
         if (this._host.matchReward == 4)
         {
            newWeapon = 12;
         }
         if (this._host.matchReward == 10)
         {
            newWeapon = 14;
         }
         if (newWeapon > 0)
         {
            this._host.no_weaps += 1;
            this._host.LoadWeapon(this._host.no_weaps, newWeapon);
            this._host.matchTrophy = this._host.no_weaps;
         }
         if (this._host.matchReward >= 3 && this._host.matchReward <= 4 && this._host.matchTeams > 0)
         {
            this._host.no_weaps += 1;
            this._host.LoadWeapon(this._host.no_weaps, newWeapon);
            this._host.matchTeamTrophy = this._host.no_weaps;
         }
         if (this._host.matchStartPromo > 0)
         {
            this._host.CastActors(this._host.matchStartPromo);
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
         {
            this._host.char = this._host.pChar[this._host.cyc];
            newWeapon = 0;
            if (this._host.pRole[this._host.cyc] != 3 || this._host.matchStartPromo >= 202 && this._host.matchStartPromo <= 204)
            {
               if (this._host.arenaCrowd > 0 && this._host.gamTutorial == 0 && this._host.matchStartPromo > 0 && this._host.matchStartPromo != 207 && this._host.matchStartPromo != 239 && this._host.matchStartPromo != 240 && this._host.matchStartPromo != 241 && this._host.matchStartPromo != 242)
               {
                  if (this._host.FindActor(this._host.cyc) > 0)
                  {
                     newWeapon = 4;
                  }
                  else
                  {
                     trace("P" + this._host.cyc + " not cast in promo");
                  }
               }
               if (this._host.charProp[this._host.char] > 0)
               {
                  newWeapon = int(this._host.charProp[this._host.char]);
               }
               if (this._host.matchPreset != 27)
               {
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][1] && this._host.matchReward != 1 && this._host.charFed[this._host.char] == 1)
                  {
                     newWeapon = 1;
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 1;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][2] && this._host.matchReward != 2 && this._host.charFed[this._host.char] == 1)
                  {
                     if (newWeapon != 1)
                     {
                        newWeapon = 2;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 2;
                     }
                  }
                  if ((this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][3] || this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][4]) && this._host.charFed[this._host.char] == 1)
                  {
                     if (newWeapon != 1 && newWeapon != 2 || this._host.matchTeams > 0)
                     {
                        newWeapon = 3;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams > 0 && this._host.no_wrestlers == 4 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 3;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][1] && this._host.matchReward != 1 && this._host.charFed[this._host.char] == 2)
                  {
                     newWeapon = 27;
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == 2)
                     {
                        this._host.matchReward = 1;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][2] && this._host.matchReward != 2 && this._host.charFed[this._host.char] == 2)
                  {
                     if (newWeapon != 27)
                     {
                        newWeapon = 28;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 2;
                     }
                  }
                  if ((this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][3] || this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][4]) && this._host.charFed[this._host.char] == 2)
                  {
                     if (newWeapon != 27 && newWeapon != 28 || this._host.matchTeams > 0)
                     {
                        newWeapon = 29;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams > 0 && this._host.no_wrestlers == 4 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 3;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][1] && this._host.matchReward != 1 && this._host.charFed[this._host.char] == 3)
                  {
                     newWeapon = 30;
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 1;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][2] && this._host.matchReward != 2 && this._host.charFed[this._host.char] == 3)
                  {
                     if (newWeapon != 30)
                     {
                        newWeapon = 31;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 2;
                     }
                  }
                  if ((this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][3] || this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][4]) && this._host.charFed[this._host.char] == 3)
                  {
                     if (newWeapon != 30 && newWeapon != 31 || this._host.matchTeams > 0)
                     {
                        newWeapon = 32;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams > 0 && this._host.no_wrestlers == 4 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 3;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][1] && this._host.matchReward != 1 && this._host.charFed[this._host.char] == 4)
                  {
                     newWeapon = 33;
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 1;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][2] && this._host.matchReward != 2 && this._host.charFed[this._host.char] == 4)
                  {
                     if (newWeapon != 33)
                     {
                        newWeapon = 34;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 2;
                     }
                  }
                  if ((this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][3] || this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][4]) && this._host.charFed[this._host.char] == 4)
                  {
                     if (newWeapon != 33 && newWeapon != 34 || this._host.matchTeams > 0)
                     {
                        newWeapon = 35;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams > 0 && this._host.no_wrestlers == 4 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 3;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][1] && this._host.matchReward != 1 && this._host.charFed[this._host.char] == 5)
                  {
                     newWeapon = 36;
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 1;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][2] && this._host.matchReward != 2 && this._host.charFed[this._host.char] == 5)
                  {
                     if (newWeapon != 36)
                     {
                        newWeapon = 37;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 2;
                     }
                  }
                  if ((this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][3] || this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][4]) && this._host.charFed[this._host.char] == 5)
                  {
                     if (newWeapon != 36 && newWeapon != 37 || this._host.matchTeams > 0)
                     {
                        newWeapon = 38;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams > 0 && this._host.no_wrestlers == 4 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 3;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][1] && this._host.matchReward != 1 && this._host.charFed[this._host.char] == 6)
                  {
                     newWeapon = 39;
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 1;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][2] && this._host.matchReward != 2 && this._host.charFed[this._host.char] == 6)
                  {
                     if (newWeapon != 39)
                     {
                        newWeapon = 40;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 2;
                     }
                  }
                  if ((this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][3] || this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][4]) && this._host.charFed[this._host.char] == 6)
                  {
                     if (newWeapon != 39 && newWeapon != 40 || this._host.matchTeams > 0)
                     {
                        newWeapon = 41;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams > 0 && this._host.no_wrestlers == 4 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 3;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][1] && this._host.matchReward != 1 && this._host.charFed[this._host.char] == 9)
                  {
                     newWeapon = 42;
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 1;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][2] && this._host.matchReward != 2 && this._host.charFed[this._host.char] == 9)
                  {
                     if (newWeapon != 42)
                     {
                        newWeapon = 43;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 2;
                     }
                  }
                  if ((this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][3] || this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][4]) && this._host.charFed[this._host.char] == 9)
                  {
                     if (newWeapon != 42 && newWeapon != 43 || this._host.matchTeams > 0)
                     {
                        newWeapon = 44;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams > 0 && this._host.no_wrestlers == 4 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 3;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][1] && this._host.matchReward != 1 && this._host.charFed[this._host.char] == 10)
                  {
                     newWeapon = 45;
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 1;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][2] && this._host.matchReward != 2 && this._host.charFed[this._host.char] == 10)
                  {
                     if (newWeapon != 45)
                     {
                        newWeapon = 46;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 2;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][1] && this._host.matchReward != 1 && this._host.charFed[this._host.char] == 11)
                  {
                     newWeapon = 47;
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 1;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][2] && this._host.matchReward != 2 && this._host.charFed[this._host.char] == 11)
                  {
                     if (newWeapon != 47)
                     {
                        newWeapon = 48;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 2;
                     }
                  }
                  if ((this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][3] || this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][4]) && this._host.charFed[this._host.char] == 11)
                  {
                     if (newWeapon != 47 && newWeapon != 48 || this._host.matchTeams > 0)
                     {
                        newWeapon = 49;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams > 0 && this._host.no_wrestlers == 4 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 3;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][1] && this._host.matchReward != 1 && this._host.charFed[this._host.char] == 12)
                  {
                     newWeapon = 50;
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 1;
                     }
                  }
                  if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][2] && this._host.matchReward != 2 && this._host.charFed[this._host.char] == 12)
                  {
                     if (newWeapon != 50)
                     {
                        newWeapon = 51;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams <= 0 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 2;
                     }
                  }
                  if ((this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][3] || this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][4]) && this._host.charFed[this._host.char] == 12)
                  {
                     if (newWeapon != 50 && newWeapon != 51 || this._host.matchTeams > 0)
                     {
                        newWeapon = 52;
                     }
                     if (this._host.matchReward == 0 && this._host.matchTeams > 0 && this._host.no_wrestlers == 4 && this._host.cyc <= this._host.no_wrestlers && this._host.charFed[this._host.char] == this._host.fed)
                     {
                        this._host.matchReward = 3;
                     }
                  }
               }
               if (this._host.matchStartPromo == 238 && this._host.charProp[this._host.char] > 0)
               {
                  newWeapon = int(this._host.charProp[this._host.char]);
               }
            }
            if (newWeapon > 0)
            {
               this._host.no_weaps += 1;
               this._host.LoadWeapon(this._host.no_weaps, newWeapon);
               if (this._host.matchReward == 3 && newWeapon == 3 && this._host.matchTrophy > 0 && this._host.matchTeamTrophy == 0)
               {
                  this._host.matchTeamTrophy = this._host.no_weaps;
               }
               if (this._host.matchReward >= 1 && this._host.matchReward <= 3 && newWeapon >= 1 && newWeapon <= 3 && newWeapon >= 27 && newWeapon <= 44 && this._host.matchTrophy == 0)
               {
                  this._host.matchTrophy = this._host.no_weaps;
               }
               this._host.weapHolder[this._host.no_weaps] = this._host.cyc;
               this._host.weapStacked[this._host.no_weaps] = 0;
               if (this._host.weapHold[this._host.weapType[this._host.no_weaps]] == -1)
               {
                  this._host.weapWear[this._host.no_weaps] = this._host.Rnd(0, 2);
               }
               trace("Adding weapon " + this._host.no_weaps + " (" + this._host.weapName[this._host.weapType[this._host.no_weaps]] + ") for P" + this._host.cyc);
            }
         }
      }

      public function LoadWeapon(cyc:int, specify:int):void
      {
         if (specify > 0)
         {
            this._host.weapType[cyc] = specify;
         }
         else
         {
            this._host.weapType[cyc] = this._host.Rnd(4, 26);
            if (this._host.Rnd(0, 5) == 0 || cyc == 1 && this._host.Rnd(0, 1) == 0)
            {
               this._host.weapType[cyc] = 6;
            }
            if (cyc == 2 && this._host.Rnd(0, 1) == 0)
            {
               this._host.weapType[cyc] = 7;
            }
            if (cyc == 3 && this._host.Rnd(0, 1) == 0)
            {
               this._host.weapType[cyc] = 20;
            }
            if (this._host.matchReward == -1)
            {
               if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
               {
                  this._host.weapType[cyc] = 14;
               }
            }
            if (this._host.fed == 1)
            {
               if (this._host.matchReward == 1 && this._host.FindInCast(this._host.fedChamp[this._host.fed][1]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 1;
                  }
               }
               if (this._host.matchReward == 2 && this._host.FindInCast(this._host.fedChamp[this._host.fed][2]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 2;
                  }
               }
               if (this._host.matchReward == 3 && this._host.FindInCast(this._host.fedChamp[this._host.fed][3]) > 0 || this._host.FindInCast(this._host.fedChamp[this._host.fed][4]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 3;
                  }
               }
            }
            if (this._host.fed == 2)
            {
               if (this._host.matchReward == 1 && this._host.FindInCast(this._host.fedChamp[this._host.fed][1]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 27;
                  }
               }
               if (this._host.matchReward == 2 && this._host.FindInCast(this._host.fedChamp[this._host.fed][2]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 28;
                  }
               }
               if (this._host.matchReward == 3 && this._host.FindInCast(this._host.fedChamp[this._host.fed][3]) > 0 || this._host.FindInCast(this._host.fedChamp[this._host.fed][4]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 29;
                  }
               }
            }
            if (this._host.fed == 3)
            {
               if (this._host.matchReward == 1 && this._host.FindInCast(this._host.fedChamp[this._host.fed][1]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 30;
                  }
               }
               if (this._host.matchReward == 2 && this._host.FindInCast(this._host.fedChamp[this._host.fed][2]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 31;
                  }
               }
               if (this._host.matchReward == 3 && this._host.FindInCast(this._host.fedChamp[this._host.fed][3]) > 0 || this._host.FindInCast(this._host.fedChamp[this._host.fed][4]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 32;
                  }
               }
            }
            if (this._host.fed == 4)
            {
               if (this._host.matchReward == 1 && this._host.FindInCast(this._host.fedChamp[this._host.fed][1]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 33;
                  }
               }
               if (this._host.matchReward == 2 && this._host.FindInCast(this._host.fedChamp[this._host.fed][2]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 34;
                  }
               }
               if (this._host.matchReward == 3 && this._host.FindInCast(this._host.fedChamp[this._host.fed][3]) > 0 || this._host.FindInCast(this._host.fedChamp[this._host.fed][4]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 35;
                  }
               }
            }
            if (this._host.fed == 5)
            {
               if (this._host.matchReward == 1 && this._host.FindInCast(this._host.fedChamp[this._host.fed][1]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 36;
                  }
               }
               if (this._host.matchReward == 2 && this._host.FindInCast(this._host.fedChamp[this._host.fed][2]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 37;
                  }
               }
               if (this._host.matchReward == 3 && this._host.FindInCast(this._host.fedChamp[this._host.fed][3]) > 0 || this._host.FindInCast(this._host.fedChamp[this._host.fed][4]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 38;
                  }
               }
            }
            if (this._host.fed == 6)
            {
               if (this._host.matchReward == 1 && this._host.FindInCast(this._host.fedChamp[this._host.fed][1]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 39;
                  }
               }
               if (this._host.matchReward == 2 && this._host.FindInCast(this._host.fedChamp[this._host.fed][2]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 40;
                  }
               }
               if (this._host.matchReward == 3 && this._host.FindInCast(this._host.fedChamp[this._host.fed][3]) > 0 || this._host.FindInCast(this._host.fedChamp[this._host.fed][4]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 41;
                  }
               }
            }
            if (this._host.fed == 9)
            {
               if (this._host.matchReward == 1 && this._host.FindInCast(this._host.fedChamp[this._host.fed][1]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 42;
                  }
               }
               if (this._host.matchReward == 2 && this._host.FindInCast(this._host.fedChamp[this._host.fed][2]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 43;
                  }
               }
               if (this._host.matchReward == 3 && this._host.FindInCast(this._host.fedChamp[this._host.fed][3]) > 0 || this._host.FindInCast(this._host.fedChamp[this._host.fed][4]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 44;
                  }
               }
            }
            if (this._host.fed == 10)
            {
               if (this._host.matchReward == 1 && this._host.FindInCast(this._host.fedChamp[this._host.fed][1]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 45;
                  }
               }
               if (this._host.matchReward == 2 && this._host.FindInCast(this._host.fedChamp[this._host.fed][2]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 46;
                  }
               }
               if (this._host.matchReward == 3 && this._host.FindInCast(this._host.fedChamp[this._host.fed][3]) > 0 || this._host.FindInCast(this._host.fedChamp[this._host.fed][4]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 46;
                  }
               }
            }
            if (this._host.fed == 11)
            {
               if (this._host.matchReward == 1 && this._host.FindInCast(this._host.fedChamp[this._host.fed][1]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 47;
                  }
               }
               if (this._host.matchReward == 2 && this._host.FindInCast(this._host.fedChamp[this._host.fed][2]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 48;
                  }
               }
               if (this._host.matchReward == 3 && this._host.FindInCast(this._host.fedChamp[this._host.fed][3]) > 0 || this._host.FindInCast(this._host.fedChamp[this._host.fed][4]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 49;
                  }
               }
            }
            if (this._host.fed == 12)
            {
               if (this._host.matchReward == 1 && this._host.FindInCast(this._host.fedChamp[this._host.fed][1]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 50;
                  }
               }
               if (this._host.matchReward == 2 && this._host.FindInCast(this._host.fedChamp[this._host.fed][2]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 51;
                  }
               }
               if (this._host.matchReward == 3 && this._host.FindInCast(this._host.fedChamp[this._host.fed][3]) > 0 || this._host.FindInCast(this._host.fedChamp[this._host.fed][4]) > 0)
               {
                  if (cyc == 4 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
                  {
                     this._host.weapType[cyc] = 52;
                  }
               }
            }
            if (cyc == 5 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
            {
               this._host.weapType[cyc] = 21;
            }
            if (cyc == 6 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
            {
               this._host.weapType[cyc] = 21;
            }
            if (cyc == 7 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
            {
               this._host.weapType[cyc] = 21;
            }
            if (cyc == 8 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
            {
               this._host.weapType[cyc] = 21;
            }
            if (cyc == 9 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
            {
               this._host.weapType[cyc] = 21;
            }
            if (cyc == 10 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
            {
               this._host.weapType[cyc] = 21;
            }
            if (cyc == 11 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
            {
               this._host.weapType[cyc] = 21;
            }
            if (cyc == 12 && this._host.matchGimmick >= 0 && this._host.matchPreset == 27)
            {
               this._host.weapType[cyc] = 21;
            }
            if (this._host.weapSelection > 0)
            {
               this._host.weapType[cyc] = this._host.weapSelection;
            }
         }
         if (this._host.matchPreset == 27)
         {
            if (this._host.matchReward >= 1 && this._host.matchReward <= 3 && this._host.matchTrophy >= 0)
            {
               if (this._host.weapType[cyc] >= 1 && this._host.weapType[cyc] <= 3 || this._host.weapType[cyc] >= 27 && this._host.weapType[cyc] <= 52 || this._host.weapType[cyc] == 14)
               {
                  this._host.matchTrophy = this._host.weapType[cyc];
               }
            }
         }
         if (this._host.weapMould[this._host.weapType[cyc]] == 0)
         {
            this._host.weapModel[cyc] = this._host.scene.addChildFromFile("items/weapons/" + this._host.weapFile[this._host.weapType[cyc]] + ".zf3d");
            this._host.weapMould[this._host.weapType[cyc]] = cyc;
         }
         this._host.rangeX = 114;
         this._host.rangeZ = 114;
         if (this._host.ringShape == 4)
         {
            this._host.rangeX += 76;
         }
         if (this._host.arenaShape == 0)
         {
            this._host.rangeX = this._host.arenaWidth;
            this._host.rangeZ = this._host.arenaDepth;
         }
         do
         {
            this._host.weapX[cyc] = this._host.Rnd(-this._host.rangeX, this._host.rangeX);
            this._host.weapZ[cyc] = this._host.Rnd(-this._host.rangeZ, this._host.rangeZ);
            this._host.satisfied = 1;
            if (this._host.ringShape > 0)
            {
               if (this._host.weapLayout == 1 && Boolean(this._host.InsideRing(this._host.weapX[cyc], this._host.weapZ[cyc], -5)))
               {
                  this._host.satisfied = 0;
               }
               if (this._host.weapLayout == 2 && this._host.InsideRing(this._host.weapX[cyc], this._host.weapZ[cyc], -5) == 0)
               {
                  this._host.satisfied = 0;
               }
            }
            if (this._host.arenaShape == -1 && this._host.ringShape == 0)
            {
               if (this._host.InsideBlock(1, this._host.weapX[cyc], this._host.weapZ[cyc], 0))
               {
                  this._host.satisfied = 0;
               }
            }
         }
         while (this._host.satisfied == 0);

         if (this._host.InsideRing(this._host.weapX[cyc], this._host.weapZ[cyc], -5))
         {
            this._host.weapGround[cyc] = this._host.ringGround;
         }
         else
         {
            this._host.weapGround[cyc] = this._host.arenaGround;
         }
         if (this._host.matchReward == -1)
         {
            if (this._host.matchPreset == 27 && this._host.matchGimmick >= 0 && this._host.cyc == 4 && this._host.weapType[cyc] == 14)
            {
               this._host.weapGround[cyc] = 110;
               this._host.weapX[cyc] = 0;
               this._host.weapZ[cyc] = 0;
               this._host.weapA[cyc] = 90;
               this._host.weapTurn[cyc] = 5;
            }
         }
         if (this._host.matchReward >= 1 && this._host.matchReward <= 3)
         {
            if (this._host.FindInCast(this._host.fedChamp[this._host.fed][1]) > 0 || this._host.FindInCast(this._host.fedChamp[this._host.fed][2]) > 0 || this._host.FindInCast(this._host.fedChamp[this._host.fed][3]) > 0 || this._host.FindInCast(this._host.fedChamp[this._host.fed][4]) > 0)
            {
               if (this._host.matchPreset == 27 && this._host.matchGimmick >= 0 && this._host.cyc == 4)
               {
                  if (this._host.weapType[cyc] >= 1 && this._host.weapType[cyc] <= 3 || this._host.weapType[cyc] >= 27 && this._host.weapType[cyc] <= 52)
                  {
                     this._host.weapGround[cyc] = 105;
                     this._host.weapA[cyc] = -90;
                     this._host.weapX[cyc] = 0;
                     this._host.weapZ[cyc] = 0;
                  }
               }
            }
         }
         this._host.weapY[cyc] = this._host.weapGround[cyc];
         this._host.weapOldX[cyc] = 0;
         this._host.weapOldY[cyc] = 0;
         this._host.weapOldZ[cyc] = 0;
         this._host.weapA[cyc] = this._host.Rnd(0, 359);
         this._host.weapOldA[cyc] = -1;
         this._host.weapStacked[cyc] = 0;
         this._host.weapHolder[cyc] = 0;
         this._host.weapWear[cyc] = 0;
         if (this._host.no_items > 0 && specify == 0)
         {
            this._host.v = this._host.Rnd(1, this._host.no_items * 10);
            if (this._host.v <= this._host.no_items)
            {
               if (this._host.iType[this._host.v] != 2 && this._host.iStacked[this._host.v] == 0)
               {
                  this._host.weapStacked[cyc] = this._host.v;
                  this._host.weapX[cyc] = this._host.iX[this._host.v];
                  this._host.weapZ[cyc] = this._host.iZ[this._host.v];
                  this._host.weapY[cyc] = this._host.iY[this._host.v] + this._host.iHeight[this._host.iType[this._host.v]];
                  this._host.weapGround[cyc] = this._host.iGround[this._host.v];
               }
            }
         }
         this._host.weapAnim[cyc] = 0;
         this._host.weapAnimTim[cyc] = 0;
         this._host.weapFrame[cyc] = 0;
         this._host.weapOldFrame[cyc] = -1;
         this._host.weapGravity[cyc] = 0;
         this._host.weapTravel[cyc] = 0;
         this._host.weapTravelA[cyc] = 0;
         this._host.weapTurn[cyc] = 0;
         this._host.weapRockX[cyc] = 0;
         this._host.weapRockTX[cyc] = 0;
         this._host.weapRockSpeedX[cyc] = 0;
         this._host.weapRockZ[cyc] = 0;
         this._host.weapRockTZ[cyc] = 0;
         this._host.weapRockSpeedZ[cyc] = 0;
         this._host.weapFire[cyc] = 0;
      }

      public function SetupWeapons():void
      {
         var transparent:int = 0;
         this._host.iCarrier[0] = 0;
         this._host.iRider[0] = 0;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_weaps; ++this._host.cyc)
         {
            trace("Setting up weapon " + this._host.cyc + " of " + this._host.no_weaps);
            if (this._host.weapMould[this._host.weapType[this._host.cyc]] != this._host.cyc)
            {
               this._host.weapModel[this._host.cyc] = this._host.weapModel[this._host.weapMould[this._host.weapType[this._host.cyc]]].clone() as Pivot3D;
            }
            this._host.scene.addChild(this._host.weapModel[this._host.cyc]);
            this._host.weapModel[this._host.cyc].setScale(0.45, 0.45, 0.45);
            this._host.weapModel[this._host.cyc].setShadowsProperties(false, true, true);
            if (this._host.weapTexture[this._host.weapType[this._host.cyc]] != null)
            {
               transparent = 0;
               if (this._host.weapType[this._host.cyc] == 6)
               {
                  transparent = 1;
               }
               this._host.ApplyTexture(this._host.weapModel[this._host.cyc], this._host.weapTexture[this._host.weapType[this._host.cyc]], transparent);
               if (transparent > 0)
               {
                  this._host.weapModel[this._host.cyc].setLayer(100 + this._host.cyc);
               }
            }
            if (this._host.weapType[this._host.cyc] == 19)
            {
               this._host.material = new Shader3D();
               this._host.material.filters.push(new TextureMapFilter(new Texture3D("arenas/cages/cage01.png")));
               this._host.material.transparent = true;
               this._host.material.build();
               this._host.weapModel[this._host.cyc].setMaterial(this._host.material);
               this._host.weapModel[this._host.cyc].setLayer(100 + this._host.cyc);
            }
            this._host.v = this._host.weapHolder[this._host.cyc];
            if (this._host.v > 0)
            {
               trace("Binding weapon " + this._host.cyc + " to P" + this._host.v);
               this._host.weapModel[this._host.cyc].parent = this._host.pModel[this._host.v].getChildByName(this._host.limbName[10]);
               if (this._host.weapWear[this._host.cyc] > 0)
               {
                  this._host.weapModel[this._host.cyc].parent = this._host.pModel[this._host.v].getChildByName(this._host.limbName[2]);
               }
               this._host.weapModel[this._host.cyc].setScale(7, 7, 7);
               this._host.pHolding[this._host.v] = this._host.cyc;
            }
         }
         this._host.WeaponCycle();
      }

      public function WeaponCycle():void
      {
         var weight:Number = NaN;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_weaps; ++this._host.cyc)
         {
            if (this._host.weapHolder[this._host.cyc] == 0 && this._host.weapTravel[this._host.cyc] > 0)
            {
               this._host.weapX[this._host.cyc] += this._host.AdvanceX(this._host.weapTravelA[this._host.cyc], this._host.weapTravel[this._host.cyc]);
               this._host.weapZ[this._host.cyc] += this._host.AdvanceZ(this._host.weapTravelA[this._host.cyc], this._host.weapTravel[this._host.cyc]);
               if (this._host.weapTravel[this._host.cyc] <= 0.01)
               {
                  this._host.weapTravel[this._host.cyc] = 0;
               }
               this._host.weapA[this._host.cyc] += this._host.weapTurn[this._host.cyc];
               if (this._host.weapTurn[this._host.cyc] != 0)
               {
                  this._host.weapTurn[this._host.cyc] = this._host.SmoothTransition(this._host.weapTurn[this._host.cyc], 0, 10);
               }
            }
            if (this._host.weapHolder[this._host.cyc] == 0 && this._host.weapStacked[this._host.cyc] == 0)
            {
               if (this._host.weapX[this._host.cyc] != this._host.weapOldX[this._host.cyc] || this._host.weapZ[this._host.cyc] != this._host.weapOldZ[this._host.cyc])
               {
                  this._host.weapGround[this._host.cyc] = this._host.arenaGround;
                  if (this._host.weapY[this._host.cyc] >= this._host.ringGround)
                  {
                     if (this._host.InsideRing(this._host.weapX[this._host.cyc], this._host.weapZ[this._host.cyc], -5))
                     {
                        this._host.weapGround[this._host.cyc] = this._host.ringGround;
                     }
                  }
                  if (this._host.no_items > 0 && this._host.weapY[this._host.cyc] > this._host.weapGround[this._host.cyc])
                  {
                     for (this._host.v = 1; this._host.v <= this._host.no_items; ++this._host.v)
                     {
                        if (this._host.iBroken[this._host.v] == 0)
                        {
                           if (this._host.weapY[this._host.cyc] > this._host.iY[this._host.v] + this._host.iHeight[this._host.iType[this._host.v]])
                           {
                              if (this._host.weapStacked[this._host.cyc] == 0 || this._host.iY[this._host.v] > this._host.iY[this._host.weapStacked[this._host.cyc]])
                              {
                                 if (this._host.InsideItem(this._host.v, this._host.weapX[this._host.cyc], this._host.weapZ[this._host.cyc], 0))
                                 {
                                    this._host.weapStacked[this._host.cyc] = this._host.v;
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
            this._host.v = this._host.weapStacked[this._host.cyc];
            if (this._host.v > 0 && this._host.weapHolder[this._host.cyc] == 0)
            {
               this._host.weapGround[this._host.cyc] = this._host.iY[this._host.v] + this._host.iHeight[this._host.iType[this._host.v]];
               if (this._host.iBroken[this._host.v] > 0 || this._host.iCarrier[this._host.v] > 0)
               {
                  this._host.weapStacked[this._host.cyc] = 0;
                  this._host.weapGround[this._host.cyc] = this._host.iGround[this._host.v];
               }
               if (this._host.weapX[this._host.cyc] != this._host.weapOldX[this._host.cyc] || this._host.weapZ[this._host.cyc] != this._host.weapOldZ[this._host.cyc])
               {
                  if (this._host.InsideItem(this._host.v, this._host.weapX[this._host.cyc], this._host.weapZ[this._host.cyc], 0) == 0)
                  {
                     this._host.weapStacked[this._host.cyc] = 0;
                     this._host.weapGround[this._host.cyc] = this._host.iGround[this._host.v];
                  }
               }
            }
            if (this._host.weapHolder[this._host.cyc] == 0)
            {
               weight = Number(this._host.weapWeight[this._host.weapType[this._host.cyc]]);
               if (this._host.weapY[this._host.cyc] > this._host.weapGround[this._host.cyc] + weight / 2)
               {
                  this._host.weapGravity[this._host.cyc] -= weight;
               }
               this._host.weapY[this._host.cyc] += this._host.weapGravity[this._host.cyc];
               if (this._host.weapY[this._host.cyc] <= this._host.weapGround[this._host.cyc])
               {
                  this._host.weapY[this._host.cyc] = this._host.weapGround[this._host.cyc];
                  if (this._host.weapGravity[this._host.cyc] < 0)
                  {
                     this._host.ProduceSound(this._host.weapSound[this._host.weapType[this._host.cyc]], this._host.weapX[this._host.cyc], this._host.weapZ[this._host.cyc], Math.abs(this._host.weapGravity[this._host.cyc]) / 10);
                     this._host.weapGravity[this._host.cyc] = Math.abs(this._host.weapGravity[this._host.cyc]) / 2;
                     if (this._host.weapGravity[this._host.cyc] < weight / 2)
                     {
                        this._host.weapGravity[this._host.cyc] = 0;
                        this._host.weapTravel[this._host.cyc] = 0;
                     }
                     this._host.weapTravel[this._host.cyc] *= 0.75;
                     this._host.weapTravelA[this._host.cyc] += this._host.Rnd(-25, 25);
                     this._host.weapTurn[this._host.cyc] = this._host.Rnd(-5, 5);
                     this._host.RockWeapon(this._host.cyc, this._host.Rnd(-5, 5), this._host.Rnd(-5, 5));
                  }
               }
               if (this._host.weapY[this._host.cyc] == this._host.weapOldY[this._host.cyc] && this._host.weapTravel[this._host.cyc] > 0)
               {
                  this._host.weapTravel[this._host.cyc] *= 0.9;
               }
            }
            if (this._host.weapHolder[this._host.cyc] == 0 && this._host.weapTravel[this._host.cyc] > 0)
            {
               if (this._host.weapX[this._host.cyc] != this._host.weapOldX[this._host.cyc] || this._host.weapZ[this._host.cyc] != this._host.weapOldZ[this._host.cyc])
               {
                  this._host.WeaponBlocks(this._host.cyc);
               }
            }
            if (this._host.weapHolder[this._host.cyc] == 0 && this._host.weapRockX[this._host.cyc] != this._host.weapRockTX[this._host.cyc] && this._host.weapRockSpeedX[this._host.cyc] != 0)
            {
               this._host.weapRockX[this._host.cyc] += this._host.weapRockSpeedX[this._host.cyc];
               if (this._host.weapRockSpeedX[this._host.cyc] > 0 && this._host.weapRockX[this._host.cyc] >= this._host.weapRockTX[this._host.cyc] || this._host.weapRockSpeedX[this._host.cyc] < 0 && this._host.weapRockX[this._host.cyc] <= this._host.weapRockTX[this._host.cyc])
               {
                  if (this._host.weapRockTX[this._host.cyc] == 0)
                  {
                     this._host.weapRockX[this._host.cyc] = 0;
                  }
                  else
                  {
                     this._host.weapRockTX[this._host.cyc] = -this._host.weapRockTX[this._host.cyc] / 2;
                  }
                  if (this._host.weapRockTX[this._host.cyc] >= -0.1 && this._host.weapRockTX[this._host.cyc] <= 0.1)
                  {
                     this._host.weapRockTX[this._host.cyc] = 0;
                  }
                  this._host.weapRockSpeedX[this._host.cyc] = (this._host.weapRockTX[this._host.cyc] - this._host.weapRockX[this._host.cyc]) / 4;
               }
            }
            if (this._host.weapHolder[this._host.cyc] == 0 && this._host.weapRockZ[this._host.cyc] != this._host.weapRockTZ[this._host.cyc] && this._host.weapRockSpeedZ[this._host.cyc] != 0)
            {
               this._host.weapRockZ[this._host.cyc] += this._host.weapRockSpeedZ[this._host.cyc];
               if (this._host.weapRockSpeedZ[this._host.cyc] > 0 && this._host.weapRockZ[this._host.cyc] >= this._host.weapRockTZ[this._host.cyc] || this._host.weapRockSpeedZ[this._host.cyc] < 0 && this._host.weapRockZ[this._host.cyc] <= this._host.weapRockTZ[this._host.cyc])
               {
                  if (this._host.weapRockTZ[this._host.cyc] == 0)
                  {
                     this._host.weapRockZ[this._host.cyc] = 0;
                  }
                  else
                  {
                     this._host.weapRockTZ[this._host.cyc] = -this._host.weapRockTZ[this._host.cyc] / 2;
                  }
                  if (this._host.weapRockTZ[this._host.cyc] >= -0.1 && this._host.weapRockTZ[this._host.cyc] <= 0.1)
                  {
                     this._host.weapRockTZ[this._host.cyc] = 0;
                  }
                  this._host.weapRockSpeedZ[this._host.cyc] = (this._host.weapRockTZ[this._host.cyc] - this._host.weapRockZ[this._host.cyc]) / 4;
               }
            }
            this._host.v = this._host.weapHolder[this._host.cyc];
            if (this._host.v > 0)
            {
               if (this._host.weapFrame[this._host.cyc] == 0 || this._host.weapFrame[this._host.cyc] >= 11 && this._host.weapWear[this._host.cyc] == 0)
               {
                  this._host.weapFrame[this._host.cyc] = 1;
               }
               if (this._host.weapHold[this._host.weapType[this._host.cyc]] == -1 && this._host.weapWear[this._host.cyc] == 0)
               {
                  if (this._host.weapFrame[this._host.cyc] != 1 && this._host.Rnd(0, 5) == 0 || this._host.Rnd(0, 25) == 0)
                  {
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        this._host.weapFrame[this._host.cyc] = this._host.Rnd(2, 4);
                     }
                     else
                     {
                        this._host.weapFrame[this._host.cyc] = this._host.Rnd(5, 10);
                     }
                  }
               }
               if (this._host.weapWear[this._host.cyc] == 1)
               {
                  this._host.weapFrame[this._host.cyc] = 10 + this._host.pBuild[this._host.v];
               }
               if (this._host.weapWear[this._host.cyc] == 2)
               {
                  this._host.weapFrame[this._host.cyc] = 20 + this._host.pBuild[this._host.v];
               }
               this._host.BindWeapon(this._host.v, this._host.cyc);
            }
            else
            {
               this._host.weapFrame[this._host.cyc] = 0;
               if (this._host.matchPreset == 27)
               {
                  if (this._host.weapType[this._host.cyc] >= 1 && this._host.weapType[this._host.cyc] <= 3 || this._host.weapType[this._host.cyc] >= 27 && this._host.weapType[this._host.cyc] <= 52)
                  {
                     this._host.weapFrame[this._host.cyc] = 23;
                     this._host.weapFrame[this._host.cyc] = 23;
                  }
               }
            }
            if (this._host.weapFrame[this._host.cyc] != this._host.weapOldFrame[this._host.cyc])
            {
               this._host.t = 1;
               if (this._host.v > 0 && this._host.weapHold[this._host.weapType[this._host.cyc]] == -1 && this._host.weapFrame[this._host.cyc] >= 2 && this._host.weapFrame[this._host.cyc] <= 10)
               {
                  this._host.t = 10;
                  this._host.anim = this._host.pAnim[this._host.v];
                  if (this._host.anim == 0 || this._host.anim == 25 || this._host.anim == 80 || this._host.anim == 90 || this._host.anim == 91 || this._host.anim == 93 || this._host.anim == 96 || this._host.anim == 100 || this._host.anim == 101 || this._host.anim == 501)
                  {
                     this._host.t = 100;
                  }
                  if (this._host.anim == 0 || this._host.anim == 25 || this._host.anim == 96 || this._host.anim == 501)
                  {
                     if (this._host.weapFrame[this._host.cyc] >= 2 && this._host.weapFrame[this._host.cyc] <= 4)
                     {
                        this._host.weapFrame[this._host.cyc] = 2;
                     }
                     if (this._host.weapFrame[this._host.cyc] >= 5 && this._host.weapFrame[this._host.cyc] <= 7)
                     {
                        this._host.weapFrame[this._host.cyc] = 5;
                     }
                     if (this._host.weapFrame[this._host.cyc] >= 8 && this._host.weapFrame[this._host.cyc] <= 10)
                     {
                        this._host.weapFrame[this._host.cyc] = 8;
                     }
                  }
               }
               this._host.weapModel[this._host.cyc].gotoAndStop(this._host.weapFrame[this._host.cyc], this._host.t);
            }
            this._host.weapOldFrame[this._host.cyc] = this._host.weapFrame[this._host.cyc];
            if (this._host.weapHolder[this._host.cyc] == 0)
            {
               if (this._host.weapOldX[this._host.cyc] != this._host.weapX[this._host.cyc] || this._host.weapOldY[this._host.cyc] != this._host.weapY[this._host.cyc] || this._host.weapOldZ[this._host.cyc] != this._host.weapZ[this._host.cyc])
               {
                  this._host.weapModel[this._host.cyc].setPosition(this._host.weapX[this._host.cyc], this._host.weapY[this._host.cyc], this._host.weapZ[this._host.cyc]);
               }
               if (this._host.weapA[this._host.cyc] != this._host.weapOldA[this._host.cyc] || this._host.weapRockSpeedX[this._host.cyc] != 0 || this._host.weapRockSpeedZ[this._host.cyc] != 0)
               {
                  this._host.weapModel[this._host.cyc].setRotation(this._host.weapRockX[this._host.cyc], this._host.weapA[this._host.cyc], this._host.weapRockZ[this._host.cyc]);
               }
            }
            this._host.weapOldX[this._host.cyc] = this._host.weapX[this._host.cyc];
            this._host.weapOldY[this._host.cyc] = this._host.weapY[this._host.cyc];
            this._host.weapOldZ[this._host.cyc] = this._host.weapZ[this._host.cyc];
            this._host.weapOldA[this._host.cyc] = this._host.weapA[this._host.cyc];
         }
         // Tick Dual-Hand Grip Stamina, Off-Hand Swing hitbox (L_Hand limb 13), and Off-Hand Fumble
         var dh:DualHandItemService = this._host.GetDualHand() as DualHandItemService;
         if (dh != null && this._host.no_plays > 0)
         {
            for (var pc:int = 1; pc <= int(this._host.no_plays); pc++)
            {
               if (int(this._host.pActive[pc]) <= 0) continue;
               var isRun:Boolean = (int(this._host.pRunUp[pc]) > 0 || int(this._host.pRun[pc]) >= 3);
               dh.tickWrestler(pc, isRun, false);
               var fumbledW:int = dh.getLastFumbledItem(pc);
               if (fumbledW > 0)
               {
                  this.detachWeaponToWorld(pc, fumbledW);
               }
               var lSwing:int = dh.getLeftSwingTicks(pc);
               var lItem:int = dh.getLeftItem(pc);
               if (lItem > 0 && lSwing >= 5 && lSwing <= 7)
               {
                  var prevHold:int = int(this._host.pHolding[pc]);
                  this._host.pHolding[pc] = lItem;
                  this._host.FindImpacts(pc, DualHandItemService.LIMB_LEFT_HAND, 22 + this._host.weapSize[this._host.weapType[lItem]], 35, 6, 1);
                  this._host.pHolding[pc] = prevHold;
               }
            }
         }
      }

      public function NearestWeapon(cyc:int):int
      {
         var nearest:int = 0;
         var v:int = 0;
         nearest = 0;
         if (this._host.no_weaps > 0)
         {
            this._host.distance = 0;
            this._host.hi = 999999;
            for (v = 1; v <= this._host.no_weaps; v++)
            {
               if (this._host.weapHolder[v] != cyc && this._host.weapY[v] >= this._host.pY[cyc] && this._host.weapY[v] < this._host.pY[cyc] + 40 * this._host.pScale[cyc])
               {
                  this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.weapX[v], this._host.weapZ[v]);
                  if (this._host.weapHolder[v] > 0)
                  {
                     if (this._host.pTeam[this._host.weapHolder[v]] == this._host.pTeam[cyc] || this._host.pRole[this._host.weapHolder[v]] == 3)
                     {
                        this._host.distance *= 10;
                     }
                  }
                  if (this._host.weapY[v] != this._host.weapGround[v])
                  {
                     this._host.distance *= 2;
                  }
                  if (this._host.distance < this._host.hi)
                  {
                     this._host.hi = this._host.distance;
                     nearest = v;
                  }
               }
            }
         }
         return nearest;
      }

      public function AcquireWeapon(cyc:int, w:int):void
      {
         this.AcquireWeaponToHand(cyc, w, false);
      }

      public function AcquireWeaponToHand(cyc:int, w:int, preferLeft:Boolean = false):void
      {
         var v:int = 0;
         if (cyc > 0 && w > 0)
         {
            var dh:DualHandItemService = this._host.GetDualHand() as DualHandItemService;
            v = int(this._host.weapHolder[w]);
            if (cyc != v)
            {
               if (dh != null && !dh.canEquip(cyc, w))
               {
                  return;
               }
               if (v > 0)
               {
                  this._host.PainSound(v, 0.5);
                  this._host.viable = this._host.AttackViable(v);
                  if (this._host.viable > 0)
                  {
                     this._host.ImpactChecks(cyc, v);
                     if (this._host.viable >= 3)
                     {
                        this._host.GroundReaction(v, this._host.Rnd(2, 3));
                     }
                     else
                     {
                        this._host.HitReaction(v, 12);
                        this._host.pTravelA[v] = this._host.pA[cyc];
                        this._host.pTravel[v] = 0;
                     }
                  }
                  if (dh != null)
                  {
                     if (dh.getLeftItem(v) == w) dh.dropHand(v, DualHandItemService.HAND_LEFT);
                     else dh.dropHand(v, DualHandItemService.HAND_RIGHT);
                  }
                  else
                  {
                     this._host.pHolding[v] = 0;
                  }
               }
               if (this._host.pAnim[cyc] != 209)
               {
                  this._host.ProduceSound(this._host.weapSound[this._host.weapType[w]], this._host.weapX[w], this._host.weapZ[w], 0.25);
               }
               var hand:int = (dh != null) ? dh.equipItem(cyc, w, preferLeft) : DualHandItemService.HAND_RIGHT;
               if (dh == null) this._host.pHolding[cyc] = w;
               var limbIdx:int = (hand == DualHandItemService.HAND_LEFT) ? DualHandItemService.LIMB_LEFT_HAND : DualHandItemService.LIMB_RIGHT_HAND;
               this._host.weapHolder[w] = cyc;
               this._host.weapWear[w] = 0;
               this._host.weapStacked[w] = 0;
               this._host.weapModel[w].parent = this._host.pModel[cyc].getChildByName(this._host.limbName[limbIdx]);
               this._host.weapModel[w].setScale(7, 7, 7);
               this._host.pPickUp[cyc] = 0;
            }
         }
      }

      public function ReattachDualWeapons(cyc:int):void
      {
         var dh:DualHandItemService = this._host.GetDualHand() as DualHandItemService;
         if (dh == null || cyc <= 0 || this._host.pModel[cyc] == null) return;
         var rw:int = dh.getRightItem(cyc);
         if (rw > 0 && this._host.weapModel[rw] != null)
         {
            this._host.weapModel[rw].parent = this._host.pModel[cyc].getChildByName(this._host.limbName[DualHandItemService.LIMB_RIGHT_HAND]);
            this._host.weapModel[rw].setScale(7, 7, 7);
         }
         var lw:int = dh.getLeftItem(cyc);
         if (lw > 0 && this._host.weapModel[lw] != null)
         {
            this._host.weapModel[lw].parent = this._host.pModel[cyc].getChildByName(this._host.limbName[DualHandItemService.LIMB_LEFT_HAND]);
            this._host.weapModel[lw].setScale(7, 7, 7);
         }
      }

      public function BindWeapon(cyc:int, v:int):void
      {
         if (cyc > 0 && v > 0)
         {
            var dh:DualHandItemService = this._host.GetDualHand() as DualHandItemService;
            this._host.limb = (dh != null) ? dh.getLimbForWeapon(cyc, v) : 10;
            if (this._host.weapType[v] >= 1 && this._host.weapType[v] <= 3)
            {
               if (this._host.weapFrame[v] >= 11 && this._host.weapFrame[v] <= 19)
               {
                  this._host.limb = 1;
               }
               if (this._host.weapFrame[v] >= 21 && this._host.weapFrame[v] <= 29)
               {
                  this._host.limb = 8;
               }
            }
            if (this._host.weapType[v] >= 27 && this._host.weapType[v] <= 52)
            {
               if (this._host.weapFrame[v] >= 11 && this._host.weapFrame[v] <= 19)
               {
                  this._host.limb = 1;
               }
               if (this._host.weapFrame[v] >= 21 && this._host.weapFrame[v] <= 29)
               {
                  this._host.limb = 8;
               }
            }
            this._host.weapX[v] = this._host.LimbX(cyc, this._host.limb);
            this._host.weapY[v] = this._host.LimbY(cyc, this._host.limb);
            this._host.weapZ[v] = this._host.LimbZ(cyc, this._host.limb);
            this._host.weapGround[v] = this._host.pGround[cyc];
            this._host.weapModel[v].setPosition(0, 0, 0);
            this._host.weapA[v] = this._host.pA[cyc];
            this._host.weapOldA[v] = this._host.pA[cyc] + 1;
            this._host.weapModel[v].setRotation(0, 0, 0);
         }
      }

      public function DropViable(cyc:int):int
      {
         var viable:int = 0;
         var anim:int = 0;
         viable = 1000;
         anim = int(this._host.pAnim[cyc]);
         if (anim < 0)
         {
            viable = 100;
         }
         if (anim >= 50 && anim <= 59)
         {
            viable = 10;
         }
         if (anim == 500 || anim >= 503 && anim <= 504)
         {
            viable = 10;
         }
         if (anim >= 600 && anim < 700)
         {
            viable = 100;
         }
         if (anim >= 700 && anim < 800)
         {
            viable = 10;
         }
         if (anim == 0 || anim >= 10 && anim <= 15)
         {
            viable = 0;
         }
         if (anim == 25 || anim == 28 || anim == 1300)
         {
            viable = 0;
         }
         if (anim == 80 || anim == 90 || anim == 91 || anim == 93 || anim == 94 || anim == 96)
         {
            viable = 0;
         }
         if (anim >= 150 && anim <= 159)
         {
            viable = 0;
         }
         if (anim > 1000 && anim < 1300)
         {
            if (this._host.pAnimTim[cyc] < 100)
            {
               viable = 0;
            }
            if (this._host.pSting[cyc] <= 0)
            {
               viable = 50;
            }
         }
         if (this._host.pDizzy[cyc] > 0 || this._host.pBlind[cyc] > 0)
         {
            viable = 10;
         }
         return viable;
      }

      public function DropWeapon(cyc:int, risk:int):void
      {
         this.DropHandWeapon(cyc, DualHandItemService.HAND_RIGHT, risk);
      }

      public function DropHandWeapon(cyc:int, hand:int, risk:int):void
      {
         var dh:DualHandItemService = this._host.GetDualHand() as DualHandItemService;
         var v:int = 0;
         if (dh != null)
         {
            v = (hand == DualHandItemService.HAND_LEFT) ? dh.getLeftItem(cyc) : dh.getRightItem(cyc);
            if (v <= 0 && hand == DualHandItemService.HAND_RIGHT)
            {
               v = dh.getLeftItem(cyc);
               hand = DualHandItemService.HAND_LEFT;
            }
         }
         else
         {
            v = int(this._host.pHolding[cyc]);
         }
         if (v > 0)
         {
            this._host.randy = this._host.Rnd(0, risk);
            if (this._host.randy == 0 || risk < 0)
            {
               if (dh != null)
               {
                  dh.dropHand(cyc, hand);
               }
               else
               {
                  this._host.pHolding[cyc] = 0;
               }
               this.detachWeaponToWorld(cyc, v);
            }
         }
      }

      private function detachWeaponToWorld(cyc:int, v:int):void
      {
         if (v <= 0) return;
         this._host.weapModel[v].parent = this._host.scene;
         this._host.weapModel[v].setScale(0.45, 0.45, 0.45);
         this._host.weapGround[v] = this._host.pGround[cyc];
         if (this._host.weapY[v] < this._host.weapGround[v])
         {
            this._host.weapY[v] = this._host.weapGround[v];
         }
         this._host.weapHolder[v] = 0;
         this._host.weapWear[v] = 0;
         this._host.weapGravity[v] = 0;
         this._host.weapTurn[cyc] = this._host.Rnd(-5, 5);
         this._host.weapTravelA[v] = this._host.pA[cyc] + this._host.Rnd(45, 135);
         this._host.weapTravel[v] = this._host.RndDec(0, 1);
         this._host.RockWeapon(v, this._host.Rnd(-5, 5), this._host.Rnd(-5, 5));
         for (this._host.count = 1; this._host.count <= this._host.no_plays; this._host.pWeapSting[this._host.count][v] = 0, ++this._host.count)
         {
         }
      }

      public function RockWeapon(cyc:int, rockX:Number, rockZ:Number):void
      {
         this._host.weapRockTX[cyc] = rockX;
         this._host.weapRockSpeedX[cyc] = (this._host.weapRockTX[cyc] - this._host.weapRockX[cyc]) / 4;
         this._host.weapRockTZ[cyc] = rockZ;
         this._host.weapRockSpeedZ[cyc] = (this._host.weapRockTZ[cyc] - this._host.weapRockZ[cyc]) / 4;
      }

      public function WeaponImpact(cyc:int, v:int, bodyPart:int, level:Number):void
      {
         var w:int = 0;
         w = int(this._host.pHolding[cyc]);
         if (w > 0 && level > 0)
         {
            if (this._host.weapWear[w] == 0 || this._host.pAnim[cyc] > 1200 && this._host.pAnim[cyc] < 1400)
            {
               this._host.ProduceSound(this._host.weapSound[this._host.weapType[w]], this._host.pX[cyc], this._host.pZ[cyc], level);
               this._host.Pop(cyc, -1, 1);
               this._host.pain = this._host.weapDamage[this._host.weapType[w]] * level;
               this._host.pHealth[v] -= this._host.pain;
               if (this._host.AttackViable(v) <= 2)
               {
                  this._host.pHP[v] -= this._host.pain;
                  this._host.pDT[v] += this._host.AddDT(this._host.pain);
               }
               if ((bodyPart == 3 || bodyPart == 11) && level >= 1)
               {
                  this._host.RiskHeadDamage(v, 1);
               }
               if (level >= 1)
               {
                  this._host.RiskInjury(v, 0, -1);
               }
               this._host.pHeat[v] -= this._host.pain / 4;
               this._host.entScore += this._host.pain / 2;
               this._host.entHardcore += this._host.pain / 2;
               this._host.RiskDQ(cyc, v);
               this._host.pWeaponVictim[v] = w;
               if (this._host.gamTutorial == 27 && this._host.matchPromo == 0 && cyc == this._host.matchPlayer && this._host.Rnd(0, 5) == 0)
               {
                  this._host.TriggerPromo(100 + this._host.gamTutorial);
               }
            }
         }
      }

      public function WeaponInteraction(cyc:int):void
      {
         if (this._host.pAnim[cyc] == 150 || this._host.pAnim[cyc] == 151)
         {
            trace("pPickUp[cyc]=" + this._host.pPickUp[cyc]);
            this._host.v = this._host.pPickUp[cyc] - 100;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 57;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.1 + Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 58;
            }
            if (this._host.v > 0 && (this._host.pHolding[cyc] == 0 || this._host.GetDualHand().canEquip(cyc, this._host.v)))
            {
               if (this._host.weapY[this._host.v] > this._host.pY[cyc] + 15)
               {
                  this._host.pAnim[cyc] = 151;
               }
               else
               {
                  this._host.pAnim[cyc] = 150;
               }
               this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.weapX[this._host.v], this._host.weapZ[this._host.v]);
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 3);
               if (this._host.animTim > this._host.s && this._host.animTim <= this._host.s * 2.5)
               {
                  // anim 150/151 reaches toward the floor with limb 10 (R_Hand), so always measure reach from limb 10
                  this._host.impactX = this._host.LimbX(cyc, 10);
                  this._host.impactZ = this._host.LimbZ(cyc, 10);
                  this._host.impactY = this._host.LimbY(cyc, 10);
                  trace("handY=" + this._host.impactY + " weaponY=" + this._host.weapY[this._host.v]);
                  var isLadderPrize:Boolean = (this._host.matchPreset == 27 && this._host.pPlatform[cyc] > 100 && this._host.pPlatform[cyc] < 1000 && (this._host.v == this._host.matchTrophy || this._host.weapY[this._host.v] >= this._host.ringGround + 30));
                  if (isLadderPrize)
                  {
                     this._host.rangeY = 32;
                  }
                  else if (this._host.weapHolder[this._host.v] > 0)
                  {
                     this._host.rangeY = 10;
                  }
                  else
                  {
                     this._host.rangeY = 10;
                  }
                  var yReached:Boolean = (this._host.impactY > this._host.weapY[this._host.v] - this._host.rangeY && this._host.impactY < this._host.weapY[this._host.v] + this._host.rangeY);
                  if (!yReached && isLadderPrize)
                  {
                     yReached = (Math.abs((this._host.pY[cyc] + 22) - this._host.weapY[this._host.v]) <= 34);
                  }
                  if (yReached)
                  {
                     if (isLadderPrize)
                     {
                        this._host.range = Math.max(30, this._host.weapSize[this._host.weapType[this._host.v]]);
                     }
                     else if (this._host.weapHolder[this._host.v] > 0)
                     {
                        this._host.range = this._host.weapSize[this._host.weapType[this._host.v]];
                     }
                     else
                     {
                        this._host.range = this._host.weapSize[this._host.weapType[this._host.v]];
                     }
                     if (this._host.ReachedCord(this._host.impactX, this._host.impactZ, this._host.weapX[this._host.v], this._host.weapZ[this._host.v], this._host.range) || this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.weapX[this._host.v], this._host.weapZ[this._host.v], this._host.range))
                     {
                        this._host.AcquireWeapon(cyc, this._host.v);
                     }
                  }
               }
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 59;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.Advance(cyc, this._host.pA[cyc], this._host.pTravel[cyc]);
               this._host.pTravel[cyc] -= this._host.pTravel[cyc] / this._host.s;
            }
            if (this._host.pAnim[cyc] == 151)
            {
               this._host.pAnimFrame[cyc] += 10;
            }
            if (this._host.pHolding[cyc] > 0 && this._host.weapHold[this._host.weapType[this._host.pHolding[cyc]]] == 2)
            {
               if (this._host.pAnim[cyc] == 151)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[12] + 24;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[12] + 29;
               }
               this._host.pAnimTim[cyc] += 1;
            }
            this._host.pRightSell[cyc] = 0;
         }
         if (this._host.pAnim[cyc] == 152)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim == 1)
            {
               this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
            }
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 60;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 63;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 4)
            {
               this._host.DropWeapon(cyc, -1);
            }
            if (this._host.animTim >= 4)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
            this._host.pRightSell[cyc] = 0;
         }
         if (this._host.pAnim[cyc] == 153)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 70;
               this._host.pTransition[cyc] = 10;
               this._host.tA = this._host.pA[cyc];
               if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], 5) == 0)
               {
                  this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
               }
               else if (this._host.pFoc[cyc] > 0)
               {
                  this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.pFoc[cyc]], this._host.pZ[this._host.pFoc[cyc]]);
               }
               if (this._host.matchState > 0 && this._host.matchRules >= 2)
               {
                  if (this._host.pControl[cyc] == 0 && this._host.pRole[cyc] == 3 && this._host.pGround[cyc] == this._host.ringGround)
                  {
                     this._host.offsetX = 0;
                     if (this._host.ringShape == 4)
                     {
                        if (this._host.pX[cyc] < 0)
                        {
                           this._host.offsetX -= 77 * this._host.ringSize;
                        }
                        else
                        {
                           this._host.offsetX += 77 * this._host.ringSize;
                        }
                     }
                     this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.offsetX, 0) + 180;
                  }
               }
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 10);
               this._host.pTravel[cyc] = 1;
               if (this._host.animTim <= 1)
               {
                  this._host.pCharge[cyc] = 1;
               }
               else
               {
                  this._host.pCharge[cyc] += 1;
               }
               if (this._host.pCharge[cyc] > 10)
               {
                  this._host.pCharge[cyc] = 10;
               }
               if (this._host.pControl[cyc] > 0 && this._host.animTim > 1 && this._host.pPickUp[cyc] == 0)
               {
                  this._host.pAnimTim[cyc] = 100;
                  trace("Throwing with charge of " + this._host.pCharge[cyc]);
               }
               if (this._host.pControl[cyc] == 0 && this._host.animTim > 1 && this._host.Rnd(0, 5) == 0)
               {
                  this._host.pAnimTim[cyc] = 100;
               }
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.1 + this._host.pCharge[cyc] / 12);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 71;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 103)
               {
                  this._host.v = this._host.pHolding[cyc];
                  this._host.DropWeapon(cyc, -1);
                  this._host.weapX[this._host.v] = this._host.pX[cyc] + this._host.AdvanceX(this._host.pA[cyc], 12 * this._host.pScale[cyc]);
                  this._host.weapZ[this._host.v] = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.pA[cyc], 12 * this._host.pScale[cyc]);
                  this._host.weapGravity[this._host.v] = 1 + this._host.Rnd(0, this._host.pCharge[cyc] / 2);
                  this._host.weapTravel[this._host.v] = 2 + this._host.pCharge[cyc] / 2;
                  this._host.weapA[this._host.v] = this._host.pA[cyc] - 90;
                  this._host.weapTravelA[this._host.v] = this._host.pA[cyc];
                  this._host.weapTurn[this._host.v] = -this._host.Rnd(0, this._host.pCharge[cyc]);
                  trace("Releasing with gravity of " + this._host.weapGravity[this._host.v] + " and travel of " + this._host.weapTravel[this._host.v]);
                  for (this._host.count = 1; this._host.count <= this._host.no_plays; this._host.pWeapSting[this._host.count][this._host.v] = 1, ++this._host.count)
                  {
                  }
                  this._host.pWeapSting[cyc][this._host.v] = 0;
               }
               if (this._host.animTim >= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 72;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 107)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
               this._host.Advance(cyc, this._host.pA[cyc], this._host.pTravel[cyc]);
               this._host.pTravel[cyc] -= this._host.pTravel[cyc] / 4;
            }
            this._host.pRightSell[cyc] = 0;
         }
         if (this._host.pAnim[cyc] == 154)
         {
            this._host.w = this._host.pHolding[cyc];
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 50;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 53;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.w > 0 && this._host.weapWear[this._host.w] != 1)
            {
               this._host.ProduceSound(this._host.weapSound[this._host.weapType[this._host.w]], this._host.pX[cyc], this._host.pZ[cyc], 0.1);
               this._host.Pop(cyc, -1, 0);
               this._host.weapWear[this._host.w] = 1;
               this._host.weapModel[this._host.w].parent = this._host.pModel[cyc].getChildByName(this._host.limbName[2]);
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 52;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 51;
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 54;
            }
            if (this._host.animTim >= this._host.s * 5 && this._host.animTim < this._host.s * 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 55;
            }
            if (this._host.animTim >= this._host.s * 6 && this._host.animTim < this._host.s * 7)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 54;
            }
            if (this._host.animTim >= this._host.s * 7 && this._host.animTim < this._host.s * 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 55;
            }
            if (this._host.animTim >= this._host.s * 8 && this._host.animTim < this._host.s * 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 54;
            }
            if (this._host.animTim >= this._host.s * 9 && this._host.animTim < this._host.s * 10)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 55;
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], 10) == 0 || this._host.ActionPressed(cyc))
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= this._host.s * 10 || this._host.w == 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 155)
         {
            this._host.w = this._host.pHolding[cyc];
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 56;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 57;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.w > 0 && this._host.weapWear[this._host.w] != 2)
            {
               this._host.ProduceSound(this._host.weapSound[this._host.weapType[this._host.w]], this._host.pX[cyc], this._host.pZ[cyc], 0.1);
               this._host.Pop(cyc, -1, 0);
               this._host.weapWear[this._host.w] = 2;
               this._host.weapModel[this._host.w].parent = this._host.pModel[cyc].getChildByName(this._host.limbName[2]);
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 58;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 59;
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 60;
            }
            if (this._host.animTim >= this._host.s * 5 && this._host.animTim < this._host.s * 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 59;
            }
            if (this._host.animTim >= this._host.s * 6 && this._host.animTim < this._host.s * 7)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 60;
            }
            if (this._host.animTim >= this._host.s * 7 && this._host.animTim < this._host.s * 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 59;
            }
            if (this._host.animTim >= this._host.s * 8 && this._host.animTim < this._host.s * 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 60;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], 10) == 0 || this._host.ActionPressed(cyc))
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= this._host.s * 9 || this._host.w == 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 156)
         {
            this._host.w = this._host.pHolding[cyc];
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 52;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 53;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.w > 0 && this._host.weapWear[this._host.w] > 0)
            {
               this._host.ProduceSound(this._host.weapSound[this._host.weapType[this._host.w]], this._host.pX[cyc], this._host.pZ[cyc], 0.1);
               this._host.weapWear[this._host.w] = 0;
               this._host.weapModel[this._host.w].parent = this._host.pModel[cyc].getChildByName(this._host.limbName[10]);
            }
            if (this._host.animTim >= this._host.s * 2 || this._host.w == 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 157)
         {
            this._host.w = this._host.pHolding[cyc];
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 58;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 57;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.w > 0 && this._host.weapWear[this._host.w] > 0)
            {
               this._host.ProduceSound(this._host.weapSound[this._host.weapType[this._host.w]], this._host.pX[cyc], this._host.pZ[cyc], 0.1);
               this._host.weapWear[this._host.w] = 0;
               this._host.weapModel[this._host.w].parent = this._host.pModel[cyc].getChildByName(this._host.limbName[10]);
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[4] + 56;
            }
            if (this._host.animTim >= this._host.s * 3 || this._host.w == 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.matchState > 0 && this._host.matchPreset == 27 && this._host.pHolding[cyc] >= 0)
         {
            if (this._host.LegalMan(cyc) && this._host.pGround[cyc] == this._host.ringGround && this._host.pControl[this._host.pHolding[cyc]] >= 0)
            {
               if (this._host.weapType[this._host.pHolding[cyc]] == 14 || this._host.weapType[this._host.pHolding[cyc]] >= 1 && this._host.weapType[this._host.pHolding[cyc]] <= 3 || this._host.weapType[this._host.pHolding[cyc]] >= 27 && this._host.weapType[this._host.pHolding[cyc]] <= 52)
               {
                  this._host.pDeclare[cyc] = 8;
                  this._host.pRefAward[cyc] = this._host.pHolding[cyc];
               }
            }
         }
      }

      public function GetNoArena():int
      {
         if (this._host.optCrowd > this._host.no_arenas)
         {
            if (this._host.gamSchedule[this._host.gamDate] == 1)
            {
               switch (this._host.fed)
               {
                  case 1:
                     this._host.n = 2;
                     break;
                  case 2:
                     this._host.n = 1;
                     break;
                  case 8:
                  case 11:
                     this._host.n = this._host.RndOr(1, 2);
                     break;
                  case 3:
                     this._host.n = 34;
                     break;
                  case 4:
                     this._host.n = 32;
                     break;
                  case 5:
                     this._host.n = 23;
                     break;
                  case 6:
                     this._host.n = 21;
                     break;
                  case 7:
                  case 10:
                     this._host.n = 38;
                     break;
                  case 9:
                     this._host.n = 24;
                     break;
                  case 12:
                     this._host.n = this._host.RndOr(16, 17);
               }
            }
            if (this._host.gamSchedule[this._host.gamDate] == 2)
            {
               if (this._host.fed >= 1 && this._host.fed <= 2 || this._host.fed == 8 || this._host.fed == 11)
               {
                  this._host.n = this._host.GetMonth(this._host.gamDate) + 3;
               }
               if (this._host.fed == 3)
               {
                  if (this._host.GetMonth(this._host.gamDate) <= 6)
                  {
                     this._host.n = 35;
                  }
                  if (this._host.GetMonth(this._host.gamDate) > 6)
                  {
                     this._host.n = 36;
                  }
               }
               if (this._host.fed == 4)
               {
                  if (this._host.GetMonth(this._host.gamDate) == 6)
                  {
                     this._host.n = 31;
                  }
                  else
                  {
                     this._host.n = 33;
                  }
               }
               if (this._host.fed == 5 || this._host.fed == 9)
               {
                  if (this._host.GetMonth(this._host.gamDate) <= 3)
                  {
                     this._host.n = 25;
                  }
                  if (this._host.GetMonth(this._host.gamDate) >= 4 && this._host.GetMonth(this._host.gamDate) <= 5)
                  {
                     this._host.n = 26;
                  }
                  if (this._host.GetMonth(this._host.gamDate) == 6)
                  {
                     this._host.n = 31;
                  }
                  if (this._host.GetMonth(this._host.gamDate) >= 7 && this._host.GetMonth(this._host.gamDate) <= 8)
                  {
                     this._host.n = 27;
                  }
                  if (this._host.GetMonth(this._host.gamDate) == 9)
                  {
                     this._host.n = 28;
                  }
                  if (this._host.GetMonth(this._host.gamDate) == 10)
                  {
                     this._host.n = 29;
                  }
                  if (this._host.GetMonth(this._host.gamDate) > 10)
                  {
                     this._host.n = 30;
                  }
               }
               if (this._host.fed == 6)
               {
                  this._host.n = 22;
               }
               if (this._host.fed == 7)
               {
                  this._host.n = 38;
               }
               if (this._host.fed == 10)
               {
                  this._host.n = 38;
               }
               if (this._host.fed == 12)
               {
                  if (this._host.GetMonth(this._host.gamDate) <= 6)
                  {
                     this._host.n = 18;
                  }
                  if (this._host.GetMonth(this._host.gamDate) > 6)
                  {
                     this._host.n = 19;
                  }
               }
            }
            if (this._host.gamSchedule[this._host.gamDate] >= 4 && this._host.gamSchedule[this._host.gamDate] <= 6)
            {
               this._host.n = 38;
            }
            return this._host.n;
         }
         return this._host.optCrowd;
      }

      public function GetArenaType():int
      {
         this._host.n = 0;
         var crowdType1:Array = [1, 2, 3, 4, 6, 9, 10, 12, 15, 20, 22];
         var crowdType2:Array = [5, 7, 8, 11, 13, 14, 16, 17, 18, 19, 21];
         var crowdType3:Array = [23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38];
         if (crowdType1.indexOf(this._host.GetNoArena()) >= 0)
         {
            this._host.n = 1;
         }
         else if (crowdType2.indexOf(this._host.GetNoArena()) >= 0)
         {
            this._host.n = 2;
         }
         else if (crowdType3.indexOf(this._host.GetNoArena()) >= 0)
         {
            this._host.n = 3;
         }
         return this._host.n;
      }

      public function GetArenaCompany():int
      {
         switch (this._host.fed)
         {
            case 1:
            case 2:
            case 6:
            case 8:
            case 11:
            case 12:
               this._host.n = 1;
               break;
            case 5:
            case 9:
               this._host.n = 2;
               break;
            case 3:
               this._host.n = 3;
               break;
            case 4:
               this._host.n = 4;
               break;
            case 7:
            case 10:
               this._host.n = 6;
         }
         return this._host.n;
      }

      public function GetNoNameplate():int
      {
         if (this._host.optCrowd <= this._host.no_arenas)
         {
            switch (this._host.optCrowd)
            {
               case 1:
                  this._host.n = 1;
                  break;
               case 2:
                  this._host.n = 2;
                  break;
               case 6:
                  this._host.n = 3;
                  break;
               case 9:
                  this._host.n = 4;
                  break;
               case 10:
                  this._host.n = 5;
                  break;
               case 14:
                  this._host.n = 6;
                  break;
               case 23:
               case 25:
               case 26:
               case 28:
               case 29:
               case 30:
               case 31:
                  this._host.n = 7;
                  break;
               case 24:
                  this._host.n = 8;
                  break;
               case 27:
                  this._host.n = 9;
                  break;
               case 4:
                  this._host.n = 11;
                  break;
               case 5:
                  this._host.n = 12;
                  break;
               case 7:
                  this._host.n = 13;
                  break;
               default:
                  this._host.n = 10;
            }
            return this._host.n;
         }
         switch (this._host.GetNoArena())
         {
            case 1:
               this._host.n = 1;
               break;
            case 2:
               this._host.n = 2;
               break;
            case 6:
               this._host.n = 3;
               break;
            case 9:
               this._host.n = 4;
               break;
            case 10:
               this._host.n = 5;
               break;
            case 14:
               this._host.n = 6;
               break;
            case 23:
            case 25:
            case 26:
            case 28:
            case 29:
            case 30:
            case 31:
               this._host.n = 7;
               break;
            case 24:
               this._host.n = 8;
               break;
            case 27:
               this._host.n = 9;
               break;
            case 4:
               this._host.n = 11;
               break;
            case 5:
               this._host.n = 12;
               break;
            case 7:
               this._host.n = 13;
               break;
            default:
               this._host.n = 10;
         }
         return this._host.n;
      }
   }
}
