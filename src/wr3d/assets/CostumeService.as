package wr3d.assets
{
   import flare.core.Pivot3D;
   import flare.core.Texture3D;
   import flare.materials.Shader3D;
   import flare.materials.filters.AlphaMaskFilter;
   import flare.materials.filters.ColorFilter;
   import flare.materials.filters.TextureMapFilter;
   import flash.display.BlendMode;

   /**
    * Concrete costume, texture, skin/hair shading, and facial expression subsystem for WR3D.
    *
    * Delegates host state access and cross-subsystem calls through an injected host reference
    * so MainTimeline remains thin while preserving exact appearance and texture behavior.
    */
   public class CostumeService implements ICostumeService
   {
      private var _host:Object;

      public function CostumeService(host:Object)
      {
         this._host = host;
      }

      public function LoadModelPaths():void
      {
         trace("Loading model paths");
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_builds; ++this._host.cyc)
         {
            if (this._host.modelBuild[this._host.cyc] == null)
            {
               this._host.modelBuild[this._host.cyc] = "costumes/models/build" + this._host.Dig(this._host.cyc) + ".zf3d";
               trace("Filling gaps for missing build " + this._host.cyc);
            }
         }
         for (this._host.cyc = 0; this._host.cyc <= 21; ++this._host.cyc)
         {
            if (this._host.modelAnims[this._host.cyc] == null)
            {
               this._host.modelAnims[this._host.cyc] = "anims/anims" + this._host.Dig(this._host.cyc) + ".zf3d";
               trace("Filling gaps for missing anim " + this._host.cyc);
            }
         }
         for (this._host.cyc = 1; this._host.cyc <= 24; ++this._host.cyc)
         {
            if (this._host.modelExecute[this._host.cyc] == null)
            {
               this._host.modelExecute[this._host.cyc] = "anims/moves/execute/execute" + this._host.Dig(this._host.cyc) + ".zf3d";
               trace("Filling gaps for missing execute " + this._host.cyc);
            }
            if (this._host.modelReceive[this._host.cyc] == null)
            {
               this._host.modelReceive[this._host.cyc] = "anims/moves/receive/receive" + this._host.Dig(this._host.cyc) + ".zf3d";
               trace("Filling gaps for missing receive " + this._host.cyc);
            }
         }
      }

      public function LoadTextures():void
      {
         this._host.cyc = 0;
         while (this._host.cyc <= 25)
         {
            if (this._host.tHat[this._host.cyc] == null)
            {
               if (this._host.cyc <= 15)
               {
                  this._host.tHat[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/headwear/hat" + this._host.Dig(this._host.cyc) + ".jpg");
               }
               if (this._host.cyc > 15)
               {
                  this._host.tHat[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/headwear/hat" + this._host.Dig(this._host.cyc) + ".png");
               }
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 50)
         {
            if (this._host.tHair[this._host.cyc] == null && this._host.FileExists("costumes/hair/hair" + this._host.Dig(this._host.cyc) + ".jpg"))
            {
               this._host.tHair[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/hair/hair" + this._host.Dig(this._host.cyc) + ".jpg");
               this._host.no_hairs = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 10)
         {
            if (this._host.tHair[this._host.no_hairs + this._host.cyc] == null && this._host.FileExists("costumes/hair/alpha" + this._host.Dig(this._host.cyc) + ".png"))
            {
               this._host.tHair[this._host.no_hairs + this._host.cyc] = this._host.scene.addTextureFromFile("costumes/hair/alpha" + this._host.Dig(this._host.cyc) + ".png");
               this._host.no_alpha_hairs = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 30)
         {
            if (this._host.tShave[this._host.cyc] == null && this._host.FileExists("costumes/hair/shaves/shaved" + this._host.Dig(this._host.cyc) + ".jpg"))
            {
               this._host.tShave[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/hair/shaves/shaved" + this._host.Dig(this._host.cyc) + ".jpg");
               this._host.no_shaves = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 400)
         {
            if (this._host.tFace[this._host.cyc] == null && this._host.FileExists("costumes/faces/face" + this._host.Dig(this._host.cyc) + ".jpg"))
            {
               this._host.tFace[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/faces/face" + this._host.Dig(this._host.cyc) + ".jpg");
               this._host.no_faces = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 5)
         {
            if (this._host.tFaceScar[this._host.cyc] == null)
            {
               this._host.tFaceScar[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/expressions/gore/face" + this._host.Dig(this._host.cyc) + ".jpg");
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 6)
         {
            if (this._host.tBrows[this._host.cyc] == null)
            {
               this._host.tBrows[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/expressions/brows/brows" + this._host.Dig(this._host.cyc) + ".jpg");
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= this._host.no_eyes)
         {
            if (this._host.tEyes[this._host.cyc] == null)
            {
               this._host.tEyes[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/expressions/eyes/eyes" + this._host.Dig(this._host.cyc) + "a.jpg");
            }
            if (this._host.tEyes[this._host.cyc + 100] == null)
            {
               this._host.tEyes[this._host.cyc + 100] = this._host.scene.addTextureFromFile("costumes/expressions/eyes/eyes" + this._host.Dig(this._host.cyc) + "b.jpg");
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 4)
         {
            if (this._host.tMouth[this._host.cyc] == null)
            {
               this._host.tMouth[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/expressions/mouths/mouth" + this._host.Dig(this._host.cyc) + "a.jpg");
            }
            if (this._host.tMouth[this._host.cyc + 10] == null)
            {
               this._host.tMouth[this._host.cyc + 10] = this._host.scene.addTextureFromFile("costumes/expressions/mouths/mouth" + this._host.Dig(this._host.cyc) + "b.jpg");
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 50)
         {
            if (this._host.tBeard[this._host.cyc] == null && this._host.FileExists("costumes/hair/beards/beard" + this._host.Dig(this._host.cyc) + ".jpg"))
            {
               this._host.tBeard[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/hair/beards/beard" + this._host.Dig(this._host.cyc) + ".jpg");
               this._host.no_beards = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 33)
         {
            if (this._host.tAlphaBeard[this._host.cyc] == null && this._host.FileExists("costumes/hair/beards/alpha" + this._host.Dig(this._host.cyc) + ".png"))
            {
               this._host.tAlphaBeard[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/hair/beards/alpha" + this._host.Dig(this._host.cyc) + ".png");
               this._host.no_alpha_beards = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 50)
         {
            if (this._host.tNeck[this._host.cyc] == null && this._host.FileExists("costumes/necks/neck" + this._host.Dig(this._host.cyc) + ".jpg"))
            {
               this._host.tNeck[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/necks/neck" + this._host.Dig(this._host.cyc) + ".jpg");
               this._host.no_necks = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= this._host.no_necks_flesh)
         {
            this._host.tNeckFlesh[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/necks/flesh/flesh" + this._host.Dig(this._host.cyc) + ".jpg");
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 2)
         {
            this._host.tNeckBase[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/necks/flesh/base" + this._host.Dig(this._host.cyc) + ".png");
            if (this._host.tNeckShade[this._host.cyc] == null)
            {
               this._host.tNeckShade[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/necks/flesh/shade" + this._host.Dig(this._host.cyc) + ".png");
            }
            if (this._host.tNeckShade[20 + this._host.cyc] == null)
            {
               this._host.tNeckShade[20 + this._host.cyc] = this._host.scene.addTextureFromFile("costumes/necks/flesh/shade" + this._host.Dig(20 + this._host.cyc) + ".png");
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 800)
         {
            if (this._host.tBody[this._host.cyc] == null && this._host.FileExists("costumes/bodies/body" + this._host.Dig(this._host.cyc) + ".jpg"))
            {
               this._host.tBody[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/bodies/body" + this._host.Dig(this._host.cyc) + ".jpg");
               this._host.no_bodies = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= this._host.no_bodies_flesh)
         {
            this._host.tBodyFlesh[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/bodies/flesh/flesh" + this._host.Dig(this._host.cyc) + ".jpg");
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 15)
         {
            this._host.tBodyBase[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/bodies/flesh/base" + this._host.Dig(this._host.cyc) + ".png");
            if (this._host.tBodyShade[this._host.cyc] == null)
            {
               this._host.tBodyShade[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/bodies/flesh/shade" + this._host.Dig(this._host.cyc) + ".png");
            }
            if (this._host.tBodyShade[20 + this._host.cyc] == null)
            {
               this._host.tBodyShade[20 + this._host.cyc] = this._host.scene.addTextureFromFile("costumes/bodies/flesh/shade" + this._host.Dig(20 + this._host.cyc) + ".png");
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 800)
         {
            if (this._host.tArm[this._host.cyc] == null && this._host.FileExists("costumes/arms/arm" + this._host.Dig(this._host.cyc) + ".jpg"))
            {
               this._host.tArm[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/arms/arm" + this._host.Dig(this._host.cyc) + ".jpg");
               this._host.no_arms = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= this._host.no_arms_flesh)
         {
            this._host.tArmFlesh[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/arms/flesh/flesh" + this._host.Dig(this._host.cyc) + ".jpg");
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 5)
         {
            this._host.tArmBase[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/arms/flesh/base" + this._host.Dig(this._host.cyc) + ".png");
            if (this._host.tArmShade[this._host.cyc] == null)
            {
               this._host.tArmShade[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/arms/flesh/shade" + this._host.Dig(this._host.cyc) + ".png");
            }
            if (this._host.tArmShade[20 + this._host.cyc] == null)
            {
               this._host.tArmShade[20 + this._host.cyc] = this._host.scene.addTextureFromFile("costumes/arms/flesh/shade" + this._host.Dig(20 + this._host.cyc) + ".png");
            }
            ++this._host.cyc;
         }
         this._host.tPadBase[1] = this._host.scene.addTextureFromFile("costumes/arms/pads/base01.png");
         this._host.tPadBase[3] = this._host.scene.addTextureFromFile("costumes/arms/pads/base02.png");
         this._host.tPadBase[4] = this._host.scene.addTextureFromFile("costumes/arms/pads/base03.png");
         this._host.cyc = 1;
         while (this._host.cyc <= 10)
         {
            if (this._host.FileExists("costumes/arms/pads/pad" + this._host.Dig(this._host.cyc) + ".jpg"))
            {
               this._host.tElbowPad[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/arms/pads/pad" + this._host.Dig(this._host.cyc) + ".jpg");
               this._host.no_elbowpads = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 100)
         {
            if (this._host.tHand[this._host.cyc] == null && this._host.FileExists("costumes/hands/hand" + this._host.Dig(this._host.cyc) + ".jpg"))
            {
               this._host.tHand[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/hands/hand" + this._host.Dig(this._host.cyc) + ".jpg");
               this._host.no_hands = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= this._host.no_hands_flesh)
         {
            this._host.tHandFlesh[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/hands/flesh/flesh" + this._host.Dig(this._host.cyc) + ".jpg");
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 2)
         {
            this._host.tHandBase[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/hands/flesh/base" + this._host.Dig(this._host.cyc) + ".png");
            if (this._host.tHandShade[this._host.cyc] == null)
            {
               this._host.tHandShade[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/hands/flesh/shade" + this._host.Dig(this._host.cyc) + ".jpg");
            }
            if (this._host.tHandShade[20 + this._host.cyc] == null)
            {
               this._host.tHandShade[20 + this._host.cyc] = this._host.scene.addTextureFromFile("costumes/hands/flesh/shade" + this._host.Dig(20 + this._host.cyc) + ".jpg");
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 800)
         {
            if (this._host.tLegs[this._host.cyc] == null && this._host.FileExists("costumes/legs/legs" + this._host.Dig(this._host.cyc) + ".jpg"))
            {
               this._host.tLegs[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/legs/legs" + this._host.Dig(this._host.cyc) + ".jpg");
               this._host.no_legs = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 1;
         while (this._host.cyc <= this._host.no_legs_flesh + 1)
         {
            if (this._host.cyc <= this._host.no_legs_flesh)
            {
               this._host.tLegBase[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/legs/flesh/base" + this._host.Dig(this._host.cyc) + ".png");
               this._host.tLegFlesh[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/legs/flesh/flesh" + this._host.Dig(this._host.cyc) + ".jpg");
            }
            if (this._host.tLegShade[this._host.cyc] == null)
            {
               this._host.tLegShade[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/legs/flesh/shade" + this._host.Dig(this._host.cyc) + ".png");
            }
            if (this._host.tLegShade[20 + this._host.cyc] == null)
            {
               this._host.tLegShade[20 + this._host.cyc] = this._host.scene.addTextureFromFile("costumes/legs/flesh/shade" + this._host.Dig(20 + this._host.cyc) + ".png");
            }
            ++this._host.cyc;
         }
         this._host.tPadBase[2] = this._host.scene.addTextureFromFile("costumes/legs/kneepads/base.png");
         this._host.cyc = 1;
         while (this._host.cyc <= 10)
         {
            if (this._host.FileExists("costumes/legs/kneepads/kneepads" + this._host.Dig(this._host.cyc) + ".jpg"))
            {
               this._host.tKneePads[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/legs/kneepads/kneepads" + this._host.Dig(this._host.cyc) + ".jpg");
               this._host.no_kneepads = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 0;
         while (this._host.cyc <= this._host.no_feet - 1)
         {
            if (this._host.tFoot[this._host.cyc] == null)
            {
               this._host.tFoot[this._host.cyc] = this._host.scene.addTextureFromFile("costumes/legs/feet/foot" + this._host.Dig(this._host.cyc) + ".jpg");
            }
            ++this._host.cyc;
         }
         if (this._host.tShadow == null)
         {
            this._host.tShadow = this._host.scene.addTextureFromFile("costumes/shadow.png");
         }
         this._host.cyc = 1;
         while (this._host.cyc <= 10)
         {
            if (this._host.tCrowd[this._host.cyc] == null && this._host.FileExists("arenas/crowd/crowd" + this._host.Dig(this._host.cyc) + ".png"))
            {
               this._host.tCrowd[this._host.cyc] = this._host.scene.addTextureFromFile("arenas/crowd/crowd" + this._host.Dig(this._host.cyc) + ".png");
               this._host.no_crowders = this._host.cyc;
            }
            ++this._host.cyc;
         }
         this._host.cyc = 0;
         while (this._host.cyc <= 2)
         {
            if (this._host.tCrowdTier[this._host.cyc] == null)
            {
               this._host.tCrowdTier[this._host.cyc] = this._host.scene.addTextureFromFile("arenas/crowd/tier" + this._host.Dig(this._host.cyc) + ".jpg");
            }
            ++this._host.cyc;
         }
      }

      public function CheckCostumeLimits(char:int, coz:int, limb:int):void
      {
         if (limb == 20)
         {
            if (this._host.charLimb[char][coz][limb] < 1)
            {
               this._host.charLimb[char][coz][limb] = 1;
            }
            if (this._host.charLimb[char][coz][limb] > this._host.no_necks)
            {
               this._host.charLimb[char][coz][limb] = this._host.no_necks;
            }
            if (this._host.charFlesh[char][coz][limb] < 0 || this._host.charFlesh[char][coz][limb] > this._host.no_necks_flesh)
            {
               this._host.charFlesh[char][coz][limb] = 0;
            }
         }
         if (limb == 3)
         {
            if (this._host.charLimb[char][coz][limb] < 1 || this._host.charLimb[char][coz][limb] > this._host.no_faces)
            {
               this._host.charLimb[char][coz][limb] = 1;
            }
         }
         if (limb == 18)
         {
            if (this._host.charLimb[char][coz][limb] < 1 || this._host.charLimb[char][coz][limb] > this._host.no_hairs + this._host.no_alpha_hairs - 2)
            {
               this._host.charLimb[char][coz][limb] = 1;
            }
         }
         if (limb == 2)
         {
            if (this._host.charLimb[char][coz][limb] < 1)
            {
               this._host.charLimb[char][coz][limb] = 1;
            }
            if (this._host.charLimb[char][coz][limb] > this._host.no_bodies)
            {
               this._host.charLimb[char][coz][limb] = this._host.no_bodies;
            }
            if (this._host.charFlesh[char][coz][limb] < 0 || this._host.charFlesh[char][coz][limb] > this._host.no_bodies_flesh)
            {
               this._host.charFlesh[char][coz][limb] = 0;
            }
         }
         if (limb == 8 || limb == 9 || limb == 11 || limb == 12)
         {
            if (this._host.charLimb[char][coz][limb] < 1)
            {
               this._host.charLimb[char][coz][limb] = 1;
            }
            if (this._host.charLimb[char][coz][limb] > this._host.no_arms)
            {
               this._host.charLimb[char][coz][limb] = this._host.no_arms;
            }
            if (this._host.charFlesh[char][coz][limb] < 0 || this._host.charFlesh[char][coz][limb] > this._host.no_arms_flesh)
            {
               this._host.charFlesh[char][coz][limb] = 0;
            }
         }
         if (limb == 10 || limb == 13)
         {
            if (this._host.charLimb[char][coz][limb] < 1)
            {
               this._host.charLimb[char][coz][limb] = 1;
            }
            if (this._host.charLimb[char][coz][limb] > this._host.no_hands)
            {
               this._host.charLimb[char][coz][limb] = this._host.no_hands;
            }
            if (this._host.charFlesh[char][coz][limb] < 0 || this._host.charFlesh[char][coz][limb] > this._host.no_hands_flesh)
            {
               this._host.charFlesh[char][coz][limb] = 0;
            }
         }
         if (limb == 1 || limb == 4 || limb == 5 || limb == 14)
         {
            if (this._host.charLimb[char][coz][limb] < 1 && limb != 14)
            {
               this._host.charLimb[char][coz][limb] = 1;
            }
            if (this._host.charLimb[char][coz][limb] > this._host.no_legs)
            {
               this._host.charLimb[char][coz][limb] = this._host.no_legs;
            }
            if (this._host.charFlesh[char][coz][limb] < 0 && limb != 14 || this._host.charFlesh[char][coz][limb] > this._host.no_legs_flesh)
            {
               this._host.charFlesh[char][coz][limb] = 0;
            }
         }
      }

      public function ApplyTexture(model:Pivot3D, texture:Texture3D, transparent:int):void
      {
         this._host.material = new Shader3D();
         this._host.material.filters.push(new TextureMapFilter(texture));
         if (transparent == 2)
         {
            this._host.material.filters.push(new AlphaMaskFilter(0.5));
         }
         if (transparent > 0 && transparent < 2)
         {
            this._host.material.transparent = true;
            this._host.material.twoSided = true;
         }
         this._host.material.build();
         model.setMaterial(this._host.material);
         if (transparent == 1)
         {
            model.setLayer(10);
         }
      }

      public function BrowsingCostumes():int
      {
         var browsing:int = 0;
         browsing = 0;
         if (this._host.screen < 50 || this._host.screen == 60)
         {
            browsing = 1;
         }
         return browsing;
      }

      public function SameTexture(char:int, coz:int, sourceLimb:int, targetLimb:int):int
      {
         var same:int = 0;
         same = 0;
         if (this._host.charLimb[char][coz][sourceLimb] == this._host.charLimb[char][coz][targetLimb])
         {
            if (this._host.charR[char][coz][sourceLimb] == this._host.charR[char][coz][targetLimb] && this._host.charG[char][coz][sourceLimb] == this._host.charG[char][coz][targetLimb] && this._host.charB[char][coz][sourceLimb] == this._host.charB[char][coz][targetLimb])
            {
               if (this.RacialShade(char, coz, sourceLimb) == this.RacialShade(char, coz, targetLimb))
               {
                  same = 1;
               }
            }
         }
         return same;
      }

      public function GetRace(char:int):int
      {
         var race:int = 0;
         var c:int = 0;
         race = 0;
         c = int(this._host.charLimb[char][1][3]);
         if (c == 16 || c == 19 || c == 23 || c == 34 || c == 67 || c == 249)
         {
            race = 1;
         }
         if (c == 4 || c == 11 || c == 34 || c == 37 || c == 51 || c == 56 || c == 57 || c == 67 || c == 68 || c == 84 || c == 94 || c == 152 || c == 164 || c == 170 || c == 171 || c == 172 || c == 170 || c == 211 || c == 214 || c == 223 || c == 224 || c == 229 || c == 282 || c == 284)
         {
            race = 2;
         }
         return race;
      }

      public function FindFlesh(char:int, coz:int, limb:int):int
      {
         var c:int = 0;
         var f:int = 0;
         var shade:* = 0;
         c = int(this._host.charLimb[char][coz][limb]);
         f = int(this._host.charFlesh[char][coz][limb]);
         shade = 0;
         if (limb == 20)
         {
            if (f >= 1 && f <= 3 || f == 6)
            {
               shade = -1;
            }
            if (f == 4)
            {
               shade = 1;
            }
            if (f == 5)
            {
               shade = 2;
            }
         }
         if (limb == 2)
         {
            if (f >= 1 && f <= 8 || f == 22)
            {
               shade = -1;
            }
            if (f >= 9 && f <= 12)
            {
               shade = 4;
            }
            if (f >= 13 && f <= 15)
            {
               shade = 3;
            }
            if (f == 16)
            {
               shade = 5;
            }
            if (f == 17)
            {
               shade = 8;
            }
            if (f == 18)
            {
               shade = 1;
            }
            if (f == 19)
            {
               shade = 6;
            }
            if (f == 20)
            {
               shade = 7;
            }
            if (f > 22)
            {
               shade = f - 13;
            }
            if (f == 21)
            {
               shade = 2;
            }
         }
         if (limb == 8 || limb == 11)
         {
            if (f >= 1 && f <= 4)
            {
               shade = -1;
            }
            if (f == 5 || f == 6)
            {
               shade = 2;
            }
            if (f == 7 || f == 8)
            {
               shade = 3;
            }
            if (f == 9 || f == 10)
            {
               shade = 4;
            }
            if (f == 11 || f == 12)
            {
               shade = 1;
            }
            if (f == 13)
            {
               shade = 5;
            }
         }
         if (limb == 9 || limb == 12)
         {
            if (f >= 1 && f <= 4)
            {
               shade = -1;
            }
            if (f == 5 || f == 6)
            {
               shade = 2;
            }
            if (f == 7 || f == 8)
            {
               shade = 3;
            }
            if (f == 9 || f == 10)
            {
               shade = 4;
            }
            if (f == 11 || f == 12)
            {
               shade = 1;
            }
            if (f == 13)
            {
               shade = 5;
            }
         }
         if (limb == 10 || limb == 13)
         {
            if (f == 1 || f == 2)
            {
               shade = 1;
            }
            if (f == 3)
            {
               shade = 2;
            }
         }
         if (limb == 1 || limb == 4 || limb == 5)
         {
            if (limb <= 4)
            {
               shade = int(this._host.charFlesh[char][coz][4]);
            }
            else
            {
               shade = int(this._host.charFlesh[char][coz][5]);
            }
            if (c == 74 && shade == 0)
            {
               shade = 1;
            }
         }
         if (limb == 14 || limb == 15)
         {
            if (c == 0 || c >= 74 && c <= 76)
            {
               shade = -1;
            }
            if (c == -1 || c == -2)
            {
               shade = 6;
            }
         }
         return shade;
      }

      public function FindBareFeet(char:int, coz:int, limb:int):int
      {
         var foot:int = 0;
         var c:int = 0;
         foot = 1;
         c = int(this._host.charLimb[char][coz][limb]);
         if (c == 0)
         {
            foot = 0;
         }
         if (c == 52 || c == 70)
         {
            foot = -1;
         }
         if (c == 32 || c == 33 || c == 51 || c == 69)
         {
            foot = -2;
         }
         return foot;
      }

      public function RacialShade(char:int, coz:int, limb:int):int
      {
         var race:int = 0;
         var shade:int = 0;
         race = this.GetRace(char);
         shade = 0;
         if (race > 0)
         {
            shade = this.FindFlesh(char, coz, limb);
         }
         if (limb == 1 && (shade != 1 || this._host.charBaggy[char][coz][4] > 0))
         {
            shade = 0;
         }
         if (shade > 0 && race == 2)
         {
            shade += 20;
         }
         return shade;
      }

      public function HairShade(hair:int):int
      {
         var shade:int = 0;
         shade = 0;
         if (hair == 2 || hair == 4 || hair == 6 || hair == 8 || hair == 10 || hair == 11)
         {
            shade = 1;
         }
         return shade;
      }

      public function ChangeFilter(material:Shader3D, layer:int, r:Number, g:Number, b:Number):void
      {
         material.filters[layer].r = r;
         material.filters[layer].g = g;
         material.filters[layer].b = b;
      }

      public function OffsetSkinTones(material:Shader3D, layer:int, char:int, coz:int):void
      {
         material.filters[layer].r = this.OffsetSkinTone(material.filters[layer].r, this._host.charR[char][coz][3]);
         material.filters[layer].g = this.OffsetSkinTone(material.filters[layer].g, this._host.charG[char][coz][3]);
         material.filters[layer].b = this.OffsetSkinTone(material.filters[layer].b, this._host.charB[char][coz][3]);
      }

      public function OffsetSkinTone(materialValue:Number, skinValue:Number):Number
      {
         var offsetValue:Number = NaN;
         offsetValue = 1;
         if (skinValue < 1)
         {
            offsetValue = 1 + (1 - skinValue) * 1.5;
         }
         if (skinValue > 1)
         {
            offsetValue = 1 - (skinValue - 1) * 0.67;
         }
         return offsetValue * materialValue;
      }

      public function ApplyFleshColour(material:Shader3D, layer:int, char:int, coz:int, flesh:int):void
      {
         this.ChangeFilter(material, layer, this._host.charR[char][coz][3], this._host.charG[char][coz][3], this._host.charB[char][coz][3]);
         this.OffsetSkinTones(material, 1, char, coz);
         if (this.BlackoutPortrait(char))
         {
            this.ChangeFilter(material, layer, 0, 0, 0);
         }
      }

      public function ApplyCostume(cyc:int, char:int, coz:int):void
      {
         for (this._host.limb = 1; this._host.limb <= this._host.no_limbs; ++this._host.limb)
         {
            this.ApplyLimb(cyc, char, coz, this._host.limb);
         }
         this.ApplyHair(cyc, char, coz);
         this.ApplyHeadwear(cyc, char, coz);
         this.ApplyFace(cyc, char);
         if (this.BlackoutPortrait(char))
         {
            this.UpdateCostume(cyc, char, coz);
         }
      }

      public function ApplyLimb(cyc:int, char:int, coz:int, limb:int):void
      {
         var id:int = 0;
         if (limb == 20)
         {
            this._host.material = new Shader3D();
            this._host.n = 0;
            this._host.material.filters.push(new TextureMapFilter(this._host.tNeck[this._host.charLimb[char][coz][limb]]));
            this._host.n += 1;
            this._host.material.filters.push(new ColorFilter(16777215));
            this.ChangeFilter(this._host.material, this._host.n, this._host.charR[char][coz][limb], this._host.charG[char][coz][limb], this._host.charB[char][coz][limb]);
            this._host.flesh = this.FindFlesh(char, coz, limb);
            if (this._host.flesh != 0 || this.BrowsingCostumes() > 0)
            {
               if (this._host.flesh >= 0)
               {
                  this._host.tex = this._host.tNeckBase[this._host.flesh];
               }
               else
               {
                  this._host.tex = this._host.tWhite;
               }
               this._host.n += 1;
               this._host.material.filters.push(new TextureMapFilter(this._host.tex, 1, BlendMode.SCREEN));
               this._host.n += 1;
               this._host.material.filters.push(new ColorFilter(16777215));
               this.ApplyFleshColour(this._host.material, this._host.n, char, coz, this._host.flesh);
               this._host.n += 1;
               this._host.material.filters.push(new TextureMapFilter(this._host.tNeckFlesh[this._host.charFlesh[char][coz][limb]], 1, BlendMode.MULTIPLY));
            }
            this._host.shade = this.RacialShade(char, coz, limb);
            if (this._host.shade != 0 || this.BrowsingCostumes() > 0)
            {
               if (this._host.shade >= 0)
               {
                  this._host.tex = this._host.tNeckShade[this._host.shade];
               }
               else
               {
                  this._host.tex = this._host.tSkinColour[this.GetRace(char)];
               }
               this._host.material.filters.push(new TextureMapFilter(this._host.tex));
            }
            this._host.material.build();
            this._host.pModel[cyc].getChildByName("Neck").setMaterial(this._host.material, false);
            this._host.pLimbTex[cyc][limb] = this._host.material;
         }
         if (limb == 2)
         {
            this._host.material = new Shader3D();
            this._host.n = 0;
            this._host.material.filters.push(new TextureMapFilter(this._host.tBody[this._host.charLimb[char][coz][limb]]));
            this._host.n += 1;
            this._host.material.filters.push(new ColorFilter(16777215));
            this.ChangeFilter(this._host.material, this._host.n, this._host.charR[char][coz][limb], this._host.charG[char][coz][limb], this._host.charB[char][coz][limb]);
            this._host.flesh = this.FindFlesh(char, coz, limb);
            if (this._host.flesh != 0 || this.BrowsingCostumes() > 0)
            {
               if (this._host.flesh >= 0)
               {
                  this._host.tex = this._host.tBodyBase[this._host.flesh];
               }
               else
               {
                  this._host.tex = this._host.tWhite;
               }
               this._host.n += 1;
               this._host.material.filters.push(new TextureMapFilter(this._host.tex, 1, BlendMode.SCREEN));
               this._host.n += 1;
               this._host.material.filters.push(new ColorFilter(16777215));
               this.ApplyFleshColour(this._host.material, this._host.n, char, coz, this._host.flesh);
               this._host.n += 1;
               this._host.material.filters.push(new TextureMapFilter(this._host.tBodyFlesh[this._host.charFlesh[char][coz][limb]], 1, BlendMode.MULTIPLY));
            }
            this._host.shade = this.RacialShade(char, coz, limb);
            if (this._host.shade != 0 || this.BrowsingCostumes() > 0)
            {
               if (this._host.shade >= 0)
               {
                  this._host.tex = this._host.tBodyShade[this._host.shade];
               }
               else
               {
                  this._host.tex = this._host.tSkinColour[this.GetRace(char)];
               }
               this._host.n += 1;
               this._host.material.filters.push(new TextureMapFilter(this._host.tex));
            }
            this._host.material.build();
            this._host.pModel[cyc].getChildByName(this._host.limbName[limb]).setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Body_Bag").setMaterial(this._host.material, false);
            this._host.pLimbTex[cyc][limb] = this._host.material;
         }
         if (limb >= 8 && limb <= 9 || limb >= 11 && limb <= 12)
         {
            this._host.material = new Shader3D();
            this._host.n = 0;
            this._host.material.filters.push(new TextureMapFilter(this._host.tArm[this._host.charLimb[char][coz][limb]]));
            this._host.n += 1;
            this._host.material.filters.push(new ColorFilter(16777215));
            this.ChangeFilter(this._host.material, this._host.n, this._host.charR[char][coz][limb], this._host.charG[char][coz][limb], this._host.charB[char][coz][limb]);
            this._host.flesh = this.FindFlesh(char, coz, limb);
            if (this._host.flesh != 0 || this.BrowsingCostumes() > 0)
            {
               if (this._host.flesh >= 0)
               {
                  this._host.tex = this._host.tArmBase[this._host.flesh];
               }
               else
               {
                  this._host.tex = this._host.tWhite;
               }
               this._host.n += 1;
               this._host.material.filters.push(new TextureMapFilter(this._host.tex, 1, BlendMode.SCREEN));
               this._host.n += 1;
               this._host.material.filters.push(new ColorFilter(16777215));
               this.ApplyFleshColour(this._host.material, this._host.n, char, coz, this._host.flesh);
               this._host.n += 1;
               this._host.material.filters.push(new TextureMapFilter(this._host.tArmFlesh[this._host.charFlesh[char][coz][limb]], 1, BlendMode.MULTIPLY));
            }
            this._host.shade = this.RacialShade(char, coz, limb);
            if (this._host.shade != 0 || this.BrowsingCostumes() > 0)
            {
               if (this._host.shade >= 0)
               {
                  this._host.tex = this._host.tArmShade[this._host.shade];
               }
               else
               {
                  this._host.tex = this._host.tSkinColour[this.GetRace(char)];
               }
               this._host.n += 1;
               this._host.material.filters.push(new TextureMapFilter(this._host.tex));
            }
            if (limb <= 9)
            {
               id = 8;
            }
            else
            {
               id = 11;
            }
            if (this._host.charPads[char][coz][id] > 0 || this.BrowsingCostumes() > 0)
            {
               if (this._host.charPads[char][coz][id] > 0 && this.BlackoutPortrait(char) == 0)
               {
                  if (this._host.charPads[char][coz][id] == 4)
                  {
                     this._host.tex = this._host.tPadBase[3];
                  }
                  else if (this._host.charPads[char][coz][id] == 8 || this._host.charPads[char][coz][id] == 10)
                  {
                     this._host.tex = this._host.tPadBase[4];
                  }
                  else
                  {
                     this._host.tex = this._host.tPadBase[1];
                  }
               }
               else
               {
                  this._host.tex = this._host.tPadBase[0];
               }
               this._host.n += 1;
               this._host.material.filters.push(new TextureMapFilter(this._host.tex, 2, BlendMode.SCREEN));
               if (this.BlackoutPortrait(char))
               {
                  this._host.tex = this._host.tElbowPad[0];
               }
               else
               {
                  this._host.tex = this._host.tElbowPad[this._host.charPads[char][coz][id]];
               }
               this._host.n += 1;
               this._host.material.filters.push(new TextureMapFilter(this._host.tex, 2, BlendMode.MULTIPLY));
            }
            this._host.material.build();
            this._host.pModel[cyc].getChildByName(this._host.limbName[limb]).setMaterial(this._host.material, false);
            if (limb == 9)
            {
               this._host.pModel[cyc].getChildByName("R_ArmBag").setMaterial(this._host.material, false);
            }
            if (limb == 12)
            {
               this._host.pModel[cyc].getChildByName("L_ArmBag").setMaterial(this._host.material, false);
            }
            this._host.pLimbTex[cyc][limb] = this._host.material;
         }
         if (limb == 10 || limb == 13)
         {
            this._host.material = new Shader3D();
            this._host.n = 0;
            this._host.material.filters.push(new TextureMapFilter(this._host.tHand[this._host.charLimb[char][coz][limb]]));
            this._host.n += 1;
            this._host.material.filters.push(new ColorFilter(16777215));
            this.ChangeFilter(this._host.material, this._host.n, this._host.charR[char][coz][limb], this._host.charG[char][coz][limb], this._host.charB[char][coz][limb]);
            this._host.flesh = this.FindFlesh(char, coz, limb);
            if (this._host.flesh != 0 || this.BrowsingCostumes() > 0)
            {
               if (this._host.flesh >= 0)
               {
                  this._host.tex = this._host.tHandBase[this._host.flesh];
               }
               else
               {
                  this._host.tex = this._host.tWhite;
               }
               this._host.n += 1;
               this._host.material.filters.push(new TextureMapFilter(this._host.tex, 1, BlendMode.SCREEN));
               this._host.n += 1;
               this._host.material.filters.push(new ColorFilter(16777215));
               this.ApplyFleshColour(this._host.material, this._host.n, char, coz, this._host.flesh);
               this._host.n += 1;
               this._host.material.filters.push(new TextureMapFilter(this._host.tHandFlesh[this._host.charFlesh[char][coz][limb]], 1, BlendMode.MULTIPLY));
            }
            this._host.shade = this.RacialShade(char, coz, limb);
            if (this._host.shade > 0 || this.BrowsingCostumes() > 0)
            {
               this._host.material.filters.push(new TextureMapFilter(this._host.tHandShade[this._host.shade]));
            }
            this._host.material.build();
            this._host.pModel[cyc].getChildByName(this._host.limbName[limb]).setMaterial(this._host.material, true);
            this._host.pLimbTex[cyc][limb] = this._host.material;
         }
         if (limb == 1 || limb == 4 || limb == 5 || limb == 14)
         {
            if (this._host.charLimb[char][coz][limb] > 0 || this.BrowsingCostumes() > 0 || limb != 14)
            {
               this._host.material = new Shader3D();
               this._host.n = 0;
               this._host.material.filters.push(new TextureMapFilter(this._host.tLegs[this._host.charLimb[char][coz][limb]]));
               this._host.n += 1;
               this._host.material.filters.push(new ColorFilter(16777215));
               this.ChangeFilter(this._host.material, this._host.n, this._host.charR[char][coz][limb], this._host.charG[char][coz][limb], this._host.charB[char][coz][limb]);
               this._host.flesh = this.FindFlesh(char, coz, limb);
               if (this._host.flesh != 0 || this.BrowsingCostumes() > 0)
               {
                  if (limb <= 4)
                  {
                     id = 4;
                  }
                  else
                  {
                     id = 5;
                  }
                  if (this._host.flesh >= 0)
                  {
                     this._host.tex = this._host.tLegBase[this._host.flesh];
                  }
                  else
                  {
                     this._host.tex = this._host.tWhite;
                  }
                  if (limb == 1 && this._host.flesh != 1 || limb == 14 || this._host.flesh != this._host.charFlesh[char][coz][id])
                  {
                     this._host.tex = this._host.tBlack;
                  }
                  this._host.n += 1;
                  this._host.material.filters.push(new TextureMapFilter(this._host.tex, 1, BlendMode.SCREEN));
                  this._host.n += 1;
                  this._host.material.filters.push(new ColorFilter(16777215));
                  this.ChangeFilter(this._host.material, 3, this._host.charR[char][coz][3], this._host.charG[char][coz][3], this._host.charB[char][coz][3]);
                  if (this._host.flesh >= 0 || limb != 14)
                  {
                     this.OffsetSkinTones(this._host.material, 1, char, coz);
                  }
                  this._host.tex = this._host.tLegFlesh[this._host.charFlesh[char][coz][id]];
                  if (limb == 1 && this._host.flesh != 1 || limb == 14)
                  {
                     this._host.tex = this._host.tLegFlesh[0];
                  }
                  this._host.n += 1;
                  this._host.material.filters.push(new TextureMapFilter(this._host.tex, 1, BlendMode.MULTIPLY));
               }
               this._host.shade = this.RacialShade(char, coz, limb);
               if (this._host.shade != 0 || this.BrowsingCostumes() > 0)
               {
                  if (this._host.shade >= 0)
                  {
                     this._host.tex = this._host.tLegShade[this._host.shade];
                  }
                  else
                  {
                     this._host.tex = this._host.tSkinColour[this.GetRace(char)];
                  }
                  this._host.n += 1;
                  this._host.material.filters.push(new TextureMapFilter(this._host.tex));
               }
               if (limb == 4 || limb == 5)
               {
                  if (this._host.charPads[char][coz][4] > 0 || this.BrowsingCostumes() > 0)
                  {
                     if (this._host.charPads[char][coz][4] > 0 && this.BlackoutPortrait(char) == 0)
                     {
                        this._host.tex = this._host.tPadBase[2];
                     }
                     else
                     {
                        this._host.tex = this._host.tPadBase[0];
                     }
                     this._host.n += 1;
                     this._host.material.filters.push(new TextureMapFilter(this._host.tex, 2, BlendMode.SCREEN));
                     if (this.BlackoutPortrait(char))
                     {
                        this._host.tex = this._host.tKneePads[0];
                     }
                     else
                     {
                        this._host.tex = this._host.tKneePads[this._host.charPads[char][coz][4]];
                     }
                     this._host.n += 1;
                     this._host.material.filters.push(new TextureMapFilter(this._host.tex, 2, BlendMode.MULTIPLY));
                  }
               }
               this._host.material.build();
               this._host.pModel[cyc].getChildByName(this._host.limbName[limb]).setMaterial(this._host.material, false);
               if (limb > 1)
               {
                  if (limb == 4 || limb == 5)
                  {
                     this._host.adder = 2;
                  }
                  else
                  {
                     this._host.adder = 1;
                  }
                  this._host.pModel[cyc].getChildByName(this._host.limbName[limb + this._host.adder]).setMaterial(this._host.material, false);
               }
               if (limb == 1)
               {
                  this._host.pModel[cyc].getChildByName("R_Short").setMaterial(this._host.material, false);
                  this._host.pModel[cyc].getChildByName("L_Short").setMaterial(this._host.material, false);
               }
               if (limb == 5)
               {
                  this._host.pModel[cyc].getChildByName("R_LegBag").setMaterial(this._host.material, false);
                  this._host.pModel[cyc].getChildByName("L_LegBag").setMaterial(this._host.material, false);
               }
               this._host.pLimbTex[cyc][limb] = this._host.material;
            }
         }
         if (limb == 14 && (this._host.charLimb[char][coz][limb] <= 0 || this.BrowsingCostumes() > 0))
         {
            trace("Texturing feet");
            this._host.material = new Shader3D();
            if (this._host.charLimb[char][coz][limb] > 0)
            {
               this._host.tex = this._host.tLegs[this._host.charLimb[char][coz][limb]];
            }
            else
            {
               this._host.tex = this._host.tFoot[Math.abs(this._host.charLimb[char][coz][limb])];
            }
            this._host.material.filters.push(new TextureMapFilter(this._host.tex));
            this._host.material.filters.push(new ColorFilter(16777215));
            this.ChangeFilter(this._host.material, 1, this._host.charR[char][coz][3], this._host.charG[char][coz][3], this._host.charB[char][coz][3]);
            this._host.shade = this.RacialShade(char, coz, limb);
            if (this._host.shade != 0 || this.BrowsingCostumes() > 0)
            {
               if (this._host.shade >= 0)
               {
                  this._host.tex = this._host.tLegShade[this._host.shade];
               }
               else
               {
                  this._host.tex = this._host.tSkinColour[this.GetRace(char)];
               }
               this._host.material.filters.push(new TextureMapFilter(this._host.tex));
            }
            this._host.material.build();
            this._host.pModel[cyc].getChildByName("R_Toes").setMaterial(this._host.material);
            this._host.pModel[cyc].getChildByName("L_Toes").setMaterial(this._host.material);
            this._host.pLimbTex[cyc][99] = this._host.material;
         }
         this.UpdateModelVisibility(cyc, char, coz, limb);
      }

      public function ApplyFace(cyc:int, char:int):void
      {
         this._host.material = new Shader3D();
         this._host.n = 0;
         this._host.material.filters.push(new TextureMapFilter(this._host.tFace[this._host.charLimb[char][1][3]]));
         this._host.n += 1;
         this._host.material.filters.push(new ColorFilter(16777215));
         this._host.pEyes[cyc] = this._host.charEyes[char];
         this._host.pOldEyes[cyc] = this._host.pEyes[cyc];
         this._host.n += 1;
         this._host.material.filters.push(new TextureMapFilter(this._host.tEyes[100 + this._host.pEyes[cyc]], 1, BlendMode.SCREEN));
         this._host.pEyeLayer[cyc] = this._host.n;
         this._host.n += 1;
         this._host.material.filters.push(new TextureMapFilter(this._host.tEyes[this._host.pEyes[cyc]], 1, BlendMode.MULTIPLY));
         this._host.pMouth[cyc] = 0;
         this._host.pOldMouth[cyc] = 0;
         this._host.n += 1;
         this._host.material.filters.push(new TextureMapFilter(this._host.tMouth[this._host.pMouth[cyc]], 2, BlendMode.MULTIPLY));
         this._host.pMouthLayer[cyc] = this._host.n;
         this._host.material.filters[this._host.n].offsetY = this.MouthOffset(this._host.charLimb[char][1][3]);
         if ((this._host.charShave[char] == 0 || this._host.charBeard[char] == 0) && this.BrowsingCostumes() == 0)
         {
            this._host.n += 1;
            this._host.material.filters.push(new TextureMapFilter(this._host.tMouth[10 + this._host.pMouth[cyc]], 2, BlendMode.SCREEN));
            this._host.material.filters[this._host.n].offsetY = this.MouthOffset(this._host.charLimb[char][1][3]);
         }
         if (this._host.charShave[char] > 0 || this.BrowsingCostumes() > 0)
         {
            this._host.n += 1;
            this._host.material.filters.push(new TextureMapFilter(this._host.tShave[this._host.charShave[char]]));
         }
         if (this._host.charBeard[char] > 0 || this.BrowsingCostumes() > 0)
         {
            this._host.n += 1;
            this._host.material.filters.push(new TextureMapFilter(this._host.tBeard[this._host.charBeard[char]]));
         }
         this._host.pBrows[cyc] = this._host.charBrows[char];
         this._host.pOldBrows[cyc] = this._host.pBrows[cyc];
         this._host.n += 1;
         if (this._host.charGender[char] == 1)
         {
            this._host.material.filters.push(new TextureMapFilter(this._host.tBrows[3 + this._host.pBrows[cyc]]));
         }
         else
         {
            this._host.material.filters.push(new TextureMapFilter(this._host.tBrows[this._host.pBrows[cyc]]));
         }
         this._host.pBrowLayer[cyc] = this._host.n;
         this._host.material.build();
         this._host.pModel[cyc].getChildByName("Head").setMaterial(this._host.material, false);
         this.ChangeFilter(this._host.material, 1, this._host.charR[char][1][3], this._host.charG[char][1][3], this._host.charB[char][1][3]);
         this._host.pLimbTex[cyc][3] = this._host.material;
         this.FacialExpressions(cyc);
      }

      public function MouthOffset(c:int):Number
      {
         var offset:Number = NaN;
         offset = 0;
         if (c == 6 || c >= 39 && c <= 41 || c == 47 || c == 49)
         {
            offset = 0.01;
         }
         return offset;
      }

      public function ApplyHair(cyc:int, char:int, coz:int):void
      {
         this._host.material = new Shader3D();
         this._host.material.filters.push(new TextureMapFilter(this._host.tHair[this._host.charLimb[char][coz][18]]));
         this._host.material.filters.push(new ColorFilter(16777215));
         this.ChangeFilter(this._host.material, 1, this._host.charR[char][coz][18], this._host.charG[char][coz][18], this._host.charB[char][coz][18]);
         this._host.material.build();
         this._host.pModel[cyc].getChildByName("Head").setMaterial(this._host.material, true);
         this._host.pLimbTex[cyc][18] = this._host.material;
         if (this._host.charHairLength[char] > 0 || this.BrowsingCostumes() > 0)
         {
            this._host.material = new Shader3D();
            this._host.material.filters.push(new TextureMapFilter(this._host.tHair[this._host.charLimb[char][coz][19]]));
            this._host.material.filters.push(new ColorFilter(16777215));
            this.ChangeFilter(this._host.material, 1, this._host.charR[char][coz][18], this._host.charG[char][coz][18], this._host.charB[char][coz][18]);
            this._host.material.build();
            this._host.pModel[cyc].getChildByName("H_Long").setMaterial(this._host.material, true);
            this._host.pLimbTex[cyc][19] = this._host.material;
         }
         this.UpdateHairstyle(cyc, char, coz);
         if (this._host.charLimb[char][coz][21] > 0 || this.BrowsingCostumes() > 0)
         {
            this._host.material = new Shader3D();
            this._host.material.filters.push(new TextureMapFilter(this._host.tAlphaBeard[this._host.charLimb[char][coz][21]]));
            this._host.material.filters.push(new ColorFilter(16777215));
            this.ChangeFilter(this._host.material, 1, this._host.charR[char][coz][21], this._host.charG[char][coz][21], this._host.charB[char][coz][21]);
            this._host.material.transparent = true;
            this._host.material.build();
            this._host.model = this._host.pModel[cyc].getChildByName("Beard");
            this._host.model.setMaterial(this._host.material, true);
            this._host.pLimbTex[cyc][21] = this._host.material;
            if (this._host.charLimb[char][coz][21] == 0)
            {
               this._host.model.visible = false;
            }
            this._host.model.setLayer(300 + cyc);
            this._host.model.setShadowsProperties(false, true, true);
         }
      }

      public function ApplyHeadwear(cyc:int, char:int, coz:int):void
      {
         this._host.limb = 22;
         if (this._host.charLimb[char][coz][this._host.limb] > 0 || this.BrowsingCostumes() > 0)
         {
            this._host.material = new Shader3D();
            this._host.material.filters.push(new TextureMapFilter(this._host.tHat[1]));
            this._host.material.filters.push(new ColorFilter(16777215));
            this.ChangeFilter(this._host.material, 1, this._host.charR[char][coz][this._host.limb], this._host.charG[char][coz][this._host.limb], this._host.charB[char][coz][this._host.limb]);
            this._host.material.build();
            this._host.pModel[cyc].getChildByName("Specs").setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Bandana").setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Hat").setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Cap").setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Band01").setMaterial(this._host.material, true);
            this._host.pModel[cyc].getChildByName("Horns").setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Hood").setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Longcoat").setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Drew Kilt").setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Penta mask").setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Glasses").setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Belt").setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Beard02").setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Beard03").setMaterial(this._host.material, false);
            this._host.pModel[cyc].getChildByName("Beard04").setMaterial(this._host.material, false);
            this._host.pLimbTex[cyc][this._host.limb] = this._host.material;
         }
         if (this._host.charLimb[char][coz][this._host.limb] == 1 || this._host.charLimb[char][coz][this._host.limb] == 2 || this.BrowsingCostumes() > 0)
         {
            this._host.material = new Shader3D();
            this._host.material.filters.push(new TextureMapFilter(this._host.tHat[0]));
            this._host.material.filters.push(new ColorFilter(16777215));
            this.ChangeFilter(this._host.material, 1, this._host.charR[char][coz][this._host.limb], this._host.charG[char][coz][this._host.limb], this._host.charB[char][coz][this._host.limb]);
            this._host.material.build();
            this._host.pModel[cyc].getChildByName("Lenses").setMaterial(this._host.material, false);
            this._host.pLimbTex[cyc][0] = this._host.material;
         }
         this.UpdateHeadwear(cyc, char, coz);
      }

      public function BlackoutPortrait(char:int):int
      {
         var blackout:int = 0;
         blackout = 0;
         if (this._host.gamMode > 0 && this._host.charVacant[char] > 0)
         {
            if (this._host.screen == 11 || this._host.screen == 20)
            {
               blackout = 1;
               trace("Blacking out char " + char);
            }
         }
         return blackout;
      }

      public function UpdateCostume(cyc:int, char:int, coz:int):void
      {
         for (this._host.limb = 1; this._host.limb <= this._host.no_limbs; ++this._host.limb)
         {
            this.UpdateLimb(cyc, char, coz, this._host.limb);
         }
      }

      public function UpdateLimb(cyc:int, char:int, coz:int, limb:int):void
      {
         var id:int = 0;
         trace("Updating limb " + limb);
         if (limb != 6 && limb != 7 && limb != 15 && limb != 16 && limb != 17 && limb != 19)
         {
            trace("cyc=" + cyc + " char=" + char + " coz=" + coz);
            this.ChangeFilter(this._host.pLimbTex[cyc][limb], 1, this._host.charR[char][coz][limb], this._host.charG[char][coz][limb], this._host.charB[char][coz][limb]);
            if (this.BlackoutPortrait(char))
            {
               this.ChangeFilter(this._host.pLimbTex[cyc][limb], 1, 0, 0, 0);
            }
         }
         if (limb == 22)
         {
            this.UpdateHeadwear(cyc, char, coz);
         }
         if (limb == 18)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tHair[this._host.charLimb[char][coz][limb]];
            this.UpdateHairstyle(cyc, char, coz);
         }
         if (limb == 3)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tFace[this._host.charLimb[char][coz][limb]];
            this._host.pLimbTex[cyc][limb].filters[this._host.pMouthLayer[cyc] + 1].texture = this._host.tShave[this._host.charShave[char]];
            this._host.pLimbTex[cyc][limb].filters[this._host.pMouthLayer[cyc] + 2].texture = this._host.tBeard[this._host.charBeard[char]];
         }
         if (limb == 21)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tAlphaBeard[this._host.charLimb[char][coz][limb]];
         }
         if (limb == 20)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tNeck[this._host.charLimb[char][coz][limb]];
            this._host.flesh = this.FindFlesh(char, coz, limb);
            this.ApplyFleshColour(this._host.pLimbTex[cyc][limb], 3, char, coz, this._host.flesh);
            if (this._host.flesh >= 0)
            {
               this._host.tex = this._host.tNeckBase[this._host.flesh];
            }
            else
            {
               this._host.tex = this._host.tWhite;
            }
            this._host.pLimbTex[cyc][limb].filters[2].texture = this._host.tex;
            this._host.pLimbTex[cyc][limb].filters[4].texture = this._host.tNeckFlesh[this._host.charFlesh[char][coz][limb]];
            this._host.shade = this.RacialShade(char, coz, limb);
            if (this._host.shade >= 0)
            {
               this._host.tex = this._host.tNeckShade[this._host.shade];
            }
            else
            {
               this._host.tex = this._host.tSkinColour[this.GetRace(char)];
            }
            this._host.pLimbTex[cyc][limb].filters[5].texture = this._host.tex;
         }
         if (limb == 2)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tBody[this._host.charLimb[char][coz][limb]];
            this._host.flesh = this.FindFlesh(char, coz, limb);
            this.ApplyFleshColour(this._host.pLimbTex[cyc][limb], 3, char, coz, this._host.flesh);
            if (this._host.flesh >= 0)
            {
               this._host.tex = this._host.tBodyBase[this._host.flesh];
            }
            else
            {
               this._host.tex = this._host.tWhite;
            }
            this._host.pLimbTex[cyc][limb].filters[2].texture = this._host.tex;
            this._host.pLimbTex[cyc][limb].filters[4].texture = this._host.tBodyFlesh[this._host.charFlesh[char][coz][limb]];
            this._host.shade = this.RacialShade(char, coz, limb);
            if (this._host.shade >= 0)
            {
               this._host.tex = this._host.tBodyShade[this._host.shade];
            }
            else
            {
               this._host.tex = this._host.tSkinColour[this.GetRace(char)];
            }
            this._host.pLimbTex[cyc][limb].filters[5].texture = this._host.tex;
         }
         if (limb >= 8 && limb <= 9 || limb >= 11 && limb <= 12)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tArm[this._host.charLimb[char][coz][limb]];
            this._host.flesh = this.FindFlesh(char, coz, limb);
            this.ApplyFleshColour(this._host.pLimbTex[cyc][limb], 3, char, coz, this._host.flesh);
            if (this._host.flesh >= 0)
            {
               this._host.tex = this._host.tArmBase[this._host.flesh];
            }
            else
            {
               this._host.tex = this._host.tWhite;
            }
            this._host.pLimbTex[cyc][limb].filters[2].texture = this._host.tex;
            this._host.pLimbTex[cyc][limb].filters[4].texture = this._host.tArmFlesh[this._host.charFlesh[char][coz][limb]];
            this._host.shade = this.RacialShade(char, coz, limb);
            if (this._host.shade >= 0)
            {
               this._host.tex = this._host.tArmShade[this._host.shade];
            }
            else
            {
               this._host.tex = this._host.tSkinColour[this.GetRace(char)];
            }
            this._host.pLimbTex[cyc][limb].filters[5].texture = this._host.tex;
            if (limb <= 9)
            {
               this._host.n = 8;
            }
            else
            {
               this._host.n = 11;
            }
            if (this._host.charPads[char][coz][this._host.n] > 0 && this.BlackoutPortrait(char) == 0)
            {
               if (this._host.charPads[char][coz][this._host.n] == 4)
               {
                  this._host.tex = this._host.tPadBase[3];
               }
               else if (this._host.charPads[char][coz][this._host.n] == 8 || this._host.charPads[char][coz][this._host.n] == 10)
               {
                  this._host.tex = this._host.tPadBase[4];
               }
               else
               {
                  this._host.tex = this._host.tPadBase[1];
               }
            }
            else
            {
               this._host.tex = this._host.tPadBase[0];
            }
            this._host.pLimbTex[cyc][limb].filters[6].texture = this._host.tex;
            if (this.BlackoutPortrait(char))
            {
               this._host.tex = this._host.tElbowPad[0];
            }
            else
            {
               this._host.tex = this._host.tElbowPad[this._host.charPads[char][coz][this._host.n]];
            }
            this._host.pLimbTex[cyc][limb].filters[7].texture = this._host.tex;
         }
         if (limb == 10 || limb == 13)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tHand[this._host.charLimb[char][coz][limb]];
            this._host.flesh = this.FindFlesh(char, coz, limb);
            this.ApplyFleshColour(this._host.pLimbTex[cyc][limb], 3, char, coz, this._host.flesh);
            if (this._host.flesh >= 0)
            {
               this._host.tex = this._host.tHandBase[this._host.flesh];
            }
            else
            {
               this._host.tex = this._host.tWhite;
            }
            this._host.pLimbTex[cyc][limb].filters[2].texture = this._host.tex;
            this._host.pLimbTex[cyc][limb].filters[4].texture = this._host.tHandFlesh[this._host.charFlesh[char][coz][limb]];
            this._host.pLimbTex[cyc][limb].filters[5].texture = this._host.tHandShade[this.RacialShade(char, coz, limb)];
         }
         if (limb == 1 || limb == 4 || limb == 5 || limb == 14)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tLegs[this._host.charLimb[char][coz][limb]];
            if (limb <= 4)
            {
               id = 4;
            }
            else
            {
               id = 5;
            }
            this._host.flesh = this.FindFlesh(char, coz, limb);
            this.ChangeFilter(this._host.pLimbTex[cyc][limb], 3, this._host.charR[char][coz][3], this._host.charG[char][coz][3], this._host.charB[char][coz][3]);
            if (this._host.flesh >= 0 || limb != 14)
            {
               this.OffsetSkinTones(this._host.pLimbTex[cyc][limb], 1, char, coz);
            }
            if (this.BlackoutPortrait(char))
            {
               this.ChangeFilter(this._host.pLimbTex[cyc][limb], 3, 0, 0, 0);
            }
            if (this._host.flesh >= 0)
            {
               this._host.tex = this._host.tLegBase[this._host.flesh];
            }
            else
            {
               this._host.tex = this._host.tWhite;
            }
            if (limb == 1 && this._host.flesh != 1 || limb == 14 || this._host.flesh != this._host.charFlesh[char][coz][id])
            {
               this._host.tex = this._host.tBlack;
            }
            this._host.pLimbTex[cyc][limb].filters[2].texture = this._host.tex;
            this._host.tex = this._host.tLegFlesh[this._host.charFlesh[char][coz][id]];
            if (limb == 1 && this._host.flesh != 1 || limb == 14)
            {
               this._host.tex = this._host.tLegFlesh[0];
            }
            this._host.pLimbTex[cyc][limb].filters[4].texture = this._host.tex;
            this._host.shade = this.RacialShade(char, coz, limb);
            if (this._host.shade >= 0)
            {
               this._host.tex = this._host.tLegShade[this._host.shade];
            }
            else
            {
               this._host.tex = this._host.tSkinColour[this.GetRace(char)];
            }
            this._host.pLimbTex[cyc][limb].filters[5].texture = this._host.tex;
         }
         if (limb == 4 || limb == 5)
         {
            if (this._host.charPads[char][coz][4] > 0 && this.BlackoutPortrait(char) == 0)
            {
               this._host.tex = this._host.tPadBase[2];
            }
            else
            {
               this._host.tex = this._host.tPadBase[0];
            }
            this._host.pLimbTex[cyc][limb].filters[6].texture = this._host.tex;
            if (this.BlackoutPortrait(char))
            {
               this._host.tex = this._host.tKneePads[0];
            }
            else
            {
               this._host.tex = this._host.tKneePads[this._host.charPads[char][coz][4]];
            }
            this._host.pLimbTex[cyc][limb].filters[7].texture = this._host.tex;
         }
         if (limb == 14 && this._host.charLimb[char][coz][limb] <= 0)
         {
            this._host.pLimbTex[cyc][99].filters[0].texture = this._host.tFoot[Math.abs(this._host.charLimb[char][coz][limb])];
            this.ChangeFilter(this._host.pLimbTex[cyc][99], 1, this._host.charR[char][coz][3], this._host.charG[char][coz][3], this._host.charB[char][coz][3]);
            if (this.BlackoutPortrait(char))
            {
               this.ChangeFilter(this._host.pLimbTex[cyc][99], 1, 0, 0, 0);
            }
            this._host.shade = this.RacialShade(char, coz, limb);
            if (this._host.shade >= 0)
            {
               this._host.tex = this._host.tLegShade[this._host.shade];
            }
            else
            {
               this._host.tex = this._host.tSkinColour[this.GetRace(char)];
            }
            this._host.pLimbTex[cyc][99].filters[2].texture = this._host.tex;
         }
         if (limb != 10)
         {
            this.UpdateModelVisibility(cyc, char, coz, limb);
         }
      }

      public function UpdateHairstyle(cyc:int, char:int, coz:int):void
      {
         var requiredHair:int = 0;
         var v:int = 0;
         trace("Changing hairstyle to " + this._host.charHairStyle[char]);
         requiredHair = int(this._host.charHairStyle[char]);
         if (this._host.charLimb[char][coz][22] == 3 || this._host.charLimb[char][coz][22] == 10 || this._host.charLimb[char][coz][22] == 11)
         {
            requiredHair = 0;
         }
         if (this._host.charLimb[char][coz][22] >= 4 && this._host.charLimb[char][coz][22] <= 7)
         {
            if (requiredHair >= 16)
            {
               requiredHair = 0;
            }
            if (requiredHair > 2 && requiredHair <= 15 && requiredHair != 11)
            {
               requiredHair = 1;
            }
            if (requiredHair == 11)
            {
               requiredHair = 2;
            }
         }
         v = 1;
         while (v <= this._host.no_hairstyles)
         {
            this._host.model = this._host.pModel[cyc].getChildByName("H_" + this._host.textHairModel[v]);
            if (this._host.model != null)
            {
               if (v == requiredHair)
               {
                  this._host.model.visible = true;
                  if (this._host.charLimb[char][coz][18] > this._host.no_hairs)
                  {
                     this._host.pLimbTex[cyc][18].transparent = true;
                     this._host.model.setLayer(200 + cyc);
                     this._host.model.setShadowsProperties(false, true, true);
                  }
                  else
                  {
                     this._host.pLimbTex[cyc][18].transparent = false;
                  }
               }
               else if (this.BrowsingCostumes() > 0)
               {
                  this._host.model.visible = false;
               }
               else
               {
                  this._host.model.parent = null;
               }
            }
            v++;
         }
         if (this._host.charHairLength[char] == 1)
         {
            this._host.pModel[cyc].getChildByName("H_Pony").visible = true;
         }
         else
         {
            this._host.pModel[cyc].getChildByName("H_Pony").visible = false;
         }
         if (this._host.charHairLength[char] >= 2)
         {
            this._host.pModel[cyc].getChildByName("H_Long").visible = true;
         }
         else
         {
            this._host.pModel[cyc].getChildByName("H_Long").visible = false;
         }
         if (this._host.charHairLength[char] > 0)
         {
            this._host.charLimb[char][coz][19] = this._host.charLimb[char][coz][18];
            if (this._host.charHairLength[char] == 3)
            {
               if (this.HairShade(this._host.charLimb[char][coz][18]) == 1)
               {
                  this._host.charLimb[char][coz][19] = this._host.no_hairs + this._host.no_alpha_hairs;
               }
               else
               {
                  this._host.charLimb[char][coz][19] = this._host.no_hairs + this._host.no_alpha_hairs - 1;
               }
               if (this._host.charLimb[char][coz][18] == 23)
               {
                  this._host.charLimb[char][coz][19] = this._host.no_hairs + 2;
               }
               if (this._host.charLimb[char][coz][18] == 24)
               {
                  this._host.charLimb[char][coz][19] = this._host.no_hairs + 3;
               }
               if (this._host.charLimb[char][coz][18] == 25)
               {
                  this._host.charLimb[char][coz][19] = this._host.no_hairs + 4;
               }
            }
            this._host.pLimbTex[cyc][19].filters[0].texture = this._host.tHair[this._host.charLimb[char][coz][19]];
            this.ChangeFilter(this._host.pLimbTex[cyc][19], 1, this._host.charR[char][coz][18], this._host.charG[char][coz][18], this._host.charB[char][coz][18]);
            if (this.BlackoutPortrait(char))
            {
               this.ChangeFilter(this._host.pLimbTex[cyc][19], 1, 0, 0, 0);
            }
            if (this._host.charLimb[char][coz][19] > this._host.no_hairs)
            {
               this._host.pLimbTex[cyc][19].transparent = true;
               this._host.pModel[cyc].getChildByName("H_Long").setLayer(200 + cyc);
            }
            else
            {
               this._host.pLimbTex[cyc][19].transparent = false;
            }
         }
         if (this._host.charLimb[char][coz][22] == 10 || this._host.charLimb[char][coz][22] == 11)
         {
            this._host.pModel[cyc].getChildByName("H_Pony").visible = false;
            this._host.pModel[cyc].getChildByName("H_Long").visible = false;
         }
         if (this.BrowsingCostumes() == 0)
         {
            if (this._host.pModel[cyc].getChildByName("H_Pony").visible == false && this._host.pModel[cyc].getChildByName("H_Long").visible == false)
            {
               trace("Removing unnecessary hair length");
               this._host.pModel[cyc].getChildByName("H_Pony").parent = null;
               this._host.pModel[cyc].getChildByName("H_Long").parent = null;
            }
         }
      }

      public function UpdateHeadwear(cyc:int, char:int, coz:int):void
      {
         var v:int = 0;
         var limb:int = 0;
         var c:* = 0;
         trace("Updating headwear");
         v = 0;
         limb = 22;
         c = this._host.charLimb[char][coz][limb];
         this._host.count = 1;
         while (this._host.count <= 3)
         {
            v = 1;
            while (v <= this._host.no_hats)
            {
               if (v == 1 || v == 2)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Specs");
               }
               if (v == 3)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Bandana");
               }
               if (v == 4 || v == 5)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Hat");
               }
               if (v == 6 || v == 7)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Cap");
               }
               if (v == 8)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Band01");
               }
               if (v == 9)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Horns");
               }
               if (v == 10 || v == 11)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Hood");
               }
               if (v == 12)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Glasses");
               }
               if (v >= 13 && v <= 16)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Longcoat");
               }
               if (v == 17)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Drew Kilt");
               }
               if (v == 18)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Fiend\'s mask");
               }
               if (v >= 19 && v <= 22)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Belt");
               }
               if (v == 23)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Beard02");
               }
               if (v == 24)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Beard03");
               }
               if (v == 25)
               {
                  this._host.model = this._host.pModel[cyc].getChildByName("Beard04");
               }
               if (this._host.model != null)
               {
                  if (this._host.count == 1)
                  {
                     this._host.model.visible = false;
                  }
                  if (this._host.count == 2 && c == v)
                  {
                     this._host.model.visible = true;
                  }
                  if (this._host.count == 3 && this.BrowsingCostumes() == 0)
                  {
                     if (this._host.model.visible == false && this._host.model.parent != null)
                     {
                        this._host.model.parent = null;
                     }
                  }
               }
               v++;
            }
            ++this._host.count;
         }
         if (c >= 1 && c <= 2)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tHat[1];
         }
         if (c == 3)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tHat[2];
         }
         if (c == 4)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tHat[3];
         }
         if (c == 5)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tHat[4];
         }
         if (c == 6 || c == 7)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tHat[5];
         }
         if (c == 8)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tHat[6];
         }
         if (c == 9)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tHat[6];
         }
         if (c >= 10)
         {
            this._host.pLimbTex[cyc][limb].filters[0].texture = this._host.tHat[c - 3];
         }
         if (c == 6)
         {
            this._host.pModel[cyc].getChildByName("Cap").setRotation(0, 0, 0);
            this._host.pModel[cyc].getChildByName("Cap").setPosition(0, 19, -2);
         }
         if (c == 7)
         {
            this._host.pModel[cyc].getChildByName("Cap").setRotation(25, 180, 0);
            this._host.pModel[cyc].getChildByName("Cap").setPosition(0, 25.4, 11.6);
         }
         if (c >= 16 && c <= 19)
         {
            this._host.pLimbTex[cyc][22].transparent = true;
         }
         this._host.model = this._host.pModel[cyc].getChildByName("Band02");
         if (this._host.model != null)
         {
            if (c != 8 || this._host.charHairStyle[char] == 1 || this._host.charHairStyle[char] >= 3 && this._host.charHairStyle[char] <= 10)
            {
               this._host.model.visible = false;
               if (this.BrowsingCostumes() == 0)
               {
                  this._host.model.parent = null;
               }
            }
            else
            {
               this._host.model.visible = true;
            }
         }
         this._host.model = this._host.pModel[cyc].getChildByName("Lenses");
         if (this._host.model != null)
         {
            if (c == 2)
            {
               this._host.model.visible = true;
            }
            else
            {
               this._host.model.visible = false;
               if (this.BrowsingCostumes() == 0)
               {
                  this._host.model.parent = null;
               }
            }
         }
         this._host.model = this._host.pModel[cyc].getChildByName("Longcoat");
         if (this._host.model != null)
         {
            if (c >= 13 && c <= 16 && this._host.matchState == 0)
            {
               this._host.model.visible = true;
            }
            else
            {
               this._host.model.visible = false;
            }
         }
         if (c == 1)
         {
            this.ChangeFilter(this._host.pLimbTex[cyc][22], 1, this._host.charR[char][coz][22], this._host.charG[char][coz][22], this._host.charB[char][coz][22]);
            this.ChangeFilter(this._host.pLimbTex[cyc][0], 1, 1, 1, 1);
         }
         if (c == 2)
         {
            this.ChangeFilter(this._host.pLimbTex[cyc][22], 1, 0.1, 0.1, 0.1);
            this.ChangeFilter(this._host.pLimbTex[cyc][0], 1, this._host.charR[char][coz][22], this._host.charG[char][coz][22], this._host.charB[char][coz][22]);
         }
         if (this.BlackoutPortrait(char))
         {
            this.ChangeFilter(this._host.pLimbTex[cyc][22], 1, 0, 0, 0);
         }
      }

      public function UpdateModelVisibility(cyc:int, char:int, coz:int, limb:int):void
      {
         var id:int = 0;
         if (limb == 21)
         {
            this._host.model = this._host.pModel[cyc].getChildByName("Beard");
            if (this._host.charLimb[char][coz][limb] > 0)
            {
               this._host.model.visible = true;
            }
            else if (this.BrowsingCostumes() > 0)
            {
               this._host.model.visible = false;
            }
            else
            {
               this._host.model.parent = null;
            }
         }
         if (limb == 2)
         {
            this.ToggleClothing(cyc, "Body", "Body_Bag", this._host.charBaggy[char][coz][limb]);
         }
         if (limb == 9 || limb == 12)
         {
            this.ToggleClothing(cyc, this._host.limbName[limb], this._host.limbName[limb] + "Bag", this._host.charBaggy[char][coz][9]);
         }
         if (limb == 10)
         {
            if (this._host.optModels > 0)
            {
               this._host.pModel[cyc].getChildByName("R_Fist").parent = null;
               this._host.pModel[cyc].getChildByName("L_Fist").parent = null;
            }
            else
            {
               this._host.count = 1;
               while (this._host.count <= 8)
               {
                  if (this._host.pModel[cyc].getChildByName("R_Finger" + this._host.Dig(this._host.count)) != null)
                  {
                     this._host.pModel[cyc].getChildByName("R_Finger" + this._host.Dig(this._host.count)).parent = null;
                  }
                  if (this._host.pModel[cyc].getChildByName("L_Finger" + this._host.Dig(this._host.count)) != null)
                  {
                     this._host.pModel[cyc].getChildByName("L_Finger" + this._host.Dig(this._host.count)).parent = null;
                  }
                  ++this._host.count;
               }
               this._host.count = 1;
               while (this._host.count <= 2)
               {
                  if (this._host.pModel[cyc].getChildByName("R_Thumb" + this._host.Dig(this._host.count)) != null)
                  {
                     this._host.pModel[cyc].getChildByName("R_Thumb" + this._host.Dig(this._host.count)).parent = null;
                  }
                  if (this._host.pModel[cyc].getChildByName("L_Thumb" + this._host.Dig(this._host.count)) != null)
                  {
                     this._host.pModel[cyc].getChildByName("L_Thumb" + this._host.Dig(this._host.count)).parent = null;
                  }
                  ++this._host.count;
               }
               this._host.pModel[cyc].getChildByName("R_Hand").visible = false;
               this._host.pModel[cyc].getChildByName("L_Hand").visible = false;
            }
         }
         if (limb == 4)
         {
            this.ToggleClothing(cyc, "R_Thigh", "R_Short", this._host.charBaggy[char][coz][limb]);
            this.ToggleClothing(cyc, "L_Thigh", "L_Short", this._host.charBaggy[char][coz][limb]);
         }
         if (limb == 5)
         {
            this.ToggleClothing(cyc, "R_Leg", "R_LegBag", this._host.charBaggy[char][coz][limb]);
            this.ToggleClothing(cyc, "L_Leg", "L_LegBag", this._host.charBaggy[char][coz][limb]);
         }
         if (limb == 14)
         {
            if (this._host.charLimb[char][coz][limb] <= 0)
            {
               id = 1;
            }
            else
            {
               id = 0;
            }
            this.ToggleClothing(cyc, "R_Foot", "R_Toes", id);
            this.ToggleClothing(cyc, "L_Foot", "L_Toes", id);
         }
      }

      public function ToggleClothing(cyc:int, parentLimb:String, optionLimb:String, useOption:int):void
      {
         if (useOption > 0)
         {
            if (parentLimb != "R_Thigh" && parentLimb != "L_Thigh")
            {
               this._host.pModel[cyc].getChildByName(parentLimb).visible = false;
            }
            this._host.pModel[cyc].getChildByName(optionLimb).visible = true;
         }
         else
         {
            this._host.pModel[cyc].getChildByName(parentLimb).visible = true;
            this._host.model = this._host.pModel[cyc].getChildByName(optionLimb);
            if (this.BrowsingCostumes() > 0)
            {
               this._host.model.visible = false;
            }
            else
            {
               this._host.model.parent = null;
            }
         }
      }

      public function GrimaceViable(cyc:int):int
      {
         var viable:int = 0;
         var anim:int = 0;
         viable = 1;
         anim = int(this._host.pAnim[cyc]);
         if (anim == 0 || anim == 4 || anim == 10)
         {
            viable = 0;
         }
         if (anim == 25 || anim == 28)
         {
            viable = 0;
         }
         if (anim >= 70 && anim <= 99)
         {
            viable = 0;
         }
         if (anim >= 100 && anim <= 101 || this._host.pPinner[cyc] > 0)
         {
            viable = 0;
         }
         if (anim == 200 || anim == 400 || anim == 410 || anim == 450 || anim >= 1000)
         {
            if (this._host.pAnimTim[cyc] < 100)
            {
               viable = 0;
            }
         }
         if (anim == 501)
         {
            viable = 0;
         }
         return viable;
      }

      public function FacialExpressions(cyc:int):void
      {
         var closedEyes:int = 0;
         this._host.char = this._host.pChar[cyc];
         if (this._host.optExpressions > 0 && this._host.screen != 21)
         {
            if (this._host.pBlinkTim[cyc] > 0)
            {
               this._host.pBlinkTim[cyc] = this._host.pBlinkTim[cyc] - 1;
            }
            this._host.randy = this._host.Rnd(0, 100);
            if (this._host.randy == 0 || this._host.randy <= 1 && this._host.pInjured[cyc] != 0)
            {
               this._host.pBlinkTim[cyc] = this._host.Rnd(2, 15);
            }
            closedEyes = 0;
            if (this._host.pDT[cyc] > this._host.optLieTim && (this._host.pStretched[cyc] == 0 || this._host.pGrappler[cyc] == 0))
            {
               closedEyes = 1;
            }
            if (this._host.pPinner[cyc] > 0 || this._host.pDizzy[cyc] > 0 || this._host.pBlind[cyc] > 0)
            {
               closedEyes = 1;
            }
            if ((this._host.pAnim[cyc] == 28 || this._host.pAnim[cyc] == 500) && this._host.pDT[cyc] > 0)
            {
               closedEyes = 1;
            }
            if (closedEyes > 0 && this._host.pBlinkTim[cyc] < 2)
            {
               this._host.pBlinkTim[cyc] = 2;
            }
            if (this._host.matchPromo == 0)
            {
               this._host.randy = this._host.Rnd(0, 600);
               if (this._host.pSpeaking[cyc] > 0)
               {
                  this._host.randy = this._host.Rnd(-100, 3);
               }
               if (this._host.randy >= 1 && this._host.randy <= 3)
               {
                  this._host.pBrows[cyc] = this._host.randy;
               }
               if (this._host.randy >= 4 && this._host.randy <= 6 || this._host.screen == 60)
               {
                  this._host.pBrows[cyc] = this._host.charBrows[this._host.char];
               }
            }
            if (Boolean(this.GrimaceViable(cyc)) && this._host.pSpeaking[cyc] == 0)
            {
               this._host.randy = this._host.Rnd(-2, 100);
               if (this._host.pGrappler[cyc] > 0 && this._host.pStretched[cyc] > 0 && this._host.pTapping[cyc] > 0)
               {
                  this._host.randy = this._host.Rnd(-1, 30);
               }
               if (this._host.randy <= 0 && this._host.pBlinkTim[cyc] == 0)
               {
                  this._host.pBlinkTim[cyc] = this._host.Rnd(2, 15);
               }
               if (this._host.randy >= 1 && this._host.randy <= 3)
               {
                  this._host.pBrows[cyc] = this._host.randy;
               }
               this._host.pSpeaking[cyc] = 1;
            }
            if (this._host.pAnger[cyc] > 0 && this._host.matchPromo == 0)
            {
               this._host.pBrows[cyc] = 1;
            }
            if (this._host.pSpeaking[cyc] > 0)
            {
               this._host.randy = this._host.Rnd(-1, 20);
               if (this._host.randy <= 4)
               {
                  this._host.pMouth[cyc] = this._host.randy;
               }
               if (this._host.pMouth[cyc] < 0)
               {
                  this._host.pMouth[cyc] = 0;
               }
            }
            else
            {
               this._host.pMouth[cyc] = 0;
            }
            this._host.pSpeaking[cyc] = 0;
            if (this._host.pBlinkTim[cyc] > 0)
            {
               this._host.pEyes[cyc] = 0;
            }
            else
            {
               this._host.pEyes[cyc] = this._host.charEyes[this._host.char];
            }
            if (this._host.screen < 50)
            {
               this._host.pBrows[cyc] = this._host.charBrows[this._host.char];
               if (this.BlackoutPortrait(this._host.char))
               {
                  this._host.pEyes[cyc] = 0;
               }
            }
         }
         else
         {
            this._host.pBrows[cyc] = this._host.charBrows[this._host.char];
            this._host.pEyes[cyc] = this._host.charEyes[this._host.char];
            this._host.pMouth[cyc] = 0;
         }
         if (this._host.pBlood[cyc] > 0)
         {
            this._host.pBrows[cyc] = 10 + this._host.pBlood[cyc];
         }
         trace("cyc=" + cyc + " char=" + this._host.pChar[cyc] + " coz=" + this._host.pCostume[cyc]);
         this._host.material = this._host.pLimbTex[cyc][3];
         if (this._host.pBrows[cyc] != this._host.pOldBrows[cyc])
         {
            if (this._host.pBrows[cyc] > 10)
            {
               this._host.material.filters[this._host.pBrowLayer[cyc]].texture = this._host.tFaceScar[this._host.pBrows[cyc] - 10];
            }
            else if (this._host.charGender[this._host.pChar[cyc]] == 1)
            {
               this._host.material.filters[this._host.pBrowLayer[cyc]].texture = this._host.tBrows[3 + this._host.pBrows[cyc]];
            }
            else
            {
               this._host.material.filters[this._host.pBrowLayer[cyc]].texture = this._host.tBrows[this._host.pBrows[cyc]];
            }
            this._host.pOldBrows[cyc] = this._host.pBrows[cyc];
         }
         if (this._host.pEyes[cyc] != this._host.pOldEyes[cyc])
         {
            this._host.material.filters[this._host.pEyeLayer[cyc]].texture = this._host.tEyes[100 + this._host.pEyes[cyc]];
            this._host.material.filters[this._host.pEyeLayer[cyc] + 1].texture = this._host.tEyes[this._host.pEyes[cyc]];
            this._host.pOldEyes[cyc] = this._host.pEyes[cyc];
         }
         if (this._host.pMouth[cyc] != this._host.pOldMouth[cyc])
         {
            this._host.material.filters[this._host.pMouthLayer[cyc]].texture = this._host.tMouth[this._host.pMouth[cyc]];
            if (this._host.charShave[this._host.char] == 0 || this._host.charBeard[this._host.char] == 0)
            {
               if (this.BrowsingCostumes() == 0)
               {
                  this._host.material.filters[this._host.pMouthLayer[cyc] + 1].texture = this._host.tMouth[10 + this._host.pMouth[cyc]];
               }
            }
            this._host.pOldMouth[cyc] = this._host.pMouth[cyc];
         }
      }
   }
}
