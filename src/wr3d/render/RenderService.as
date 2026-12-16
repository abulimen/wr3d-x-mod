package wr3d.render
{
   import flare.basic.Scene3D;
   import flare.basic.Viewer3D;
   import flare.core.Camera3D;
   import flare.core.Pivot3D;
   import flare.core.ShadowProjector3D;
   import flare.materials.filters.LightFilter;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.StageQuality;
   import flash.events.Event;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.geom.Vector3D;
   import wr3d.core.DebugLog;

   /**
    * Concrete camera, lighting, color effects, and 3D rendering subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving exact rendering behavior.
    */
   public class RenderService implements IRenderService
   {
      private var _host:Object;

      public function RenderService(host:Object)
      {
         this._host = host;
      }

      public function ChangeColour(entity:*, r:Number, g:Number, b:Number):void
      {
         var colour:ColorTransform = new ColorTransform();
         colour.redMultiplier = r;
         colour.greenMultiplier = g;
         colour.blueMultiplier = b;
         entity.transform.colorTransform = colour;
      }

      public function DrainColour(image:DisplayObject):void
      {
         var matrix:Array = [0.3, 0.59, 0.11, 0, 0, 0.3, 0.59, 0.11, 0, 0, 0.3, 0.59, 0.11, 0, 0, 0, 0, 0, 1, 0];
         var grayscaleFilter:ColorMatrixFilter = new ColorMatrixFilter(matrix);
         image.filters = [grayscaleFilter];
      }

      public function SetQuality(quality:int):void
      {
         if (quality == 0)
         {
            this._host.stage.quality = StageQuality.LOW;
         }
         if (quality == 1)
         {
            this._host.stage.quality = StageQuality.MEDIUM;
         }
         if (quality >= 2)
         {
            this._host.stage.quality = StageQuality.HIGH;
         }
      }

      public function LoadCamera():void
      {
         var ratio:Number = NaN;
         if (this._host.screen == -1)
         {
            this._host.scene = new Viewer3D(this._host as DisplayObjectContainer);
         }
         this._host.scene.camera = new Camera3D();
         if (this._host.screen == -1)
         {
            this._host.camX = 75;
            this._host.camY = 75;
            this._host.camZ = 75;
            this._host.camFocX = 0;
            this._host.camFocY = this._host.ringGround + 20;
            this._host.camFocZ = 0;
         }
         if (this._host.screen == 50)
         {
            if (this._host.gamMode > 0)
            {
               this._host.scene.addEventListener(Scene3D.POSTRENDER_EVENT, this._host.RenderScreen);
            }
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.camX = this._host.Rnd(-100, -60);
            }
            else
            {
               this._host.camX = this._host.Rnd(60, 100);
            }
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.camZ = this._host.Rnd(-100, -60);
            }
            else
            {
               this._host.camZ = this._host.Rnd(60, 100);
            }
            this._host.camY = this._host.ringGround + this._host.Rnd(0, 100);
            if (this._host.optEntrances > 0)
            {
               this._host.camX = -100;
               this._host.camY = this._host.ringGround + 30;
               this._host.camZ = 100;
               if (this._host.camDefaultType == 5)
               {
                  this._host.camX = 0;
                  this._host.camZ = -50;
               }
            }
            this._host.camFocX = 0;
            this._host.camFocY = this._host.ringGround;
            this._host.camFocZ = 0;
            this._host.camCircleA = 135;
         }
         if (this._host.screen != 50)
         {
            this._host.camX = 0;
            this._host.camY = 50;
            this._host.camZ = 0;
            ratio = this._host.screenDeviceWidth / this._host.screenDeviceHeight;
            if (this._host.optFullscreen > 0 && ratio > 1.5)
            {
               this._host.camZ -= (ratio - 1.5) * 30;
            }
            this._host.camFocX = 0;
            this._host.camFocY = 45;
            this._host.camFocZ = 50;
         }
         this._host.camTempFoc = 0;
         this._host.camTempTim = 0;
         var shX:Number = 0;
         var shY:Number = 0;
         var shZ:Number = 0;
         var lkX:Number = 0;
         var lkY:Number = 0;
         if (this._host.GetCameraShake != null)
         {
            var camShake:ICameraShakeService = this._host.GetCameraShake();
            if (camShake != null)
            {
               camShake.tick();
               shX = camShake.getOffsetX();
               shY = camShake.getOffsetY();
               shZ = camShake.getOffsetZ();
               lkX = camShake.getLookOffsetX();
               lkY = camShake.getLookOffsetY();
            }
         }
         this._host.scene.camera.setPosition(this._host.camX + shX, this._host.camY + shY, this._host.camZ + shZ);
         this._host.scene.camera.lookAt(this._host.camFocX + lkX, this._host.camFocY + lkY, this._host.camFocZ);
         this._host.scene.camera.far = 11000;
         this._host.scene.addEventListener(Scene3D.COMPLETE_EVENT, this._host.ResourcesLoaded);
         this.LoadLights();
      }

      public function ManageCamera():void
      {
         var intro:int = 0;
         var farthestCyc:int = 0;
         var farthestV:int = 0;
         this._host.camOldX = this._host.camX;
         this._host.camOldY = this._host.camY;
         this._host.camOldZ = this._host.camZ;
         this._host.camOldTX = this._host.camTX;
         this._host.camOldTY = this._host.camTY;
         this._host.camOldTZ = this._host.camTZ;
         this._host.camOldFocTX = this._host.camFocTX;
         this._host.camOldFocTY = this._host.camFocTY;
         this._host.camOldFocTZ = this._host.camFocTZ;
         if (this._host.screen == 50)
         {
            this._host.camFoc = this._host.camDefaultFoc;
            this._host.camType = this._host.camDefaultType;
            if (this._host.matchPaused == 0)
            {
               if (this._host.matchState == 0 && this._host.matchEnter > 0)
               {
                  this._host.camFoc = this._host.matchEnter;
               }
               if (this._host.matchPromo != 0 && this._host.promoFoc > 0)
               {
                  this._host.camFoc = this._host.promoFoc;
                  this._host.camType = 10;
               }
               if (this._host.camTempTim > 0)
               {
                  this._host.camFoc = this._host.camTempFoc;
                  --this._host.camTempTim;
               }
            }
            if (this._host.camDefaultFoc > 0)
            {
               if (this._host.pActive[this._host.camDefaultFoc] < 0)
               {
                  this._host.camFoc = 0;
               }
            }
            if (this._host.camFoc > 0)
            {
               if (this._host.pActive[this._host.camFoc] < 0)
               {
                  this._host.camFoc = 0;
               }
            }
         }
         else
         {
            if (this._host.matchPromo != 0 && this._host.promoFoc > 0)
            {
               this._host.camFoc = this._host.promoFoc;
            }
            this._host.camType = 10;
            if (this._host.screen == 61 && this._host.matchPromo == 0)
            {
               this._host.camFoc = 0;
               this._host.camType = 1;
            }
         }
         if (this._host.camType == 8 || this._host.camType == 10)
         {
            if (this._host.camFoc < 1)
            {
               this._host.camFoc = 1;
            }
         }
         if (this._host.camFoc <= 0)
         {
            this._host.camFocTX = 0;
            this._host.camFocTY = 0;
            this._host.camFocTZ = 0;
            this._host.camZoom = 50;
            if (this._host.camType != 11)
            {
               this._host.camTY = 0;
            }
            this._host.divider = 0;
            this._host.hi = -1;
            farthestCyc = 0;
            farthestV = 0;
            this._host.v = 1;
            while (this._host.v <= this._host.no_plays)
            {
               if (this.CamViable(this._host.v))
               {
                  this._host.camFocTX += this._host.pX[this._host.v];
                  this._host.camFocTZ += this._host.pZ[this._host.v];
                  if (this._host.pY[this._host.v] >= 0)
                  {
                     if (this._host.camShaky > 0 && this.LimbY(this._host.v, 2) >= 0)
                     {
                        this._host.camFocTY += this.LimbY(this._host.v, 2);
                     }
                     else
                     {
                        this._host.camFocTY += this._host.pY[this._host.v] + 20;
                     }
                     if (this._host.camType != 11)
                     {
                        this._host.camTY += this._host.pY[this._host.v];
                     }
                  }
                  this._host.divider += 1;
                  this._host.distance = this._host.GetDistance(this._host.pX[this._host.v], this._host.pZ[this._host.v], 0, 0);
                  if (this._host.distance > this._host.hi)
                  {
                     farthestCyc = this._host.v;
                     this._host.hi = this._host.distance;
                  }
               }
               ++this._host.v;
            }
            if (this._host.divider > 1)
            {
               this._host.camFocTX /= this._host.divider;
               this._host.camFocTY /= this._host.divider;
               this._host.camFocTZ /= this._host.divider;
               if (this._host.camType != 11)
               {
                  this._host.camTY /= this._host.divider;
               }
            }
            if (this._host.divider == 0)
            {
               this._host.v = 1;
               while (this._host.v <= this._host.no_plays)
               {
                  if (this._host.pActive[this._host.v] > 0 && this._host.camFoc <= 0)
                  {
                     this._host.camFoc = this._host.v;
                  }
                  ++this._host.v;
               }
            }
            if (farthestCyc > 0)
            {
               this._host.hi = -1;
               this._host.v = 1;
               while (this._host.v <= this._host.no_plays)
               {
                  if (this.CamViable(this._host.v))
                  {
                     this._host.distance = this._host.GetDistance(this._host.pX[this._host.v], this._host.pZ[this._host.v], this._host.pX[farthestCyc], this._host.pZ[farthestCyc]);
                     if (this._host.distance > this._host.hi)
                     {
                        farthestV = this._host.v;
                        this._host.hi = this._host.distance;
                     }
                  }
                  ++this._host.v;
               }
               if (farthestV > 0)
               {
                  this._host.camA = this._host.LookAngle(this._host.pX[farthestCyc], this._host.pZ[farthestCyc], this._host.pX[farthestV], this._host.pZ[farthestV]);
                  this._host.camZoom = this._host.GetDistance(this._host.pX[farthestCyc], this._host.pZ[farthestCyc], this._host.pX[farthestV], this._host.pZ[farthestV]);
               }
               if (this._host.camZoom < 50)
               {
                  this._host.camZoom = 50;
               }
            }
         }
         if (this._host.camFoc > 0)
         {
            this._host.camFocTX = this._host.pX[this._host.camFoc];
            this._host.camFocTZ = this._host.pZ[this._host.camFoc];
            if (this._host.camShaky > 0)
            {
               this._host.camFocTY = this.LimbY(this._host.camFoc, 2);
            }
            else
            {
               this._host.camFocTY = this._host.pY[this._host.camFoc] + 20;
            }
            if (this._host.pActive[this._host.camFoc] == 0)
            {
               this._host.camFocTY = this._host.arenaGround + 27 * this._host.pScale[this._host.camFoc];
               this._host.camTY = this._host.arenaGround;
            }
            if (this._host.camType != 11 && this._host.pY[this._host.camFoc] >= 0)
            {
               this._host.camTY = this._host.pY[this._host.camFoc];
               if (this._host.pActive[this._host.camFoc] <= 2)
               {
                  this._host.camTY -= 10;
               }
            }
            this._host.camA = this._host.pA[this._host.camFoc];
            this._host.camZoom = 50;
         }
         if (this._host.camMagnify == 1)
         {
            this._host.camZoom *= 1.25;
         }
         if (this._host.camMagnify == 2)
         {
            this._host.camZoom *= 1.5;
         }
         if (this._host.camMagnify == 3)
         {
            this._host.camZoom *= 2.1;
         }
         if (this._host.camMagnify == 4)
         {
            this._host.camZoom *= 4;
         }
         if (this._host.camMagnify == 5)
         {
            this._host.camZoom *= 5;
         }
         this._host.camSpeed = this._host.camZoom;
         this._host.camFocSpeed = this._host.camZoom / 5;
         if (this._host.camFoc > 0)
         {
            if (this._host.pActive[this._host.camFoc] >= 2)
            {
               this._host.camSpeed *= 0.75;
               this._host.camFocSpeed *= 0.75;
            }
            else
            {
               this._host.camSpeed *= 1.25;
               this._host.camFocSpeed *= 1.25;
            }
         }
         if (this._host.camType != 11)
         {
            if (this._host.camLevel == 0)
            {
               this._host.camTY += this._host.camZoom * 0.1;
            }
            if (this._host.camLevel == 1)
            {
               this._host.camTY += this._host.camZoom * 0.3;
            }
            if (this._host.camLevel == 2)
            {
               this._host.camTY += this._host.camZoom * 0.5;
            }
            if (this._host.camLevel == 3)
            {
               this._host.camTY += this._host.camZoom * 0.75;
            }
            if (this._host.camLevel == 4)
            {
               this._host.camTY += this._host.camZoom;
            }
            if (this._host.camLevel == 5)
            {
               this._host.camTY += this._host.camZoom * 1.25;
            }
         }
         if (this._host.camType == 1)
         {
            this._host.camA = this.ClosestCamAngle(this._host.camA - 90, this._host.camA + 90);
            this._host.camTX = this._host.camFocTX + this._host.AdvanceX(this._host.camA, -this._host.camZoom);
            this._host.camTZ = this._host.camFocTZ + this._host.AdvanceZ(this._host.camA, -this._host.camZoom);
         }
         if (this._host.camType == 2)
         {
            this._host.camA = 90;
            this._host.camTX = this._host.camFocTX + this._host.AdvanceX(this._host.camA, -this._host.camZoom);
            this._host.camTZ = this._host.camFocTZ + this._host.AdvanceZ(this._host.camA, -this._host.camZoom);
            this._host.camSpeed /= 2;
         }
         if (this._host.camType == 3)
         {
            this._host.camA = 0;
            this._host.camTX = this._host.camFocTX + this._host.AdvanceX(this._host.camA, -this._host.camZoom);
            this._host.camTZ = this._host.camFocTZ + this._host.AdvanceZ(this._host.camA, -this._host.camZoom);
            this._host.camSpeed /= 2;
         }
         if (this._host.camType == 4)
         {
            this._host.camA = 1145;
            this._host.camTX = this._host.camFocTX + this._host.AdvanceX(this._host.camA, -this._host.camZoom);
            this._host.camTZ = this._host.camFocTZ + this._host.AdvanceZ(this._host.camA, -this._host.camZoom);
            this._host.camSpeed /= 2;
         }
         if (this._host.camType == 5)
         {
            this._host.camA = 1180;
            this._host.camTX = this._host.camFocTX;
            this._host.camTZ = this._host.camFocTZ;
            this._host.camTY = this._host.ringGround + this._host.camZoom * 1.5;
            this._host.camFocTX = this._host.camX;
            this._host.camFocTZ = this._host.camZ - 1;
            this._host.camFocTY = this._host.ringGround;
            this._host.camSpeed = this._host.camZoom / 10;
            this._host.camFocSpeed = 1;
         }
         if (this._host.camType == 6)
         {
            this._host.camA = 1180;
            this._host.camTX = this._host.camFocTX + this._host.AdvanceX(this._host.camA, -this._host.camZoom);
            this._host.camTZ = this._host.camFocTZ + this._host.AdvanceZ(this._host.camA, -this._host.camZoom);
            this._host.camSpeed /= 2;
         }
         if (this._host.camType == 7)
         {
            this._host.camTX = 0;
            this._host.camTZ = 100;
            this._host.camSpeed = 5;
         }
         if (this._host.camType == 8)
         {
            this._host.model = this._host.pModel[this._host.camFoc].getChildByName(this._host.limbName[3]);
            this._host.camTX = this._host.model.getPosition(false).x;
            this._host.camTY = this._host.model.getPosition(false).y;
            this._host.camTZ = this._host.model.getPosition(false).z;
            if (this._host.pFoc[this._host.camFoc] > 0)
            {
               this._host.model = this._host.pModel[this._host.pFoc[this._host.camFoc]].getChildByName(this._host.limbName[3]);
               this._host.camFocTX = this._host.model.getPosition(false).x;
               this._host.camFocTY = this._host.model.getPosition(false).y;
               this._host.camFocTZ = this._host.model.getPosition(false).z;
            }
            else
            {
               this._host.camA = this._host.pA[this._host.camFoc];
               this._host.camFocTX = this._host.camTX + this._host.AdvanceX(this._host.camA, 100);
               this._host.camFocTZ = this._host.camTZ + this._host.AdvanceZ(this._host.camA, 100);
            }
            this._host.camSpeed = 1;
            this._host.camFocSpeed = 1;
         }
         if (this._host.camType == 9)
         {
            this._host.camA = this.ClosestCamAngle(this._host.camA, this._host.camA + 180);
            this._host.camTX = this._host.camFocTX + this._host.AdvanceX(this._host.camA, -this._host.camZoom);
            this._host.camTZ = this._host.camFocTZ + this._host.AdvanceZ(this._host.camA, -this._host.camZoom);
         }
         if (this._host.camType == 10)
         {
            this._host.model = this._host.pModel[this._host.camFoc].getChildByName(this._host.limbName[3]);
            this._host.camFocTX = this._host.model.getPosition(false).x;
            this._host.camFocTY = this._host.model.getPosition(false).y;
            this._host.camFocTZ = this._host.model.getPosition(false).z;
            this._host.camA = this.ClosestCamAngle(this._host.camA + 150, this._host.camA + 210);
            this._host.camZoom = 35;
            this._host.camSpeed = this._host.camZoom;
            this._host.camFocSpeed = 5;
            if (this._host.screen != 50)
            {
               this._host.camSpeed *= 2;
               this._host.camFocSpeed *= 2;
            }
            this._host.camTX = this._host.pX[this._host.camFoc] + this._host.AdvanceX(this._host.camA, -this._host.camZoom);
            this._host.camTZ = this._host.pZ[this._host.camFoc] + this._host.AdvanceZ(this._host.camA, -this._host.camZoom);
            if (this._host.camShaky > 0)
            {
               this._host.camFocTY = this._host.model.getPosition(false).y - 5;
            }
            else
            {
               this._host.camFocTY = this._host.pY[this._host.camFoc] + 30;
            }
            this._host.camTY = this._host.pY[this._host.camFoc] + 30;
         }
         if (this._host.camType == 11)
         {
            this._host.camTX = -125;
            this._host.camTY = 60;
            this._host.camTZ = 0;
            this._host.camZoom = 60;
            this._host.camA = 90;
         }
         if (this._host.camType == 12)
         {
            this._host.camTX = 750;
            this._host.camTY = 180;
            this._host.camTZ = -500;
            this._host.camZoom = 100;
            this._host.camA = 315;
         }
         if (this._host.camType == 13)
         {
            this._host.camTX = -350;
            this._host.camTY = 100;
            this._host.camTZ = 250;
            this._host.camZoom = 100;
            this._host.camA = 135;
         }
         if (this._host.camType == 14)
         {
            this._host.camA = 20;
            this._host.camTX = this._host.camFocTX + this._host.AdvanceX(this._host.camA, -this._host.camZoom);
            this._host.camTZ = this._host.camFocTZ + this._host.AdvanceZ(this._host.camA, -this._host.camZoom);
         }
         if (this._host.camType == 15)
         {
            this._host.camA += this._host.camSpeed;
            if (this._host.camA >= 180)
            {
               this._host.camA -= 180;
            }
            if (this._host.camA < 0)
            {
               this._host.camA += 180;
            }
            this._host.camTX = this._host.camFocTX + Math.cos(this._host.camA * Math.PI / 180) * this._host.camZoom;
            this._host.camTZ = this._host.camFocTZ + Math.sin(this._host.camA * Math.PI / 180) * this._host.camZoom;
         }
         if (this._host.camType == 16)
         {
            if (this._host.Rnd(0, 100) == 0 || this._host.matchEnterTim == 1)
            {
               this._host.camTX = this._host.camFocTX;
               this._host.camTZ = this._host.camFocTZ;
               this._host.camTY = this._host.camFocTY;
            }
            while (true)
            {
               if (this._host.camType == 17)
               {
                  this._host.camA = 0;
                  this._host.camTX = 0;
                  this._host.camTZ = 0;
                  this._host.camSpeed /= 2;
               }
               if (this._host.camType == 18)
               {
                  this._host.camA = 0;
                  this._host.camTX = 45;
                  this._host.camTZ = 0;
                  this._host.camSpeed /= 2;
               }
               if (this._host.camType == 19)
               {
                  this._host.camA = 0;
                  this._host.camTX = 90;
                  this._host.camTZ = 0;
                  this._host.camSpeed /= 2;
               }
               if (this._host.camType == 20)
               {
                  this._host.camA = 0;
                  this._host.camTX = 0;
                  this._host.camTZ = 45;
                  this._host.camSpeed /= 2;
               }
               if (this._host.camType == 21)
               {
                  this._host.camA = 45;
                  this._host.camTX = this._host.camFocTX + this._host.AdvanceX(this._host.camA, -this._host.camZoom);
                  this._host.camTZ = this._host.camFocTZ + this._host.AdvanceZ(this._host.camA, -this._host.camZoom);
                  this._host.camSpeed /= 2;
               }
               if (!(Math.abs(this._host.camTX - this._host.camFocTX) < 30 && Math.abs(this._host.camTZ - this._host.camFocTZ) < 30 && this._host.camTY < this._host.camFocTY + 30))
               {
                  break;
               }
               this._host.camTX = this._host.camFocTX + this._host.Rnd(-100, 100);
               this._host.camTZ = this._host.camFocTZ + this._host.Rnd(-100, 100);
               this._host.camTY = this._host.Rnd(this._host.ringGround, 50);
               if (this._host.Rnd(0, 2) == 0)
               {
                  this._host.camTY = this._host.Rnd(this._host.ringGround, 100);
               }
               if (this._host.Rnd(0, 4) == 0)
               {
                  this._host.camTY = this._host.Rnd(this._host.ringGround, 200);
               }
            }
         }
         if (this._host.camInstantFrame > 0)
         {
            trace("Reverting to old cam positions because of instant frame");
            this._host.camTX = this._host.camOldTX;
            this._host.camTY = this._host.camOldTY;
            this._host.camTZ = this._host.camOldTZ;
            this._host.camFocTX = this._host.camOldFocTX;
            this._host.camFocTY = this._host.camOldFocTY;
            this._host.camFocTZ = this._host.camOldFocTZ;
            this._host.camInstantFrame = 0;
         }
         intro = 0;
         if (this._host.screen == 50 && this._host.matchState == 0 && this._host.matchEnterTim > 0 && this._host.pActive[1] == 0 && this._host.pActive[this._host.no_wrestlers] == 0)
         {
            intro = 1;
            if (this._host.camType == 5)
            {
               this._host.camTX = 0;
               this._host.camTZ = 300 - this._host.matchEnterTim * 2.6;
               this._host.camSpeed = 2;
            }
            else if (this._host.matchEnterTim > 40)
            {
               this._host.camFocTX = 0;
               this._host.camFocTY = this._host.ringGround;
               this._host.camFocTZ = 0;
               this._host.camCircleA -= 2;
               this._host.camZoom = 140;
               this._host.camTY = 125 - this._host.matchEnterTim / 2;
               this._host.camTX = this._host.camFocTX + this._host.AdvanceX(this._host.camCircleA, -this._host.camZoom);
               this._host.camTZ = this._host.camFocTZ + this._host.AdvanceZ(this._host.camCircleA, -this._host.camZoom);
               this._host.camSpeed = 20;
               this._host.camFocSpeed = 5;
            }
            else
            {
               this._host.camSpeed = 100;
               this._host.camFocSpeed = 50;
               if (this._host.camX < -30 || this._host.camX > 30)
               {
                  this._host.camSpeed /= 2;
                  this._host.camFocSpeed /= 2;
               }
               intro = 0;
            }
         }
         if (this._host.screen == 50 && this._host.arenaCage > 0 && this._host.camCageLogic == 1 && (this._host.camType < 5 || this._host.camType > 8))
         {
            if (this._host.InsideRing(this._host.camFocX, this._host.camFocZ, 0))
            {
               if (this._host.InsideRing(this._host.camTX, this._host.camTZ, -20) == 0)
               {
                  this._host.tY = this._host.cageTop;
                  this._host.tY += this._host.GetDistance(this._host.camX, this._host.camZ, 0, 0) - 50 * this._host.ringSize;
                  if (this._host.camTY < this._host.tY)
                  {
                     this._host.camTY = this._host.tY;
                     trace("Elevating camTY to " + this._host.camTY);
                  }
                  this._host.camY = this._host.SmoothTransition(this._host.camY, this._host.camTY, 10);
               }
            }
         }
         if (this._host.matchPaused > 0 && this._host.screenPage == 2)
         {
            this._host.camSpeed = 5;
            this._host.camFocSpeed = 5;
         }
         if (this._host.camX != this._host.camTX)
         {
            this._host.camX = this._host.SmoothTransition(this._host.camX, this._host.camTX, this._host.camSpeed);
         }
         if (this._host.camY != this._host.camTY)
         {
            this._host.camY = this._host.SmoothTransition(this._host.camY, this._host.camTY, this._host.camSpeed);
         }
         if (this._host.camZ != this._host.camTZ)
         {
            this._host.camZ = this._host.SmoothTransition(this._host.camZ, this._host.camTZ, this._host.camSpeed);
         }
         if (this._host.camFocX != this._host.camFocTX)
         {
            this._host.camFocX = this._host.SmoothTransition(this._host.camFocX, this._host.camFocTX, this._host.camFocSpeed);
         }
         if (this._host.camFocY != this._host.camFocTY)
         {
            if (this._host.camFocSpeed > 1 && this._host.camShaky > 0)
            {
               this._host.camFocY = this._host.SmoothTransition(this._host.camFocY, this._host.camFocTY, this._host.camFocSpeed * 2);
            }
            else
            {
               this._host.camFocY = this._host.SmoothTransition(this._host.camFocY, this._host.camFocTY, this._host.camFocSpeed);
            }
         }
         if (this._host.camFocZ != this._host.camFocTZ)
         {
            this._host.camFocZ = this._host.SmoothTransition(this._host.camFocZ, this._host.camFocTZ, this._host.camFocSpeed);
         }
         if (this._host.screen == 50 && this._host.arenaShape > 0 && intro == 0 && this._host.matchEnter > 0 && this._host.camFoc == this._host.matchEnter && this._host.pActive[this._host.matchEnter] < 2)
         {
            if (this._host.camX < -30 || this._host.camX > 30)
            {
               trace("Speeding up entrance cam to get within aisle");
               this._host.camX = this._host.SmoothTransition(this._host.camX, this._host.camTX, 5);
               this._host.camFocX = this._host.SmoothTransition(this._host.camFocX, this._host.camFocTX, this._host.camFocSpeed);
               this._host.camFocZ = this._host.SmoothTransition(this._host.camFocZ, this._host.camFocTZ, this._host.camFocSpeed);
            }
            this._host.camY = this._host.SmoothTransition(this._host.camY, this._host.camTY, this._host.camSpeed);
            this._host.camFocY = this._host.SmoothTransition(this._host.camFocY, this._host.camFocTY, this._host.camFocSpeed);
         }
         this._host.rangeX = 90;
         if (this._host.camY > 0)
         {
            this._host.rangeX += this._host.camY;
         }
         this._host.rangeZ = this._host.rangeX;
         if (this._host.arenaShape == 4)
         {
            this._host.rangeX += 76;
         }
         if (this._host.arenaShape <= 0)
         {
            this._host.rangeX = this._host.arenaWidth;
            this._host.rangeZ = this._host.arenaDepth;
         }
         if (this._host.camType != 6 && this._host.camType != 7 && this._host.camType != 8 && this._host.camType != 10 || this._host.screen != 50)
         {
            if (this._host.camX < -this._host.rangeX)
            {
               this._host.camX = -this._host.rangeX;
            }
            if (this._host.camX > this._host.rangeX)
            {
               this._host.camX = this._host.rangeX;
            }
            if (this._host.camZ < -this._host.rangeZ)
            {
               this._host.camZ = -this._host.rangeZ;
            }
            if (this._host.arenaShape > 0)
            {
               if (this._host.camZ > 2000)
               {
                  this._host.camZ = 2000;
               }
            }
            else if (this._host.camZ > this._host.rangeZ)
            {
               this._host.camZ = 2000;
            }
         }
         if (this._host.arenaShape > 0)
         {
            if (this._host.camY < this._host.ringGround + 0.5)
            {
               this._host.camY = this._host.ringGround + 0.5;
            }
            if (this._host.arenaShape == 2 && this._host.camY > 120)
            {
               this._host.camY = 120;
            }
            if (this._host.camY > 500)
            {
               this._host.camY = 500;
            }
         }
         else
         {
            if (this._host.camY < this._host.arenaGround + 1)
            {
               this._host.camY = this._host.arenaGround + 1;
            }
            if (this._host.camY > this._host.arenaCeiling)
            {
               this._host.camY = this._host.arenaCeiling;
            }
         }
         if (this._host.screen == 50 && this._host.arenaCage > 0 && this._host.camCageLogic == 2 && (this._host.camType < 5 || this._host.camType > 8))
         {
            if (this._host.InsideRing(this._host.camFocX, this._host.camFocZ, 0))
            {
               this._host.range = -20;
               if (this._host.InsideRing(this._host.camOldX, this._host.camOldZ, this._host.range))
               {
                  if (this._host.InsideRing(this._host.camX, this._host.camZ, this._host.range) == 0)
                  {
                     this._host.camX = this._host.camOldX;
                     this._host.camZ = this._host.camOldZ;
                  }
               }
            }
         }
         var shX:Number = 0;
         var shY:Number = 0;
         var shZ:Number = 0;
         var lkX:Number = 0;
         var lkY:Number = 0;
         if (this._host.GetCameraShake != null)
         {
            var camShake:ICameraShakeService = this._host.GetCameraShake();
            if (camShake != null)
            {
               camShake.tick();
               shX = camShake.getOffsetX();
               shY = camShake.getOffsetY();
               shZ = camShake.getOffsetZ();
               lkX = camShake.getLookOffsetX();
               lkY = camShake.getLookOffsetY();
            }
         }
         this._host.scene.camera.setPosition(this._host.camX + shX, this._host.camY + shY, this._host.camZ + shZ);
         this._host.scene.camera.lookAt(this._host.camFocX + lkX, this._host.camFocY + lkY, this._host.camFocZ);
         if (this._host.camType == 5)
         {
            this._host.scene.camera.setRotation(90, this._host.camA, 0);
         }
         if (this._host.screen == 50 && this._host.arenaCage > 0 && this._host.camY < this._host.cageTop)
         {
            if (this._host.InsideRing(this._host.camX, this._host.camZ, -5) == 0)
            {
               this._host.nearest = this._host.NearestRopes(this._host.camX, this._host.camZ);
               if (this._host.cageOrder != this._host.nearest)
               {
                  this._host.ReorderCage(this._host.nearest);
               }
            }
         }
      }

      public function ClosestCamAngle(angleA:Number, angleB:Number):Number
      {
         var closestAngle:Number = NaN;
         var distanceA:Number = NaN;
         var distanceB:Number = NaN;
         closestAngle = 0;
         distanceA = 0;
         distanceB = 0;
         angleA = this._host.CleanAngle(angleA);
         this._host.projectX = this._host.camFocX + this._host.AdvanceX(angleA, -450);
         this._host.projectZ = this._host.camFocZ + this._host.AdvanceZ(angleA, -450);
         distanceA = this._host.GetDistance(this._host.camX, this._host.camZ, this._host.projectX, this._host.projectZ);
         angleB = this._host.CleanAngle(angleB);
         this._host.projectX = this._host.camFocX + this._host.AdvanceX(angleB, -450);
         this._host.projectZ = this._host.camFocZ + this._host.AdvanceZ(angleB, -450);
         distanceB = this._host.GetDistance(this._host.camX, this._host.camZ, this._host.projectX, this._host.projectZ);
         if (distanceA < distanceB)
         {
            closestAngle = angleA;
         }
         else
         {
            closestAngle = angleB;
         }
         return closestAngle;
      }

      public function CamViable(cyc:int):int
      {
         var viable:int = 0;
         viable = 1;
         if (this._host.screen == 50)
         {
            viable = 0;
            if (this._host.pActive[cyc] > 0 && this._host.pY[cyc] >= 0)
            {
               if (this._host.LegalMan(cyc) || this._host.pChaosTim[cyc] > 0 && this._host.pRole[cyc] != 3 || this._host.pControl[cyc] > 0)
               {
                  if (this._host.camFoc == 0)
                  {
                     viable = 1;
                  }
                  if (this._host.camFoc < 0)
                  {
                     if (this._host.matchPlayer == 0 || this._host.pActive[this._host.matchPlayer] == 0 || this._host.pEliminated[this._host.matchPlayer] > 0)
                     {
                        viable = 1;
                     }
                     if (this._host.matchPlayer > 0 && cyc == this._host.pFoc[this._host.matchPlayer])
                     {
                        viable = 1;
                     }
                     if (this._host.pControl[cyc] > 0)
                     {
                        viable = 1;
                     }
                  }
                  if (this._host.matchTeams == 2)
                  {
                     if (this._host.LegalMan(cyc) == 0 && this._host.pChaosTim[cyc] <= 0)
                     {
                        viable = 0;
                     }
                  }
               }
            }
         }
         return viable;
      }

      public function TempFocus(cyc:int, tim:int):void
      {
         this._host.camTempFoc = cyc;
         this._host.camTempTim = tim;
      }

      public function RenderScreen(e:Event):void
      {
         if (this._host.screenLoaded > 100)
         {
            if (this._host.gotim == 5 || this._host.gotim > 5 && this._host.Rnd(0, 100) == 0)
            {
               trace("Taking screenshot at gotim=" + this._host.gotim);
               this._host.scene.context.drawToBitmapData(this._host.gScreenshot);
               this._host.gScreenPortion.copyPixels(this._host.gScreenshot, new Rectangle(this._host.screenDeviceWidth / 2 - this._host.gPhotoWidth / 2, this._host.screenDeviceHeight / 2 - this._host.gPhotoHeight / 2, this._host.gPhotoWidth, this._host.gPhotoHeight), new Point(0, 0));
            }
         }
      }

      public function LoadLights():void
      {
         var quality:int = 0;
         trace("Loading lights " + this._host.optLight);
         if (this._host.optLight >= 0 && this._host.screen == 50)
         {
            this._host.scene.lights.setFogProperties(this._host.enabled, 200, 800, 0, 0, 0, 1);
            this._host.scene.lights.ambientColor.setTo(0.01, 0.01, 0.01);
            if (this._host.scene.lights.defaultLight != null)
            {
               this._host.scene.lights.defaultLight.color.setTo(0.87, 0.85, 0.85);
            }
         }
         if (this._host.optLight == 2 || this._host.optShadows >= 2 && this._host.screen >= 50 && this._host.screen != 60)
         {
            trace("Loading real lighting " + this._host.optLight);
            this._host.scene.lights.ambientColor = new Vector3D(0.8, 0.8, 0.8);
            if (this._host.scene.lights.defaultLight != null)
            {
               this._host.scene.lights.defaultLight.color.setTo(0.8, 0.8, 0.8);
            }
            this._host.scene.lights.maxPointLights = 1;
            this._host.scene.lights.techniqueName = LightFilter.PER_VERTEX;
         }
         else
         {
            trace("Loading basic lighting " + this._host.optLight);
            if (this._host.optLight > 0)
            {
               trace("Loading multicoloured lighting");
               this._host.scene.lights.defaultLight = null;
               this._host.scene.lights.maxDirectionalLights = 1;
               this._host.scene.lights.maxPointLights = 1;
               this._host.scene.lights.techniqueName = LightFilter.LINEAR;
               this._host.scene.lights.ambientColor = new Vector3D(1, 1, 1);
            }
            else
            {
               trace("Removing all lighting");
               this._host.scene.lights.techniqueName = LightFilter.NO_LIGHTS;
            }
         }
         if (this._host.screen >= 50 && this._host.screen != 60 && this._host.optShadows >= 2)
         {
            this._host.scene.lights.defaultLight = null;
            this._host.scene.lights.ambientColor = new Vector3D(1, 1, 1);
            quality = 2048;
            if (this._host.optDevice >= 2)
            {
               quality = 1024;
            }
            this._host.shadowProject = new ShadowProjector3D("Shadow Projector", quality, 1);
            this._host.shadowProject.setPosition(this._host.Rnd(-100, 100), 100, this._host.Rnd(-100, 100));
            this._host.shadowProject.lookAt(0, 0, 0);
            this._host.shadowProject.far = 300;
            this._host.shadowProject.filter = 100;
            this._host.shadowProject.setParams(3351057, 0, 1, 1.5);
            this._host.shadowProject.parent = this._host.scene;
            this._host.shadowProject.debug = false;
         }
         if (this._host.optLight > 0)
         {
            trace("Setting default lighting");
            this._host.lightSetting = this._host.arenaLighting;
            this._host.lightR = 0.7;
            this._host.lightG = 0.7;
            this._host.lightB = 0.7;
            this._host.lightTR = 0.8;
            this._host.lightTG = 0.8;
            this._host.lightTB = 0.8;
            this._host.lightSpeed = 0.025;
            this._host.scene.lights.ambientColor.setTo(this._host.lightR, this._host.lightG, this._host.lightB);
         }
      }

      public function ManageLighting():void
      {
         var colourChange:int = 0;
         if (this._host.gamMode > 0 && this._host.gamBlackOut > 0)
         {
            this._host.lightSetting = 1;
         }
         if (this._host.optShadows == 0)
         {
            if (this._host.lightSetting == 0)
            {
               this._host.lightTR = 1.2;
               this._host.lightTG = 1.2;
               this._host.lightTB = 1.2;
               this._host.lightSpeed = 0.025;
            }
         }
         if (this._host.optShadows >= 1)
         {
            if (this._host.lightSetting == 0)
            {
               this._host.lightTR = 0.9;
               this._host.lightTG = 1;
               this._host.lightTB = 1.05;
               this._host.lightSpeed = 0.025;
            }
         }
         if (this._host.optShadows >= 2)
         {
            if (this._host.lightSetting == 1)
            {
               this._host.lightTR = 1;
               this._host.lightTG = 1;
               this._host.lightTB = 1;
               this._host.lightSpeed = 0.025;
            }
            if (this._host.lightSetting == 2)
            {
               this._host.lightTR = 1;
               this._host.lightTG = 1;
               this._host.lightTB = 1;
               this._host.lightSpeed = 0.025;
            }
         }
         else
         {
            if (this._host.lightSetting == 1)
            {
               this._host.lightTR = 0.2;
               this._host.lightTG = 0.25;
               this._host.lightTB = 0.3;
               this._host.lightSpeed = 0.05;
            }
            if (this._host.lightSetting == 2)
            {
               this._host.lightTR = 0.4;
               this._host.lightTG = 0.5;
               this._host.lightTB = 0.6;
               this._host.lightSpeed = 0.05;
            }
         }
         if (this._host.lightSetting == 3)
         {
            this._host.lightTR = 0.25 + Math.random();
            this._host.lightTG = 0.25 + Math.random();
            this._host.lightTB = 0.25 + Math.random();
            this._host.lightSpeed = 0;
         }
         if (this._host.lightSetting == 5)
         {
            this._host.lightTR = Math.random() * 0.75;
            this._host.lightTG = Math.random() * 0.75;
            this._host.lightTB = Math.random() * 0.75;
            this._host.lightSpeed = 0;
         }
         if (this._host.lightSetting == 4 || this._host.lightSetting >= 6 && this._host.lightSetting <= 11)
         {
            this._host.lightSpeed = 0.05;
            if (this._host.Rnd(0, 10) == 0 || this._host.lightTR == 0 && this._host.lightTG == 0 && this._host.lightTB == 0)
            {
               if (this._host.lightSetting == 4)
               {
                  this._host.lightTR = 0.25 + Math.random();
                  this._host.lightTG = 0.25 + Math.random();
                  this._host.lightTB = 0.25 + Math.random();
               }
               if (this._host.lightSetting == 6)
               {
                  this._host.lightTR = Math.random() * 0.75;
                  this._host.lightTG = Math.random() * 0.75;
                  this._host.lightTB = Math.random() * 0.75;
               }
               if (this._host.lightSetting == 7)
               {
                  this._host.lightTR = this._host.RndDec(0.25, 1.25);
                  this._host.lightTG = 0;
                  this._host.lightTB = 0;
               }
               if (this._host.lightSetting == 8)
               {
                  this._host.lightTR = 0;
                  this._host.lightTG = this._host.RndDec(0.5, 1.25);
                  this._host.lightTB = 0;
               }
               if (this._host.lightSetting == 9)
               {
                  this._host.lightTR = 0;
                  this._host.lightTG = 0;
                  this._host.lightTB = this._host.RndDec(0.5, 1.25);
               }
               if (this._host.lightSetting == 10)
               {
                  this._host.lightTR = this._host.RndDec(0.75, 1.25);
                  this._host.lightTG = this._host.RndDec(0.25, 0.75);
                  this._host.lightTB = this._host.RndDec(0.75, 1.25);
               }
               if (this._host.lightSetting == 11)
               {
                  this._host.lightTR = this._host.RndDec(0.75, 1.25);
                  this._host.lightTG = this._host.RndDec(0.5, this._host.lightTR);
                  this._host.lightTB = this._host.RndDec(0, this._host.lightTG * 0.75);
               }
            }
         }
         if (this._host.lightSetting == 12)
         {
            this._host.lightTR = this._host.RndDec(1, 2);
            this._host.lightTG = this._host.lightTR;
            this._host.lightTB = this._host.lightTR;
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 13)
         {
            this._host.lightTR = this._host.RndDec(0.05, 0.15);
            this._host.lightTG = this._host.RndDec(0, 0.05);
            this._host.lightTB = this._host.RndDec(0.2, 0.35);
            this._host.lightSpeed = 0.02;
         }
         if (this._host.lightSetting == 14)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1);
            this._host.lightTG = this._host.RndDec(0.1, 0.2);
            this._host.lightTB = this._host.RndDec(0.6, 0.9);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 15)
         {
            this._host.lightTR = this._host.RndDec(0.2, 0.4);
            this._host.lightTG = this._host.RndDec(0.4, 0.6);
            this._host.lightTB = this._host.RndDec(0.9, 1.2);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 16)
         {
            this._host.lightTR = this._host.RndDec(0.5, 1);
            this._host.lightTG = this._host.RndDec(0.5, 1);
            this._host.lightTB = this._host.RndDec(0.5, 1);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 17)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.2);
            this._host.lightTG = this._host.RndDec(0.7, 0.9);
            this._host.lightTB = this._host.RndDec(0.2, 0.4);
            this._host.lightSpeed = 0.04;
         }
         if (this._host.lightSetting == 18)
         {
            this._host.lightTR = this._host.RndDec(0.7, 1);
            this._host.lightTG = this._host.RndDec(0.7, 1);
            this._host.lightTB = this._host.RndDec(0.2, 0.6);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 19)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.2);
            this._host.lightTG = this._host.RndDec(0.3, 0.5);
            this._host.lightTB = this._host.RndDec(0, 0.2);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 20)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.2);
            this._host.lightTG = this._host.RndDec(0.1, 0.2);
            this._host.lightTB = this._host.RndDec(0.1, 0.2);
            this._host.lightSpeed = 0.04;
         }
         if (this._host.lightSetting == 21)
         {
            this._host.lightTR = this._host.RndDec(0.1, 0.2);
            this._host.lightTG = this._host.RndDec(0.1, 0.2);
            this._host.lightTB = this._host.RndDec(0.6, 0.9);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 22)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.2);
            this._host.lightTG = this._host.RndDec(0.9, 1.2);
            this._host.lightTB = this._host.RndDec(0.9, 1.2);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 23)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.1);
            this._host.lightTG = this._host.RndDec(0.8, 1);
            this._host.lightTB = this._host.RndDec(0.3, 0.5);
            this._host.lightSpeed = 0.04;
         }
         if (this._host.lightSetting == 24)
         {
            this._host.lightTR = this._host.RndDec(0.1, 0.2);
            this._host.lightTG = this._host.RndDec(0.6, 0.9);
            this._host.lightTB = this._host.RndDec(0.2, 0.3);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 25)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1.2);
            this._host.lightTG = this._host.RndDec(0.1, 0.2);
            this._host.lightTB = this._host.RndDec(0.1, 0.2);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 26)
         {
            this._host.lightTR = this._host.RndDec(0.6, 1.2);
            this._host.lightTG = this._host.RndDec(0, 0.1);
            this._host.lightTB = this._host.RndDec(0, 0.2);
            this._host.lightSpeed = 0.02;
         }
         if (this._host.lightSetting == 27)
         {
            this._host.lightTR = this._host.RndDec(0.3, 0.5);
            this._host.lightTG = this._host.RndDec(0, 0.1);
            this._host.lightTB = this._host.RndDec(0.5, 1);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 28)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1);
            this._host.lightTG = this._host.RndDec(0.2, 0.3);
            this._host.lightTB = this._host.RndDec(0.2, 0.3);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 29)
         {
            this._host.lightTR = this._host.RndDec(1, 1.2);
            this._host.lightTG = this._host.RndDec(0, 0.1);
            this._host.lightTB = this._host.RndDec(0, 0.2);
            this._host.lightSpeed = 0.06;
         }
         if (this._host.lightSetting == 30)
         {
            this._host.lightTR = this._host.RndDec(0.7, 0.9);
            this._host.lightTG = this._host.RndDec(0.3, 0.4);
            this._host.lightTB = this._host.RndDec(0.9, 1.2);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 31)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.1);
            this._host.lightTG = this._host.RndDec(0.2, 0.3);
            this._host.lightTB = this._host.RndDec(0.2, 0.3);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 32)
         {
            this._host.lightTR = this._host.RndDec(0.2, 0.3);
            this._host.lightTG = this._host.RndDec(0.8, 1);
            this._host.lightTB = this._host.RndDec(0.2, 0.3);
            this._host.lightSpeed = 0.04;
         }
         if (this._host.lightSetting == 33)
         {
            this._host.lightTR = this._host.RndDec(0.1, 0.2);
            this._host.lightTG = this._host.RndDec(0.3, 0.4);
            this._host.lightTB = this._host.RndDec(0.8, 1.1);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 34)
         {
            this._host.lightTR = this._host.RndDec(0.3, 0.6);
            this._host.lightTG = this._host.RndDec(0.3, 0.6);
            this._host.lightTB = this._host.RndDec(0.3, 0.6);
            this._host.lightSpeed = 0.07;
         }
         if (this._host.lightSetting == 35)
         {
            this._host.lightTR = this._host.RndDec(1, 1.2);
            this._host.lightTG = this._host.RndDec(0.8, 1);
            this._host.lightTB = this._host.RndDec(0.2, 0.4);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 36)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1);
            this._host.lightTG = this._host.RndDec(0.5, 0.7);
            this._host.lightTB = this._host.RndDec(0.9, 1.2);
            this._host.lightSpeed = 0.04;
         }
         if (this._host.lightSetting == 37)
         {
            this._host.lightTR = this._host.RndDec(1, 1.3);
            this._host.lightTG = this._host.RndDec(1, 1.2);
            this._host.lightTB = this._host.RndDec(0.1, 0.2);
            this._host.lightSpeed = 0.06;
         }
         if (this._host.lightSetting == 38)
         {
            this._host.lightTR = this._host.RndDec(0.2, 0.3);
            this._host.lightTG = this._host.RndDec(0.8, 1.1);
            this._host.lightTB = this._host.RndDec(0.5, 0.7);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 39)
         {
            this._host.lightTR = this._host.RndDec(0.7, 1.2);
            this._host.lightTG = this._host.RndDec(0.7, 1.2);
            this._host.lightTB = this._host.RndDec(0.7, 1.2);
            this._host.lightSpeed = 0.08;
         }
         if (this._host.lightSetting == 40)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.1);
            this._host.lightTG = this._host.RndDec(0.3, 0.5);
            this._host.lightTB = this._host.RndDec(0.3, 0.5);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 41)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.2);
            this._host.lightTG = this._host.RndDec(0.8, 1);
            this._host.lightTB = this._host.RndDec(0.3, 0.5);
            this._host.lightSpeed = 0.04;
         }
         if (this._host.lightSetting == 42)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1.1);
            this._host.lightTG = this._host.RndDec(0, 0.2);
            this._host.lightTB = this._host.RndDec(0.2, 0.4);
            this._host.lightSpeed = 0.06;
         }
         if (this._host.lightSetting == 43)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1.1);
            this._host.lightTG = this._host.RndDec(0.8, 1.1);
            this._host.lightTB = this._host.RndDec(0.8, 1.1);
            this._host.lightSpeed = 0.07;
         }
         if (this._host.lightSetting == 44)
         {
            this._host.lightTR = this._host.RndDec(0.6, 0.8);
            this._host.lightTG = this._host.RndDec(0.3, 0.4);
            this._host.lightTB = this._host.RndDec(0.2, 0.3);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 45)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.1);
            this._host.lightTG = this._host.RndDec(0.6, 0.9);
            this._host.lightTB = this._host.RndDec(0.2, 0.3);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 46)
         {
            this._host.lightTR = this._host.RndDec(0.4, 0.6);
            this._host.lightTG = this._host.RndDec(0, 0.1);
            this._host.lightTB = this._host.RndDec(0.6, 1.1);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 47)
         {
            this._host.lightTR = this._host.RndDec(1, 1.3);
            this._host.lightTG = this._host.RndDec(0.9, 1.1);
            this._host.lightTB = this._host.RndDec(0.1, 0.3);
            this._host.lightSpeed = 0.07;
         }
         if (this._host.lightSetting == 48)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.2);
            this._host.lightTG = this._host.RndDec(0.6, 0.9);
            this._host.lightTB = this._host.RndDec(0.6, 0.8);
            this._host.lightSpeed = 0.04;
         }
         if (this._host.lightSetting == 49)
         {
            this._host.lightTR = this._host.RndDec(0.4, 0.6);
            this._host.lightTG = this._host.RndDec(0.2, 0.4);
            this._host.lightTB = this._host.RndDec(0.8, 1.1);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 50)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.1);
            this._host.lightTG = this._host.RndDec(0.3, 0.4);
            this._host.lightTB = this._host.RndDec(0.9, 1.1);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 51)
         {
            this._host.lightTR = this._host.RndDec(0.2, 0.3);
            this._host.lightTG = this._host.RndDec(0.3, 0.4);
            this._host.lightTB = this._host.RndDec(0.8, 1.1);
            this._host.lightSpeed = 0.02;
         }
         if (this._host.lightSetting == 52)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.2);
            this._host.lightTG = this._host.RndDec(0.2, 0.3);
            this._host.lightTB = this._host.RndDec(0.2, 0.3);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 53)
         {
            this._host.lightTR = this._host.RndDec(1.1, 1.3);
            this._host.lightTG = this._host.RndDec(0.9, 1.1);
            this._host.lightTB = this._host.RndDec(0.3, 0.4);
            this._host.lightSpeed = 0.06;
         }
         if (this._host.lightSetting == 54)
         {
            this._host.lightTR = this._host.RndDec(0.05, 0.15);
            this._host.lightTG = this._host.RndDec(0, 0.05);
            this._host.lightTB = this._host.RndDec(0.4, 0.6);
            this._host.lightSpeed = 0.02;
         }
         if (this._host.lightSetting == 55)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.1);
            this._host.lightTG = this._host.RndDec(0.1, 0.2);
            this._host.lightTB = this._host.RndDec(0.1, 0.2);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 56)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.1);
            this._host.lightTG = this._host.RndDec(0.4, 0.6);
            this._host.lightTB = this._host.RndDec(0.8, 1.1);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 57)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1.1);
            this._host.lightTG = this._host.RndDec(0.9, 1.1);
            this._host.lightTB = this._host.RndDec(0.9, 1.2);
            this._host.lightSpeed = 0.04;
         }
         if (this._host.lightSetting == 58)
         {
            this._host.lightTR = this._host.RndDec(0.7, 1.2);
            this._host.lightTG = this._host.RndDec(0.7, 1.2);
            this._host.lightTB = this._host.RndDec(0.7, 1.2);
            this._host.lightSpeed = 0.08;
         }
         if (this._host.lightSetting == 59)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1.1);
            this._host.lightTG = this._host.RndDec(0.4, 0.5);
            this._host.lightTB = this._host.RndDec(0.1, 0.2);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 60)
         {
            this._host.lightTR = this._host.RndDec(0.3, 0.5);
            this._host.lightTG = this._host.RndDec(0.7, 1);
            this._host.lightTB = this._host.RndDec(0.9, 1.2);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 61)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1.1);
            this._host.lightTG = this._host.RndDec(0.2, 0.4);
            this._host.lightTB = this._host.RndDec(0.2, 0.3);
            this._host.lightSpeed = 0.04;
         }
         if (this._host.lightSetting == 62)
         {
            this._host.lightTR = this._host.RndDec(0.4, 0.6);
            this._host.lightTG = this._host.RndDec(0, 0.1);
            this._host.lightTB = this._host.RndDec(0.6, 0.9);
            this._host.lightSpeed = 0.02;
         }
         if (this._host.lightSetting == 63)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.2);
            this._host.lightTG = this._host.RndDec(0.5, 0.7);
            this._host.lightTB = this._host.RndDec(0.3, 0.4);
            this._host.lightSpeed = 0.04;
         }
         if (this._host.lightSetting == 64)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.2);
            this._host.lightTG = this._host.RndDec(0.7, 0.9);
            this._host.lightTB = this._host.RndDec(0.5, 0.7);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 65)
         {
            this._host.lightTR = this._host.RndDec(0.7, 1);
            this._host.lightTG = this._host.RndDec(0.4, 0.6);
            this._host.lightTB = this._host.RndDec(0.8, 1);
            this._host.lightSpeed = 0.04;
         }
         if (this._host.lightSetting == 66)
         {
            this._host.lightTR = this._host.RndDec(0.3, 0.5);
            this._host.lightTG = this._host.RndDec(0.7, 1);
            this._host.lightTB = this._host.RndDec(0.7, 0.9);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 67)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.2);
            this._host.lightTG = this._host.RndDec(0.2, 0.4);
            this._host.lightTB = this._host.RndDec(0.2, 0.4);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 68)
         {
            this._host.lightTR = this._host.RndDec(0.1, 0.2);
            this._host.lightTG = this._host.RndDec(0.6, 0.9);
            this._host.lightTB = this._host.RndDec(0.1, 0.3);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 69)
         {
            this._host.lightTR = this._host.RndDec(0.2, 0.3);
            this._host.lightTG = this._host.RndDec(0.3, 0.4);
            this._host.lightTB = this._host.RndDec(0.8, 1.1);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 70)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1);
            this._host.lightTG = this._host.RndDec(0.5, 0.7);
            this._host.lightTB = this._host.RndDec(0.9, 1.2);
            this._host.lightSpeed = 0.04;
         }
         if (this._host.lightSetting == 71)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1.1);
            this._host.lightTG = this._host.RndDec(0.1, 0.2);
            this._host.lightTB = this._host.RndDec(0.2, 0.3);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 72)
         {
            this._host.lightTR = this._host.RndDec(0.7, 1);
            this._host.lightTG = this._host.RndDec(0.3, 0.5);
            this._host.lightTB = this._host.RndDec(0.8, 1.2);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 73)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1.1);
            this._host.lightTG = this._host.RndDec(0.2, 0.3);
            this._host.lightTB = this._host.RndDec(0.1, 0.2);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 74)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.2);
            this._host.lightTG = this._host.RndDec(0.2, 0.3);
            this._host.lightTB = this._host.RndDec(0.2, 0.4);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 75)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.1);
            this._host.lightTG = this._host.RndDec(0.4, 0.6);
            this._host.lightTB = this._host.RndDec(0.8, 1);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 76)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.2);
            this._host.lightTG = this._host.RndDec(0.2, 0.4);
            this._host.lightTB = this._host.RndDec(0.2, 0.3);
            this._host.lightSpeed = 0.06;
         }
         if (this._host.lightSetting == 77)
         {
            this._host.lightTR = this._host.RndDec(0.2, 0.4);
            this._host.lightTG = this._host.RndDec(0.3, 0.5);
            this._host.lightTB = this._host.RndDec(0.8, 1);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 78)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1.1);
            this._host.lightTG = this._host.RndDec(0.2, 0.4);
            this._host.lightTB = this._host.RndDec(0.6, 0.9);
            this._host.lightSpeed = 0.04;
         }
         if (this._host.lightSetting == 79)
         {
            this._host.lightTR = this._host.RndDec(0.7, 1.2);
            this._host.lightTG = this._host.RndDec(0.7, 1.2);
            this._host.lightTB = this._host.RndDec(0.7, 1.2);
            this._host.lightSpeed = 0.08;
         }
         if (this._host.lightSetting == 80)
         {
            this._host.lightTR = this._host.RndDec(0.8, 1);
            this._host.lightTG = this._host.RndDec(0.1, 0.2);
            this._host.lightTB = this._host.RndDec(0.1, 0.2);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 81)
         {
            this._host.lightTR = this._host.RndDec(0.7, 1.2);
            this._host.lightTG = this._host.RndDec(0.7, 1.2);
            this._host.lightTB = this._host.RndDec(0.7, 1.2);
            this._host.lightSpeed = 0.07;
         }
         if (this._host.lightSetting == 82)
         {
            this._host.lightTR = this._host.RndDec(0.2, 0.3);
            this._host.lightTG = this._host.RndDec(0.3, 0.4);
            this._host.lightTB = this._host.RndDec(0.8, 1.1);
            this._host.lightSpeed = 0.02;
         }
         if (this._host.lightSetting == 83)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.1);
            this._host.lightTG = this._host.RndDec(0.4, 0.6);
            this._host.lightTB = this._host.RndDec(0.8, 1);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 84)
         {
            this._host.lightTR = this._host.RndDec(0.4, 0.6);
            this._host.lightTG = this._host.RndDec(0, 0.1);
            this._host.lightTB = this._host.RndDec(0.6, 1);
            this._host.lightSpeed = 0.03;
         }
         if (this._host.lightSetting == 85)
         {
            this._host.lightTR = this._host.RndDec(0.6, 0.9);
            this._host.lightTG = this._host.RndDec(0.1, 0.3);
            this._host.lightTB = this._host.RndDec(0.8, 1.1);
            this._host.lightSpeed = 0.05;
         }
         if (this._host.lightSetting == 86)
         {
            this._host.lightTR = this._host.RndDec(0.9, 1.2);
            this._host.lightTG = this._host.RndDec(0.7, 0.9);
            this._host.lightTB = this._host.RndDec(0.5, 0.7);
            this._host.lightSpeed = 0.05;
         }
         colourChange = 0;
         if (this._host.lightR < this._host.lightTR)
         {
            this._host.lightR += this._host.lightSpeed;
            colourChange = 1;
         }
         if (this._host.lightR > this._host.lightTR)
         {
            this._host.lightR -= this._host.lightSpeed;
            colourChange = 1;
         }
         if (this._host.lightR != this._host.lightTR && this._host.lightSpeed == 0)
         {
            this._host.lightR = this._host.lightTR;
            colourChange = 1;
         }
         if (this._host.lightG < this._host.lightTG)
         {
            this._host.lightG += this._host.lightSpeed;
            colourChange = 1;
         }
         if (this._host.lightG > this._host.lightTG)
         {
            this._host.lightG -= this._host.lightSpeed;
            colourChange = 1;
         }
         if (this._host.lightG != this._host.lightTG && this._host.lightSpeed == 0)
         {
            this._host.lightG = this._host.lightTG;
            colourChange = 1;
         }
         if (this._host.lightB < this._host.lightTB)
         {
            this._host.lightB += this._host.lightSpeed;
            colourChange = 1;
         }
         if (this._host.lightB > this._host.lightTB)
         {
            this._host.lightB -= this._host.lightSpeed;
            colourChange = 1;
         }
         if (this._host.lightB != this._host.lightTB && this._host.lightSpeed == 0)
         {
            this._host.lightB = this._host.lightTB;
            colourChange = 1;
         }
         if (colourChange != 0)
         {
            this._host.scene.lights.ambientColor.setTo(this._host.lightR, this._host.lightG, this._host.lightB);
         }
      }

      public function RenderPlayer(cyc:int, init:int):void
      {
         var matted:int = 0;
         var changed:int = 0;
         if (this._host.screenLoaded > 100 && this._host.pModel[cyc] != null)
         {
            if (this._host.optLabels > 0 && this._host.screen == 50 && init == 0)
            {
               this._host.DisplayLabels(cyc);
            }
            matted = 0;
            if (this._host.arenaMat > 0 && this._host.pGround[cyc] == this._host.arenaGround)
            {
               if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 25))
               {
                  matted = 1;
                  if (this._host.pAnim[cyc] != 22 && this._host.pAnim[cyc] != 23)
                  {
                     this._host.pOffsetTY[cyc] += 1;
                  }
               }
            }
            if (this._host.pGround[cyc] == this._host.ringGround || this._host.pPlatform[cyc] >= 1 && this._host.pPlatform[cyc] <= 28)
            {
               if (this._host.ringFrame == 1)
               {
                  this._host.pOffsetTY[cyc] -= 0.5;
               }
               if (this._host.ringFrame == 3)
               {
                  this._host.pOffsetTY[cyc] += 0.5;
               }
            }
            this._host.transition = this._host.pTransition[cyc];
            if (this._host.transition > 10)
            {
               this._host.transition = 10;
            }
            if (this._host.pOffsetY[cyc] != this._host.pOffsetTY[cyc])
            {
               this._host.pOffsetY[cyc] = this._host.SmoothTransition(this._host.pOffsetY[cyc], this._host.pOffsetTY[cyc], this._host.transition);
            }
            this._host.offsetY = this._host.pOffsetY[cyc] + this._host.pBounceY[cyc];
            // Sanitize render transforms to prevent invisible wrestler (NaN/zero-scale/detached Matrix3D)
            var renderCorrupt:String = null;
            if (isNaN(Number(this._host.pX[cyc])) || !isFinite(Number(this._host.pX[cyc]))) { this._host.pX[cyc] = 0; renderCorrupt = "pX"; }
            if (isNaN(Number(this._host.pY[cyc])) || !isFinite(Number(this._host.pY[cyc]))) { this._host.pY[cyc] = Number(this._host.pGround[cyc]) || 0; renderCorrupt = "pY"; }
            if (isNaN(Number(this._host.pZ[cyc])) || !isFinite(Number(this._host.pZ[cyc]))) { this._host.pZ[cyc] = 0; renderCorrupt = "pZ"; }
            if (isNaN(Number(this._host.pOffsetY[cyc])) || !isFinite(Number(this._host.pOffsetY[cyc])) || Math.abs(Number(this._host.pOffsetY[cyc])) > 200) { this._host.pOffsetY[cyc] = 0; this._host.pOffsetTY[cyc] = 0; renderCorrupt = "pOffsetY"; }
            if (isNaN(Number(this._host.pBounceY[cyc])) || !isFinite(Number(this._host.pBounceY[cyc])) || Math.abs(Number(this._host.pBounceY[cyc])) > 200) { this._host.pBounceY[cyc] = 0; renderCorrupt = "pBounceY"; }
            if (isNaN(Number(this._host.pA[cyc])) || !isFinite(Number(this._host.pA[cyc]))) { this._host.pA[cyc] = 0; this._host.pTA[cyc] = 0; renderCorrupt = "pA"; }
            if (isNaN(Number(this._host.pAnimFrame[cyc])) || !isFinite(Number(this._host.pAnimFrame[cyc])) || int(this._host.pAnimFrame[cyc]) <= 0) { this._host.pAnimFrame[cyc] = this._host.animID[0] + 1; renderCorrupt = "pAnimFrame"; }
            this._host.offsetY = this._host.pOffsetY[cyc] + this._host.pBounceY[cyc];
            var mdl:Pivot3D = this._host.pModel[cyc];
            if (!mdl.visible) { mdl.visible = true; renderCorrupt = "visible=false"; }
            if (mdl.parent == null && this._host.scene != null) { this._host.scene.addChild(mdl); renderCorrupt = "parent=null"; }
            var raw:Vector.<Number> = mdl.transform.rawData;
            var matBad:Boolean = false;
            for (var ri:int = 0; ri < 16; ri++)
            {
               if (isNaN(raw[ri]) || !isFinite(raw[ri])) { matBad = true; break; }
            }
            if (!matBad)
            {
               var sxSq:Number = raw[0] * raw[0] + raw[1] * raw[1] + raw[2] * raw[2];
               if (sxSq < 0.0001) matBad = true;
            }
            if (matBad || renderCorrupt != null)
            {
               var pSc:Number = Number(this._host.pScale[cyc]);
               if (isNaN(pSc) || pSc <= 0.1) pSc = 1;
               var fixSc:Number = ((this._host.screen == 11 || this._host.screen == 20) ? 0.09 : 0.06) * pSc;
               mdl.transform.identity();
               mdl.setScale(fixSc, fixSc, fixSc);
               mdl.gotoAndStop(this._host.pAnimFrame[cyc], 0);
               this._host.pOldFrame[cyc] = -1;
               DebugLog.log("[RenderPlayer SANITIZED] cyc=" + cyc + " anim=" + this._host.pAnim[cyc] + " reason=" + (renderCorrupt != null ? renderCorrupt : "matrixBad"));
            }
            this._host.pModel[cyc].setPosition(this._host.pX[cyc], this._host.pY[cyc] + this._host.offsetY, this._host.pZ[cyc]);
            this._host.pOffsetTY[cyc] = 0;
            if (this._host.optShadows == 1 && this._host.pShadow[cyc] != null)
            {
               this._host.offsetY = cyc / 100;
               if (this._host.pGround[cyc] == this._host.ringGround && this._host.ringAnim > 0)
               {
                  this._host.offsetY += 0.5;
               }
               if (matted > 0)
               {
                  this._host.offsetY += 1;
               }
               this._host.pShadow[cyc].setPosition(this._host.pX[cyc], this._host.pGround[cyc] + this._host.offsetY, this._host.pZ[cyc]);
            }
            if (Boolean(this._host.TurnViable(cyc)) && this._host.pInstantFrame[cyc] == 0)
            {
               if (this._host.pA[cyc] != this._host.pTA[cyc] && this._host.pTurnSpeed[cyc] > 0)
               {
                  this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTA[cyc], this._host.pTurnSpeed[cyc]);
               }
            }
            if (this._host.screen == 11 || this._host.screen == 20)
            {
               this._host.pModel[cyc].setRotation(0, 200, 0);
            }
            else
            {
               this._host.pModel[cyc].setRotation(0, this._host.pA[cyc], 0);
            }
            changed = 0;
            if (init > 0 || this._host.screen != 50 && this._host.screen != 60 && this._host.screen != 61 && this._host.gotim <= 1)
            {
               this._host.pTransition[cyc] = 1;
               trace(cyc + ". First frame upon init = " + this._host.pAnimFrame[cyc]);
            }
            if (this._host.pInstantFrame[cyc] > 0)
            {
               this._host.pModel[cyc].gotoAndStop(this._host.pInstantFrame[cyc], 1);
               changed = -1;
               if (this._host.optFlare3D > 0)
               {
                  this._host.pModel[cyc].setRotation(0, this._host.pA[cyc] + 180, 0);
               }
               if (cyc == this._host.camFoc)
               {
                  this._host.camInstantFrame = 1;
               }
            }
            else if (this._host.pAnimFrame[cyc] != this._host.pOldFrame[cyc])
            {
               this._host.pModel[cyc].gotoAndStop(this._host.pAnimFrame[cyc], this._host.pTransition[cyc]);
               this._host.pOldFrame[cyc] = this._host.pAnimFrame[cyc];
               changed = 1;
            }
            this._host.limb = 2;
            while (this._host.limb <= 13)
            {
               if (this._host.pLimbFrame[cyc][this._host.limb] > 0)
               {
                  if (this._host.pInstantFrame[cyc] > 0)
                  {
                     this._host.transition = 1;
                  }
                  else
                  {
                     this._host.transition = this._host.pLimbTransition[cyc][this._host.limb];
                  }
                  this._host.pModel[cyc].getChildByName(this._host.limbName[this._host.limb]).gotoAndStop(this._host.pLimbFrame[cyc][this._host.limb], this._host.transition);
                  changed = 1;
               }
               this._host.pLimbFrame[cyc][this._host.limb] = 0;
               ++this._host.limb;
            }
            this._host.pInstantFrame[cyc] = 0;
            if (changed != 0)
            {
               this._host.w = this._host.pHolding[cyc];
               if (this._host.w > 0 && this._host.weapType[this._host.w] <= 3)
               {
                  this._host.weapOldFrame[this._host.w] = -1;
               }
            }
            if (this._host.weapType[this._host.w] >= 27 && this._host.weapType[this._host.w] <= 52)
            {
               this._host.weapOldFrame[this._host.w] = -1;
            }
            if (this._host.weapType[this._host.w] == 25)
            {
               this._host.weapOldFrame[this._host.w] = 5;
            }
            if (this._host.pActive[cyc] > 0)
            {
               this._host.FacialExpressions(cyc);
            }
         }
         if (this._host.screen == 11 || this._host.screen == 20)
         {
            this._host.TriggerTaunt(cyc, this._host.tauntStandard[this._host.charTaunt[this._host.pChar[cyc]][1]]);
         }
      }

      public function PostUpdateEffects(e:Event):void
      {
         var cyc:int = 0;
         if (this._host.screen == 50 && this._host.gotim > 0)
         {
            for (cyc = 1; cyc <= this._host.no_plays; cyc++)
            {
               if (this._host.pFoc[cyc] > 0)
               {
                  this._host.PointHead(cyc, this._host.pFoc[cyc]);
               }
            }
         }
      }

      public function LimbX(cyc:int, limb:int):Number
      {
         if (cyc > 0 && this._host.pActive[cyc] > 0)
         {
            return this._host.pModel[cyc].getChildByName(this._host.limbName[limb]).getPosition(false).x;
         }
         return 0;
      }

      public function LimbY(cyc:int, limb:int):Number
      {
         if (cyc > 0 && this._host.pActive[cyc] > 0)
         {
            return this._host.pModel[cyc].getChildByName(this._host.limbName[limb]).getPosition(false).y;
         }
         return 0;
      }

      public function LimbZ(cyc:int, limb:int):Number
      {
         if (cyc > 0 && this._host.pActive[cyc] > 0)
         {
            return this._host.pModel[cyc].getChildByName(this._host.limbName[limb]).getPosition(false).z;
         }
         return 0;
      }

      public function ScreenX(entity:Pivot3D):Number
      {
         var returnX:Number = NaN;
         returnX = entity.getScreenCoords().x;
         if (this._host.optFullscreen > 0)
         {
            returnX *= this._host.screenWidth / this._host.screenDeviceWidth;
         }
         return returnX;
      }

      public function ScreenY(entity:Pivot3D):Number
      {
         var returnY:Number = NaN;
         returnY = entity.getScreenCoords().y;
         if (this._host.optFullscreen > 0)
         {
            returnY *= this._host.screenHeight / this._host.screenDeviceHeight;
         }
         return returnY;
      }
   }
}
