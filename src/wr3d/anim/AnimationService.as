package wr3d.anim
{
   import flare.core.Pivot3D;
   import flare.loaders.Flare3DLoader;
   import flare.primitives.Plane;
   import flare.utils.Pivot3DUtils;
   import flash.geom.Vector3D;

   /**
    * Concrete animation, rigging, and actor lifecycle subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving exact animation behavior.
    */
   public class AnimationService implements IAnimationService
   {
      private var _host:Object;

      public function AnimationService(host:Object)
      {
         this._host = host;
      }

      public function CageClimbingAnims(cyc:int):void
      {
         var hangY:Number = NaN;
         var short:int = 0;
         var struggle:int = 0;
         hangY = 46 * this._host.pScale[cyc];
         short = 0;
         if (this._host.cageTop - this._host.pGround[cyc] <= hangY)
         {
            short = 1;
         }
         if (this._host.pAnim[cyc] == 40)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 29;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 79;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 8)
            {
               this._host.ProduceSound(this._host.sCageSmash, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
               this._host.StepSound(cyc, Math.random() / 2);
               this._host.ShakeCage(this._host.pPlatform[cyc], 0, 2);
               if (short > 0)
               {
                  this._host.ChangeAnim(cyc, 41);
               }
            }
            if (this._host.animTim >= 6)
            {
               this._host.pY[cyc] += 0.1;
            }
            if (this._host.animTim >= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 80;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 11)
            {
               this._host.ChangeAnim(cyc, 41);
               this._host.pWalkTim[cyc] = 0;
            }
            if (this._host.pA[cyc] != this._host.pPlatformA[cyc])
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc], 3);
            }
            if (this._host.animTim <= 10)
            {
               if (this._host.pPlatform[cyc] >= 31 && this._host.pPlatform[cyc] <= 38 && this._host.ringShape != 2 && this._host.ringShape != 3)
               {
                  this._host.Advance(cyc, this._host.pA[cyc], -0.18 * this._host.ringSize);
               }
               if (this._host.pPlatform[cyc] >= 51 && this._host.pPlatform[cyc] <= 58)
               {
                  if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 0) == 0)
                  {
                     this._host.Advance(cyc, this._host.pA[cyc], 0.5);
                  }
               }
            }
         }
         if (this._host.pAnim[cyc] == 41)
         {
            this._host.plat = this._host.pPlatform[cyc];
            this._host.pTransition[cyc] = this._host.pBreathe[cyc];
            if (this._host.pAnimTim[cyc] < 10 && this._host.pTransition[cyc] > 20)
            {
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.pBreatheTim[cyc] <= this._host.pTransition[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 79;
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 80;
            }
            this._host.moving = 0;
            if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], 5) == 0)
            {
               this._host.speeder = this._host.pStat[cyc][4] / 200;
               this._host.factor = 1;
               if (this._host.matchState > 0 && this._host.matchCountOuts == 4 && this._host.plat >= 31 && this._host.plat <= 38)
               {
                  if (this._host.LegalMan(cyc))
                  {
                     this._host.factor = 0.5;
                  }
               }
               this._host.pTravelA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
               this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.speeder);
               if (this._host.AngleDistance(this._host.pTravelA[cyc], this._host.pPlatformA[cyc]) <= 60)
               {
                  this._host.pY[cyc] += this._host.speeder * this._host.factor;
                  this._host.moving = 1;
               }
               if (this._host.AngleDistance(this._host.pTravelA[cyc], this._host.pPlatformA[cyc] + 180) <= 60)
               {
                  this._host.pY[cyc] -= this._host.speeder;
                  this._host.moving = -1;
               }
               this._host.animTim = this._host.pWalkTim[cyc];
               this._host.pTransition[cyc] = 15;
               this._host.s = 7;
               if (this._host.animTim <= this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 81;
               }
               if (this._host.animTim > this._host.s && this._host.animTim <= this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 82;
               }
               if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 3)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 83;
               }
               if (this._host.animTim > this._host.s * 3 && this._host.animTim <= this._host.s * 4)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 84;
               }
               if (this._host.animTim >= this._host.s * 4)
               {
                  this._host.pWalkTim[cyc] = 0;
               }
               if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2 || this._host.animTim == this._host.s * 3 || this._host.animTim == this._host.s * 4)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               this._host.pWalkTim[cyc] += 1;
               this._host.RiskCageFall(cyc, 1000);
            }
            if (this._host.pA[cyc] != this._host.pPlatformA[cyc])
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc], 3);
            }
            if (this._host.pY[cyc] > this._host.cageTop - hangY)
            {
               this._host.pY[cyc] = this._host.cageTop - hangY;
               if (this._host.moving > 0 || short > 0 && this._host.pOldAnim[cyc] == 40)
               {
                  this._host.ChangeAnim(cyc, 43);
                  this._host.pPlatformY[cyc] = this._host.cageTop;
                  if (short > 0)
                  {
                     this._host.pAnimTim[cyc] = 5;
                  }
                  this._host.StepSound(cyc, Math.random() / 2);
                  this._host.ShakeCage(this._host.pPlatform[cyc], 0, 2);
               }
            }
            if (this._host.pY[cyc] <= this._host.pGround[cyc])
            {
               this._host.pY[cyc] = this._host.pGround[cyc];
               if (this._host.moving < 0 || short > 0 && this._host.pOldAnim[cyc] == 44)
               {
                  this._host.ProduceSound(this._host.sCageSmash, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
                  this._host.ChangeAnim(cyc, 42);
                  this._host.StepSound(cyc, Math.random() / 2);
                  if (this._host.plat >= 31 && this._host.plat <= 38 && this._host.no_ropes > 0)
                  {
                     this._host.pPlatform[cyc] -= 30;
                  }
                  else
                  {
                     this._host.pPlatform[cyc] = 0;
                  }
               }
            }
            this._host.RiskCageFall(cyc, 1000);
         }
         if (this._host.pAnim[cyc] == 42)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 29;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim == 3)
            {
               this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 63;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 9)
            {
               this._host.ChangeAnim(cyc, 0);
            }
            if (this._host.pA[cyc] != this._host.pPlatformA[cyc])
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc], 3);
            }
            if (this._host.pPlatform[cyc] >= 1 && this._host.pPlatform[cyc] <= 8 && this._host.ringShape != 2 && this._host.ringShape != 3)
            {
               this._host.Advance(cyc, this._host.pA[cyc], 0.2 * this._host.ringSize);
            }
            if (this._host.pPlatform[cyc] == 0)
            {
               this._host.Advance(cyc, this._host.pA[cyc], -0.2);
            }
         }
         if (this._host.pAnim[cyc] == 43)
         {
            this._host.plat = this._host.pPlatform[cyc];
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 34;
               this._host.pTransition[cyc] = 10;
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc] - hangY * 0.95, 5);
            }
            if (this._host.animTim == 5)
            {
               this._host.PainSound(cyc, 0.5);
            }
            if (this._host.animTim >= 5 && this._host.animTim <= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 35;
               this._host.pTransition[cyc] = 10;
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc] - hangY * 0.75, 4);
            }
            if (this._host.animTim >= 10 && this._host.animTim < 100)
            {
               this._host.pTransition[cyc] = 10;
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc] - hangY * 0.52, 4);
               if (this._host.animTim >= 15 && this._host.animTim <= 20)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 104;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 36;
               }
               if (this._host.animTim >= 26)
               {
                  this._host.pAnimTim[cyc] = 14;
               }
               if (this._host.animTim >= 15)
               {
                  struggle = 0;
                  if (this._host.plat >= 31 && this._host.plat <= 38)
                  {
                     if (this._host.matchState > 0 && this._host.matchCountOuts == 4 && Boolean(this._host.LegalMan(cyc)))
                     {
                        struggle = 1;
                     }
                     if (this._host.EntryBlock(cyc) == 2)
                     {
                        struggle = -4;
                     }
                  }
                  if (this._host.matchEnter == cyc || this._host.matchState == 0)
                  {
                     struggle = -4;
                  }
                  this._host.randy = this._host.Rnd(0, 50);
                  if (this._host.randy <= 1 - struggle && this._host.pAnimFrame[cyc] == this._host.animID[9] + 36)
                  {
                     this._host.pAnimTim[cyc] = 100;
                     this._host.animTim = this._host.pAnimTim[cyc];
                     this._host.ProduceSound(this._host.sCageSmash, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
                     this._host.StepSound(cyc, Math.random() / 2);
                     this._host.ShakeCage(this._host.pPlatform[cyc], 0, 2);
                  }
                  if ((this._host.randy == 2 || this._host.randy == 2 + struggle) && this._host.matchState > 0 && cyc != this._host.matchEnter)
                  {
                     this._host.PainSound(cyc, 0.5);
                     this._host.ChangeAnim(cyc, 44);
                     this._host.pAnimTim[cyc] = 14;
                     this._host.ProduceSound(this._host.sCageSmash, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
                     this._host.StepSound(cyc, Math.random() / 2);
                     this._host.ShakeCage(this._host.pPlatform[cyc], 0, 2);
                  }
                  if (this._host.randy >= 11 && this._host.randy <= 15)
                  {
                     this._host.StepSound(cyc, Math.random() / 2);
                  }
               }
            }
            if (this._host.animTim >= 100 && this._host.animTim <= 106)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 37;
               this._host.pTransition[cyc] = 15;
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc], 5);
            }
            if (this._host.animTim >= 100 && this._host.animTim <= 106)
            {
               this._host.Advance(cyc, this._host.pPlatformA[cyc], 0.8 * this._host.ringSize);
            }
            if (this._host.animTim >= 107 && this._host.animTim <= 111)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 103;
               this._host.pTransition[cyc] = 10;
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc], 3);
            }
            if (this._host.animTim >= 100)
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc] - 90, 4);
            }
            else
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc], 3);
            }
            if (this._host.animTim >= 112)
            {
               if (this._host.plat >= 31 && this._host.plat <= 38)
               {
                  this._host.pPlatform[cyc] += 10;
               }
               if (this._host.plat >= 51 && this._host.plat <= 58)
               {
                  this._host.pPlatform[cyc] -= 10;
               }
               this._host.pY[cyc] = this._host.pPlatformY[cyc];
               this._host.ChangeAnim(cyc, 95);
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim == 5 || this._host.animTim == 10 || this._host.animTim == 107 || this._host.animTim == 112)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            this._host.RiskCageFall(cyc, 500);
         }
         if (this._host.pAnim[cyc] == 44)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 28;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 0 && this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 103;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 4)
            {
               this._host.ProduceSound(this._host.sCageSmash, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 10)
            {
               this._host.Advance(cyc, this._host.pPlatformA[cyc], -0.8 * this._host.ringSize);
            }
            if (this._host.animTim >= 5 && this._host.animTim <= 13)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 36;
               this._host.pTransition[cyc] = 20;
               this._host.pY[cyc] -= 23 * this._host.pScale[cyc] / 9;
            }
            if (this._host.animTim >= 14 && this._host.animTim <= 18)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 35;
               this._host.pTransition[cyc] = 8;
               this._host.pY[cyc] -= 1.95 * this._host.pScale[cyc];
            }
            if (this._host.animTim >= 19 && this._host.animTim <= 23)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 34;
               this._host.pTransition[cyc] = 8;
               this._host.pY[cyc] -= 1.95 * this._host.pScale[cyc];
            }
            if (this._host.animTim >= 24)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 79;
               this._host.pTransition[cyc] = 8;
               this._host.pY[cyc] -= 0.95 * this._host.pScale[cyc];
            }
            this._host.ShadowTransition(cyc, 4, 4);
            if (this._host.animTim >= 8)
            {
               if (this._host.pPlatform[cyc] >= 31 && this._host.pPlatform[cyc] <= 38)
               {
                  this._host.pGround[cyc] = this._host.ringGround;
               }
               else
               {
                  this._host.pGround[cyc] = this._host.GetSmartAI().getEliminationChamberGround(this._host.pX[cyc], this._host.pZ[cyc]);
               }
            }
            if (this._host.pY[cyc] < this._host.pGround[cyc])
            {
               this._host.pY[cyc] = this._host.pGround[cyc];
            }
            if (this._host.animTim <= 4)
            {
               if (this._host.AngleDistance(this._host.pA[cyc], this._host.pPlatformA[cyc] + 90) <= 90)
               {
                  this._host.tA = this._host.pPlatformA[cyc] + 90;
               }
               else
               {
                  this._host.tA = this._host.pPlatformA[cyc] - 90;
               }
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 3);
            }
            else
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc], 3);
            }
            if (short > 0 && this._host.animTim >= 23)
            {
               this._host.ChangeAnim(cyc, 41);
            }
            if (this._host.animTim >= 28)
            {
               this._host.ChangeAnim(cyc, 41);
               this._host.pBounceTY[cyc] = 1;
               trace("Y on cage dismount = " + this._host.pY[cyc]);
            }
            if (this._host.animTim == 5 || this._host.animTim == 14 || this._host.animTim == 19 || this._host.animTim == 24)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            this._host.RiskCageFall(cyc, 500);
         }
         if (this._host.pAnim[cyc] == 45)
         {
            this._host.plat = this._host.pPlatform[cyc];
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 29;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 79;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 6 && this._host.animTim <= 8)
            {
               this._host.animTim = 8;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim < 100 && this._host.pA[cyc] != this._host.pPlatformA[cyc])
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc], 3);
            }
            if (this._host.animTim >= 8 && this._host.animTim < 100)
            {
               this._host.pTransition[cyc] = 5;
               this._host.s = 4;
               if (this._host.pWalkTim[cyc] > this._host.s * 4)
               {
                  this._host.pWalkTim[cyc] = 1;
               }
               if (this._host.pWalkTim[cyc] <= this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 81;
               }
               if (this._host.pWalkTim[cyc] > this._host.s && this._host.pWalkTim[cyc] <= this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 82;
               }
               if (this._host.pWalkTim[cyc] > this._host.s * 2 && this._host.pWalkTim[cyc] <= this._host.s * 3)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 83;
               }
               if (this._host.pWalkTim[cyc] > this._host.s * 3 && this._host.pWalkTim[cyc] <= this._host.s * 4)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 84;
               }
               if (this._host.pWalkTim[cyc] == this._host.s || this._host.pWalkTim[cyc] == this._host.s * 2 || this._host.pWalkTim[cyc] == this._host.s * 3 || this._host.pWalkTim[cyc] == this._host.s * 4)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               this._host.pWalkTim[cyc] += 1;
               this._host.speeder = this._host.pStat[cyc][4] / 50;
               this._host.pY[cyc] += this._host.speeder;
            }
            if (this._host.animTim >= 5 && this._host.animTim < 100 && this._host.pY[cyc] > this._host.pPlatformY[cyc] - hangY)
            {
               this._host.pY[cyc] = this._host.pPlatformY[cyc] - hangY;
               if (this._host.animTim < 8)
               {
                  this._host.animTim = 109;
               }
               else
               {
                  this._host.animTim = 100;
               }
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim >= 100 && this._host.animTim < 200)
            {
               if (this._host.animTim >= 100 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 34;
                  this._host.pTransition[cyc] = 10;
                  this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc] - hangY * 0.95, 5);
               }
               if (this._host.animTim == 105)
               {
                  this._host.PainSound(cyc, 0.5);
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 35;
                  this._host.pTransition[cyc] = 10;
                  this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc] - hangY * 0.75, 4);
               }
               if (this._host.animTim >= 110)
               {
                  this._host.pTransition[cyc] = 10;
                  this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc] - hangY * 0.52, 4);
                  if (this._host.animTim >= 115 && this._host.animTim <= 120)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[9] + 104;
                  }
                  else
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[9] + 36;
                  }
                  if (this._host.animTim >= 126)
                  {
                     this._host.pAnimTim[cyc] = 114;
                  }
                  if (this._host.animTim >= 115 && this._host.pAnimFrame[cyc] == this._host.animID[9] + 36)
                  {
                     if (this._host.Rnd(0, 120 - this._host.pStat[cyc][4]) <= 10)
                     {
                        this._host.pAnimTim[cyc] = 200;
                        this._host.animTim = this._host.pAnimTim[cyc];
                     }
                  }
               }
            }
            if (this._host.animTim >= 200)
            {
               if (this._host.animTim >= 200 && this._host.animTim <= 206)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 37;
                  this._host.pTransition[cyc] = 15;
                  this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc], 5);
               }
               if (this._host.animTim >= 207 && this._host.animTim <= 211)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 103;
                  this._host.pTransition[cyc] = 10;
                  this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc], 3);
               }
               this._host.s = 218 - this._host.animTim;
               this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.pPlatformX[cyc], this._host.s);
               this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.pPlatformZ[cyc], this._host.s);
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc] - 90, this._host.s);
               if (this._host.animTim >= 212)
               {
                  this._host.pY[cyc] = this._host.pPlatformY[cyc];
                  this._host.ChangeAnim(cyc, 95);
                  this._host.pBounceTY[cyc] = 1;
               }
            }
            if (this._host.pY[cyc] < this._host.pGround[cyc])
            {
               this._host.pY[cyc] = this._host.pGround[cyc];
            }
            if (this._host.animTim == 8 || this._host.animTim == 100 || this._host.animTim == 115 || this._host.animTim == 200 || this._host.animTim == 210)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            if (this._host.animTim >= 8 && this._host.animTim < 200 && this._host.Rnd(0, 100) == 0 || this._host.iBroken[this._host.plat - 100] > 0)
            {
               this._host.PainSound(cyc, 0.5);
               this._host.pHP[cyc] = 0;
            }
         }
         if (this._host.pAnim[cyc] == 47)
         {
            this._host.plat = this._host.pPlatform[cyc] - 100;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc], 3);
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.pStep[cyc] == 0)
            {
               this._host.range = 14;
               this._host.tY = 0;
               if (this._host.animTim <= this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 55;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 56;
               }
            }
            if (this._host.pStep[cyc] == 1)
            {
               this._host.range = 10;
               this._host.tY = 7.5;
               if (this._host.animTim <= this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 57;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 58;
               }
            }
            if (this._host.pStep[cyc] == 2)
            {
               this._host.range = 8;
               this._host.tY = 15;
               if (this._host.animTim <= this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 59;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 60;
               }
            }
            if (this._host.pStep[cyc] == 3)
            {
               this._host.range = 6;
               this._host.tY = 24;
               if (this._host.animTim <= this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 61;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 62;
               }
            }
            if (this._host.pStep[cyc] == 4)
            {
               this._host.range = 5;
               this._host.tY = 34;
               if (this._host.animTim <= this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 63;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 64;
               }
            }
            if (this._host.pStep[cyc] == 5)
            {
               this._host.range = 3;
               this._host.tY = 41;
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 65;
               if (this._host.animTim > this._host.s)
               {
                  this._host.pStep[cyc] += 1;
                  this._host.pAnimTim[cyc] = 0;
                  this._host.animTim = 1;
                  this._host.StepSound(cyc, Math.random() / 2);
               }
            }
            if (this._host.pStep[cyc] == 6)
            {
               this._host.range = 0;
               this._host.tY = this._host.iHeight[this._host.iType[this._host.plat]] + 2;
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 66;
               if (this._host.animTim > this._host.s)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
                  this._host.ChangeAnim(cyc, 97);
                  this._host.pPlatformBind[cyc] = 5;
               }
            }
            if (this._host.animTim < 1 && this._host.pStep[cyc] > 0)
            {
               this._host.pStep[cyc] = this._host.pStep[cyc] - 1;
               this._host.StepSound(cyc, Math.random() / 2);
               if (this._host.pStep[cyc] >= 5)
               {
                  this._host.pAnimTim[cyc] = this._host.s;
               }
               else
               {
                  this._host.pAnimTim[cyc] = this._host.s * 2;
               }
            }
            if (this._host.animTim > this._host.s * 2 && this._host.pStep[cyc] < 5)
            {
               this._host.pStep[cyc] += 1;
               this._host.pAnimTim[cyc] = 0;
               this._host.StepSound(cyc, Math.random() / 2);
               this._host.KnockOffPlatform(cyc, 100 + this._host.plat);
            }
            if (this._host.animTim < 0 && this._host.pStep[cyc] == 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pPlatform[cyc] = 0;
            }
            if (this._host.pStep[cyc] >= 1)
            {
               this._host.pOldAnim[cyc] = 47;
            }
            if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], 5) == 0 && this._host.pOldAnim[cyc] == 47 && this._host.iStacked[this._host.plat] == 0)
            {
               this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
               if (this._host.AngleDistance(this._host.pPlatformA[cyc], this._host.tA) > 90)
               {
                  this._host.pAnimTim[cyc] -= 2;
                  trace("Reversing down ladder!");
               }
            }
            if (this._host.plat > 0)
            {
               this._host.projectX = this._host.iX[this._host.plat] + this._host.AdvanceX(this._host.pPlatformA[cyc], -this._host.range * 1.2);
               this._host.projectZ = this._host.iZ[this._host.plat] + this._host.AdvanceZ(this._host.pPlatformA[cyc], -this._host.range * 1.2);
               this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.projectX, this._host.s);
               this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.projectZ, this._host.s);
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.iY[this._host.plat] + this._host.tY, this._host.s - 1);
            }
            if (this._host.pStep[cyc] >= 2 && this._host.Rnd(0, 500) == 0 || this._host.iBroken[this._host.plat] > 0 || this._host.iCarrier[this._host.plat] > 0)
            {
               this._host.PainSound(cyc, 0.5);
               this._host.pHP[cyc] = 0;
            }
         }
      }

      public function TrainingAnims(cyc:int):void
      {
         if (this._host.pAnim[cyc] == 130)
         {
            this._host.pTransition[cyc] = this._host.pBreathe[cyc];
            if (this._host.pBreatheTim[cyc] <= this._host.pTransition[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[5] + 22;
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[5] + 23;
            }
         }
         if (this._host.pAnim[cyc] == 132)
         {
            this._host.s = this._host.TranslateTransition(this._host.pTransition[cyc]) + 1;
            if (this._host.pAnimTim[cyc] < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 71;
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 72;
            }
            if (this._host.pAnimTim[cyc] > this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 2);
               this._host.pAnimTim[cyc] = 0;
               this._host.pTransition[cyc] = this._host.UpdateTrainingSpeed(20);
            }
         }
         if (this._host.pAnim[cyc] == 133)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = this._host.TranslateTransition(this._host.pTransition[cyc]);
            this._host.pAnimFrame[cyc] = this._host.animID[7] + 68;
            if (this._host.animTim > this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 69;
            }
            if (this._host.animTim > this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 70;
            }
            if (this._host.animTim > this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 71;
            }
            if (this._host.animTim > this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 72;
            }
            if (this._host.animTim > this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 73;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 4)
            {
               this._host.ProduceSound(this._host.sSwing, 0, 0, Math.random() / 2);
            }
            if (this._host.animTim == this._host.s * 2 || this._host.animTim == this._host.s * 5)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            if (this._host.animTim >= this._host.s * 6)
            {
               this._host.pAnimTim[cyc] = 0;
               this._host.pTransition[cyc] = this._host.UpdateTrainingSpeed(10);
            }
         }
         if (this._host.pAnim[cyc] == 134)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = this._host.TranslateTransition(this._host.pTransition[cyc]);
            this._host.pAnimFrame[cyc] = this._host.animID[1] + 16;
            if (this._host.animTim > this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 17;
            }
            if (this._host.animTim > this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 18;
            }
            if (this._host.animTim > this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 19;
            }
            if (this._host.animTim > this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 20;
            }
            if (this._host.animTim > this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 21;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.ProduceSound(this._host.sSwing, 0, 0, Math.random() / 2);
            }
            if (this._host.animTim == this._host.s * 2 || this._host.animTim == this._host.s * 5)
            {
               this._host.StepSound(cyc, Math.random() / 2);
               this._host.ProduceSound(this._host.sThud, 0, 0, Math.random() / 2);
            }
            if (this._host.animTim >= this._host.s * 6)
            {
               this._host.pAnimTim[cyc] = 0;
               this._host.pTransition[cyc] = this._host.UpdateTrainingSpeed(10);
            }
         }
         if (this._host.pAnim[cyc] == 135)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = this._host.TranslateTransition(this._host.pTransition[cyc]);
            this._host.startFrame = this._host.animID[0] + 3;
            this._host.pAnimFrame[cyc] = this._host.startFrame;
            if (this._host.animTim > this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.startFrame + 1;
            }
            if (this._host.animTim > this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.startFrame + 2;
            }
            if (this._host.animTim > this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.startFrame + 3;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 3)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.pAnimTim[cyc] = 0;
               this._host.pTransition[cyc] = this._host.UpdateTrainingSpeed(10);
            }
         }
         if (this._host.pAnim[cyc] == 136)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = this._host.TranslateTransition(this._host.pTransition[cyc]) + 1;
            this._host.pAnimFrame[cyc] = this._host.animID[6] + 1;
            if (this._host.animTim > this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 2;
            }
            if (this._host.animTim > this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 3;
            }
            if (this._host.animTim > this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 4;
            }
            if (this._host.animTim > this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 5;
            }
            if (this._host.animTim > this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 6;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 4)
            {
               this._host.ProduceSound(this._host.sSwing, 0, 0, Math.random() / 2);
            }
            if (this._host.animTim == this._host.s * 2 || this._host.animTim == this._host.s * 5)
            {
               this._host.ProduceSound(this._host.sHighImpact[this._host.Rnd(1, 2)], 0, 0, this._host.RndDec(0.25, 0.75));
            }
            if (this._host.animTim >= this._host.s * 6)
            {
               this._host.pAnimTim[cyc] = 0;
               this._host.pTransition[cyc] = this._host.UpdateTrainingSpeed(10);
            }
         }
      }

      public function UpdateTrainingSpeed(transition:int):int
      {
         this._host.factor = 1 - this._host.trainProgress / this._host.trainExpect;
         trace("trainProgress=" + this._host.trainProgress + " trainExpect=" + this._host.trainExpect + " factor=" + this._host.factor);
         transition = Math.round(transition * this._host.factor);
         if (transition < 3)
         {
            transition = 3;
         }
         trace("transition=" + transition);
         return transition;
      }

      public function LoadPlayers():void
      {
         for (this._host.cyc = 0; this._host.cyc <= this._host.no_builds; this._host.pMould[this._host.cyc] = 0, ++this._host.cyc)
         {
         }
         for (this._host.cyc = 0; this._host.cyc <= this._host.no_plays; this._host.LoadPlayer(this._host.cyc), ++this._host.cyc)
         {
         }
         if (this._host.optShadows == 1 && this._host.screen == 50)
         {
            this._host.cyc = 1;
            this._host.pShadow[this._host.cyc] = new Plane("Shadow", 35, 35);
            this._host.pShadow[this._host.cyc].setOrientation(new Vector3D(0, -1, 0), new Vector3D(0, 0, 1));
            this._host.ApplyTexture(this._host.pShadow[this._host.cyc], this._host.tShadow, 1);
         }
      }

      public function LoadPlayer(cyc:int):void
      {
         trace("Loading P" + cyc + " of " + this._host.no_plays + " char=" + this._host.pChar[cyc]);
         this._host.char = this._host.pChar[cyc];
         this._host.pBuild[cyc] = this._host.charBuild[this._host.char];
         if (this._host.screen == 50 && this._host.gamMode == 0 && this._host.matchStartPromo == 8 && cyc <= this._host.no_wrestlers)
         {
            this._host.pBuild[cyc] = this._host.no_builds;
         }
         if (this._host.screen == 11 || this._host.screen == 21)
         {
            this._host.pBuild[cyc] = 5;
         }
         if (this._host.optFlare3D > 0)
         {
            this._host.pBuild[cyc] = 5;
         }
         if (cyc > 0 && this._host.pMould[this._host.pBuild[cyc]] == 0)
         {
            if (this._host.optFlare3D == 0)
            {
               this._host.pModel[cyc] = this._host.scene.addChildFromFile(this._host.modelBuild[this._host.pBuild[cyc]]);
            }
            if (this._host.optFlare3D > 0)
            {
               this._host.pModel[cyc] = this._host.scene.addChildFromFile("costumes/models/build05.f3d");
            }
            this._host.pMould[this._host.pBuild[cyc]] = cyc;
            trace("Loading P" + cyc + " as mould for body shape " + this._host.pBuild[cyc]);
         }
         this._host.pShadow[cyc] = null;
         this._host.pRole[cyc] = this._host.charRole[this._host.char];
         if (this._host.screen == 50)
         {
            this._host.pRole[cyc] = 1;
            if (cyc > this._host.no_wrestlers)
            {
               this._host.pRole[cyc] = 3;
            }
            if (cyc > this._host.no_wrestlers + this._host.no_refs)
            {
               this._host.pRole[cyc] = 2;
               if (this._host.pClient[cyc] == 0 && this._host.no_refs > 0)
               {
                  if (this._host.Rnd(0, 10) <= 1 || this._host.charRole[this._host.char] == 3 && this._host.Rnd(0, 2) > 0)
                  {
                     this._host.pRole[cyc] = 3;
                  }
               }
            }
            if (this._host.gamMode == 1 && this._host.pChar[cyc] == this._host.gamChar)
            {
               this._host.matchPlayer = cyc;
            }
            if (this._host.gamMode == 2 && this._host.gamSchedule[this._host.gamDate] == 4 && this._host.matchLegit > 0)
            {
               if (this._host.pRole[cyc] == 1 && this._host.charFed[this._host.pChar[cyc]] == this._host.charFed[this._host.gamChar])
               {
                  this._host.matchPlayer = cyc;
               }
            }
            if (this._host.pControl[cyc] > 0)
            {
               this._host.matchPlayer = cyc;
            }
         }
         this._host.pCostume[cyc] = this._host.pRole[cyc];
         if (this._host.arenaShape <= 0 && this._host.ringShape == 0 || this._host.matchPreset == 1)
         {
            this._host.pCostume[cyc] = 2;
         }
         if (this._host.screen == 11)
         {
            if (cyc == 1 && this._host.screenAgenda == 2)
            {
               if (this._host.matchCastSlot <= this._host.no_wrestlers)
               {
                  this._host.pCostume[cyc] = 1;
               }
               else
               {
                  this._host.pCostume[cyc] = 3;
               }
            }
            if (cyc == 1 && this._host.screenAgenda == 4 && this._host.matchCastSlot == 1)
            {
               this._host.pCostume[cyc] = 2;
            }
         }
         if (this._host.screen == 60 && cyc == 1 && this._host.editReload > 0)
         {
            this._host.pCostume[cyc] = this._host.editReload;
         }
         if (this._host.screen >= 70 && this._host.screen <= 79)
         {
            this._host.GetMeetingCostume(cyc);
         }
         if (this._host.screen == -1)
         {
            this._host.pCostume[cyc] = 1;
         }
         if (this._host.screen == 50)
         {
            this._host.pTeam[cyc] = cyc;
            if (this._host.matchTeams > 0 && this._host.pRole[cyc] == 1 && cyc >= 1 && cyc <= this._host.no_wrestlers)
            {
               if (cyc <= int(this._host.no_wrestlers / 2))
               {
                  this._host.pTeam[cyc] = 1;
               }
               else
               {
                  this._host.pTeam[cyc] = 2;
               }
               trace("Assigning team " + this._host.pTeam[cyc] + " to P" + cyc);
            }
            if (this._host.pRole[cyc] == 2 && this._host.pClient[cyc] > 0)
            {
               this._host.pTeam[cyc] = this._host.pTeam[this._host.pClient[cyc]];
            }
            if (this._host.teamLegal[this._host.pTeam[cyc]] == 0)
            {
               this._host.teamLegal[this._host.pTeam[cyc]] = cyc;
               trace("P" + cyc + " made legal man of team " + this._host.pTeam[cyc]);
            }
         }
         this._host.pX[cyc] = 0;
         this._host.pY[cyc] = 0;
         this._host.pZ[cyc] = 0;
         this._host.pA[cyc] = 180;
         this._host.pActive[cyc] = 100;
         if (this._host.screen == 50)
         {
            this._host.pActive[cyc] = 0;
            this._host.pX[cyc] = 0;
            this._host.pZ[cyc] = 475;
            this._host.pY[cyc] = this._host.arenaGround - 10000;
            this._host.pA[cyc] = 180;
            if (this._host.arenaShape <= -2 && cyc > this._host.no_wrestlers + this._host.no_refs + this._host.no_managers)
            {
               if (this._host.Rnd(0, 1) == 0)
               {
                  this._host.pX[cyc] = 210;
                  this._host.pZ[cyc] = -65;
               }
               else
               {
                  this._host.pX[cyc] = -95;
                  this._host.pZ[cyc] = 160;
               }
            }
            if (this._host.arenaShape == -1 && cyc > this._host.no_wrestlers + this._host.no_refs + this._host.no_managers)
            {
               if (this._host.Rnd(0, 1) == 0)
               {
                  this._host.pX[cyc] = 125;
                  this._host.pZ[cyc] = -55;
               }
               else
               {
                  this._host.pX[cyc] = 0;
                  this._host.pZ[cyc] = -125;
               }
            }
            if (this._host.arenaShape == 0)
            {
               this._host.pX[cyc] = 0;
               this._host.pZ[cyc] = -330;
               if (cyc > this._host.no_wrestlers + this._host.no_refs + this._host.no_managers && this._host.Rnd(0, 1) == 0)
               {
                  this._host.pX[cyc] = -68;
                  this._host.pZ[cyc] = 140;
               }
            }
            if (this._host.arenaShape > 0 && cyc > this._host.no_wrestlers + this._host.no_refs + this._host.no_managers)
            {
               if (this._host.arenaShape == 4)
               {
                  this._host.offsetX = 76;
               }
               else
               {
                  this._host.offsetX = 0;
               }
               this._host.randy = this._host.Rnd(-4, 5);
               if (this._host.randy == 1)
               {
                  this._host.pX[cyc] = this._host.Rnd(40, 150) + this._host.offsetX;
                  this._host.pZ[cyc] = this._host.Rnd(135, 150);
               }
               if (this._host.randy == 2)
               {
                  this._host.pX[cyc] = this._host.Rnd(135, 150) + this._host.offsetX;
                  this._host.pZ[cyc] = this._host.Rnd(-150, 150);
               }
               if (this._host.randy == 3)
               {
                  this._host.pX[cyc] = this._host.Rnd(-(150 + this._host.offsetX), 150 + this._host.offsetX);
                  this._host.pZ[cyc] = this._host.Rnd(-150, -135);
               }
               if (this._host.randy == 4)
               {
                  this._host.pX[cyc] = this._host.Rnd(-150, -135) + this._host.offsetX;
                  this._host.pZ[cyc] = this._host.Rnd(-150, 150);
               }
               if (this._host.randy == 5)
               {
                  this._host.pX[cyc] = this._host.Rnd(-150, -40) - this._host.offsetX;
                  this._host.pZ[cyc] = this._host.Rnd(135, 150);
               }
               this._host.pA[cyc] = this._host.Rnd(0, 359);
            }
            this._host.inside = 0;
            if (this._host.pRole[cyc] == 1)
            {
               if (this._host.optEntrances == 0 && this._host.matchTeams >= 0 && this._host.matchStartPromo != 15)
               {
                  this._host.inside = 1;
               }
               if (this._host.optEntrances == 0 && this._host.matchTeams < 0 && cyc <= 2)
               {
                  this._host.inside = 1;
               }
               if (this._host.optEntrances <= 1 && this._host.no_wrestlers > 10 && this._host.matchTeams == 0)
               {
                  this._host.inside = 1;
               }
               if (this._host.no_wrestlers > 10 && this._host.matchTeams == 0)
               {
                  this._host.inside = 1;
               }
            }
            if (this._host.pRole[cyc] == 2 && this._host.pClient[cyc] > 0 && this._host.pActive[this._host.pClient[cyc]] > 0)
            {
               this._host.inside = 1;
            }
            if (this._host.pRole[cyc] == 3 && cyc <= this._host.no_wrestlers + this._host.no_refs)
            {
               this._host.inside = 1;
            }
            if (this._host.matchStartPromo == 80 && cyc <= this._host.no_wrestlers + this._host.no_refs)
            {
               this._host.inside = 1;
            }
            if (this._host.arenaShape <= 0 && cyc <= this._host.no_wrestlers + this._host.no_refs + this._host.no_managers)
            {
               this._host.inside = 1;
            }
            if (this._host.inside > 0)
            {
               this._host.its = 0;
               do
               {
                  this._host.rangeX = 55 * this._host.ringSize;
                  this._host.rangeZ = this._host.rangeX;
                  if (this._host.pRole[cyc] == 2)
                  {
                     this._host.rangeX = 114;
                     this._host.rangeZ = this._host.rangeX;
                  }
                  if (this._host.arenaShape <= 0 && this._host.ringShape == 0)
                  {
                     this._host.rangeX = this._host.arenaWidth;
                     this._host.rangeZ = this._host.arenaDepth;
                  }
                  this._host.pX[cyc] = this._host.Rnd(-this._host.rangeX, this._host.rangeX);
                  this._host.pZ[cyc] = this._host.Rnd(-this._host.rangeZ, this._host.rangeZ);
                  if (this._host.matchTeams > 0 && this._host.pTeam[cyc] == 1)
                  {
                     this._host.pX[cyc] = this._host.Rnd(-this._host.rangeX, 0);
                     this._host.pZ[cyc] = this._host.Rnd(-this._host.rangeZ, 0);
                  }
                  if (this._host.matchTeams > 0 && this._host.pTeam[cyc] == 2)
                  {
                     this._host.pX[cyc] = this._host.Rnd(0, this._host.rangeX);
                     this._host.pZ[cyc] = this._host.Rnd(0, this._host.rangeZ);
                  }
                  if (this._host.ringShape == 4 && this._host.matchTeams <= 0)
                  {
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        this._host.pX[cyc] -= 77 * this._host.ringSize;
                     }
                     else
                     {
                        this._host.pX[cyc] += 77 * this._host.ringSize;
                     }
                  }
                  if (this._host.ringShape == 4 && this._host.matchTeams > 0)
                  {
                     if (this._host.pTeam[cyc] == 1)
                     {
                        this._host.pX[cyc] -= 77 * this._host.ringSize;
                     }
                     else
                     {
                        this._host.pX[cyc] += 77 * this._host.ringSize;
                     }
                  }
                  this._host.satisfied = 1;
                  this._host.its += 1;
                  if (this._host.ringShape > 0)
                  {
                     if (this._host.pRole[cyc] == 2)
                     {
                        if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 0))
                        {
                           this._host.satisfied = 0;
                        }
                     }
                     else if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -25) == 0)
                     {
                        this._host.satisfied = 0;
                     }
                  }
                  if (this._host.arenaShape == -1 && this._host.ringShape == 0)
                  {
                     if (this._host.InsideBlock(1, this._host.pX[cyc], this._host.pZ[cyc], 0))
                     {
                        this._host.satisfied = 0;
                     }
                  }
               }
               while (this._host.its < 100 && this._host.satisfied == 0);

               if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 0))
               {
                  this._host.pY[cyc] = this._host.ringGround;
               }
               else
               {
                  this._host.pY[cyc] = this._host.arenaGround;
               }
               this._host.pA[cyc] = this._host.Rnd(0, 359);
               this._host.pActive[cyc] = 100;
               if (this._host.pRole[cyc] == 1 && this._host.matchEnterTim > 25)
               {
                  this._host.matchEnterTim = 25;
               }
               trace("P" + cyc + " starting at " + this._host.pX[cyc] + " x " + this._host.pZ[cyc]);
            }
         }
         // Keep arenaGround at real floor height (2) even in Elimination Chamber;
         // localized steel floor (25) inside the cage is handled per-wrestler in PhysicsService.FixLocation().
         this._host.arenaGround = 2;
         if (this._host.arenaShape >= 1 && this._host.matchPreset == 26)
         {
            if (cyc == 1)
            {
               this._host.pActive[cyc] = 0;
               this._host.pX[cyc] = 0;
               this._host.pZ[cyc] = 488;
               this._host.pY[cyc] = this._host.arenaGround - 10000;
               this._host.pA[cyc] = 180;
            }
            if (cyc == 2)
            {
               this._host.pActive[cyc] = 0;
               this._host.pX[cyc] = 0;
               this._host.pZ[cyc] = 488;
               this._host.pY[cyc] = this._host.arenaGround - 10000;
               this._host.pA[cyc] = 180;
            }
            if (cyc == 3)
            {
               this._host.pActive[cyc] = 0;
               this._host.pX[cyc] = 75;
               this._host.pZ[cyc] = -85;
               this._host.pY[cyc] = 25;
               this._host.pA[cyc] = -45;
            }
            if (cyc == 4)
            {
               this._host.pActive[cyc] = 0;
               this._host.pX[cyc] = -95;
               this._host.pZ[cyc] = 90;
               this._host.pY[cyc] = 25;
               this._host.pA[cyc] = 135;
            }
            if (cyc == 5)
            {
               this._host.pActive[cyc] = 0;
               this._host.pX[cyc] = -103;
               this._host.pZ[cyc] = -82;
               this._host.pY[cyc] = 25;
               this._host.pA[cyc] = 45;
            }
            if (cyc == 6)
            {
               this._host.pActive[cyc] = 0;
               this._host.pX[cyc] = 78;
               this._host.pZ[cyc] = 91;
               this._host.pY[cyc] = 25;
               this._host.pA[cyc] = 225;
            }
         }
         if (this._host.screen == -1)
         {
            this._host.pX[cyc] = 0;
            this._host.pY[cyc] = this._host.ringGround;
            this._host.pZ[cyc] = 0;
            if (cyc == 1)
            {
               this._host.pA[cyc] = 0;
            }
            else
            {
               this._host.pA[cyc] = 180;
            }
         }
         if (this._host.screen == 11 || this._host.screen == 20)
         {
            this._host.pX[cyc] = 45;
            this._host.pY[cyc] = 10;
            this._host.pZ[cyc] = 80;
            this._host.pA[cyc] = 75;
         }
         if (this._host.screen == 21)
         {
            this._host.pX[cyc] = -19;
            this._host.pY[cyc] = 15.5;
            this._host.pZ[cyc] = 44;
            this._host.pA[cyc] = 135;
         }
         if (this._host.screen == 60)
         {
            if (cyc == 1)
            {
               this._host.pX[cyc] = -18;
               this._host.pY[cyc] = this._host.ringGround;
               this._host.pZ[cyc] = 50;
               this._host.pA[cyc] = 135;
            }
            if (cyc == 2)
            {
               this._host.pX[cyc] = 180;
               this._host.pY[cyc] = this._host.ringGround;
               this._host.pZ[cyc] = 50;
               this._host.pA[cyc] = 225;
            }
         }
         this._host.pOldX[cyc] = this._host.pX[cyc];
         this._host.pOldZ[cyc] = this._host.pZ[cyc];
         this._host.pOldY[cyc] = this._host.pY[cyc];
         this._host.pGoalX[cyc] = this._host.pX[cyc];
         this._host.pGoalZ[cyc] = this._host.pZ[cyc];
         this._host.pTX[cyc] = this._host.pGoalX[cyc];
         this._host.pTZ[cyc] = this._host.pGoalZ[cyc];
         this._host.pGround[cyc] = this._host.pY[cyc];
         this._host.pOffsetY[cyc] = 0;
         this._host.pOffsetTY[cyc] = 0;
         this._host.pTA[cyc] = this._host.pA[cyc];
         this._host.pTurnSpeed[cyc] = 5;
         if (this._host.screen == -1 && cyc == 1)
         {
            this._host.pA[cyc] = 0;
         }
         if (this._host.screen == -1 && cyc == 2)
         {
            this._host.pA[cyc] = 180;
         }
         this._host.pAccel[cyc] = 1;
         this._host.pRunUp[cyc] = 0;
         this._host.pTravel[cyc] = 0;
         this._host.pTravelA[cyc] = 0;
         this._host.pTravelTim[cyc] = 0;
         this._host.pFallA[cyc] = 0;
         this._host.pFallTurn[cyc] = 0;
         this._host.pLandX[cyc] = 0;
         this._host.pLandY[cyc] = 0;
         this._host.pLandZ[cyc] = 0;
         this._host.pGravity[cyc] = 0;
         this._host.pHangTime[cyc] = 0;
         this._host.pBounceY[cyc] = 0;
         this._host.pBounceTY[cyc] = 0;
         this._host.pPlatform[cyc] = 0;
         this._host.pOldPlatform[cyc] = 0;
         this._host.pPlatformBind[cyc] = 0;
         this._host.pStep[cyc] = 0;
         this._host.pPlatformX[cyc] = 0;
         this._host.pPlatformY[cyc] = 0;
         this._host.pPlatformZ[cyc] = 0;
         this._host.pPlatformA[cyc] = 0;
         this._host.pRopes[cyc] = 0;
         this._host.pFriction[cyc] = 0;
         this._host.pExcusedWorld[cyc] = 0;
         this._host.pExcusedPlays[cyc] = 0;
         this._host.pExcusedItems[cyc] = 0;
         this._host.pMultiSting[cyc] = new Array();
         this._host.pItemSting[cyc] = new Array();
         this._host.pWeapSting[cyc] = new Array();
         this._host.pCageSting[cyc] = new Array();
         this._host.pRopeSting[cyc] = new Array();
         this._host.ResetStings(cyc);
         this._host.pCharge[cyc] = 0;
         this._host.pWeaponVictim[cyc] = 0;
         this._host.pItemVictim[cyc] = 0;
         this._host.pFoc[cyc] = 0;
         this._host.pFollow[cyc] = 5;
         this._host.pCheckpoint[cyc] = 0;
         this._host.pSatisfied[cyc] = 0;
         this._host.pNowhere[cyc] = 0;
         this._host.pAnger[cyc] = 0;
         this._host.pAttack[cyc] = 0;
         this._host.pGrapple[cyc] = 0;
         this._host.pPin[cyc] = 0;
         this._host.pRun[cyc] = 0;
         this._host.pPickUp[cyc] = 0;
         this._host.pOldAttack[cyc] = 0;
         this._host.pOldGrapple[cyc] = 0;
         this._host.pOldRun[cyc] = 0;
         this._host.pOldPickUp[cyc] = 0;
         this._host.pDashState[cyc] = 0;
         this._host.pDashTim[cyc] = 0;
         this._host.pAttackMode[cyc] = 0;
         this._host.pSwitchTim[cyc] = 0;
         this._host.pAnim[cyc] = 0;
         this._host.pAnimTim[cyc] = 0;
         this._host.pWalkTim[cyc] = 0;
         this._host.pAnimFrame[cyc] = this._host.animID[1] + 63;
         this._host.pOldFrame[cyc] = -1;
         this._host.pTransition[cyc] = 1;
         this._host.pInstantFrame[cyc] = 0;
         this._host.pAnimSeq[cyc] = new Array();
         this._host.pAnimSeq[cyc][1] = this._host.animID[1] + 63;
         this._host.pAnimSeq[cyc][2] = this._host.animID[1] + 62;
         this._host.pLimbFrame[cyc] = new Array();
         this._host.pOldLimbFrame[cyc] = new Array();
         this._host.pLimbTransition[cyc] = new Array();
         for (this._host.limb = 1; this._host.limb <= 13; ++this._host.limb)
         {
            this._host.pLimbFrame[cyc][this._host.limb] = 0;
            this._host.pOldLimbFrame[cyc][this._host.limb] = -1;
            this._host.pLimbTransition[cyc][this._host.limb] = 5;
         }
         this._host.pSell[cyc] = 0;
         this._host.pLeftSell[cyc] = 0;
         this._host.pRightSell[cyc] = 0;
         this._host.pSellTim[cyc] = 0;
         this._host.pBreathe[cyc] = 20;
         this._host.pBreatheTim[cyc] = 0;
         this._host.pHeadTim[cyc] = 0;
         this._host.pStance[cyc] = 0;
         this._host.pReaction[cyc] = 0;
         this._host.pTaunt[cyc] = 0;
         this._host.pTauntAnim[cyc] = 0;
         this._host.pTauntTim[cyc] = 0;
         this._host.pGrappling[cyc] = 0;
         this._host.pGrappler[cyc] = 0;
         this._host.pGrappleAssist[cyc] = 0;
         this._host.pMoveA[cyc] = 0;
         this._host.pMoveY[cyc] = 0;
         this._host.pReverse[cyc] = 0;
         this._host.pStretched[cyc] = 0;
         this._host.pStretchTim[cyc] = 0;
         this._host.pTapping[cyc] = 0;
         this._host.pPinning[cyc] = 0;
         this._host.pPinner[cyc] = 0;
         this._host.pPinCount[cyc] = 0;
         this._host.pOutCount[cyc] = 0;
         this._host.pCountTim[cyc] = 0;
         this._host.pRefVictim[cyc] = 0;
         this._host.pRefAward[cyc] = 0;
         this._host.pChecked[cyc] = 0;
         this._host.pDeclare[cyc] = 0;
         this._host.pDeclareDelay[cyc] = 0;
         this._host.pEliminated[cyc] = 0;
         this._host.pEliminatedTim[cyc] = 0;
         this._host.pFalls[cyc] = 0;
         this._host.teamFalls[cyc] = 0;
         this._host.pChaosTim[cyc] = 0;
         this._host.pHealth[cyc] = this._host.optLength * 5000;
         this._host.pHealthLimit[cyc] = this._host.pHealth[cyc];
         this._host.pHP[cyc] = 1000;
         this._host.pDT[cyc] = 0;
         this._host.pBlind[cyc] = 0;
         this._host.pDizzy[cyc] = 0;
         this._host.pInjured[cyc] = 0;
         if (this._host.gamMode > 0)
         {
            this._host.pHealth[cyc] = int(this._host.pHealth[cyc] * (this._host.charHealth[this._host.char] / 100));
            this._host.pInjured[cyc] = this._host.charInjured[this._host.char];
         }
         if (this._host.screen == 50 && this._host.gamMode == 0 && this._host.matchStartPromo == 9 && cyc <= this._host.no_wrestlers)
         {
            this._host.pInjured[cyc] = this._host.Rnd(1, 10);
         }
         this._host.pHeat[cyc] = 500;
         this._host.pSpecial[cyc] = 0;
         this._host.pStat[cyc] = new Array();
         for (this._host.count = 1; this._host.count <= 8; ++this._host.count)
         {
            this._host.pStat[cyc][this._host.count] = this._host.charStat[this._host.char][this._host.count];
         }
         this._host.pPop[cyc] = this._host.pStat[cyc][1];
         this._host.pCarrying[cyc] = 0;
         this._host.pHolding[cyc] = 0;
         this._host.pSeat[cyc] = 0;
         this._host.pLimbTex[cyc] = new Array();
         this._host.pBrows[cyc] = this._host.Rnd(1, 3);
         this._host.pBlinkTim[cyc] = 0;
         this._host.pMouth[cyc] = 0;
         this._host.pSpeaking[cyc] = 0;
         this._host.pBlood[cyc] = 0;
      }

      public function SetupPlayers(no_entitys:int):void
      {
         for (this._host.cyc = 1; this._host.cyc <= no_entitys; ++this._host.cyc)
         {
            if (this._host.screen == -1 || this._host.screen == 50 || this._host.screen == 60)
            {
               this._host.max = this._host.animFiles;
            }
            else
            {
               this._host.max = this._host.animStandardFiles;
            }
            for (this._host.count = 0; this._host.count <= this._host.max; ++this._host.count)
            {
               if (this._host.cyc == this._host.pMould[this._host.pBuild[this._host.cyc]])
               {
                  Pivot3DUtils.appendAnimation(this._host.pModel[this._host.cyc], this._host.animAppendix[this._host.count], "Anims" + this._host.Dig(this._host.count));
               }
            }
         }
         trace("Appended animations");
         for (this._host.cyc = 1; this._host.cyc <= no_entitys; ++this._host.cyc)
         {
            this._host.v = this._host.pMould[this._host.pBuild[this._host.cyc]];
            if (this._host.cyc != this._host.v)
            {
               trace("cyc=" + this._host.cyc + " v=" + this._host.v + " no_entitys=" + no_entitys);
               trace("Cloning P" + this._host.v + " as mould for P" + this._host.cyc + " (body shape " + this._host.pBuild[this._host.cyc] + ")");
               this._host.pModel[this._host.cyc] = this._host.pModel[this._host.v].clone() as Pivot3D;
            }
            this._host.scene.addChild(this._host.pModel[this._host.cyc]);
            if (this._host.optShadows == 1 && this._host.pShadow[1] != null)
            {
               if (this._host.cyc > 1)
               {
                  this._host.pShadow[this._host.cyc] = this._host.pShadow[1].clone();
               }
               this._host.scene.addChild(this._host.pShadow[this._host.cyc]);
               this._host.pShadow[this._host.cyc].setLayer(this._host.cyc);
            }
         }
         trace("Cloned character models");
         for (this._host.cyc = 1; this._host.cyc <= no_entitys; this._host.SetupPlayer(this._host.cyc), ++this._host.cyc)
         {
         }
         trace("Rendering players for first time");
         if (this._host.screen == 50)
         {
            this._host.PlayerCycle(1);
         }
         else
         {
            this._host.cyc = 1;
            while (this._host.cyc <= no_entitys)
            {
               this._host.ManageAnimations(this._host.cyc);
               this._host.RenderPlayer(this._host.cyc, 1);
               ++this._host.cyc;
            }
         }
      }

      public function SetupPlayer(cyc:int):void
      {
         trace("Setting up P" + cyc);
         if (cyc == 1)
         {
            trace(cyc + ". First frame upon setting up = " + this._host.pAnimFrame[cyc]);
         }
         this._host.char = this._host.pChar[cyc];
         this._host.coz = this._host.pCostume[cyc];
         this._host.pScale[cyc] = this._host.charHeight[this._host.char] / 100;
         if (this._host.screen == -1 || this._host.screen == 21)
         {
            this._host.pScale[cyc] = 1;
         }
         this._host.scaler = 0.06 * this._host.pScale[cyc];
         if (this._host.screen == 11 || this._host.screen == 20)
         {
            this._host.scaler = 0.09 * this._host.pScale[cyc];
         }
         this._host.pModel[cyc].setScale(this._host.scaler, this._host.scaler, this._host.scaler);
         if (this._host.optShadows == 1 && this._host.pShadow[cyc] != null)
         {
            this._host.scaler = this._host.pScale[cyc];
            this._host.pShadow[cyc].setScale(this._host.scaler, this._host.scaler, this._host.scaler);
         }
         this._host.pLimbTex[cyc] = new Array();
         if (this._host.matchStartPromo == 12 && cyc == 1)
         {
            this._host.StripCostume(this._host.char, this._host.coz);
         }
         this._host.ApplyCostume(cyc, this._host.char, this._host.coz);
         if (this._host.optLabels > 0 && this._host.screen == 50)
         {
            this._host.pLabelSprite[cyc] = new LabelClip();
            this._host.addChild(this._host.pLabelSprite[cyc]);
            this._host.pLabelSprite[cyc].scaleX = 0.5;
            this._host.pLabelSprite[cyc].scaleY = this._host.pLabelSprite[cyc].scaleX;
            this._host.pLabel[cyc] = 0;
            this._host.pOldLabel[cyc] = 0;
            this._host.pLabelFlash[cyc] = this._host.Rnd(0, 15);
            this._host.pLabelSprite[cyc].gotoAndStop(11);
            this._host.pLabelSprite[cyc].visible = false;
         }
      }

      public function PlayerCycle(init:int):void
      {
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
         {
            this._host.ManageEntrance(this._host.cyc);
            if (this._host.matchState > 0 && this._host.pRole[this._host.cyc] == 1 && this._host.pEliminated[this._host.cyc] == 0)
            {
               this._host.matchRemaining += 1;
               this._host.matchSurvivor = this._host.cyc;
               if (this._host.pActive[this._host.cyc] > 0)
               {
                  this._host.matchActive += 1;
               }
               if (this._host.matchTeams > 0)
               {
                  this._host.teamSize[this._host.pTeam[this._host.cyc]] += 1;
               }
            }
            if (this._host.pActive[this._host.cyc] > 0 || init != 0)
            {
               if (this._host.cyc == 1)
               {
               }
               this._host.PersonalScoreKeeping(this._host.cyc);
               if (init == 0)
               {
                  this._host.GetInput(this._host.cyc);
                  this._host.TranslateInput(this._host.cyc);
               }
               this._host.ManageAnimations(this._host.cyc);
               if (init > 0)
               {
                  trace("P" + this._host.cyc + " before blocks: " + this._host.pX[this._host.cyc] + " x " + this._host.pZ[this._host.cyc]);
               }
               this._host.EnforceBlocks(this._host.cyc);
               if (init > 0)
               {
                  trace("P" + this._host.cyc + " after blocks: " + this._host.pX[this._host.cyc] + " x " + this._host.pZ[this._host.cyc]);
               }
               if (this._host.pHP[this._host.cyc] <= 0)
               {
                  if (this._host.CollapseViable(this._host.cyc))
                  {
                     this._host.TriggerFall(this._host.cyc);
                  }
               }
               if (this._host.FlyViable(this._host.cyc) == 0 && this._host.pPlatform[this._host.cyc] <= 8)
               {
                  this._host.tY = this._host.pGround[this._host.cyc];
                  if (this._host.pY[this._host.cyc] > this._host.tY)
                  {
                     this._host.transition = 3;
                     this._host.faller = (this._host.pY[this._host.cyc] - this._host.tY) / this._host.transition;
                     if (this._host.faller > 10)
                     {
                        this._host.faller = 10;
                     }
                     if (this._host.faller < 1)
                     {
                        this._host.faller = 1;
                     }
                     this._host.pY[this._host.cyc] -= this._host.faller;
                     if (this._host.pY[this._host.cyc] <= this._host.tY)
                     {
                        this._host.ProduceSound(this._host.sThud, this._host.pX[this._host.cyc], this._host.pZ[this._host.cyc], 0.5);
                        this._host.pY[this._host.cyc] = this._host.tY;
                        if (this._host.pAnim[this._host.cyc] != 47 && this._host.pOldAnim[this._host.cyc] != 47)
                        {
                           this._host.pBounceTY[this._host.cyc] = this._host.Rnd(1, 3);
                        }
                     }
                  }
               }
               if (this._host.pBounceTY[this._host.cyc] != 0)
               {
                  this._host.pBounceY[this._host.cyc] += this._host.pBounceTY[this._host.cyc] / 2;
                  if (this._host.pBounceY[this._host.cyc] < 0)
                  {
                     this._host.pBounceY[this._host.cyc] = 0;
                  }
                  if (this._host.pBounceTY[this._host.cyc] > 0 && this._host.pBounceY[this._host.cyc] >= this._host.pBounceTY[this._host.cyc] || this._host.pBounceTY[this._host.cyc] < 0 && this._host.pBounceY[this._host.cyc] <= 0)
                  {
                     this._host.pBounceTY[this._host.cyc] = -(this._host.pBounceTY[this._host.cyc] * 0.75);
                  }
                  if (this._host.pBounceTY[this._host.cyc] > -0.1 && this._host.pBounceTY[this._host.cyc] < 0.1)
                  {
                     this._host.pBounceY[this._host.cyc] = 0;
                     this._host.pBounceTY[this._host.cyc] = 0;
                  }
               }
               this._host.MonitorStatus(this._host.cyc);
            }
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; this._host.RenderPlayer(this._host.cyc, init), ++this._host.cyc)
         {
         }
      }

      public function PointHead(cyc:int, v:int):void
      {
         if (this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0 && this._host.pRun[cyc] >= 0)
         {
            if (this._host.pAnim[cyc] >= 0 && this._host.pAnim[cyc] < 20 || this._host.pAnim[cyc] == 25 || this._host.pAnim[cyc] == 28 || this._host.pAnim[cyc] >= 93 && this._host.pAnim[cyc] <= 97 && this._host.pDT[cyc] <= 0)
            {
               this._host.model = this._host.pModel[cyc].getChildByName("Head");
               Pivot3DUtils.lookAtWithReference(this._host.model, 0, 0, 0, this._host.pModel[v].getChildByName("Head"));
            }
         }
      }

      public function Counterpart(cyc:int):int
      {
         var counterpart:int = 0;
         counterpart = 1;
         if (this._host.matchTeams > 0)
         {
            if (this._host.pTeam[cyc] == 1)
            {
               counterpart = int(this._host.no_wrestlers / 2) + 1;
            }
         }
         else if (this._host.pTeam[cyc] == 1)
         {
            counterpart = 2;
         }
         return counterpart;
      }

      public function RemovePlayer(cyc:int):void
      {
         this._host.iCarrier[this._host.pCarrying[cyc]] = 0;
         this._host.pCarrying[cyc] = 0;
         this._host.DropWeapon(cyc, -1);
         trace("Hiding P" + cyc + " (" + this._host.charName[this._host.pChar[cyc]] + ")");
         this._host.pY[cyc] = -10000;
         this._host.pGround[cyc] = this._host.pY[cyc];
         if (this._host.optLabels > 0)
         {
            this._host.pLabelSprite[cyc].visible = false;
         }
         this._host.pActive[cyc] = -1;
      }

      public function LoadAnimations():void
      {
         var id:int = 0;
         var frameCount:int = 0;
         var cyc:int = 0;
         trace("Loading animations");
         frameCount = 0;
         cyc = 0;
         cyc = 0;
         while (cyc <= this._host.animStandardFiles)
         {
            trace("Loading animation file " + cyc);
            this._host.animAppendix[cyc] = new Flare3DLoader(this._host.modelAnims[cyc]);
            this._host.scene.library.push(this._host.animAppendix[cyc] as Flare3DLoader);
            this._host.animID[cyc] = frameCount;
            frameCount += 100;
            if (cyc == 0)
            {
               frameCount -= 30;
            }
            if (cyc == 1)
            {
               frameCount += 10;
            }
            if (cyc == 2)
            {
               frameCount += 11;
            }
            if (cyc == 3)
            {
               frameCount += 2;
            }
            if (cyc == 5)
            {
               frameCount -= 40;
            }
            if (cyc == 7)
            {
               frameCount += 20;
            }
            if (cyc == 9)
            {
               frameCount += 10;
            }
            if (cyc == 10)
            {
               frameCount += 1;
            }
            if (cyc == 11)
            {
               frameCount += 40;
            }
            if (cyc == 12)
            {
               frameCount -= 50;
            }
            if (cyc == 13)
            {
               frameCount += 101;
            }
            if (cyc == 14)
            {
               frameCount += 201;
            }
            if (cyc == 15)
            {
               frameCount += 301;
            }
            if (cyc == 16)
            {
               frameCount += 451;
            }
            if (cyc == 17)
            {
               frameCount += 451;
            }
            if (cyc == 18)
            {
               frameCount += 301;
            }
            if (cyc == 19)
            {
               frameCount += 301;
            }
            if (cyc == 20)
            {
               frameCount += 301;
            }
            if (cyc == 21)
            {
               frameCount += 1;
            }
            cyc++;
         }
         this._host.animFiles = this._host.animStandardFiles;
         this._host.count = 1;
         while (this._host.count <= this._host.animMoveFiles)
         {
            cyc = this._host.count;
            if (this._host.count == 11)
            {
               cyc = 13;
            }
            if (this._host.count == 13)
            {
               cyc = 11;
            }
            if (this._host.count == 17)
            {
               cyc = 17;
            }
            if (this._host.count == 18)
            {
               cyc = 18;
            }
            if (this._host.count == 19)
            {
               cyc = 19;
            }
            if (this._host.count == 20)
            {
               cyc = 20;
            }
            if (this._host.count == 21)
            {
               cyc = 21;
            }
            if (this._host.count == 22)
            {
               cyc = 22;
            }
            if (this._host.count == 23)
            {
               cyc = 23;
            }
            trace(this._host.count + ": Loading move file " + cyc);
            this._host.animFiles += 1;
            this._host.animAppendix[this._host.animFiles] = new Flare3DLoader(this._host.modelExecute[cyc]);
            this._host.scene.library.push(this._host.animAppendix[this._host.animFiles] as Flare3DLoader);
            id = this._host.TranslateAnimFileID(this._host.animFiles);
            if (cyc == 11)
            {
               id = 41;
            }
            if (cyc == 12)
            {
               id = 43;
            }
            if (cyc == 13)
            {
               id = 44;
            }
            if (cyc == 14)
            {
               id = 46;
            }
            if (cyc == 15)
            {
               id = 49;
            }
            if (cyc == 16)
            {
               id = 51;
            }
            if (cyc == 17)
            {
               id = 53;
            }
            if (cyc == 18)
            {
               id = 55;
            }
            if (cyc == 19)
            {
               id = 57;
            }
            if (cyc == 20)
            {
               id = 59;
            }
            if (cyc == 21)
            {
               id = 61;
            }
            if (cyc == 22)
            {
               id = 63;
            }
            if (cyc == 23)
            {
               id = 65;
            }
            if (cyc == 24)
            {
               id = 67;
            }
            this._host.animID[id] = frameCount;
            frameCount += 100;
            if (cyc == 1)
            {
               frameCount += 40;
            }
            if (cyc == 2)
            {
               frameCount -= 20;
            }
            if (cyc == 3)
            {
               frameCount -= 10;
            }
            if (cyc == 5)
            {
               frameCount -= 10;
            }
            if (cyc == 8)
            {
               frameCount += 50;
            }
            if (cyc == 9)
            {
               frameCount -= 10;
            }
            if (cyc == 10)
            {
               frameCount -= 36;
            }
            if (cyc == 11 || cyc == 12)
            {
               frameCount -= 40;
            }
            if (cyc == 13)
            {
               frameCount += 40;
            }
            if (cyc == 14)
            {
               frameCount += 30;
            }
            if (cyc == 15)
            {
               frameCount += 96;
            }
            if (cyc == 16)
            {
               frameCount += 451;
            }
            if (cyc == 17)
            {
               frameCount += 50;
            }
            if (cyc == 18)
            {
               frameCount += 201;
            }
            if (cyc == 19)
            {
               frameCount += 1;
            }
            if (cyc == 20)
            {
               frameCount += 1;
            }
            if (cyc == 21)
            {
               frameCount += 101;
            }
            if (cyc == 22)
            {
               frameCount += 201;
            }
            if (cyc == 23)
            {
               frameCount -= 89;
            }
            if (cyc == 24)
            {
               frameCount -= 80;
            }
            if (cyc != 12)
            {
               this._host.animFiles += 1;
               this._host.animAppendix[this._host.animFiles] = new Flare3DLoader(this._host.modelReceive[cyc]);
               this._host.scene.library.push(this._host.animAppendix[this._host.animFiles] as Flare3DLoader);
               id = this._host.TranslateAnimFileID(this._host.animFiles);
               if (cyc == 11)
               {
                  id = 42;
               }
               if (cyc == 13)
               {
                  id = 45;
               }
               if (cyc == 14)
               {
                  id = 48;
               }
               if (cyc == 15)
               {
                  id = 50;
               }
               if (cyc == 16)
               {
                  id = 52;
               }
               if (cyc == 17)
               {
                  id = 54;
               }
               if (cyc == 18)
               {
                  id = 56;
               }
               if (cyc == 19)
               {
                  id = 58;
               }
               if (cyc == 20)
               {
                  id = 60;
               }
               if (cyc == 21)
               {
                  id = 62;
               }
               if (cyc == 22)
               {
                  id = 64;
               }
               if (cyc == 23)
               {
                  id = 66;
               }
               if (cyc == 24)
               {
                  id = 68;
               }
               this._host.animID[id] = frameCount;
               frameCount += 100;
               if (cyc == 1)
               {
                  frameCount += 40;
               }
               if (cyc == 2)
               {
                  frameCount -= 20;
               }
               if (cyc == 3)
               {
                  frameCount -= 10;
               }
               if (cyc == 5)
               {
                  frameCount -= 10;
               }
               if (cyc == 8)
               {
                  frameCount += 50;
               }
               if (cyc == 9)
               {
                  frameCount -= 10;
               }
               if (cyc == 10)
               {
                  frameCount -= 36;
               }
               if (cyc == 11)
               {
                  frameCount -= 40;
               }
               if (cyc == 13)
               {
                  frameCount += 40;
               }
               if (cyc == 14)
               {
                  frameCount += 30;
               }
               if (cyc == 15)
               {
                  frameCount += 96;
               }
               if (cyc == 16)
               {
                  frameCount += 451;
               }
               if (cyc == 17)
               {
                  frameCount += 50;
               }
               if (cyc == 18)
               {
                  frameCount += 201;
               }
               if (cyc == 19)
               {
                  frameCount += 1;
               }
               if (cyc == 20)
               {
                  frameCount += 1;
               }
               if (cyc == 21)
               {
                  frameCount += 101;
               }
               if (cyc == 22)
               {
                  frameCount += 101;
               }
               if (cyc == 23)
               {
                  frameCount -= 89;
               }
               if (cyc == 24)
               {
                  frameCount -= 80;
               }
            }
            ++this._host.count;
         }
         trace("Total frame count = " + frameCount);
         this._host.LoadTauntData();
      }

      public function TranslateAnimFileID(fileNumber:int):int
      {
         var id:int = 0;
         id = fileNumber;
         if (fileNumber > this._host.animStandardFiles)
         {
            id = 20 + (fileNumber - this._host.animStandardFiles);
         }
         return id;
      }

      public function LoadTauntData():void
      {
         var n:int = 0;
         trace("animID[8]=" + this._host.animID[8]);
         n = 0;
         n = 1;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[8] + 27, this._host.animID[8] + 26, this._host.animID[8] + 27, this._host.animID[8] + 28);
         n = 2;
         this._host.tauntSpeed[n] = 5;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[8] + 34, this._host.animID[8] + 35, this._host.animID[8] + 35);
         n = 3;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[8] + 10, this._host.animID[8] + 9);
         n = 4;
         this._host.tauntSpeed[n] = 3;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[8] + 12, this._host.animID[8] + 11, this._host.animID[8] + 12, this._host.animID[8] + 13);
         n = 5;
         this._host.tauntSpeed[n] = 12;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[8] + 14, this._host.animID[8] + 15);
         n = 6;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[8] + 17, this._host.animID[8] + 16);
         n = 7;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[8] + 22, this._host.animID[8] + 18, this._host.animID[8] + 19, this._host.animID[8] + 20, this._host.animID[8] + 21, this._host.animID[8] + 21);
         n = 8;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[8] + 23, this._host.animID[8] + 25);
         n = 9;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[8] + 32, this._host.animID[8] + 33);
         n = 10;
         this._host.tauntSpeed[n] = 5;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[8] + 36, this._host.animID[8] + 37, this._host.animID[8] + 37);
         n = 11;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[9] + 38, this._host.animID[9] + 39, this._host.animID[9] + 38, this._host.animID[9] + 40);
         n = 12;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[9] + 41, this._host.animID[9] + 42, this._host.animID[9] + 43, this._host.animID[9] + 44);
         n = 13;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[3] + 35, this._host.animID[3] + 36, this._host.animID[3] + 37);
         n = 14;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[3] + 38, this._host.animID[3] + 39, this._host.animID[3] + 40, this._host.animID[1] + 63);
         n = 15;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[3] + 43, this._host.animID[3] + 44, this._host.animID[3] + 45, this._host.animID[1] + 63);
         n = 16;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[3] + 41, this._host.animID[3] + 42, this._host.animID[3] + 42, this._host.animID[1] + 63);
         n = 17;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[3] + 41, this._host.animID[3] + 46, this._host.animID[3] + 46, this._host.animID[1] + 63);
         n = 18;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[3] + 47, this._host.animID[3] + 48, this._host.animID[1] + 63);
         n = 19;
         this._host.tauntSpeed[n] = 5;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[3] + 34, this._host.animID[3] + 33, this._host.animID[3] + 33, this._host.animID[3] + 34);
         n = 20;
         this._host.tauntSpeed[n] = 30;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[4] + 35, this._host.animID[4] + 36, this._host.animID[4] + 35, this._host.animID[4] + 37);
         n = 21;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[4] + 38, this._host.animID[4] + 39, this._host.animID[1] + 63);
         n = 22;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[4] + 40, this._host.animID[4] + 41, this._host.animID[4] + 40, this._host.animID[4] + 42);
         n = 23;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[4] + 44, this._host.animID[4] + 43);
         n = 24;
         this._host.tauntSpeed[n] = 12;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[4] + 61, this._host.animID[4] + 62);
         n = 25;
         this._host.tauntSpeed[n] = 30;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[4] + 63, this._host.animID[4] + 64);
         n = 26;
         this._host.tauntSpeed[n] = 5;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[10] + 75, this._host.animID[10] + 76, this._host.animID[10] + 77, this._host.animID[10] + 78, this._host.animID[10] + 79, this._host.animID[10] + 80);
         n = 27;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[10] + 81, this._host.animID[10] + 82, this._host.animID[10] + 83, this._host.animID[10] + 84, this._host.animID[10] + 83, this._host.animID[10] + 82);
         n = 28;
         this._host.tauntSpeed[n] = 30;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[10] + 9, this._host.animID[10] + 10);
         n = 29;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[10] + 16, this._host.animID[10] + 17, this._host.animID[10] + 18, this._host.animID[10] + 19, this._host.animID[10] + 20, this._host.animID[10] + 21, this._host.animID[10] + 22, this._host.animID[10] + 23);
         n = 30;
         this._host.tauntSpeed[n] = 5;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[6] + 1, this._host.animID[6] + 2, this._host.animID[6] + 3, this._host.animID[6] + 4, this._host.animID[6] + 5, this._host.animID[6] + 6);
         n = 31;
         this._host.tauntSpeed[n] = 4;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[6] + 10, this._host.animID[6] + 11, this._host.animID[6] + 12, this._host.animID[6] + 13);
         n = 32;
         this._host.tauntSpeed[n] = 30;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[6] + 25, this._host.animID[6] + 26);
         n = 33;
         this._host.tauntSpeed[n] = 30;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[6] + 23, this._host.animID[6] + 24, this._host.animID[6] + 24);
         n = 34;
         this._host.tauntSpeed[n] = 5;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[6] + 27, this._host.animID[6] + 28, this._host.animID[6] + 29, this._host.animID[6] + 30, this._host.animID[6] + 31);
         n = 35;
         this._host.tauntSpeed[n] = 30;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[6] + 89, this._host.animID[6] + 90, this._host.animID[6] + 89, this._host.animID[6] + 91);
         n = 36;
         this._host.tauntSpeed[n] = 8;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[7] + 1, this._host.animID[7] + 2);
         n = 37;
         this._host.tauntSpeed[n] = 12;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[7] + 88, this._host.animID[7] + 4);
         n = 38;
         this._host.tauntSpeed[n] = 12;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[7] + 5, this._host.animID[7] + 6);
         n = 39;
         this._host.tauntSpeed[n] = 5;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[7] + 10, this._host.animID[7] + 11);
         n = 40;
         this._host.tauntSpeed[n] = 30;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[7] + 15, this._host.animID[7] + 16);
         n = 41;
         this._host.tauntSpeed[n] = 30;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[7] + 17, this._host.animID[7] + 18);
         n = 42;
         this._host.tauntSpeed[n] = 30;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[7] + 19, this._host.animID[7] + 20);
         n = 43;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[7] + 29, this._host.animID[7] + 30, this._host.animID[7] + 31, this._host.animID[7] + 32);
         n = 44;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 49, this._host.animID[11] + 50, this._host.animID[11] + 51, this._host.animID[11] + 52);
         n = 45;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 53, this._host.animID[11] + 54, this._host.animID[11] + 55, this._host.animID[11] + 56);
         n = 46;
         this._host.tauntSpeed[n] = 5;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 57, this._host.animID[11] + 58, this._host.animID[11] + 59, this._host.animID[11] + 60, this._host.animID[11] + 59);
         n = 47;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 62, this._host.animID[11] + 63, this._host.animID[11] + 64);
         n = 48;
         this._host.tauntSpeed[n] = 30;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 65, this._host.animID[11] + 66);
         n = 49;
         this._host.tauntSpeed[n] = 30;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 67, this._host.animID[11] + 68);
         n = 50;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 69, this._host.animID[11] + 70);
         n = 51;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 71, this._host.animID[11] + 72);
         n = 52;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 73, this._host.animID[11] + 74);
         n = 53;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 75, this._host.animID[11] + 76, this._host.animID[11] + 77, this._host.animID[11] + 76);
         n = 54;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 79, this._host.animID[11] + 80, this._host.animID[11] + 61);
         n = 55;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 81, this._host.animID[11] + 82, this._host.animID[11] + 83, this._host.animID[11] + 84);
         n = 56;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 85, this._host.animID[11] + 86, this._host.animID[11] + 87);
         n = 57;
         this._host.tauntSpeed[n] = 30;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 88, this._host.animID[11] + 89);
         n = 58;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 90, this._host.animID[11] + 91, this._host.animID[11] + 92, this._host.animID[11] + 93);
         n = 59;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[11] + 94, this._host.animID[11] + 95, this._host.animID[11] + 96, this._host.animID[11] + 97, this._host.animID[11] + 95, this._host.animID[11] + 94);
         n = 60;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[4] + 50, this._host.animID[4] + 51, this._host.animID[4] + 52, this._host.animID[4] + 53, this._host.animID[4] + 54, this._host.animID[4] + 55, this._host.animID[4] + 54, this._host.animID[4] + 55, this._host.animID[4] + 54, this._host.animID[4] + 55);
         n = 61;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[4] + 53, this._host.animID[4] + 52, this._host.animID[4] + 51, this._host.animID[4] + 52);
         n = 62;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[4] + 54, this._host.animID[4] + 55);
         n = 63;
         this._host.tauntSpeed[n] = 14;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 160, this._host.animID[14] + 160, this._host.animID[14] + 161, this._host.animID[14] + 161);
         n = 64;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[4] + 59, this._host.animID[4] + 60);
         n = 65;
         this._host.tauntSpeed[n] = 30;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[7] + 24, this._host.animID[7] + 25);
         n = 66;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 22, this._host.animID[14] + 22, this._host.animID[14] + 22, this._host.animID[14] + 23, this._host.animID[14] + 24, this._host.animID[14] + 25, this._host.animID[14] + 26, this._host.animID[14] + 27, this._host.animID[14] + 26, this._host.animID[14] + 27, this._host.animID[14] + 26, this._host.animID[14] + 27);
         n = 67;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 28, this._host.animID[14] + 28, this._host.animID[14] + 28, this._host.animID[14] + 28, this._host.animID[14] + 29, this._host.animID[14] + 29, this._host.animID[14] + 29, this._host.animID[14] + 29, this._host.animID[14] + 29, this._host.animID[14] + 29, this._host.animID[14] + 29, this._host.animID[14] + 29);
         n = 68;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 30, this._host.animID[14] + 31, this._host.animID[14] + 30, this._host.animID[14] + 31, this._host.animID[14] + 30, this._host.animID[14] + 31, this._host.animID[14] + 30, this._host.animID[14] + 31, this._host.animID[14] + 30, this._host.animID[14] + 31);
         n = 69;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 32, this._host.animID[14] + 33, this._host.animID[14] + 33, this._host.animID[14] + 34, this._host.animID[14] + 34, this._host.animID[14] + 35, this._host.animID[14] + 35, this._host.animID[14] + 36, this._host.animID[14] + 36, this._host.animID[14] + 36);
         n = 70;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 37, this._host.animID[14] + 38, this._host.animID[14] + 38, this._host.animID[14] + 39, this._host.animID[14] + 39, this._host.animID[14] + 40, this._host.animID[14] + 41, this._host.animID[14] + 42, this._host.animID[14] + 41, this._host.animID[14] + 42, this._host.animID[14] + 41, this._host.animID[14] + 42);
         n = 71;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 43, this._host.animID[14] + 44, this._host.animID[14] + 45, this._host.animID[14] + 46);
         n = 72;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 48, this._host.animID[14] + 48, this._host.animID[14] + 49, this._host.animID[14] + 49, this._host.animID[14] + 49);
         n = 73;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 51, this._host.animID[14] + 52, this._host.animID[14] + 53, this._host.animID[14] + 52, this._host.animID[14] + 53, this._host.animID[14] + 52, this._host.animID[14] + 53, this._host.animID[14] + 52, this._host.animID[14] + 53, this._host.animID[14] + 52, this._host.animID[14] + 53, this._host.animID[14] + 52, this._host.animID[14] + 53);
         n = 74;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 54, this._host.animID[14] + 55, this._host.animID[14] + 56, this._host.animID[14] + 57, this._host.animID[14] + 57, this._host.animID[14] + 57, this._host.animID[14] + 57, this._host.animID[14] + 57, this._host.animID[14] + 57, this._host.animID[14] + 57, this._host.animID[14] + 57);
         n = 75;
         this._host.tauntSpeed[n] = 12;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 58, this._host.animID[14] + 59, this._host.animID[14] + 60, this._host.animID[14] + 61, this._host.animID[14] + 62);
         n = 76;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 101, this._host.animID[20] + 103, this._host.animID[20] + 101, this._host.animID[20] + 103, this._host.animID[20] + 102, this._host.animID[20] + 104, this._host.animID[20] + 105, this._host.animID[20] + 106, this._host.animID[20] + 107, this._host.animID[20] + 108, this._host.animID[20] + 109, this._host.animID[20] + 110, this._host.animID[20] + 111, this._host.animID[20] + 112);
         n = 77;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 113, this._host.animID[20] + 113, this._host.animID[20] + 113, this._host.animID[20] + 114, this._host.animID[20] + 115, this._host.animID[20] + 116, this._host.animID[20] + 117, this._host.animID[20] + 118, this._host.animID[20] + 119, this._host.animID[20] + 118, this._host.animID[20] + 119, this._host.animID[20] + 120, this._host.animID[20] + 121, this._host.animID[20] + 122, this._host.animID[20] + 123, this._host.animID[20] + 124, this._host.animID[20] + 125, this._host.animID[20] + 126);
         n = 78;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 127, this._host.animID[20] + 128, this._host.animID[20] + 129, this._host.animID[20] + 130, this._host.animID[20] + 131, this._host.animID[20] + 132, this._host.animID[20] + 133, this._host.animID[20] + 134, this._host.animID[20] + 132, this._host.animID[20] + 133, this._host.animID[20] + 134, this._host.animID[20] + 135, this._host.animID[20] + 136, this._host.animID[20] + 137, this._host.animID[20] + 136, this._host.animID[20] + 137);
         n = 79;
         this._host.tauntSpeed[n] = 12;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 138, this._host.animID[20] + 139, this._host.animID[20] + 140, this._host.animID[20] + 141, this._host.animID[20] + 142, this._host.animID[20] + 143, this._host.animID[20] + 144, this._host.animID[20] + 145, this._host.animID[20] + 146);
         n = 80;
         this._host.tauntSpeed[n] = 9;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 146, this._host.animID[20] + 147, this._host.animID[20] + 148, this._host.animID[20] + 149, this._host.animID[20] + 150, this._host.animID[20] + 151, this._host.animID[20] + 152, this._host.animID[20] + 148, this._host.animID[20] + 152, this._host.animID[20] + 148);
         n = 81;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 153, this._host.animID[20] + 154, this._host.animID[20] + 155, this._host.animID[20] + 156, this._host.animID[20] + 157, this._host.animID[20] + 158, this._host.animID[20] + 159, this._host.animID[20] + 157, this._host.animID[20] + 158);
         n = 82;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 160, this._host.animID[20] + 161, this._host.animID[20] + 162, this._host.animID[20] + 163, this._host.animID[20] + 164, this._host.animID[20] + 163, this._host.animID[20] + 164, this._host.animID[20] + 169, this._host.animID[20] + 167, this._host.animID[20] + 169, this._host.animID[20] + 167, this._host.animID[20] + 170, this._host.animID[20] + 171, this._host.animID[20] + 172, this._host.animID[20] + 172, this._host.animID[20] + 172);
         n = 83;
         this._host.tauntSpeed[n] = 14;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 173, this._host.animID[20] + 174, this._host.animID[20] + 173, this._host.animID[20] + 174, this._host.animID[20] + 173, this._host.animID[20] + 174, this._host.animID[20] + 175, this._host.animID[20] + 176, this._host.animID[20] + 177, this._host.animID[20] + 178, this._host.animID[20] + 179);
         n = 84;
         this._host.tauntSpeed[n] = 16;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 180, this._host.animID[20] + 180, this._host.animID[20] + 180, this._host.animID[20] + 181, this._host.animID[20] + 182, this._host.animID[20] + 183, this._host.animID[20] + 184, this._host.animID[20] + 184, this._host.animID[20] + 184, this._host.animID[20] + 185, this._host.animID[20] + 186, this._host.animID[20] + 187, this._host.animID[20] + 188, this._host.animID[20] + 189, this._host.animID[20] + 190, this._host.animID[20] + 191, this._host.animID[20] + 192, this._host.animID[20] + 193, this._host.animID[20] + 194, this._host.animID[20] + 195, this._host.animID[20] + 180, this._host.animID[20] + 181, this._host.animID[20] + 182, this._host.animID[20] + 183, this._host.animID[20] + 183, this._host.animID[20] + 183, this._host.animID[20] + 183);
         n = 85;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 198, this._host.animID[20] + 199, this._host.animID[20] + 200, this._host.animID[20] + 201, this._host.animID[20] + 202, this._host.animID[20] + 201, this._host.animID[20] + 202, this._host.animID[20] + 203, this._host.animID[20] + 204, this._host.animID[20] + 205, this._host.animID[20] + 205, this._host.animID[20] + 205, this._host.animID[20] + 206, this._host.animID[20] + 207, this._host.animID[20] + 208);
         n = 86;
         this._host.tauntSpeed[n] = 8;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 209, this._host.animID[20] + 210, this._host.animID[20] + 209, this._host.animID[20] + 210, this._host.animID[20] + 211, this._host.animID[20] + 212, this._host.animID[20] + 213, this._host.animID[20] + 214, this._host.animID[20] + 215);
         n = 87;
         this._host.tauntSpeed[n] = 8;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 221, this._host.animID[20] + 222, this._host.animID[20] + 223, this._host.animID[20] + 224, this._host.animID[20] + 221, this._host.animID[20] + 222, this._host.animID[20] + 221, this._host.animID[20] + 222, this._host.animID[20] + 222, this._host.animID[20] + 223, this._host.animID[20] + 224, this._host.animID[20] + 225, this._host.animID[20] + 226, this._host.animID[20] + 227, this._host.animID[20] + 222, this._host.animID[20] + 225, this._host.animID[20] + 226, this._host.animID[20] + 227, this._host.animID[20] + 226);
         n = 88;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 229, this._host.animID[20] + 228, this._host.animID[20] + 229, this._host.animID[20] + 230, this._host.animID[20] + 229, this._host.animID[20] + 228, this._host.animID[20] + 231, this._host.animID[20] + 230);
         n = 89;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 232, this._host.animID[20] + 232, this._host.animID[20] + 232, this._host.animID[20] + 232, this._host.animID[20] + 233, this._host.animID[20] + 234, this._host.animID[20] + 235, this._host.animID[20] + 236, this._host.animID[20] + 235, this._host.animID[20] + 236, this._host.animID[20] + 235, this._host.animID[20] + 236);
         n = 90;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 237, this._host.animID[20] + 238, this._host.animID[20] + 239, this._host.animID[20] + 238, this._host.animID[20] + 239, this._host.animID[20] + 238);
         n = 91;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 240, this._host.animID[20] + 241, this._host.animID[20] + 242, this._host.animID[20] + 241, this._host.animID[20] + 242, this._host.animID[20] + 241);
         n = 92;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 254, this._host.animID[20] + 255, this._host.animID[20] + 256, this._host.animID[20] + 255, this._host.animID[20] + 256, this._host.animID[20] + 254, this._host.animID[20] + 257, this._host.animID[20] + 258, this._host.animID[20] + 259, this._host.animID[20] + 260);
         n = 93;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 243, this._host.animID[20] + 244, this._host.animID[20] + 243, this._host.animID[20] + 244);
         n = 94;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 261, this._host.animID[20] + 262, this._host.animID[20] + 262, this._host.animID[20] + 262, this._host.animID[20] + 262, this._host.animID[20] + 263, this._host.animID[20] + 264, this._host.animID[20] + 265, this._host.animID[20] + 266);
         n = 95;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 267, this._host.animID[20] + 268, this._host.animID[20] + 267, this._host.animID[20] + 268, this._host.animID[20] + 267, this._host.animID[20] + 268, this._host.animID[20] + 269, this._host.animID[20] + 269, this._host.animID[20] + 269, this._host.animID[20] + 269);
         n = 96;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 245, this._host.animID[20] + 246, this._host.animID[20] + 247, this._host.animID[20] + 248, this._host.animID[20] + 248, this._host.animID[20] + 248, this._host.animID[20] + 248);
         n = 97;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 249, this._host.animID[20] + 250, this._host.animID[20] + 251, this._host.animID[20] + 252, this._host.animID[20] + 253, this._host.animID[20] + 252, this._host.animID[20] + 253, this._host.animID[20] + 252, this._host.animID[20] + 253);
         n = 98;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 274, this._host.animID[20] + 274, this._host.animID[20] + 274, this._host.animID[20] + 273, this._host.animID[20] + 275, this._host.animID[20] + 273, this._host.animID[20] + 276, this._host.animID[20] + 276, this._host.animID[20] + 276);
         n = 99;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 277, this._host.animID[20] + 277, this._host.animID[20] + 277, this._host.animID[20] + 278, this._host.animID[20] + 278, this._host.animID[20] + 278);
         n = 100;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 281, this._host.animID[20] + 281, this._host.animID[20] + 281, this._host.animID[20] + 281, this._host.animID[20] + 280, this._host.animID[20] + 282, this._host.animID[20] + 282, this._host.animID[20] + 282, this._host.animID[20] + 282);
         n = 101;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 283, this._host.animID[20] + 284, this._host.animID[20] + 283, this._host.animID[20] + 284);
         n = 102;
         this._host.tauntSpeed[n] = 16;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 285, this._host.animID[20] + 286, this._host.animID[20] + 286, this._host.animID[20] + 287, this._host.animID[20] + 288, this._host.animID[20] + 288, this._host.animID[20] + 289, this._host.animID[20] + 290, this._host.animID[20] + 291);
         n = 103;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 292, this._host.animID[20] + 293, this._host.animID[20] + 294, this._host.animID[20] + 295, this._host.animID[20] + 296, this._host.animID[20] + 297, this._host.animID[20] + 298, this._host.animID[20] + 299, this._host.animID[20] + 299, this._host.animID[20] + 300);
         n = 104;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 63, this._host.animID[14] + 64, this._host.animID[14] + 63, this._host.animID[14] + 64, this._host.animID[14] + 63, this._host.animID[14] + 64, this._host.animID[14] + 63, this._host.animID[14] + 64);
         n = 105;
         this._host.tauntSpeed[n] = 13;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 69, this._host.animID[14] + 69, this._host.animID[14] + 70, this._host.animID[14] + 71, this._host.animID[14] + 72, this._host.animID[14] + 73, this._host.animID[14] + 73, this._host.animID[14] + 73, this._host.animID[14] + 73);
         n = 106;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 65, this._host.animID[14] + 66, this._host.animID[14] + 65, this._host.animID[14] + 67, this._host.animID[14] + 65, this._host.animID[14] + 68);
         n = 107;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 75, this._host.animID[14] + 74, this._host.animID[14] + 76, this._host.animID[14] + 74, this._host.animID[14] + 76, this._host.animID[14] + 74, this._host.animID[14] + 76, this._host.animID[14] + 74, this._host.animID[14] + 76, this._host.animID[14] + 75, this._host.animID[14] + 75);
         n = 108;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 77, this._host.animID[14] + 78, this._host.animID[14] + 78, this._host.animID[14] + 79);
         n = 109;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 81, this._host.animID[14] + 82, this._host.animID[14] + 83, this._host.animID[14] + 83, this._host.animID[14] + 84, this._host.animID[14] + 84, this._host.animID[14] + 85, this._host.animID[14] + 86);
         n = 110;
         this._host.tauntSpeed[n] = 14;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 87, this._host.animID[14] + 87, this._host.animID[14] + 87, this._host.animID[14] + 88, this._host.animID[14] + 88, this._host.animID[14] + 89, this._host.animID[14] + 89, this._host.animID[14] + 88, this._host.animID[14] + 88, this._host.animID[14] + 89, this._host.animID[14] + 89, this._host.animID[14] + 90, this._host.animID[14] + 91, this._host.animID[14] + 90, this._host.animID[14] + 91, this._host.animID[14] + 90, this._host.animID[14] + 91, this._host.animID[14] + 90, this._host.animID[14] + 91, this._host.animID[14] + 90, this._host.animID[14] + 91);
         n = 111;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 92, this._host.animID[14] + 93, this._host.animID[14] + 94, this._host.animID[14] + 95, this._host.animID[14] + 96, this._host.animID[14] + 97, this._host.animID[14] + 98, this._host.animID[14] + 97, this._host.animID[14] + 98);
         n = 112;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 101, this._host.animID[14] + 102, this._host.animID[14] + 103, this._host.animID[14] + 104, this._host.animID[14] + 104, this._host.animID[14] + 104, this._host.animID[14] + 105, this._host.animID[14] + 104, this._host.animID[14] + 105, this._host.animID[14] + 104, this._host.animID[14] + 105);
         n = 113;
         this._host.tauntSpeed[n] = 9;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 106, this._host.animID[14] + 107, this._host.animID[14] + 106, this._host.animID[14] + 107, this._host.animID[14] + 108, this._host.animID[14] + 109, this._host.animID[14] + 110, this._host.animID[14] + 109, this._host.animID[14] + 110, this._host.animID[14] + 109, this._host.animID[14] + 110, this._host.animID[14] + 109, this._host.animID[14] + 110);
         n = 114;
         this._host.tauntSpeed[n] = 16;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 113, this._host.animID[14] + 113, this._host.animID[14] + 114, this._host.animID[14] + 114, this._host.animID[14] + 114, this._host.animID[14] + 114);
         n = 115;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 116, this._host.animID[14] + 117, this._host.animID[14] + 117, this._host.animID[14] + 117, this._host.animID[14] + 118, this._host.animID[14] + 119, this._host.animID[14] + 120, this._host.animID[14] + 121, this._host.animID[14] + 121, this._host.animID[14] + 121);
         n = 116;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 122, this._host.animID[14] + 123, this._host.animID[14] + 124, this._host.animID[14] + 124, this._host.animID[14] + 125, this._host.animID[14] + 126, this._host.animID[14] + 126);
         n = 117;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 127, this._host.animID[14] + 128, this._host.animID[14] + 128, this._host.animID[14] + 128, this._host.animID[14] + 128, this._host.animID[14] + 128);
         n = 118;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 130, this._host.animID[14] + 130, this._host.animID[14] + 130, this._host.animID[14] + 131, this._host.animID[14] + 131, this._host.animID[14] + 131, this._host.animID[14] + 131);
         n = 119;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 1, this._host.animID[15] + 2, this._host.animID[15] + 2, this._host.animID[15] + 2);
         n = 120;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 132, this._host.animID[14] + 133, this._host.animID[14] + 134, this._host.animID[14] + 134, this._host.animID[14] + 135, this._host.animID[14] + 135, this._host.animID[14] + 136, this._host.animID[14] + 135, this._host.animID[14] + 136, this._host.animID[14] + 135, this._host.animID[14] + 136, this._host.animID[14] + 135, this._host.animID[14] + 136, this._host.animID[14] + 137, this._host.animID[14] + 137, this._host.animID[14] + 138, this._host.animID[14] + 138, this._host.animID[14] + 138, this._host.animID[14] + 138);
         n = 121;
         this._host.tauntSpeed[n] = 14;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 146, this._host.animID[14] + 147, this._host.animID[14] + 146, this._host.animID[14] + 147, this._host.animID[14] + 146, this._host.animID[14] + 147, this._host.animID[14] + 146, this._host.animID[14] + 147, this._host.animID[14] + 146, this._host.animID[14] + 147, this._host.animID[14] + 148, this._host.animID[14] + 148, this._host.animID[14] + 148, this._host.animID[14] + 149, this._host.animID[14] + 150, this._host.animID[14] + 150, this._host.animID[14] + 151, this._host.animID[14] + 148, this._host.animID[14] + 148);
         n = 122;
         this._host.tauntSpeed[n] = 8;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 152, this._host.animID[14] + 153, this._host.animID[14] + 152, this._host.animID[14] + 153, this._host.animID[14] + 154, this._host.animID[14] + 155, this._host.animID[14] + 154, this._host.animID[14] + 153, this._host.animID[14] + 152);
         n = 123;
         this._host.tauntSpeed[n] = 40;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 156, this._host.animID[14] + 157, this._host.animID[14] + 158);
         n = 124;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 11, this._host.animID[15] + 11, this._host.animID[15] + 11);
         n = 125;
         this._host.tauntSpeed[n] = 50;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 142, this._host.animID[14] + 142, this._host.animID[14] + 142, this._host.animID[14] + 142, this._host.animID[14] + 142, this._host.animID[14] + 142, this._host.animID[14] + 142, this._host.animID[14] + 143, this._host.animID[14] + 143, this._host.animID[14] + 143);
         n = 126;
         this._host.tauntSpeed[n] = 11;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 163, this._host.animID[14] + 163, this._host.animID[14] + 164, this._host.animID[14] + 164, this._host.animID[14] + 164, this._host.animID[14] + 166, this._host.animID[14] + 165, this._host.animID[14] + 166, this._host.animID[14] + 165, this._host.animID[14] + 166, this._host.animID[14] + 165, this._host.animID[14] + 168, this._host.animID[14] + 167, this._host.animID[14] + 168, this._host.animID[14] + 167);
         n = 127;
         this._host.tauntSpeed[n] = 16;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 171, this._host.animID[14] + 172, this._host.animID[14] + 173, this._host.animID[14] + 174, this._host.animID[14] + 175, this._host.animID[14] + 176, this._host.animID[14] + 177);
         n = 128;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 169, this._host.animID[14] + 169, this._host.animID[14] + 170, this._host.animID[14] + 170);
         n = 129;
         this._host.tauntSpeed[n] = 16;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 179, this._host.animID[14] + 180, this._host.animID[14] + 180, this._host.animID[14] + 181, this._host.animID[14] + 182);
         n = 130;
         this._host.tauntSpeed[n] = 16;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 183, this._host.animID[14] + 183, this._host.animID[14] + 183, this._host.animID[14] + 183, this._host.animID[14] + 184, this._host.animID[14] + 185, this._host.animID[14] + 184, this._host.animID[14] + 185, this._host.animID[14] + 184, this._host.animID[14] + 185, this._host.animID[14] + 186, this._host.animID[14] + 187, this._host.animID[14] + 187);
         n = 131;
         this._host.tauntSpeed[n] = 12;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 188, this._host.animID[14] + 188, this._host.animID[14] + 188, this._host.animID[14] + 189, this._host.animID[14] + 189, this._host.animID[14] + 189);
         n = 132;
         this._host.tauntSpeed[n] = 13;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 191, this._host.animID[14] + 191, this._host.animID[14] + 191, this._host.animID[14] + 191, this._host.animID[14] + 192, this._host.animID[14] + 192);
         n = 133;
         this._host.tauntSpeed[n] = 16;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 193, this._host.animID[14] + 193, this._host.animID[14] + 193, this._host.animID[14] + 194, this._host.animID[14] + 194, this._host.animID[14] + 195, this._host.animID[14] + 195, this._host.animID[14] + 196, this._host.animID[14] + 196, this._host.animID[14] + 196, this._host.animID[14] + 196, this._host.animID[14] + 196);
         n = 134;
         this._host.tauntSpeed[n] = 14;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 197, this._host.animID[14] + 197, this._host.animID[14] + 197, this._host.animID[14] + 198, this._host.animID[14] + 199, this._host.animID[14] + 199, this._host.animID[14] + 199, this._host.animID[14] + 200, this._host.animID[14] + 201, this._host.animID[14] + 202, this._host.animID[14] + 203, this._host.animID[14] + 204, this._host.animID[14] + 205, this._host.animID[14] + 206, this._host.animID[14] + 206);
         n = 135;
         this._host.tauntSpeed[n] = 12;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 207, this._host.animID[14] + 208, this._host.animID[14] + 208, this._host.animID[14] + 209, this._host.animID[14] + 209, this._host.animID[14] + 210, this._host.animID[14] + 210);
         n = 136;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 132, this._host.animID[15] + 135, this._host.animID[15] + 137, this._host.animID[15] + 139, this._host.animID[15] + 143, this._host.animID[15] + 147, this._host.animID[15] + 150, this._host.animID[15] + 154, this._host.animID[15] + 154, this._host.animID[15] + 154);
         n = 137;
         this._host.tauntSpeed[n] = 14;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 211, this._host.animID[14] + 211, this._host.animID[14] + 212, this._host.animID[14] + 212, this._host.animID[14] + 212, this._host.animID[14] + 212, this._host.animID[14] + 212, this._host.animID[14] + 211, this._host.animID[14] + 211);
         n = 138;
         this._host.tauntSpeed[n] = 12;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 213, this._host.animID[14] + 214, this._host.animID[14] + 215, this._host.animID[14] + 216, this._host.animID[14] + 216, this._host.animID[14] + 217, this._host.animID[14] + 217, this._host.animID[14] + 217, this._host.animID[14] + 217);
         n = 139;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 218, this._host.animID[14] + 218, this._host.animID[14] + 219, this._host.animID[14] + 219);
         n = 140;
         this._host.tauntSpeed[n] = 13;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 220, this._host.animID[14] + 221, this._host.animID[14] + 220, this._host.animID[14] + 221, this._host.animID[14] + 220, this._host.animID[14] + 221, this._host.animID[14] + 222, this._host.animID[14] + 222);
         n = 141;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 224, this._host.animID[14] + 225, this._host.animID[14] + 226, this._host.animID[14] + 226);
         n = 142;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 223, this._host.animID[14] + 227, this._host.animID[14] + 228, this._host.animID[14] + 228, this._host.animID[14] + 228, this._host.animID[14] + 229, this._host.animID[14] + 229, this._host.animID[14] + 229);
         n = 143;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 227, this._host.animID[14] + 227, this._host.animID[14] + 227, this._host.animID[14] + 230, this._host.animID[14] + 231, this._host.animID[14] + 232, this._host.animID[14] + 232, this._host.animID[14] + 232, this._host.animID[14] + 233, this._host.animID[14] + 233, this._host.animID[14] + 232);
         n = 144;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 139, this._host.animID[14] + 139, this._host.animID[14] + 140, this._host.animID[14] + 141, this._host.animID[14] + 141);
         n = 145;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[14] + 239, this._host.animID[14] + 240, this._host.animID[14] + 240, this._host.animID[14] + 241, this._host.animID[14] + 242, this._host.animID[14] + 243, this._host.animID[14] + 244, this._host.animID[14] + 244, this._host.animID[14] + 244, this._host.animID[14] + 244, this._host.animID[14] + 245);
         n = 146;
         this._host.tauntSpeed[n] = 16;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 1, this._host.animID[15] + 2, this._host.animID[15] + 3, this._host.animID[15] + 4, this._host.animID[15] + 4, this._host.animID[15] + 4, this._host.animID[15] + 4, this._host.animID[15] + 4, this._host.animID[15] + 4, this._host.animID[15] + 4);
         n = 147;
         this._host.tauntSpeed[n] = 16;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 6, this._host.animID[15] + 7, this._host.animID[15] + 8, this._host.animID[15] + 9, this._host.animID[15] + 10, this._host.animID[15] + 10);
         n = 148;
         this._host.tauntSpeed[n] = 16;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 11, this._host.animID[15] + 11, this._host.animID[15] + 11, this._host.animID[15] + 11, this._host.animID[15] + 12, this._host.animID[15] + 12, this._host.animID[15] + 12);
         n = 149;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 15, this._host.animID[15] + 15, this._host.animID[15] + 15, this._host.animID[15] + 16, this._host.animID[15] + 17, this._host.animID[15] + 18, this._host.animID[15] + 19, this._host.animID[15] + 20);
         n = 150;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 21, this._host.animID[15] + 21, this._host.animID[15] + 21, this._host.animID[15] + 22, this._host.animID[15] + 22, this._host.animID[15] + 22, this._host.animID[15] + 23, this._host.animID[15] + 23, this._host.animID[15] + 23);
         n = 151;
         this._host.tauntSpeed[n] = 14;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 25, this._host.animID[15] + 26, this._host.animID[15] + 27, this._host.animID[15] + 28, this._host.animID[15] + 29, this._host.animID[15] + 25);
         n = 152;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 30, this._host.animID[15] + 31, this._host.animID[15] + 32, this._host.animID[15] + 31);
         n = 153;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 33, this._host.animID[15] + 33, this._host.animID[15] + 33, this._host.animID[15] + 33, this._host.animID[15] + 33, this._host.animID[15] + 34, this._host.animID[15] + 35, this._host.animID[15] + 36);
         n = 154;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 37, this._host.animID[15] + 38, this._host.animID[15] + 39, this._host.animID[15] + 40, this._host.animID[15] + 41, this._host.animID[15] + 42, this._host.animID[15] + 43);
         n = 155;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 44, this._host.animID[15] + 45, this._host.animID[15] + 46, this._host.animID[15] + 47, this._host.animID[15] + 47, this._host.animID[15] + 48, this._host.animID[15] + 49, this._host.animID[15] + 50, this._host.animID[15] + 51);
         n = 156;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 53, this._host.animID[15] + 53, this._host.animID[15] + 53, this._host.animID[15] + 54, this._host.animID[15] + 55, this._host.animID[15] + 56, this._host.animID[15] + 55, this._host.animID[15] + 56, this._host.animID[15] + 55, this._host.animID[15] + 56);
         n = 157;
         this._host.tauntSpeed[n] = 13;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 57, this._host.animID[15] + 58, this._host.animID[15] + 59, this._host.animID[15] + 60, this._host.animID[15] + 61, this._host.animID[15] + 62, this._host.animID[15] + 61, this._host.animID[15] + 62);
         n = 158;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 63, this._host.animID[15] + 63, this._host.animID[15] + 64, this._host.animID[15] + 64, this._host.animID[15] + 65, this._host.animID[15] + 65, this._host.animID[15] + 66, this._host.animID[15] + 66, this._host.animID[15] + 67, this._host.animID[15] + 67, this._host.animID[15] + 68, this._host.animID[15] + 69, this._host.animID[15] + 70);
         n = 159;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 71, this._host.animID[15] + 71, this._host.animID[15] + 72, this._host.animID[15] + 73, this._host.animID[15] + 73);
         n = 160;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 75, this._host.animID[15] + 75, this._host.animID[15] + 75, this._host.animID[15] + 75, this._host.animID[15] + 76, this._host.animID[15] + 76, this._host.animID[15] + 77, this._host.animID[15] + 78, this._host.animID[15] + 78, this._host.animID[15] + 78);
         n = 161;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 79, this._host.animID[15] + 79, this._host.animID[15] + 79, this._host.animID[15] + 80, this._host.animID[15] + 80, this._host.animID[15] + 80, this._host.animID[15] + 80, this._host.animID[15] + 80, this._host.animID[15] + 80);
         n = 162;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 81, this._host.animID[15] + 82, this._host.animID[15] + 83, this._host.animID[15] + 84, this._host.animID[15] + 85, this._host.animID[15] + 85, this._host.animID[15] + 85, this._host.animID[15] + 85, this._host.animID[15] + 85);
         n = 163;
         this._host.tauntSpeed[n] = 11;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 86, this._host.animID[15] + 87, this._host.animID[15] + 86, this._host.animID[15] + 87);
         n = 164;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 90, this._host.animID[15] + 89, this._host.animID[15] + 89, this._host.animID[15] + 91, this._host.animID[15] + 92, this._host.animID[15] + 93);
         n = 165;
         this._host.tauntSpeed[n] = 7;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 96, this._host.animID[15] + 96, this._host.animID[15] + 97, this._host.animID[15] + 97, this._host.animID[15] + 97, this._host.animID[15] + 98, this._host.animID[15] + 98, this._host.animID[15] + 99, this._host.animID[15] + 100);
         n = 166;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 101, this._host.animID[15] + 102, this._host.animID[15] + 101, this._host.animID[15] + 102, this._host.animID[15] + 101, this._host.animID[15] + 102, this._host.animID[15] + 101, this._host.animID[15] + 103, this._host.animID[15] + 104, this._host.animID[15] + 105, this._host.animID[15] + 105, this._host.animID[15] + 105, this._host.animID[15] + 105, this._host.animID[15] + 50, this._host.animID[15] + 51);
         n = 167;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 106, this._host.animID[15] + 107, this._host.animID[15] + 108, this._host.animID[15] + 109, this._host.animID[15] + 110, this._host.animID[15] + 111, this._host.animID[15] + 111, this._host.animID[15] + 111, this._host.animID[15] + 111, this._host.animID[15] + 111);
         n = 168;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 114, this._host.animID[15] + 114, this._host.animID[15] + 114, this._host.animID[15] + 114, this._host.animID[15] + 115, this._host.animID[15] + 116, this._host.animID[15] + 116, this._host.animID[15] + 116, this._host.animID[15] + 116, this._host.animID[15] + 118, this._host.animID[15] + 117);
         n = 169;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 120, this._host.animID[15] + 120, this._host.animID[15] + 120, this._host.animID[15] + 120, this._host.animID[15] + 122, this._host.animID[15] + 121, this._host.animID[15] + 123, this._host.animID[15] + 121, this._host.animID[15] + 123, this._host.animID[15] + 121, this._host.animID[15] + 121, this._host.animID[15] + 123, this._host.animID[15] + 121, this._host.animID[15] + 123);
         n = 170;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 124, this._host.animID[15] + 125, this._host.animID[15] + 126, this._host.animID[15] + 127, this._host.animID[15] + 128, this._host.animID[15] + 129, this._host.animID[15] + 129, this._host.animID[15] + 129, this._host.animID[15] + 129, this._host.animID[15] + 129, this._host.animID[15] + 129);
         n = 171;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 130, this._host.animID[15] + 131, this._host.animID[15] + 132, this._host.animID[15] + 133, this._host.animID[15] + 132, this._host.animID[15] + 133, this._host.animID[15] + 132, this._host.animID[15] + 133, this._host.animID[15] + 131, this._host.animID[15] + 130);
         n = 172;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 135, this._host.animID[15] + 136, this._host.animID[15] + 137, this._host.animID[15] + 138, this._host.animID[15] + 139, this._host.animID[15] + 140, this._host.animID[15] + 141, this._host.animID[15] + 142, this._host.animID[15] + 143, this._host.animID[15] + 143, this._host.animID[15] + 144, this._host.animID[15] + 145, this._host.animID[15] + 145);
         n = 173;
         this._host.tauntSpeed[n] = 17;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 146, this._host.animID[15] + 146, this._host.animID[15] + 146, this._host.animID[15] + 146, this._host.animID[15] + 146, this._host.animID[15] + 146, this._host.animID[15] + 146, this._host.animID[15] + 147, this._host.animID[15] + 149, this._host.animID[15] + 147, this._host.animID[15] + 149, this._host.animID[15] + 147, this._host.animID[15] + 149);
         n = 174;
         this._host.tauntSpeed[n] = 14;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 152, this._host.animID[15] + 152, this._host.animID[15] + 152, this._host.animID[15] + 153, this._host.animID[15] + 153, this._host.animID[15] + 153, this._host.animID[15] + 154, this._host.animID[15] + 155, this._host.animID[15] + 154, this._host.animID[15] + 155, this._host.animID[15] + 154, this._host.animID[15] + 155);
         n = 175;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 304, this._host.animID[15] + 305, this._host.animID[15] + 306, this._host.animID[15] + 307, this._host.animID[15] + 308, this._host.animID[15] + 309, this._host.animID[15] + 309, this._host.animID[15] + 309, this._host.animID[15] + 310, this._host.animID[15] + 310, this._host.animID[15] + 309, this._host.animID[15] + 309, this._host.animID[15] + 310, this._host.animID[15] + 310, this._host.animID[15] + 309, this._host.animID[15] + 309, this._host.animID[15] + 310, this._host.animID[15] + 309, this._host.animID[15] + 310, this._host.animID[15] + 310, this._host.animID[15] + 311, this._host.animID[15] + 311, this._host.animID[15] + 314, this._host.animID[15] + 315, this._host.animID[15] + 318);
         n = 176;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 6, this._host.animID[19] + 7, this._host.animID[19] + 8, this._host.animID[19] + 9, this._host.animID[19] + 6, this._host.animID[19] + 7, this._host.animID[19] + 8, this._host.animID[19] + 9);
         n = 177;
         this._host.tauntSpeed[n] = 3;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[15] + 328, this._host.animID[15] + 328, this._host.animID[15] + 329, this._host.animID[15] + 329, this._host.animID[15] + 330, this._host.animID[15] + 330, this._host.animID[15] + 331, this._host.animID[15] + 331);
         n = 178;
         this._host.tauntSpeed[n] = 20;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 16, this._host.animID[19] + 17, this._host.animID[19] + 18, this._host.animID[19] + 19);
         n = 179;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 41, this._host.animID[19] + 40, this._host.animID[19] + 40, this._host.animID[19] + 41, this._host.animID[19] + 42, this._host.animID[19] + 42, this._host.animID[19] + 43, this._host.animID[19] + 43, this._host.animID[19] + 42, this._host.animID[19] + 43, this._host.animID[19] + 42, this._host.animID[19] + 43);
         n = 180;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 49, this._host.animID[19] + 49, this._host.animID[19] + 50, this._host.animID[19] + 50, this._host.animID[19] + 51, this._host.animID[19] + 51);
         n = 181;
         this._host.tauntSpeed[n] = 22;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 52, this._host.animID[19] + 53, this._host.animID[19] + 54, this._host.animID[19] + 55, this._host.animID[19] + 54, this._host.animID[19] + 55, this._host.animID[19] + 54, this._host.animID[19] + 55, this._host.animID[19] + 56, this._host.animID[19] + 57, this._host.animID[19] + 56, this._host.animID[19] + 57);
         n = 182;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 122, this._host.animID[19] + 123, this._host.animID[19] + 124, this._host.animID[19] + 125, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 127, this._host.animID[19] + 128, this._host.animID[19] + 129, this._host.animID[19] + 130, this._host.animID[19] + 131, this._host.animID[19] + 132);
         n = 183;
         this._host.tauntSpeed[n] = 5;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 122, this._host.animID[19] + 123, this._host.animID[19] + 124, this._host.animID[19] + 125, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 126, this._host.animID[19] + 127, this._host.animID[19] + 128, this._host.animID[19] + 129, this._host.animID[19] + 130, this._host.animID[19] + 131, this._host.animID[19] + 132);
         n = 184;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 134, this._host.animID[19] + 134, this._host.animID[19] + 134, this._host.animID[19] + 134, this._host.animID[19] + 134, this._host.animID[19] + 134, this._host.animID[19] + 134, this._host.animID[19] + 134, this._host.animID[19] + 135, this._host.animID[19] + 135, this._host.animID[19] + 135, this._host.animID[19] + 135, this._host.animID[19] + 136, this._host.animID[19] + 136, this._host.animID[19] + 136, this._host.animID[19] + 136, this._host.animID[19] + 136, this._host.animID[19] + 136, this._host.animID[19] + 137, this._host.animID[19] + 138, this._host.animID[19] + 139, this._host.animID[19] + 140, this._host.animID[19] + 141);
         n = 185;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 134, this._host.animID[19] + 134, this._host.animID[19] + 134, this._host.animID[19] + 134, this._host.animID[19] + 134, this._host.animID[19] + 134, this._host.animID[19] + 135, this._host.animID[19] + 135, this._host.animID[19] + 136, this._host.animID[19] + 136, this._host.animID[19] + 136, this._host.animID[19] + 137, this._host.animID[19] + 138, this._host.animID[19] + 139, this._host.animID[19] + 140, this._host.animID[19] + 141);
         n = 186;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 145, this._host.animID[19] + 146, this._host.animID[19] + 147, this._host.animID[19] + 148);
         n = 187;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 145, this._host.animID[19] + 146, this._host.animID[19] + 147);
         n = 188;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 148, this._host.animID[19] + 147, this._host.animID[19] + 146, this._host.animID[19] + 145, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144, this._host.animID[19] + 144);
         n = 189;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 157, this._host.animID[19] + 157, this._host.animID[19] + 157, this._host.animID[19] + 157, this._host.animID[19] + 157, this._host.animID[19] + 157, this._host.animID[19] + 157, this._host.animID[19] + 157, this._host.animID[19] + 157, this._host.animID[19] + 157);
         n = 190;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 158, this._host.animID[19] + 158, this._host.animID[19] + 158, this._host.animID[19] + 158, this._host.animID[19] + 158, this._host.animID[19] + 158, this._host.animID[19] + 158, this._host.animID[19] + 158, this._host.animID[19] + 158, this._host.animID[19] + 158);
         n = 191;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 162, this._host.animID[19] + 162, this._host.animID[19] + 162, this._host.animID[19] + 162, this._host.animID[19] + 163, this._host.animID[19] + 164, this._host.animID[19] + 164, this._host.animID[19] + 165, this._host.animID[19] + 166, this._host.animID[19] + 167, this._host.animID[19] + 168, this._host.animID[19] + 169, this._host.animID[19] + 170);
         n = 192;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 180, this._host.animID[19] + 181, this._host.animID[19] + 182, this._host.animID[19] + 182, this._host.animID[19] + 182, this._host.animID[19] + 182, this._host.animID[19] + 182, this._host.animID[19] + 182, this._host.animID[19] + 182, this._host.animID[19] + 182, this._host.animID[19] + 182, this._host.animID[19] + 182, this._host.animID[19] + 181, this._host.animID[19] + 181, this._host.animID[19] + 180);
         n = 193;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[19] + 180, this._host.animID[19] + 181, this._host.animID[19] + 182, this._host.animID[19] + 183, this._host.animID[19] + 183, this._host.animID[19] + 183, this._host.animID[19] + 183, this._host.animID[19] + 183, this._host.animID[19] + 183, this._host.animID[19] + 183, this._host.animID[19] + 183, this._host.animID[19] + 183, this._host.animID[19] + 182, this._host.animID[19] + 182, this._host.animID[19] + 181, this._host.animID[19] + 181, this._host.animID[19] + 180);
         n = 194;
         this._host.tauntSpeed[n] = 12;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 8, this._host.animID[20] + 9, this._host.animID[20] + 8, this._host.animID[20] + 9, this._host.animID[20] + 8, this._host.animID[20] + 9, this._host.animID[20] + 8, this._host.animID[20] + 9, this._host.animID[20] + 8, this._host.animID[20] + 9, this._host.animID[20] + 10, this._host.animID[20] + 7, this._host.animID[20] + 7, this._host.animID[20] + 7, this._host.animID[20] + 7, this._host.animID[20] + 7);
         n = 195;
         this._host.tauntSpeed[n] = 10;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 88, this._host.animID[20] + 88, this._host.animID[20] + 88, this._host.animID[20] + 88, this._host.animID[20] + 89, this._host.animID[20] + 90, this._host.animID[20] + 91, this._host.animID[20] + 92, this._host.animID[20] + 93, this._host.animID[20] + 93, this._host.animID[20] + 93, this._host.animID[20] + 93, this._host.animID[20] + 94, this._host.animID[20] + 94, this._host.animID[20] + 94, this._host.animID[20] + 94, this._host.animID[20] + 94, this._host.animID[20] + 95, this._host.animID[20] + 96, this._host.animID[20] + 97, this._host.animID[20] + 98, this._host.animID[20] + 99, this._host.animID[20] + 100);
         n = 196;
         this._host.tauntSpeed[n] = 19;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 75, this._host.animID[20] + 76, this._host.animID[20] + 77, this._host.animID[20] + 78, this._host.animID[20] + 79, this._host.animID[20] + 80, this._host.animID[20] + 81, this._host.animID[20] + 82, this._host.animID[20] + 83, this._host.animID[20] + 84, this._host.animID[20] + 85, this._host.animID[20] + 86, this._host.animID[20] + 87);
         n = 197;
         this._host.tauntSpeed[n] = 23;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 31, this._host.animID[20] + 32, this._host.animID[20] + 33, this._host.animID[20] + 34, this._host.animID[20] + 35, this._host.animID[20] + 36, this._host.animID[20] + 37, this._host.animID[20] + 38, this._host.animID[20] + 39, this._host.animID[20] + 39, this._host.animID[20] + 39, this._host.animID[20] + 39);
         n = 198;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 3, this._host.animID[20] + 4, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5, this._host.animID[20] + 5);
         n = 199;
         this._host.tauntSpeed[n] = 5;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 16, this._host.animID[20] + 17, this._host.animID[20] + 18, this._host.animID[20] + 19, this._host.animID[20] + 20, this._host.animID[20] + 20, this._host.animID[20] + 20, this._host.animID[20] + 20, this._host.animID[20] + 20, this._host.animID[20] + 20, this._host.animID[20] + 20);
         n = 200;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 11, this._host.animID[20] + 12, this._host.animID[20] + 13, this._host.animID[20] + 14, this._host.animID[20] + 15, this._host.animID[20] + 11, this._host.animID[20] + 12, this._host.animID[20] + 13, this._host.animID[20] + 14, this._host.animID[20] + 15, this._host.animID[20] + 11, this._host.animID[20] + 12, this._host.animID[20] + 13, this._host.animID[20] + 14, this._host.animID[20] + 15, this._host.animID[20] + 11, this._host.animID[20] + 12, this._host.animID[20] + 13, this._host.animID[20] + 14, this._host.animID[20] + 15);
         n = 201;
         this._host.tauntSpeed[n] = 24;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 16, this._host.animID[20] + 17, this._host.animID[20] + 18, this._host.animID[20] + 19, this._host.animID[20] + 20, this._host.animID[20] + 21, this._host.animID[20] + 16, this._host.animID[20] + 17, this._host.animID[20] + 18, this._host.animID[20] + 19, this._host.animID[20] + 20, this._host.animID[20] + 21);
         n = 202;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 22, this._host.animID[20] + 23, this._host.animID[20] + 24, this._host.animID[20] + 25, this._host.animID[20] + 26, this._host.animID[20] + 27, this._host.animID[20] + 28, this._host.animID[20] + 29, this._host.animID[20] + 30);
         n = 203;
         this._host.tauntSpeed[n] = 14;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 40, this._host.animID[20] + 41, this._host.animID[20] + 42, this._host.animID[20] + 43, this._host.animID[20] + 44, this._host.animID[20] + 45, this._host.animID[20] + 46, this._host.animID[20] + 47, this._host.animID[20] + 48);
         n = 204;
         this._host.tauntSpeed[n] = 14;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 49, this._host.animID[20] + 50, this._host.animID[20] + 51, this._host.animID[20] + 52, this._host.animID[20] + 53, this._host.animID[20] + 54, this._host.animID[20] + 55, this._host.animID[20] + 56, this._host.animID[20] + 57, this._host.animID[20] + 58);
         n = 205;
         this._host.tauntSpeed[n] = 15;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 2, this._host.animID[20] + 2, this._host.animID[20] + 2, this._host.animID[20] + 217, this._host.animID[20] + 217, this._host.animID[20] + 217);
         n = 206;
         this._host.tauntSpeed[n] = 18;
         this._host.tauntLoop[n] = 1;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 65, this._host.animID[20] + 66, this._host.animID[20] + 67, this._host.animID[20] + 68, this._host.animID[20] + 69, this._host.animID[20] + 70, this._host.animID[20] + 71, this._host.animID[20] + 69, this._host.animID[20] + 70, this._host.animID[20] + 71, this._host.animID[20] + 72, this._host.animID[20] + 73, this._host.animID[20] + 74);
         n = 207;
         this._host.tauntSpeed[n] = 3.5;
         this._host.tauntLoop[n] = 0;
         this._host.tauntSeq[n] = new Array(this._host.animID[20] + 59, this._host.animID[20] + 60, this._host.animID[20] + 61, this._host.animID[20] + 62, this._host.animID[20] + 63, this._host.animID[20] + 64);
         this._host.tauntStandard = new Array(-65, -1, this._host.animID[15] + 14, -2, this._host.animID[15] + 74, -3, -4, -5, -6, this._host.animID[15] + 88, -7, -8, this._host.animID[15] + 94, this._host.animID[15] + 95, -9, this._host.animID[15] + 113, this._host.animID[3] + 33, -10, this._host.animID[19] + 10, -11, -12, this._host.animID[3] + 44, -13, -14, this._host.animID[3] + 39, -15, this._host.animID[3] + 44, -16, -17, this._host.animID[3] + 46, -18, -19, -20, this._host.animID[4] + 35, -21, this._host.animID[4] + 39, -22, this._host.animID[4] + 40, this._host.animID[4] + 41, -23, this._host.animID[4] + 43, this._host.animID[4] + 45, -24, this._host.animID[4] + 62, -25, this._host.animID[4] + 64, -60, -61, -62, this._host.animID[4] + 55, -63, -64, -26, -27, this._host.animID[10] + 83, -28, -29, -30, -31, -32, -33, this._host.animID[6] + 24, this._host.animID[6] + 26, -34, -35, this._host.animID[6] + 90, -36, this._host.animID[7] + 2, -37, this._host.animID[7] + 4, -38, this._host.animID[7] + 6, -39, this._host.animID[7] + 11, -40, this._host.animID[7] + 16, -41, this._host.animID[7] + 18, -42, this._host.animID[7] + 20, -43, -44, this._host.animID[11] + 50, -45, -46, this._host.animID[11] + 59, -47, this._host.animID[11] + 63, -48, this._host.animID[15] + 48, -49, this._host.animID[11] + 68, -50, this._host.animID[11] + 69, this._host.animID[11] + 70, -51, -52, this._host.animID[11] + 73, this._host.animID[14] + 238, -53, this._host.animID[14] + 237, -54, -55, -56, this._host.animID[14] + 190, -57, this._host.animID[14] + 178, -58, this._host.animID[14] + 111, -59, this._host.animID[14] + 169, -66, -67, -68, -69, -70, -71, -72, -73, -74, -75, this._host.animID[14] + 21, -76, -77, -78, -79, -80, -81, -82, -83, -84, -85, -86, -87, -88, -89, -90, -91, -92, -93, -94, -95, -96, -97, -98, -99, -100, this._host.animID[14] + 47, -101, this._host.animID[14] + 50, -102, this._host.animID[14] + 159, -103, -104, -105, this._host.animID[14] + 162, this._host.animID[14] + 115, this._host.animID[14] + 145, this._host.animID[14] + 144, -106, -107, -108, -109, -110, -111, -112, -113, -114, -115, -116, -117, -118, -119, -120, -121, -122, -123, -124, -125, -126, -127, -128, -129, -130, this._host.animID[14] + 34, this._host.animID[15] + 148, -131, -132, -133, -134, -135, -136, this._host.animID[14] + 99, -137, -138, -139, -140, -141, this._host.animID[14] + 100, -142, -143, -144, -145, -146, -147, -148, -149, -150, -151, -152, -153, -154, -155, this._host.animID[14] + 80, -156, -157, -158, -159, -160, -161, -162, -163, -164, -165, -166, -167, -168, -169, -170, -171, -172, -173, -174, -175, -176, -177, -178, -179, -180, -181, -182, -183, -184, -185, -186, -187, -188, -189, -190, -191, -192, -193, -194, -195, -196, this._host.animID[20] + 1, this._host.animID[20] + 215, this._host.animID[20] + 218, this._host.animID[20] + 219, this._host.animID[20] + 220, -197, -198, -199, this._host.animID[20] + 270, -200, -201, this._host.animID[20] + 271, -202, -203, -204, -205, this._host.animID[20] + 272, -206, this._host.animID[20] + 279, -207);
         this._host.tauntReferee = new Array(-3, -11, -12, -13, -14, -15, -16, -17, -21, -24, this._host.animID[4] + 45, -36, this._host.animID[7] + 2, -37, this._host.animID[7] + 4, -38, this._host.animID[7] + 6, -29);
         this._host.tauntCelebrate = new Array(-34, -39, this._host.animID[7] + 11, -40, this._host.animID[7] + 16, -41, this._host.animID[7] + 18, this._host.animID[7] + 69, -52, this._host.animID[11] + 73, this._host.animID[11] + 74, -53, this._host.animID[11] + 76);
         this._host.tauntDisappoint = new Array(-11, -12, -13, -23, this._host.animID[4] + 43, -25, -32, -33, this._host.animID[6] + 24, this._host.animID[6] + 26, -36, this._host.animID[7] + 2, -37, this._host.animID[7] + 4, -38, this._host.animID[7] + 6, -44, this._host.animID[11] + 50, -56, this._host.animID[11] + 85);
         this._host.tauntSpeech = new Array(-29, -29, -29, -12, -23, this._host.animID[4] + 43, this._host.animID[4] + 45, -9, this._host.animID[8] + 32, -25, this._host.animID[4] + 64, -21, this._host.animID[4] + 39, -13, -32, -33, this._host.animID[6] + 24, this._host.animID[6] + 26);
         this._host.tauntNews = new Array(this._host.animID[0] + 1, this._host.animID[0] + 3, this._host.animID[0] + 8, this._host.animID[0] + 25, this._host.animID[1] + 1, this._host.animID[1] + 2, this._host.animID[1] + 62, this._host.animID[1] + 63, this._host.animID[3] + 14, this._host.animID[3] + 16, this._host.animID[3] + 22, this._host.animID[3] + 33, this._host.animID[3] + 34, this._host.animID[3] + 35, this._host.animID[3] + 36, this._host.animID[3] + 38, this._host.animID[3] + 39, this._host.animID[3] + 40, this._host.animID[3] + 44, this._host.animID[3] + 46, this._host.animID[3] + 48, this._host.animID[3] + 58, this._host.animID[3] + 59, this._host.animID[3] + 60, this._host.animID[4] + 1, this._host.animID[4] + 2, this._host.animID[4] + 14, this._host.animID[4] + 20, this._host.animID[4] + 22, this._host.animID[4] + 27, this._host.animID[4] + 34, this._host.animID[4] + 35, this._host.animID[4] + 36, this._host.animID[4] + 37, this._host.animID[4] + 38, this._host.animID[4] + 39, this._host.animID[4] + 40, this._host.animID[4] + 41, this._host.animID[4] + 42, this._host.animID[4] + 43, this._host.animID[4] + 44, this._host.animID[4] + 45, this._host.animID[4] + 52, this._host.animID[4] + 55, this._host.animID[4] + 57, this._host.animID[4] + 61, this._host.animID[4] + 62, this._host.animID[4] + 63, this._host.animID[4] + 64, this._host.animID[5] + 2, this._host.animID[5] + 22, this._host.animID[5] + 23, this._host.animID[6] + 2, this._host.animID[6] + 5, this._host.animID[6] + 24, this._host.animID[6] + 25, this._host.animID[6] + 27, this._host.animID[6] + 30, this._host.animID[7] + 2, this._host.animID[7] + 3, this._host.animID[7] + 4, this._host.animID[7] + 5, this._host.animID[7] + 6, this._host.animID[7] + 10, this._host.animID[7] + 11, this._host.animID[7] + 16, this._host.animID[7] + 17, this._host.animID[7] + 20, this._host.animID[7] + 25, this._host.animID[7] + 29, this._host.animID[7] + 68, this._host.animID[7] + 69, this._host.animID[7] + 70, this._host.animID[7] + 87, this._host.animID[8] + 9, this._host.animID[8] + 10, this._host.animID[8] + 12, this._host.animID[8] + 14, this._host.animID[8] + 15, this._host.animID[8] + 16, this._host.animID[8] + 18, this._host.animID[8] + 19, this._host.animID[8] + 21, this._host.animID[8] + 23, this._host.animID[8] + 24, this._host.animID[8] + 25, this._host.animID[8] + 26, this._host.animID[8] + 27, this._host.animID[8] + 28, this._host.animID[8] + 32, this._host.animID[8] + 33, this._host.animID[8] + 34, this._host.animID[8] + 35, this._host.animID[8] + 36, this._host.animID[8] + 37, this._host.animID[9] + 38, this._host.animID[9] + 42, this._host.animID[9] + 43, this._host.animID[9] + 60, this._host.animID[9] + 73, this._host.animID[9] + 74, this._host.animID[10] + 18, this._host.animID[10] + 21, this._host.animID[10] + 75, this._host.animID[10] + 78, this._host.animID[10] + 82, this._host.animID[10] + 85, this._host.animID[11] + 7, this._host.animID[11] + 11, this._host.animID[11] + 13, this._host.animID[11] + 52, this._host.animID[11] + 53, this._host.animID[11] + 55, this._host.animID[11] + 59, this._host.animID[11] + 63, this._host.animID[11] + 65, this._host.animID[11] + 67, this._host.animID[11] + 69, this._host.animID[11] + 71, this._host.animID[11] + 73, this._host.animID[11] + 76, this._host.animID[11] + 77, this._host.animID[11] + 79, this._host.animID[11] + 80, this._host.animID[11] + 81, this._host.animID[11] + 84, this._host.animID[11] + 85, this._host.animID[11] + 86, this._host.animID[11] + 87, this._host.animID[11] + 89, this._host.animID[11] + 91, this._host.animID[11] + 95, this._host.animID[15] + 10, this._host.animID[15] + 36, this._host.animID[18] + 330, this._host.animID[19] + 31);
      }

      public function ManageAnimations(cyc:int):void
      {
         var leader:int = 0;
         var tired:int = 0;
         var stance:int = 0;
         var pace:Number = NaN;
         var duty:int = 0;
         var declare:int = 0;
         var nude:int = 0;
         var a:int = 0;
         this._host.pBreatheTim[cyc] += 1;
         if (this._host.pBreatheTim[cyc] > this._host.pBreathe[cyc])
         {
            this._host.pBreatheTim[cyc] = 1;
            this._host.pBreathe[cyc] += 2;
            if (this._host.pBreathe[cyc] > 30)
            {
               this._host.pBreathe[cyc] = 30;
            }
         }
         this._host.char = this._host.pChar[cyc];
         if (this._host.screen == 50 && this._host.pStance[cyc] > 0)
         {
            if (this._host.Rnd(0, 100) <= 3)
            {
               this._host.pStance[cyc] = 0;
            }
         }
         if (this._host.pAnim[cyc] == 0)
         {
            if (this._host.screen >= 70 && this._host.screen <= 71)
            {
               if (this._host.pAnimTim[cyc] == 0 || this._host.Rnd(0, 100) == 0)
               {
                  this._host.ChangeMeetingPosture(cyc);
               }
            }
            tired = 0;
            stance = this._host.CorrectPosture(cyc, this._host.charStance[this._host.pChar[cyc]]);
            if (stance == 1)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[1] + 63;
               this._host.pAnimSeq[cyc][2] = this._host.animID[1] + 62;
            }
            if (stance == 2)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[0] + 8;
               this._host.pAnimSeq[cyc][2] = this._host.animID[0] + 7;
            }
            if (stance == 3)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[1] + 2;
               this._host.pAnimSeq[cyc][2] = this._host.animID[1] + 1;
            }
            if (stance == 4)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[5] + 2;
               this._host.pAnimSeq[cyc][2] = this._host.animID[5] + 1;
            }
            if (stance == 5)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[0] + 2;
               this._host.pAnimSeq[cyc][2] = this._host.animID[0] + 1;
            }
            if (stance == 6)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[7] + 24;
               this._host.pAnimSeq[cyc][2] = this._host.animID[7] + 25;
            }
            if (stance == 7)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[0] + 25;
               this._host.pAnimSeq[cyc][2] = this._host.animID[0] + 26;
            }
            if (stance == 8)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[1] + 97;
               this._host.pAnimSeq[cyc][2] = this._host.animID[1] + 98;
            }
            if (stance == 9)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[1] + 106;
               this._host.pAnimSeq[cyc][2] = this._host.animID[1] + 107;
            }
            if (stance == 10)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[1] + 104;
               this._host.pAnimSeq[cyc][2] = this._host.animID[1] + 105;
            }
            if (stance == 11)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[46] + 39;
               this._host.pAnimSeq[cyc][2] = this._host.animID[46] + 40;
            }
            if (stance == 12)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[46] + 55;
               this._host.pAnimSeq[cyc][2] = this._host.animID[46] + 56;
            }
            if (stance == 13)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[46] + 0;
               this._host.pAnimSeq[cyc][2] = this._host.animID[46] + 0;
            }
            if (stance == 14)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[46] + 15;
               this._host.pAnimSeq[cyc][2] = this._host.animID[46] + 16;
            }
            if (stance == 15)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[48] + 86;
               this._host.pAnimSeq[cyc][2] = this._host.animID[48] + 87;
            }
            if (stance == 16)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[49] + 145;
               this._host.pAnimSeq[cyc][2] = this._host.animID[49] + 146;
            }
            if (stance == 17)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[49] + 1;
               this._host.pAnimSeq[cyc][2] = this._host.animID[49] + 1;
            }
            if (stance == 18)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[49] + 113;
               this._host.pAnimSeq[cyc][2] = this._host.animID[49] + 2;
            }
            if (stance == 100)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 1;
               this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 2;
            }
            if (stance == 101)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 35;
               this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 66;
            }
            if (stance == 102)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 63;
               this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 64;
            }
            if (stance == 103)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[6] + 25;
               this._host.pAnimSeq[cyc][2] = this._host.animID[6] + 26;
            }
            this._host.w = this._host.pHolding[cyc];
            if (this._host.w > 0)
            {
               if (this._host.weapHold[this._host.weapType[this._host.w]] == 2)
               {
                  this._host.pAnimSeq[cyc][1] = this._host.animID[12] + 0;
                  this._host.pAnimSeq[cyc][2] = this._host.animID[12] + 1;
                  this._host.pRightSell[cyc] = 0;
               }
            }
            if (this._host.pAnim[cyc] == 0 && this._host.GetSmartAI().tickPendingCollapse(cyc))
            {
               this._host.pHP[cyc] = 0;
               this._host.PainSound(cyc, 0.4);
               this._host.ChangeAnim(cyc, 58);
               return;
            }
            if (this._host.HasLegInjury(cyc))
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[3] + 59;
               this._host.pAnimSeq[cyc][2] = this._host.animID[3] + 57;
               tired = 1;
            }
            if (this._host.pHealth[cyc] < 500 * this._host.optLength && this._host.pSpecial[cyc] <= 0)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[5] + 22;
               this._host.pAnimSeq[cyc][2] = this._host.animID[5] + 23;
               tired = 1;
            }
            if (this._host.pInjured[cyc] == 10)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[3] + 88;
               this._host.pAnimSeq[cyc][2] = this._host.animID[3] + 89;
               tired = 1;
            }
            if (this._host.pBlind[cyc] > 0)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[9] + 74;
               this._host.pAnimSeq[cyc][2] = this._host.animID[9] + 73;
            }
            this._host.pTransition[cyc] = this._host.pBreathe[cyc];
            this._host.pTurnSpeed[cyc] = 5;
            if (this._host.pAnimTim[cyc] < 10 && this._host.pTransition[cyc] > 20 && tired == 0)
            {
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.pBreatheTim[cyc] <= this._host.pTransition[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][1];
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][2];
            }
            if (this._host.pDizzy[cyc] > 0)
            {
               this._host.animTim = this._host.pAnimTim[cyc];
               this._host.pAnimFrame[cyc] = this._host.animID[3] + 59;
               this._host.pTransition[cyc] = 30;
               this._host.s = 8;
               if (this._host.animTim >= this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[3] + 60;
               }
               if (this._host.animTim >= this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[3] + 57;
               }
               if (this._host.animTim >= this._host.s * 3)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[3] + 58;
               }
               if (this._host.animTim >= this._host.s * 4)
               {
                  this._host.pAnimTim[cyc] = 0;
               }
            }
         }
         if (this._host.pAnim[cyc] == 1)
         {
            if (this._host.pOldAnim[cyc] == 25 || this._host.pOldAnim[cyc] >= 95 && this._host.pOldAnim[cyc] <= 96)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 28;
            }
            if (this._host.pAnimTim[cyc] == 4)
            {
               if (this._host.crowdSize > 0)
               {
                  this._host.Pop(cyc, 10, 1);
               }
               else
               {
                  this._host.ProduceSound(this._host.sCrowd[0], 0, 0, 1);
               }
               this._host.pSpecial[cyc] = 100 + this._host.pStat[cyc][1] + this._host.Rnd(0, 100);
               this._host.entScore += this._host.pPop[cyc];
            }
            if (this._host.pAnimTim[cyc] > 8)
            {
               if (this._host.pOldAnim[cyc] == 96)
               {
                  this._host.ChangeAnim(cyc, 97);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 0);
               }
               this._host.pHP[cyc] = 1000;
            }
         }
         if (this._host.pAnim[cyc] == 4)
         {
            if (this._host.pAnimTim[cyc] == 0 || this._host.Rnd(0, 100) == 0)
            {
               this._host.ChangeSittingPosture(cyc);
            }
            this._host.pTransition[cyc] = this._host.pBreathe[cyc] * 2;
            if (this._host.pBreatheTim[cyc] <= this._host.pBreathe[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][1];
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][2];
            }
         }
         if (this._host.pAnim[cyc] == 15)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            if (this._host.animTim <= 4)
            {
               this._host.pExcusedPlays[cyc] = 1;
            }
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim == 1)
            {
               this._host.RopeSound(cyc, 0.3 + Math.random() / 4);
            }
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 27;
               this._host.pTransition[cyc] = 5;
               this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.pPlatformX[cyc], this._host.pTransition[cyc]);
               this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.pPlatformZ[cyc], this._host.pTransition[cyc]);
            }
            if (this._host.animTim == 4 || this._host.animTim == 8)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            if (this._host.animTim == 3)
            {
               this._host.plat = this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc]);
               this._host.KnockOffPlatform(cyc, this._host.plat);
               this._host.corner = this._host.NearestCorner(this._host.pX[cyc], this._host.pZ[cyc]);
               this._host.KnockOffPlatform(0, 10 + this._host.corner);
               if (this._host.Rnd(0, 1) == 0)
               {
                  this._host.KnockOffPlatform(0, 20 + this._host.corner);
               }
               if (this._host.arenaCage > 0)
               {
                  this._host.ProduceSound(this._host.sCageSmash, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
                  this._host.ShakeCage(this._host.plat, -1, 3);
               }
            }
            if (this._host.animTim == 5)
            {
               this._host.pTravelA[cyc] -= 90;
               this._host.pTravel[cyc] = 1;
            }
            this._host.pTA[cyc] = this._host.pTravelA[cyc];
            this._host.v = this._host.pFoc[cyc];
            if (this._host.animTim >= 5 && this._host.v > 0 && this._host.pRun[cyc] >= 0)
            {
               if (this._host.DirPressed(cyc) == 0 || this._host.pControl[cyc] == 0)
               {
                  this._host.angle = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
                  if (this._host.AngleDistance(this._host.pTravelA[cyc], this._host.angle) < 90 && this._host.AngleDistance(this._host.pA[cyc], this._host.angle) < 90)
                  {
                     this._host.projectX = this._host.pX[cyc] + this._host.AdvanceX(this._host.angle, 10);
                     this._host.projectZ = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.angle, 10);
                     if (this._host.InsideRing(this._host.projectX, this._host.projectZ, -23))
                     {
                        this._host.pTravelA[cyc] = this._host.angle;
                        trace("Pursuing human target at angle of " + this._host.pTravelA[cyc]);
                     }
                     else
                     {
                        this._host.pTravelA[cyc] = this._host.ropeA[this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc])] + 180;
                        trace("Human target not inside so reverting to rope angle of " + this._host.pTravelA[cyc]);
                     }
                  }
               }
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc], 4);
            if (this._host.animTim >= 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 3;
               this._host.pTransition[cyc] = 10;
               this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc] * this._host.ringSize);
               this._host.pTravel[cyc] += this._host.pStat[cyc][4] / 200;
            }
            if (this._host.animTim >= 10)
            {
               this._host.angle = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
               if (this._host.pRun[cyc] >= 0 && this._host.AngleDistance(this._host.pA[cyc], this._host.angle) > 115 && this._host.pControl[cyc] > 0 && this._host.DirPressed(cyc))
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pRun[cyc] = 0;
                  this._host.pAccel[cyc] = 0.5;
               }
               else
               {
                  this._host.ChangeAnim(cyc, 10);
                  this._host.pAccel[cyc] = 1;
                  if (this._host.pRun[cyc] < 0 && this._host.pRun[cyc] > -5)
                  {
                     this._host.pRun[cyc] = -5;
                  }
                  if (this._host.pRun[cyc] >= 0 && this._host.pRun[cyc] < 5)
                  {
                     this._host.pRun[cyc] = 5;
                     if (this._host.pControl[cyc] == 0)
                     {
                        this._host.pRun[cyc] = this._host.Rnd(5, 50);
                     }
                  }
                  this._host.pA[cyc] = this._host.pTravelA[cyc];
                  this._host.pTX[cyc] = this._host.pX[cyc] + this._host.AdvanceX(this._host.pA[cyc], 50 * this._host.ringSize);
                  this._host.pTZ[cyc] = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.pA[cyc], 50 * this._host.ringSize);
                  this._host.pGoalX[cyc] = this._host.pTX[cyc];
                  this._host.pGoalZ[cyc] = this._host.pTZ[cyc];
                  this._host.pAgenda[cyc] = 0;
                  this._host.pOldAgenda[cyc] = 0;
               }
               this._host.pTA[cyc] = this._host.pA[cyc];
               this._host.pTravelA[cyc] = this._host.pA[cyc];
            }
            if (this._host.animTim <= 4 && this._host.Rnd(0, this._host.pStat[cyc][3]) == this._host.animTim)
            {
               this._host.FindFallOuts(cyc, this._host.pTravelA[cyc] + 90, this._host.animTim, 0);
            }
            this._host.pRunUp[cyc] += 2;
         }
         if (this._host.pAnim[cyc] == 10)
         {
            this._host.angle = this._host.pTA[cyc];
            this._host.speeder = 1 + 0.0375 * (this._host.pStat[cyc][4] - 50);
            if (this._host.matchState == 0 && this._host.matchEnter > 0 && cyc != this._host.matchEnter)
            {
               if (this._host.pTeam[cyc] == this._host.pTeam[this._host.matchEnter])
               {
                  pace = 1 + 0.0375 * (this._host.pStat[this._host.matchEnter][4] - 50);
                  if (this._host.speeder > pace)
                  {
                     this._host.speeder = pace;
                     trace("Keeping pace with P" + this._host.matchEnter);
                  }
               }
            }
            if (this._host.pGamepad[cyc] > 0)
            {
               this._host.speeder *= this._host.GetAnalog(this._host.pGamepad[cyc]);
            }
            if (this._host.pDizzy[cyc] > 0 || this._host.pBlind[cyc] > 0 || !this._host.CanWrestlerRun(cyc) || this._host.screen == 60)
            {
               this._host.pAccel[cyc] = 0.5;
            }
            if (this._host.pHealth[cyc] < 100 * this._host.optLength && this._host.pSpecial[cyc] <= 0 && this._host.pRun[cyc] == 0)
            {
               this._host.pAccel[cyc] = 0.5;
            }
            this._host.speeder *= this._host.pAccel[cyc] * this._host.GetMoveSpeedMult(cyc);
            if (this._host.pAccel[cyc] < 1)
            {
               this._host.pAccel[cyc] += 0.1;
            }
            if (this._host.pRun[cyc] >= 0)
            {
               if (this._host.pControl[cyc] > 0)
               {
                  if (this._host.DirPressed(cyc))
                  {
                     this._host.angle = this._host.RequestAngle(cyc);
                     if (this._host.pDizzy[cyc] > 0 || this._host.pBlind[cyc] > 0)
                     {
                        this._host.angle += 180;
                     }
                     if (this._host.pRun[cyc] > 0)
                     {
                        this._host.pTA[cyc] = this._host.angle;
                     }
                  }
                  else
                  {
                     this._host.angle = this._host.pA[cyc];
                  }
               }
               if (this._host.pControl[cyc] == 0)
               {
                  if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], this._host.pFollow[cyc]) == 0)
                  {
                     this._host.angle = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
                     if (this._host.pDizzy[cyc] > 0 || this._host.pBlind[cyc] > 0)
                     {
                        this._host.angle += 180;
                     }
                     if (this._host.pRun[cyc] > 0)
                     {
                        this._host.pTA[cyc] = this._host.angle;
                     }
                  }
               }
            }
            if (this._host.pFoc[cyc] == 0 || this._host.pDizzy[cyc] > 0 || this._host.pBlind[cyc] > 0)
            {
               this._host.pTA[cyc] = this._host.angle;
            }
            this._host.w = this._host.pHolding[cyc];
            if (this._host.pRun[cyc] < 0 || this._host.pRun[cyc] > 0 && this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0 && this._host.CanWrestlerRun(cyc))
            {
               this._host.pRunUp[cyc] += 2;
               if (this._host.pRun[cyc] > 0 && this._host.pRunUp[cyc] > 12 && Math.random() < this._host.GetLimbDamageService().getRunStumbleChance(cyc))
               {
                  this._host.pRun[cyc] = 0;
                  this._host.pHP[cyc] = 0;
                  this._host.PainSound(cyc, 0.5);
                  this._host.ChangeAnim(cyc, 50);
                  return;
               }
               if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc]) > 135)
               {
                  this._host.pAccel[cyc] = 0.5;
               }
               if (this._host.pBreathe[cyc] > 10)
               {
                  this._host.pBreathe[cyc] = this._host.pBreathe[cyc] - 1;
               }
               if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], 10))
               {
                  this._host.angle = this._host.pA[cyc];
                  if (this._host.pControl[cyc] == 0 && this._host.pRun[cyc] > 0)
                  {
                     this._host.pRun[cyc] = 0;
                  }
               }
               for (this._host.count = 1; this._host.count <= 4; this._host.pAnimSeq[cyc][this._host.count] = this._host.animID[0] + 3 + (this._host.count - 1), ++this._host.count)
               {
               }
               if (this._host.w > 0 && this._host.weapHold[this._host.weapType[this._host.w]] == 2)
               {
                  for (this._host.count = 1; this._host.count <= 4; this._host.pAnimSeq[cyc][this._host.count] = this._host.animID[12] + 18 + (this._host.count - 1), ++this._host.count)
                  {
                  }
                  this._host.pRightSell[cyc] = 0;
               }
               this._host.pTransition[cyc] = Math.round(6 - this._host.speeder);
               this._host.s = Math.round(this._host.pTransition[cyc] * 0.75);
               if (this._host.pOldAnim[cyc] == -1 || this._host.pOldAnim[cyc] == 15)
               {
                  this._host.pWalkTim[cyc] = this._host.s;
                  this._host.pOldAnim[cyc] = 0;
               }
               this._host.speeder *= 2;
            }
            else
            {
               this._host.GetWalk(cyc);
               this._host.pTransition[cyc] = Math.round((3 - this._host.speeder) * 4);
               if (this._host.pTransition[cyc] < 4)
               {
                  this._host.pTransition[cyc] = 4;
               }
               this._host.s = Math.round(this._host.pTransition[cyc] * 0.75);
               if (this._host.pTransition[cyc] > 8)
               {
                  this._host.s = Math.round(this._host.pTransition[cyc] * 0.5);
               }
            }
            this._host.pTurnSpeed[cyc] = this._host.pTransition[cyc];
            if (this._host.pDizzy[cyc] > 0 || this._host.pBlind[cyc] > 0)
            {
               this._host.pTurnSpeed[cyc] *= 2;
            }
            else if (this._host.pControl[cyc] > 0 && this._host.pSwitchTim[cyc] >= 15)
            {
               this._host.pTurnSpeed[cyc] /= 2;
            }
            this._host.animTim = this._host.pWalkTim[cyc];
            if (this._host.animTim <= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][1];
            }
            if (this._host.animTim > this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][2];
            }
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][3];
            }
            if (this._host.animTim > this._host.s * 3 && this._host.animTim <= this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][4];
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.pWalkTim[cyc] = 0;
            }
            if (this._host.animTim == this._host.s * 2 || this._host.animTim == this._host.s * 4)
            {
               if (this._host.pRun[cyc] != 0)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               else
               {
                  this._host.StepSound(cyc, Math.random() / 4);
               }
            }
            this._host.pWalkTim[cyc] += 1;
            this._host.satisfied = 0;
            if (this._host.pControl[cyc] == 0)
            {
               this._host.tX = this._host.pGoalX[cyc];
               this._host.tZ = this._host.pGoalZ[cyc];
            }
            else
            {
               this._host.tX = this._host.pTX[cyc];
               this._host.tZ = this._host.pTZ[cyc];
            }
            if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.tX, this._host.tZ, this._host.pFollow[cyc]) && (this._host.pRun[cyc] == 0 || this._host.pControl[cyc] == 0 && this._host.pRun[cyc] >= 0))
            {
               this._host.satisfied = 1;
               this._host.pSatisfied[cyc] = 10;
               this._host.pRun[cyc] = 0;
            }
            else
            {
               this._host.pTravelA[cyc] = this._host.angle;
               this._host.pTravel[cyc] = this._host.speeder;
               this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            }
            if (this._host.pControl[cyc] > 0 && this._host.DirPressed(cyc) == 0 && this._host.pRun[cyc] == 0)
            {
               this._host.satisfied = 1;
            }
            if (this._host.satisfied > 0)
            {
               if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTA[cyc]) <= 25 || this._host.pDizzy[cyc] > 0 || this._host.pBlind[cyc] > 0)
               {
                  this._host.ChangeAnim(cyc, 0);
               }
            }
         }
         if (this._host.pAnim[cyc] == 11)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = Math.round(8 - this._host.pStat[cyc][4] / 20);
            this._host.s = this._host.pTransition[cyc] - 1;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 3;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 4;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 5;
            }
            if (this._host.animTim >= this._host.s * 2.5)
            {
               this._host.ChangeAnim(cyc, 0);
            }
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pA[cyc], this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 3);
            this._host.pTurnSpeed[cyc] = this._host.pTransition[cyc];
            this._host.pRunUp[cyc] += 2;
         }
         if (this._host.pAnim[cyc] == 12)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = Math.round(8 - this._host.pStat[cyc][4] / 20);
            this._host.s = this._host.pTransition[cyc] - 1;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 16;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 17;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 18;
            }
            if (this._host.animTim >= this._host.s * 2.5)
            {
               this._host.ChangeAnim(cyc, 0);
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pA[cyc] + 75, this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pA[cyc] + 75, this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 3);
            this._host.pTurnSpeed[cyc] = this._host.pTransition[cyc];
         }
         if (this._host.pAnim[cyc] == 13)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = Math.round(8 - this._host.pStat[cyc][4] / 20);
            this._host.s = this._host.pTransition[cyc] - 1;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 76;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 77;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 78;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.ChangeAnim(cyc, 0);
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pA[cyc], -this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pA[cyc], -this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 3);
            this._host.pTurnSpeed[cyc] = this._host.pTransition[cyc];
         }
         if (this._host.pAnim[cyc] == 14)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = Math.round(8 - this._host.pStat[cyc][4] / 20);
            this._host.s = this._host.pTransition[cyc] - 1;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 19;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 20;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 21;
            }
            if (this._host.animTim >= this._host.s * 2.5)
            {
               this._host.ChangeAnim(cyc, 0);
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pA[cyc] - 75, this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pA[cyc] - 75, this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 3);
            this._host.pTurnSpeed[cyc] = this._host.pTransition[cyc];
         }
         if (this._host.pAnim[cyc] >= 20 && this._host.pAnim[cyc] < 40)
         {
            this._host.ClimbingAnims(cyc);
         }
         if (this._host.pAnim[cyc] >= 40 && this._host.pAnim[cyc] < 50)
         {
            this._host.CageClimbingAnims(cyc);
         }
         // Ground-Crawl Reach-Out Lunge (anim 990) -> real paired Drop Toe Hold leg takedown (move 267)
         if (this._host.pAnim[cyc] == 990)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 4;
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 45;
            }
            if (this._host.animTim == 2)
            {
               this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.35);
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 107;
               for (var rTgt:int = 1; rTgt <= this._host.no_plays; rTgt++)
               {
                  if (rTgt != cyc && this._host.pActive[rTgt] > 0 && this._host.pTeam[rTgt] != this._host.pTeam[cyc] && this._host.pGrappling[rTgt] == 0 && this._host.pGrappler[rTgt] == 0)
                  {
                     if (this._host.GetSmartAI().canPerformGroundLegTakedown(cyc, rTgt))
                     {
                        // Stat-driven follow-up: High Skill -> Leg Submissions (454/462/463), High Agility -> Drop Toe Hold (267), Else -> Roll-Up Pin (270)
                        var reachMove:int = this._host.GetSmartAI().chooseGroundReachMove(cyc, -1);
                        this._host.pA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[rTgt], this._host.pZ[rTgt]);
                        this._host.pGrappling[cyc] = rTgt;
                        this._host.pGrappler[rTgt] = cyc;
                        this._host.ApplyLimbDamageByContact(rTgt, 1, 120, false);
                        this._host.ExecuteMove(cyc, rTgt, reachMove, 0);
                        return;
                     }
                  }
               }
            }
            // No forward sliding during ground reach (prevents movement-abuse on the mat)
            this._host.pTravel[cyc] = 0;
            if (this._host.animTim >= 9)
            {
               // Missed reach -> settle back onto the mat crawling
               this._host.ChangeAnim(cyc, 91);
            }
         }
         if (this._host.pAnim[cyc] == 50 || this._host.pAnim[cyc] == 51)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][1];
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][2];
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.animTim >= 8)
            {
               if (this._host.pOldAnim[cyc] >= 0 && this._host.pOldAnim[cyc] != 202)
               {
                  if (this._host.pAnim[cyc] == 50)
                  {
                     this._host.SellPain(cyc, 3);
                  }
                  else
                  {
                     this._host.SellPain(cyc, 2);
                  }
               }
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / 8;
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
         }
         if (this._host.pAnim[cyc] == 58)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.pAnimSeq[cyc][1] != this._host.animID[0] + 44)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[6] + 44;
               this._host.pAnimSeq[cyc][2] = this._host.animID[6] + 45;
            }
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][1];
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][2];
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim >= 8)
            {
               if (this._host.pAnimSeq[cyc][1] == this._host.animID[0] + 45 && this._host.Rnd(0, 1) == 0)
               {
                  this._host.pAnim[cyc] = 90;
                  this._host.pAnimTim[cyc] = 0;
                  this._host.pBreatheTim[cyc] = 0;
               }
               else
               {
                  this._host.ChangeAnim(cyc, 90);
               }
            }
         }
         if (this._host.pAnim[cyc] == 59)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.pAnimSeq[cyc][1] != this._host.animID[0] + 47)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[6] + 46;
               this._host.pAnimSeq[cyc][2] = this._host.animID[6] + 47;
            }
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][1];
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][2];
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim >= 8)
            {
               if (this._host.pAnimSeq[cyc][1] == this._host.animID[0] + 47 && this._host.Rnd(0, 1) == 0)
               {
                  this._host.pAnim[cyc] = 91;
                  this._host.pAnimTim[cyc] = 0;
                  this._host.pBreatheTim[cyc] = 0;
               }
               else
               {
                  this._host.ChangeAnim(cyc, 91);
               }
            }
         }
         if (this._host.pAnim[cyc] >= 600 && this._host.pAnim[cyc] < 700)
         {
            this._host.FallAnims(cyc);
         }
         if (this._host.pAnim[cyc] >= 700 && this._host.pAnim[cyc] < 800)
         {
            this._host.LandingAnims(cyc);
         }
         if (this._host.pAnim[cyc] >= 70 && this._host.pAnim[cyc] <= 99)
         {
            this._host.LyingStates(cyc);
         }
         if (this._host.pAnim[cyc] == 100)
         {
            this._host.v = this._host.pPinning[cyc];
            this._host.pExcusedPlays[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.pTransition[this._host.v] = this._host.pTransition[cyc];
            this._host.s = 5;
            if (this._host.pAnim[this._host.v] == 90)
            {
               this._host.pAnim[this._host.v] = 101;
               trace("Pinned at " + this._host.animTim);
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.StepSound(cyc, Math.random() / 2);
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.15);
            }
            if (this._host.pSell[cyc] == 1)
            {
               this._host.SyncPin(cyc, this._host.v, 0, 0, 0, this._host.s - 1);
               this._host.pAnimSeq[cyc][1] = this._host.animID[16] + 427;
               this._host.pAnimSeq[cyc][2] = this._host.animID[16] + 428;
            }
            if (this._host.pSell[cyc] == 2)
            {
               this._host.SyncPin(cyc, this._host.v, 0, 0, 0, this._host.s - 1);
               this._host.pAnimSeq[cyc][1] = this._host.animID[16] + 427;
               this._host.pAnimSeq[cyc][2] = this._host.animID[16] + 428;
            }
            if (this._host.pSell[cyc] == 4)
            {
               this._host.SyncPin(cyc, this._host.v, 0, 0, 0, this._host.s - 1);
               this._host.pAnimSeq[cyc][1] = this._host.animID[16] + 427;
               this._host.pAnimSeq[cyc][2] = this._host.animID[16] + 428;
            }
            if (this._host.pSell[cyc] <= 4 && this._host.pAnimSeq[this._host.v][1] != this._host.animID[17] + 427)
            {
               this._host.pAnimSeq[this._host.v][1] = this._host.animID[17] + 427;
               this._host.pAnimSeq[this._host.v][2] = this._host.animID[17] + 428;
            }
            if (this._host.pSell[cyc] == 12)
            {
               this._host.SyncPin(cyc, this._host.v, 215, 11, 90, this._host.s - 1);
               this._host.pAnimSeq[cyc][1] = this._host.animID[8] + 62;
               this._host.pAnimSeq[cyc][2] = this._host.animID[8] + 61;
               this._host.pAnimSeq[this._host.v][1] = this._host.animID[8] + 60;
               this._host.pAnimSeq[this._host.v][2] = this._host.animID[8] + 59;
               this._host.pLeftSell[cyc] = 0;
            }
            if (this._host.pSell[cyc] == 14)
            {
               this._host.SyncPin(cyc, this._host.v, 120, 12, 265, this._host.s - 1);
               this._host.pAnimSeq[cyc][1] = this._host.animID[8] + 63;
               this._host.pAnimSeq[cyc][2] = this._host.animID[8] + 64;
               this._host.pAnimSeq[this._host.v][1] = this._host.animID[8] + 60;
               this._host.pAnimSeq[this._host.v][2] = this._host.animID[8] + 59;
               this._host.pRightSell[cyc] = 0;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 56;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][1];
               if (this._host.pAnim[this._host.v] != 101)
               {
                  if (this._host.pSell[cyc] == 12)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[8] + 87;
                  }
                  if (this._host.pSell[cyc] == 14)
                  {
                     this._host.pLimbFrame[cyc][8] = this._host.animID[11] + 20;
                     this._host.pLimbTransition[cyc][8] = this._host.pTransition[cyc];
                  }
               }
            }
            if (this._host.animTim == this._host.s + 1)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.pTransition[cyc] = this._host.pBreathe[cyc];
               if (this._host.pBreatheTim[cyc] <= this._host.pTransition[cyc] / 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][1];
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][2];
               }
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.abort = this._host.ReleasePin(cyc, this._host.v);
               if (this._host.abort != 0)
               {
                  if (this._host.abort < 0)
                  {
                     this._host.randy = this._host.Rnd(0, 3);
                     if (this._host.randy <= 1 && this._host.pDT[cyc] <= 0 && this._host.pReaction[cyc] == 0)
                     {
                        this._host.pReaction[cyc] = this._host.GetTaunt(this._host.tauntDisappoint);
                     }
                  }
                  if (this._host.abort < 0 && this._host.Rnd(0, 2) == 0)
                  {
                     this._host.ChangeAnim(cyc, 104);
                  }
                  else
                  {
                     this._host.ChangeAnim(cyc, this._host.Rnd(102, 103));
                  }
                  if (this._host.abort > 0)
                  {
                     this._host.ChangeAnim(this._host.v, 90);
                     this._host.pAnimTim[this._host.v] = 10;
                  }
               }
            }
         }
         if (this._host.pAnim[cyc] == 101)
         {
            this._host.v = this._host.pPinner[cyc];
            this._host.pTransition[cyc] = this._host.pBreathe[cyc] * 2;
            if (this._host.pBreatheTim[cyc] <= this._host.pBreathe[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][1];
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][2];
            }
            if (this._host.v == 0)
            {
               this._host.SellBackFall(cyc);
               this._host.pTravelA[cyc] = this._host.pA[this._host.v];
               this._host.pTravel[cyc] = 0;
               if (this._host.pControl[cyc] > 0 && this._host.padTaunt[this._host.pGamepad[cyc]] > 0)
               {
                  this._host.ChangeAnim(cyc, 83);
               }
               if (this._host.pControl[cyc] == 0 && this._host.Rnd(0, 100) == 0)
               {
                  this._host.ChangeAnim(cyc, 83);
               }
            }
         }
         if (this._host.pAnim[cyc] == 102)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pAnimFrame[cyc] = this._host.animID[8] + 56;
            this._host.pTransition[cyc] = 10;
            if (this._host.animTim == 1)
            {
               this._host.pBounceTY[cyc] = 1;
               this._host.pOffsetTY[cyc] += 1;
            }
            if (this._host.animTim >= 5)
            {
               if (this._host.pDT[cyc] > this._host.optCrawlTim / 2)
               {
                  this._host.ChangeAnim(cyc, 93);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 96);
               }
            }
         }
         if (this._host.pAnim[cyc] == 103)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 67;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 7)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 82;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 8)
            {
               if (this._host.pDT[cyc] > this._host.optCrawlTim / 2)
               {
                  this._host.ChangeAnim(cyc, 93);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 95);
               }
            }
         }
         if (this._host.pAnim[cyc] == 104)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 67;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 7)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 82;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 8 && this._host.animTim <= 17)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 68;
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.animTim >= 18 && this._host.animTim <= 27)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 69;
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.animTim >= 28 && this._host.animTim <= 37)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 81;
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.animTim >= 38)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 82;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 42)
            {
               if (this._host.pDT[cyc] > this._host.optCrawlTim / 2)
               {
                  this._host.ChangeAnim(cyc, 93);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 95);
               }
            }
         }
         if (this._host.pAnim[cyc] == 109 || this._host.pAnim[cyc] == 110)
         {
            this._host.v = this._host.pRefVictim[cyc];
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.pAnim[cyc] == 110)
            {
               if (this._host.Rnd(0, 30) <= 1 || this._host.animTim < 5)
               {
                  do
                  {
                     this._host.newbie = this._host.animID[8] + this._host.Rnd(70, 74);
                  }
                  while (this._host.newbie == this._host.pSell[cyc] || this._host.animTim < 5 && this._host.newbie == this._host.animID[8] + 70);

                  this._host.pSell[cyc] = this._host.newbie;
               }
               if (this._host.animTim == -1)
               {
                  this._host.StepSound(cyc, Math.random() / 4);
                  this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.15);
               }
               if (this._host.animTim <= -4)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 28;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= -3 && this._host.animTim <= -1)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 31;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 0 && this._host.animTim <= 4)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[8] + 70;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim >= 5)
               {
                  this._host.pAnimFrame[cyc] = this._host.pSell[cyc];
                  this._host.pTransition[cyc] = 40;
               }
            }
            if (this._host.pAnim[cyc] == 109)
            {
               if (this._host.animTim == -1)
               {
                  this._host.StepSound(cyc, Math.random() / 4);
                  this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.15);
               }
               if (this._host.animTim <= -4)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 31;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= -3 && this._host.animTim <= -1)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 28;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 0)
               {
                  this._host.randy = this._host.Rnd(0, 50);
                  if (this._host.randy <= 1 || this._host.animTim <= 1)
                  {
                     this._host.pSell[cyc] = this._host.animID[10] + this._host.Rnd(9, 10);
                  }
                  if (this._host.pBreatheTim[cyc] <= this._host.pBreathe[cyc] / 2)
                  {
                     this._host.pSell[cyc] = this._host.animID[10] + 9;
                  }
                  else
                  {
                     this._host.pSell[cyc] = this._host.animID[10] + 10;
                  }
                  this._host.pAnimFrame[cyc] = this._host.pSell[cyc];
                  this._host.pTransition[cyc] = this._host.pBreathe[cyc];
               }
            }
            if (this._host.animTim >= 5 || this._host.pOldAnim[cyc] >= 111 && this._host.pOldAnim[cyc] <= 113)
            {
               this._host.pTurnSpeed[cyc] = 20;
               duty = this._host.RefViable(this._host.v);
               declare = 0;
               this._host.pCountTim[cyc] = this._host.pCountTim[cyc] - 1;
               if (duty == 1)
               {
                  if (this._host.pControl[cyc] == 0 && this._host.pCountTim[cyc] <= 0 || this._host.pControl[cyc] > 0 && this._host.pPin[cyc] > 0)
                  {
                     this._host.ChangeAnim(cyc, 111);
                     this._host.pCountTim[cyc] = this._host.Rnd(6, 12);
                     if (this._host.FindCorruption(cyc, this._host.v, this._host.pRefAward[cyc]))
                     {
                        this._host.pCountTim[cyc] /= 2;
                     }
                     if (this._host.FindCorruption(cyc, this._host.pRefAward[cyc], this._host.v))
                     {
                        this._host.pCountTim[cyc] *= 2;
                     }
                  }
               }
               if (this._host.matchRules >= 2 && (duty == 1 || duty == 2))
               {
                  if (this._host.animTim >= 7 || this._host.pAnim[cyc] == 111)
                  {
                     if (this._host.FindCorruption(cyc, this._host.v, this._host.pRefAward[cyc]) == 0)
                     {
                        if (Boolean(this._host.TouchingRopes(this._host.pRefAward[cyc])) || Boolean(this._host.TouchingRopes(this._host.v)))
                        {
                           this._host.ProduceSound(this._host.sRopeBreak, this._host.pX[cyc], this._host.pZ[cyc], 0.75);
                           this._host.Pop(this._host.v, -1, 1);
                           this._host.entScore += this._host.pPop[this._host.v];
                           this._host.PostMessage("Rope Break!");
                           this._host.comTim = 50;
                           this._host.pFoc[cyc] = this._host.pRefAward[cyc];
                           this._host.pAgenda[cyc] = 1;
                           this._host.pAnger[cyc] = 30;
                           declare = -1;
                           this._host.pReaction[cyc] = this._host.GetTaunt(this._host.tauntReferee);
                           if (duty == 1)
                           {
                              this._host.pAnimTim[this._host.pRefAward[cyc]] = 9990;
                           }
                           if (duty == 2)
                           {
                              this._host.pStretchTim[this._host.v] = 9990;
                           }
                        }
                     }
                  }
               }
               if (duty >= 11 && duty <= 14 && this._host.animTim >= 15 && declare == 0)
               {
                  this._host.matchWinStyle = duty - 10;
                  declare = 1;
               }
               if (duty <= 0 || duty == 5 || duty == 3 && this._host.matchKOs == 2)
               {
                  declare = -1;
                  this._host.pChecked[this._host.v] = 0;
               }
               if (this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]) > 40)
               {
                  declare = -1;
                  this._host.pChecked[this._host.v] = 0;
               }
               if (this._host.pControl[cyc] > 0 && this._host.pGrapple[cyc] > 0)
               {
                  declare = -1;
                  this._host.pChecked[this._host.v] = 0;
               }
               if (declare < 0)
               {
                  if (this._host.pAnim[cyc] == 109)
                  {
                     this._host.ChangeAnim(cyc, 0);
                     this._host.pAnimTim[cyc] = -5;
                  }
                  else if (this._host.pDT[cyc] > this._host.optCrawlTim || this._host.pHP[cyc] <= 0)
                  {
                     this._host.ChangeAnim(cyc, 78);
                  }
                  else
                  {
                     this._host.ChangeAnim(cyc, 95);
                  }
                  this._host.pRefVictim[cyc] = 0;
                  this._host.pAgenda[cyc] = 0;
                  this._host.pOldAgenda[cyc] = -1;
                  this._host.pReaction[cyc] = this._host.GetTaunt(this._host.tauntReferee);
               }
               if (declare > 0)
               {
                  if (this._host.pAnim[cyc] == 109)
                  {
                     this._host.ChangeAnim(cyc, 115);
                  }
                  else
                  {
                     this._host.ChangeAnim(cyc, 114);
                  }
                  this._host.pSell[cyc] = 0;
               }
            }
         }
         if (this._host.pAnim[cyc] == 111)
         {
            this._host.v = this._host.pRefVictim[cyc];
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim == 1)
            {
               this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.1);
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 75;
               this._host.pTransition[cyc] = 10;
               this._host.pCountTim[cyc] = this._host.pCountTim[cyc] - 1;
               if (this._host.animTim >= 5)
               {
                  if (this._host.pControl[cyc] == 0 && this._host.pCountTim[cyc] <= 0)
                  {
                     this._host.pAnimTim[cyc] = 100;
                  }
                  if (this._host.pControl[cyc] > 0 && this._host.pPin[cyc] == 0)
                  {
                     this._host.pAnimTim[cyc] = 100;
                  }
               }
               if (this._host.animTim == 16)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.entScore += this._host.pPop[cyc];
               }
            }
            else
            {
               if (this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[8] + 76;
                  this._host.pTransition[cyc] = 3;
               }
               if (this._host.animTim == 102)
               {
                  this._host.pPinCount[this._host.v] += 1;
                  this._host.StepSound(cyc, 0.75);
                  this._host.ProduceSound(this._host.sLowImpact[this._host.Rnd(1, 2)], this._host.pX[cyc], this._host.pZ[cyc], 0.25);
                  this._host.ProduceSound(this._host.sCount[this._host.pPinCount[this._host.v]], this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.Pop(this._host.pRefAward[cyc], 4, 0.35 + 0.35 * this._host.pPinCount[this._host.v]);
                  this._host.entScore += this._host.pPop[cyc];
                  this._host.CauseChaos(100);
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[8] + 77;
                  this._host.pTransition[cyc] = 3;
               }
               if (this._host.animTim >= 106)
               {
                  if (this._host.pPinCount[this._host.v] >= 3)
                  {
                     this._host.matchWinStyle = 1;
                     this._host.ChangeAnim(cyc, 114);
                  }
                  else
                  {
                     this._host.ChangeAnim(cyc, 110);
                     this._host.pCountTim[cyc] = this._host.Rnd(6, 12);
                     if (this._host.FindCorruption(cyc, this._host.v, this._host.pRefAward[cyc]))
                     {
                        this._host.pCountTim[cyc] /= 2;
                     }
                     if (this._host.FindCorruption(cyc, this._host.pRefAward[cyc], this._host.v))
                     {
                        this._host.pCountTim[cyc] *= 2;
                     }
                  }
               }
            }
            if (this._host.animTim < 102 && this._host.pPinner[this._host.v] == 0)
            {
               this._host.ChangeAnim(cyc, 110);
            }
            this._host.pRightSell[cyc] = 0;
         }
         if (this._host.pAnim[cyc] == 112 || this._host.pAnim[cyc] == 113)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.pAnim[cyc] == 113)
            {
               this._host.startFrame = this._host.animID[3] + 43;
            }
            else
            {
               this._host.startFrame = this._host.animID[3] + 38;
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.startFrame;
               this._host.pTransition[cyc] = 10;
               if (this._host.animTim >= 5)
               {
                  if (this._host.pControl[cyc] > 0 && this._host.pPin[cyc] == 0 || this._host.pControl[cyc] == 0)
                  {
                     this._host.pAnimTim[cyc] = 100;
                  }
               }
            }
            else
            {
               if (this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.startFrame + 1;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 102)
               {
                  leader = 0;
                  this._host.hi = 0;
                  for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
                  {
                     this._host.viable = this._host.RefViable(this._host.v);
                     if (this._host.viable == 5 || this._host.viable == 3 && this._host.matchKOs == 2 || this._host.pOutCount[this._host.v] >= 10)
                     {
                        if (this._host.pGrappler[this._host.v] == 0 || this._host.pOutCount[this._host.v] <= 5)
                        {
                           this._host.pOutCount[this._host.v] += 1;
                           if (this._host.pOutCount[this._host.v] > 10)
                           {
                              this._host.pOutCount[this._host.v] = 10;
                           }
                           if (this._host.pOutCount[this._host.v] > this._host.hi)
                           {
                              this._host.hi = this._host.pOutCount[this._host.v];
                              leader = this._host.v;
                           }
                           if (this._host.viable == 3 && this._host.matchKOs == 2)
                           {
                              this._host.entScore += this._host.pPop[this._host.v] / 4 * (this._host.pOutCount[this._host.v] / 2);
                           }
                           trace(this._host.charName[this._host.pChar[this._host.v]] + " is at a count of " + this._host.pOutCount[this._host.v]);
                        }
                     }
                  }
                  if (leader > 0)
                  {
                     this._host.ProduceSound(this._host.sCount[this._host.pOutCount[leader]], this._host.pX[cyc], this._host.pZ[cyc], 1);
                     if (this._host.viable != 3 || this._host.matchKOs <= 1)
                     {
                        this._host.entScore += this._host.pOutCount[leader] * 10;
                     }
                     if (this._host.pOutCount[leader] >= 8)
                     {
                        this._host.Pop(leader, -1, 1);
                     }
                  }
                  if (leader == 0)
                  {
                     this._host.ChangeAnim(cyc, 0);
                     this._host.pAnimTim[cyc] = -5;
                     this._host.matchCounter = 0;
                     this._host.pAgenda[cyc] = 0;
                     this._host.pOldAgenda[cyc] = -1;
                  }
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.startFrame + 2;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[1] + 63;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim >= 113)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pCountTim[cyc] = 0;
                  this._host.matchCounter = 0;
                  for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
                  {
                     this._host.viable = this._host.RefViable(this._host.v);
                     if (this._host.viable == 13)
                     {
                        this._host.matchWinStyle = 3;
                        this._host.pRefAward[cyc] = 0;
                        this._host.pRefVictim[cyc] = this._host.v;
                        this._host.ChangeAnim(cyc, 115);
                     }
                     if (this._host.viable == 15)
                     {
                        if (this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
                        {
                           this._host.matchWinStyle = 6;
                        }
                        else
                        {
                           this._host.matchWinStyle = 5;
                        }
                        this._host.pRefAward[cyc] = 0;
                        this._host.pRefVictim[cyc] = this._host.v;
                        this._host.ChangeAnim(cyc, 115);
                     }
                  }
               }
            }
            this._host.pRightSell[cyc] = 0;
         }
         if (this._host.pAnim[cyc] == 114)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 31;
               this._host.pTransition[cyc] = 10;
               this._host.pOffsetTY[cyc] += 1;
            }
            if (this._host.animTim >= 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 28;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 4)
            {
               this._host.DeclareFall(this._host.pRefAward[cyc], this._host.pRefVictim[cyc]);
            }
            if (this._host.animTim >= 9)
            {
               this._host.ChangeAnim(cyc, 96);
            }
            if (this._host.animTim == 5)
            {
               this._host.TriggerTaunt(cyc, -11);
            }
         }
         if (this._host.pAnim[cyc] == 115)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = this._host.pBreathe[cyc];
            if (this._host.pBreatheTim[cyc] <= this._host.pTransition[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 63;
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 62;
            }
            if (this._host.animTim == 4)
            {
               this._host.DeclareFall(this._host.pRefAward[cyc], this._host.pRefVictim[cyc]);
            }
            if (this._host.animTim >= 4)
            {
               this._host.ChangeAnim(cyc, 0);
            }
            if (this._host.animTim == 1)
            {
               this._host.TriggerTaunt(cyc, -11);
            }
         }
         if (this._host.pAnim[cyc] >= 130 && this._host.pAnim[cyc] < 140)
         {
            this._host.TrainingAnims(cyc);
         }
         if (this._host.pAnim[cyc] >= 140 && this._host.pAnim[cyc] < 150)
         {
            this._host.ItemInteraction(cyc);
         }
         if (this._host.pAnim[cyc] >= 150 && this._host.pAnim[cyc] < 160)
         {
            this._host.WeaponInteraction(cyc);
         }
         if (this._host.pAnim[cyc] > 1000 && this._host.pAnim[cyc] < 1200)
         {
            this._host.AttackAnims(cyc);
         }
         if (this._host.pAnim[cyc] > 1200 && this._host.pAnim[cyc] < 1300)
         {
            this._host.CrushAnims(cyc);
         }
         if (this._host.pAnim[cyc] >= 1300 && this._host.pAnim[cyc] < 1400)
         {
            this._host.FlyingAnims(cyc);
         }
         if (this._host.pAnim[cyc] >= 200 && this._host.pAnim[cyc] < 300 || this._host.pAnim[cyc] >= 910 && this._host.pAnim[cyc] < 1000 || this._host.pAnim[cyc] >= 3000 && this._host.pAnim[cyc] < 9000)
         {
            this._host.FrontMoves(cyc);
         }
         if (this._host.pAnim[cyc] >= 300 && this._host.pAnim[cyc] < 400)
         {
            this._host.BackMoves(cyc);
         }
         if (this._host.pAnim[cyc] >= 400 && this._host.pAnim[cyc] < 500)
         {
            this._host.GroundMoves(cyc);
         }
         if (this._host.pAnim[cyc] >= 500 && this._host.pAnim[cyc] < 600)
         {
            this._host.CornerMoves(cyc);
         }
         if (this._host.pAnim[cyc] >= 800 && this._host.pAnim[cyc] < 900)
         {
            this._host.MMAMoves(cyc);
         }
         if (this._host.pAnim[cyc] >= 900 && this._host.pAnim[cyc] < 910)
         {
            this._host.TeamMoves(cyc);
         }
         if (this._host.screen == 70)
         {
            nude = 0;
            if (this._host.gamMode == 1 && this._host.negTopic == 42 && cyc == this._host.matchPlayer)
            {
               nude = 1;
            }
            if (this._host.gamMode == 1 && this._host.negTopic == 43 && cyc == this._host.negVisitor)
            {
               nude = 1;
            }
            if (this._host.gamMode == 2 && this._host.negTopic == 35 && cyc == this._host.negVisitor)
            {
               nude = 1;
            }
            if (nude > 0)
            {
               this._host.pLimbFrame[cyc][2] = this._host.animID[0] + 49;
               this._host.pLimbTransition[cyc][2] = this._host.pTransition[cyc];
            }
         }
         if (this._host.pTaunt[cyc] == 1)
         {
            this._host.pOldFrame[cyc] = -1;
         }
         this._host.pTaunt[cyc] = this._host.pTaunt[cyc] - 1;
         this._host.viable = this._host.TauntViable(cyc);
         if (this._host.pTaunt[cyc] > 0)
         {
            if (this._host.viable > 0)
            {
               this._host.pTauntTim[cyc] += 1;
               this._host.animTim = this._host.pTauntTim[cyc];
               this._host.anim = this._host.pTauntAnim[cyc];
               if (this._host.pTauntAnim[cyc] < 0)
               {
                  this._host.v = Math.abs(this._host.pTauntAnim[cyc]);
                  this._host.s = this._host.TranslateTransition(this._host.tauntSpeed[this._host.v]);
                  for (this._host.count = 0; this._host.count < this._host.tauntSeq[this._host.v].length; ++this._host.count)
                  {
                     if (this._host.animTim > this._host.s * this._host.count && this._host.animTim <= this._host.s * (this._host.count + 1))
                     {
                        this._host.anim = this._host.tauntSeq[this._host.v][this._host.count];
                     }
                     if (this._host.v == 2 || this._host.v == 10)
                     {
                        if (this._host.animTim == 6)
                        {
                           this._host.ProduceSound(this._host.sHighImpact[this._host.Rnd(1, 2)], this._host.pX[cyc], this._host.pZ[cyc], 0.25);
                        }
                     }
                     if (this._host.v == 4 && this._host.viable == 1)
                     {
                        if (this._host.animTim == this._host.s * (this._host.count + 1))
                        {
                           this._host.StepSound(cyc, Math.random() / 4);
                        }
                     }
                     if (this._host.v == 30)
                     {
                        if (this._host.animTim == 8 || this._host.animTim == 20)
                        {
                           this._host.ProduceSound(this._host.sHighImpact[this._host.Rnd(1, 2)], this._host.pX[cyc], this._host.pZ[cyc], 0.25);
                        }
                     }
                     if (this._host.v == 55)
                     {
                        if (this._host.animTim == this._host.s * (this._host.count + 1))
                        {
                           this._host.ProduceSound(this._host.sLowImpact[this._host.Rnd(1, 2)], this._host.pX[cyc], this._host.pZ[cyc], 0.1);
                        }
                     }
                  }
                  if (this._host.animTim >= this._host.s * this._host.tauntSeq[this._host.v].length)
                  {
                     this._host.pTauntTim[cyc] = 0;
                     if (this._host.tauntLoop[this._host.v] == 0)
                     {
                        this._host.pTaunt[cyc] = 0;
                     }
                  }
               }
               this._host.limb = 1;
               a = int(this._host.pTauntAnim[cyc]);
               if (this._host.viable > 1 || a > 0 && a != this._host.animID[4] + 62 && a != this._host.animID[7] + 2 && a != this._host.animID[7] + 4 && a != this._host.animID[11] + 50 && a != this._host.animID[11] + 89)
               {
                  this._host.limb = 2;
                  if (a == -1 || a == -12 || a == -13 || a == -14 || a == -19 || a == -24 || a == -28 || a == -31 || a == -34 || a == -36 || a == -37 || a == -38 || a == -40 || a == -46 || a == -52 || a == -53 || a == -54 || a == -62)
                  {
                     this._host.limb = 8;
                  }
                  if (a == this._host.animID[8] + 26 || a == this._host.animID[7] + 2 || a == this._host.animID[7] + 6 || a == this._host.animID[7] + 16 || a == this._host.animID[11] + 73 || a == this._host.animID[11] + 74 || a == this._host.animID[11] + 76)
                  {
                     this._host.limb = 8;
                  }
                  if (a == -3 || a == -21 || a == -23 || a == -26 || a == -57 || a == -64)
                  {
                     this._host.limb = 11;
                  }
                  if (a == this._host.animID[4] + 39 || a == this._host.animID[4] + 43 || a == this._host.animID[11] + 89)
                  {
                     this._host.limb = 11;
                  }
               }
               if (this._host.limb > 1)
               {
                  if (this._host.limb == 2 && (this._host.pAnimFrame[cyc] == this._host.animID[4] + 48 || this._host.pAnimFrame[cyc] == this._host.animID[4] + 49))
                  {
                     trace("Only applying taunt to arms");
                     this._host.ApplyTauntToLimb(cyc, 8, this._host.anim, this._host.tauntSpeed[this._host.v]);
                     this._host.ApplyTauntToLimb(cyc, 11, this._host.anim, this._host.tauntSpeed[this._host.v]);
                  }
                  else
                  {
                     this._host.ApplyTauntToLimb(cyc, this._host.limb, this._host.anim, this._host.tauntSpeed[this._host.v]);
                  }
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.anim;
                  if (this._host.pTauntAnim[cyc] < 0)
                  {
                     this._host.pTransition[cyc] = this._host.tauntSpeed[this._host.v];
                  }
                  else
                  {
                     this._host.pTransition[cyc] = 10;
                  }
               }
               this._host.w = this._host.pHolding[cyc];
               if (this._host.w > 0 && this._host.weapType[this._host.w] == 4 && this._host.matchState != 0)
               {
                  this._host.limb = 8;
                  this._host.pLimbFrame[cyc][this._host.limb] = this._host.animID[10] + 11;
                  this._host.pLimbTransition[cyc][this._host.limb] = 10;
               }
               if (this._host.matchState > 0 && this._host.matchPromo == 0 && Boolean(this._host.LegalMan(cyc)))
               {
                  if (this._host.pTauntTim[cyc] == 5 && this._host.screen == 50)
                  {
                     this._host.Pop(cyc, -1, 0);
                     this._host.entScore += this._host.pPop[cyc] / 5;
                  }
                  this._host.pHeat[cyc] += this._host.Rnd(0, 1);
                  if (this._host.pFoc[cyc] > 0 && this._host.pTeam[this._host.pFoc[cyc]] != this._host.pTeam[cyc])
                  {
                     this._host.pHeat[this._host.pFoc[cyc]] -= this._host.Rnd(0, 1);
                  }
               }
               this._host.pSpeaking[cyc] = 1;
            }
            else
            {
               this._host.pTaunt[cyc] = 0;
            }
         }
         else
         {
            this._host.pTauntTim[cyc] = 0;
         }
         if (this._host.pInjured[cyc] > 0 && this._host.pInjured[cyc] < 10 && this._host.pSellTim[cyc] <= 0)
         {
            if (this._host.pInjured[cyc] == 1)
            {
               this._host.anim = this._host.animID[11] + 87;
            }
            if (this._host.pInjured[cyc] == 2)
            {
               this._host.anim = this._host.animID[0] + 42;
            }
            if (this._host.pInjured[cyc] == 3)
            {
               this._host.anim = this._host.animID[0] + 43;
            }
            if (this._host.pInjured[cyc] == 4)
            {
               this._host.anim = this._host.animID[0] + 44;
            }
            if (this._host.pInjured[cyc] == 5)
            {
               this._host.anim = this._host.animID[2] + 84;
            }
            if (this._host.pInjured[cyc] == 6)
            {
               this._host.anim = this._host.animID[0] + 40;
            }
            if (this._host.pInjured[cyc] == 7)
            {
               this._host.anim = this._host.animID[0] + 41;
            }
            if (this._host.pInjured[cyc] == 8)
            {
               this._host.anim = this._host.animID[0] + 49;
            }
            if (this._host.pRightSell[cyc] != this._host.anim && this._host.pLeftSell[cyc] != this._host.anim)
            {
               if (this._host.Rnd(0, 1) == 0 && this._host.pHolding[cyc] == 0)
               {
                  this._host.pRightSell[cyc] = this._host.anim;
                  this._host.pLeftSell[cyc] = 0;
               }
               else
               {
                  this._host.pLeftSell[cyc] = this._host.anim;
                  this._host.pRightSell[cyc] = 0;
               }
            }
            this._host.pSellTim[cyc] = 10;
         }
         if (this._host.pSellTim[cyc] > 0)
         {
            if (this._host.pRightSell[cyc] > 0)
            {
               if (this._host.SellViable(cyc, 1))
               {
                  this._host.limb = 8;
                  this._host.pLimbFrame[cyc][this._host.limb] = this._host.pRightSell[cyc];
                  this._host.pLimbTransition[cyc][this._host.limb] = 5;
               }
            }
            if (this._host.pLeftSell[cyc] > 0)
            {
               if (this._host.SellViable(cyc, -1))
               {
                  this._host.limb = 11;
                  this._host.pLimbFrame[cyc][this._host.limb] = this._host.pLeftSell[cyc];
                  this._host.pLimbTransition[cyc][this._host.limb] = 5;
               }
            }
            this._host.pSellTim[cyc] = this._host.pSellTim[cyc] - 1;
         }
         if (this._host.pBlind[cyc] > 0)
         {
            if (this._host.pAnim[cyc] == 25 || this._host.pAnim[cyc] == 28 || this._host.pAnim[cyc] == 96 || this._host.pAnim[cyc] == 97)
            {
               if (this._host.pBreatheTim[cyc] <= this._host.pTransition[cyc] / 2)
               {
                  this._host.anim = this._host.animID[9] + 74;
               }
               else
               {
                  this._host.anim = this._host.animID[9] + 73;
               }
               this._host.pLimbFrame[cyc][3] = this._host.anim;
               this._host.pLimbTransition[cyc][3] = this._host.pTransition[cyc] / 2;
               this._host.pLimbFrame[cyc][8] = this._host.anim;
               this._host.pLimbTransition[cyc][8] = this._host.pTransition[cyc] / 2;
               this._host.pLimbFrame[cyc][11] = this._host.anim;
               this._host.pLimbTransition[cyc][11] = this._host.pTransition[cyc] / 2;
            }
         }
         if (this._host.optModels > 0 && this._host.pAnim[cyc] >= 0 && this._host.pAnim[cyc] < 20 && this._host.pTaunt[cyc] <= 0 && this._host.pCarrying[cyc] == 0)
         {
            this._host.w = this._host.pHolding[cyc];
            if (this._host.w > 0 && this._host.weapHold[this._host.weapType[this._host.w]] > 0 && this._host.weapHold[this._host.weapType[this._host.w]] != 2)
            {
               this._host.limb = 10;
               this._host.pLimbFrame[cyc][this._host.limb] = this._host.animID[6] + 98;
               this._host.pLimbTransition[cyc][this._host.limb] = this._host.pTransition[cyc];
            }
         }
         if (this._host.matchPromo != 0 && this._host.pSpeaking[cyc] > 0 && cyc == this._host.promoFoc)
         {
            if (this._host.TauntViable(cyc) > 0)
            {
               this._host.anim = this._host.pAnimFrame[cyc];
               if (this._host.anim != this._host.animID[4] + 48 && this._host.anim != this._host.animID[4] + 49 && this._host.anim != this._host.animID[4] + 75 && this._host.anim != this._host.animID[4] + 76 && this._host.anim != this._host.animID[4] + 77 && this._host.anim != this._host.animID[4] + 78)
               {
                  if (this._host.pHeadTim[cyc] > this._host.s * 5)
                  {
                     this._host.pHeadTim[cyc] = 0;
                  }
                  this._host.pHeadTim[cyc] += 1;
                  this._host.pLimbTransition[cyc][3] = 10;
                  this._host.s = 5;
                  this._host.animTim = this._host.pHeadTim[cyc];
                  if (this._host.animTim <= this._host.s)
                  {
                     this._host.pLimbFrame[cyc][3] = this._host.animID[10] + 11;
                  }
                  if (this._host.animTim > this._host.s && this._host.animTim <= this._host.s * 2)
                  {
                     this._host.pLimbFrame[cyc][3] = this._host.animID[10] + 12;
                  }
                  if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 3)
                  {
                     this._host.pLimbFrame[cyc][3] = this._host.animID[10] + 13;
                  }
                  if (this._host.animTim > this._host.s * 3 && this._host.animTim <= this._host.s * 4)
                  {
                     this._host.pLimbFrame[cyc][3] = this._host.animID[10] + 14;
                  }
                  if (this._host.animTim > this._host.s * 4 && this._host.animTim <= this._host.s * 5)
                  {
                     this._host.pLimbFrame[cyc][3] = this._host.animID[10] + 15;
                  }
                  this._host.w = this._host.pHolding[cyc];
                  if (this._host.w > 0 && this._host.weapType[this._host.w] == 4)
                  {
                     this._host.limb = 8;
                     this._host.pLimbFrame[cyc][this._host.limb] = this._host.animID[10] + 11;
                     this._host.pLimbTransition[cyc][this._host.limb] = 10;
                  }
               }
            }
         }
         this._host.pAnimTim[cyc] += 1;
      }

      public function ChangeAnim(cyc:int, anim:int):void
      {
         var plat:int = 0;
         this._host.pOldAnim[cyc] = this._host.pAnim[cyc];
         this._host.pAnim[cyc] = anim;
         this._host.pAnimTim[cyc] = 0;
         if (anim >= 1210 && anim < 1400 || anim == 1019 || anim >= 1036 && anim <= 1039 || anim >= 1042 && anim <= 1045 || anim >= 1110 && anim <= 1113 || anim == 1120 || anim == 1122)
         {
            this._host.pStance[cyc] = 4;
         }
         else if (anim >= 1000 && anim < 1200 && anim != 1035 && anim != 1050)
         {
            if (this._host.Rnd(0, 3) == 0)
            {
               this._host.pStance[cyc] = 3;
            }
         }
         if (anim == 200 || anim == 400 || anim == 1301)
         {
            this._host.pStance[cyc] = 2;
         }
         if (anim == 90 || anim == 91)
         {
            this._host.ChangePose(cyc, anim);
         }
         if (anim == 78 || anim == 79 && this._host.pAnimFrame[cyc] == this._host.animID[2] + 23 || anim == 80 || anim == 90 || anim == 91 || anim == 93)
         {
            if (this._host.arenaCage == 0 && this._host.pPinner[cyc] == 0 && this._host.pGrappler[cyc] == 0)
            {
               plat = int(this._host.pPlatform[cyc]);
               if (this._host.no_ropes == 0 && plat == 0 && this._host.pGround[cyc] == this._host.ringGround)
               {
                  if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -30) == 0 && this._host.Rnd(0, 3) == 0)
                  {
                     plat = this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc]);
                  }
               }
               if (this._host.ringShape == 4)
               {
                  if (plat == 2 || plat == 8 || Boolean(this._host.BetweenRings(this._host.pX[cyc], this._host.pZ[cyc])))
                  {
                     plat = 0;
                     trace("Negating channel fall");
                  }
               }
               if (plat >= 1 && plat <= 8 && this._host.Rnd(0, 2) == 0)
               {
                  if (this._host.AngleDistance(this._host.pA[cyc], this._host.ropeA[plat] - 90) <= 60)
                  {
                     if (anim == 90 || anim == 80)
                     {
                        this._host.pPlatform[cyc] = plat;
                        this._host.pAnim[cyc] = 682;
                        this._host.pAnimTim[cyc] = 0;
                        this._host.pOldAnim[cyc] = 90;
                        trace("Slipping off apron from back");
                     }
                     else
                     {
                        this._host.pPlatform[cyc] = plat;
                        this._host.pAnim[cyc] = 683;
                        this._host.pAnimTim[cyc] = 0;
                        this._host.pOldAnim[cyc] = anim;
                        trace("Slipping off apron from front");
                     }
                  }
               }
               if (this._host.pAnim[cyc] == 91)
               {
                  this._host.FindRollOuts(cyc);
               }
            }
         }
         if (anim > 700 && anim <= 708 && anim != 701)
         {
            if (this._host.pTravel[cyc] < 1)
            {
               this._host.pTravel[cyc] = 1;
            }
         }
         if (anim == 700)
         {
            if (this._host.pOldAnim[cyc] >= 0 && this._host.pOldAnim[cyc] < 20)
            {
               this._host.pAnimTim[cyc] = -3;
            }
         }
         if (anim == 704)
         {
            this._host.pAnimTim[cyc] = -4;
         }
         if (anim == 711 || anim == 716)
         {
            if (this._host.pOldAnim[cyc] != 101 && this._host.pOldAnim[cyc] != 1210 && this._host.pOldAnim[cyc] != 1353)
            {
               this._host.pAnimTim[cyc] = -3;
            }
         }
      }

      public function TranslateTransition(transition:int):int
      {
         var spacing:int = 0;
         spacing = 1;
         if (transition >= 2 && transition <= 5)
         {
            spacing = transition - 1;
         }
         if (transition >= 5 && transition <= 9)
         {
            spacing = 4;
         }
         if (transition >= 10)
         {
            spacing = Math.round(transition / 2);
         }
         if (transition >= 40)
         {
            spacing = Math.round(transition / 3);
         }
         return spacing;
      }

      public function TurnViable(cyc:int):int
      {
         var viable:int = 0;
         var anim:int = 0;
         viable = 0;
         anim = int(this._host.pAnim[cyc]);
         if (anim == 0 && this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0)
         {
            viable = 1;
         }
         if (anim >= 10 && anim <= 14)
         {
            viable = 1;
         }
         if (anim == 25)
         {
            viable = 1;
         }
         if (anim == 75 && this._host.pAnimTim[cyc] >= 15 || anim == 84)
         {
            viable = 1;
         }
         if (anim == 83 || anim == 94 || anim == 95 || anim == 97 || anim == 99)
         {
            viable = 1;
         }
         if (anim >= 109 && anim <= 113)
         {
            viable = 1;
         }
         if (anim == 200 || anim == 208 || anim == 400)
         {
            viable = 1;
         }
         if (anim >= 1000 && anim < 1300)
         {
            if (anim >= 1000 && anim < 1200)
            {
               viable = 1;
            }
            if (anim == 1102)
            {
               viable = 1;
            }
            if (anim == 1201 || anim == 1202 || anim == 1213)
            {
               viable = 1;
            }
            if (this._host.pAnimTim[cyc] < 100)
            {
               viable = 1;
            }
         }
         if (anim == 1300)
         {
            if (this._host.pPlatform[cyc] < 10 || this._host.pPlatform[cyc] > 20)
            {
               viable = 1;
            }
         }
         if (anim > 1300 && anim < 1400 && this._host.pAnimTim[cyc] < 1000)
         {
            viable = 1;
         }
         return viable;
      }

      public function TauntViable(cyc:int):int
      {
         var viable:int = 0;
         var anim:int = 0;
         viable = 0;
         anim = int(this._host.pAnim[cyc]);
         if (anim == 0)
         {
            viable = 1;
         }
         if (anim == 1)
         {
            if (this._host.pOldAnim[cyc] >= 95 && this._host.pOldAnim[cyc] <= 96)
            {
               viable = 2;
            }
            else
            {
               viable = 1;
            }
         }
         if (anim == 4)
         {
            viable = 2;
         }
         if (anim == 10 && (this._host.pRun[cyc] == 0 || this._host.pInjured[cyc] > 0))
         {
            viable = 2;
            if (this._host.pTaunt[cyc] > 0 && this._host.pTauntAnim[cyc] == -4)
            {
               viable = 1;
            }
         }
         if (anim == 25 || anim == 28 && this._host.pDT[cyc] <= 0)
         {
            viable = 2;
         }
         if (anim >= 96 && anim <= 97 || anim == 95 && this._host.pAnimTim[cyc] >= 5)
         {
            if (this._host.pDT[cyc] <= 0)
            {
               viable = 2;
            }
         }
         if (anim == 114)
         {
            viable = 2;
         }
         if (anim == 115)
         {
            viable = 1;
         }
         if (this._host.pDizzy[cyc] > 0 || this._host.pBlind[cyc] > 0)
         {
            viable = 0;
         }
         return viable;
      }

      public function TriggerTaunt(cyc:int, requestAnim:int):void
      {
         var char:int = 0;
         var v:int = 0;
         var requiredTime:int = 0;
         char = int(this._host.pChar[cyc]);
         if (this._host.TauntViable(cyc) > 0)
         {
            if (this._host.pTaunt[cyc] <= 2 || requestAnim != 0)
            {
               if (this._host.pOldAnim[cyc] != 109 && this._host.pOldAnim[cyc] != 110 && this._host.pOldAnim[cyc] != 111 || this._host.pAnimTim[cyc] > 10 || this._host.pControl[cyc] == 0 || requestAnim != 0)
               {
                  if (requestAnim != 0)
                  {
                     this._host.pTauntAnim[cyc] = requestAnim;
                  }
                  else
                  {
                     this._host.anim = 2;
                     if (this._host.matchState == 0 && this._host.matchPromo == 0)
                     {
                        this._host.anim = 1;
                     }
                     if (this._host.matchState < 0 && this._host.pTeam[this._host.matchWinner] == this._host.pTeam[cyc])
                     {
                        this._host.anim = 4;
                     }
                     if (this._host.pSpecial[cyc] > 0)
                     {
                        this._host.anim = 3;
                     }
                     this._host.pTauntAnim[cyc] = this._host.tauntStandard[this._host.charTaunt[char][this._host.anim]];
                     if (this._host.anim == 2 && this._host.LegalMan(cyc) == 0)
                     {
                        this._host.pTauntAnim[cyc] = this._host.GetTaunt(this._host.tauntReferee);
                     }
                     this._host.w = this._host.pHolding[cyc];
                     trace("Weapon=" + this._host.w);
                     if (this._host.w > 0 && this._host.matchPromo == 0)
                     {
                        if (this._host.weapTaunt[this._host.weapType[this._host.w]] != 0 && this._host.Rnd(0, 1) == 0)
                        {
                           this._host.pTauntAnim[cyc] = this._host.weapTaunt[this._host.weapType[this._host.w]];
                           trace("Weapon taunt =" + this._host.weapTaunt[this._host.weapType[this._host.w]]);
                        }
                        if (this._host.anim == 2 && this._host.weapType[this._host.w] == 4 && this._host.Rnd(0, 1) == 0)
                        {
                           this._host.pTauntAnim[cyc] = this._host.GetTaunt(this._host.tauntSpeech);
                        }
                     }
                     if (this._host.weapHold[this._host.weapType[this._host.w]] == -1 && this._host.weapWear[this._host.w] == 0 && this._host.pRole[cyc] != 3)
                     {
                        if (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10 || this._host.pAnim[cyc] == 96)
                        {
                           this._host.ChangeAnim(cyc, this._host.Rnd(154, 155));
                        }
                     }
                  }
                  if (this._host.pTauntAnim[cyc] > 0)
                  {
                     this._host.pTaunt[cyc] = 20;
                  }
                  else
                  {
                     this._host.pTaunt[cyc] = 30;
                     v = Math.abs(this._host.pTauntAnim[cyc]);
                     requiredTime = this._host.TranslateTransition(this._host.tauntSpeed[v]) * this._host.tauntSeq[v].length;
                     if (this._host.pTaunt[cyc] < requiredTime)
                     {
                        this._host.pTaunt[cyc] = requiredTime;
                        trace("Increasing taunt time to " + this._host.pTaunt[cyc]);
                     }
                  }
               }
            }
            else
            {
               this._host.pTaunt[cyc] += 1;
            }
         }
      }

      public function ApplyTauntToLimb(cyc:int, limb:int, anim:int, transition:int):void
      {
         this._host.pLimbFrame[cyc][limb] = anim;
         if (anim < 0)
         {
            this._host.pLimbTransition[cyc][limb] = transition;
         }
         else
         {
            this._host.pLimbTransition[cyc][limb] = 10;
         }
         if (this._host.pLimbTransition[cyc][limb] >= 4 && this._host.pLimbTransition[cyc][limb] <= 5)
         {
            this._host.pLimbTransition[cyc][limb] = this._host.pLimbTransition[cyc][limb] - 1;
         }
         if (this._host.pLimbTransition[cyc][limb] > 5)
         {
            this._host.pLimbTransition[cyc][limb] = Math.round(this._host.pLimbTransition[cyc][limb] / 2);
         }
      }

      public function GetTaunt(array:Array):int
      {
         var taunt:int = 0;
         return int(array[this._host.Rnd(0, array.length - 1)]);
      }

      public function CorrectPosture(cyc:int, stance:int):int
      {
         var correctStance:int = 0;
         var char:int = 0;
         var v:int = 0;
         correctStance = 1;
         char = int(this._host.pChar[cyc]);
         v = int(this._host.pFoc[cyc]);
         if (this._host.charGender[char] > 0)
         {
            correctStance = 7;
         }
         if (this._host.screen == 11)
         {
            return correctStance;
         }
         if (this._host.screen >= 50 && this._host.screen != 60)
         {
            if (this._host.pStance[cyc] > 0)
            {
               stance = int(this._host.pStance[cyc]);
            }
            if (stance >= 2 && stance <= 5)
            {
               if (this._host.pRole[cyc] != 1 || v == 0 || this._host.screen != 50)
               {
                  stance = correctStance;
               }
               if (v > 0 && stance != correctStance)
               {
                  if (this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[v], this._host.pZ[v]) > 50)
                  {
                     stance = correctStance;
                  }
                  if (this._host.pTeam[v] == this._host.pTeam[cyc] && this._host.pAnger[cyc] <= 0)
                  {
                     stance = correctStance;
                  }
               }
               if (this._host.pHolding[cyc] > 0 && this._host.weapWear[this._host.pHolding[cyc]] == 0)
               {
                  stance = correctStance;
               }
            }
         }
         return stance;
      }

      public function GetWalk(cyc:int):void
      {
         var stance:int = 0;
         stance = this._host.CorrectPosture(cyc, this._host.charWalk[this._host.pChar[cyc]]);
         if (stance > 4)
         {
            stance = 1;
         }
         if (stance == 1)
         {
            this._host.startFrame = this._host.animID[3] + 13;
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] + 90) <= 45)
            {
               this._host.startFrame = this._host.animID[3] + 21;
            }
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] - 90) <= 45)
            {
               this._host.startFrame = this._host.animID[3] + 17;
            }
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] + 180) <= 45)
            {
               this._host.startFrame = this._host.animID[3] + 25;
            }
         }
         if (stance == 2)
         {
            this._host.startFrame = this._host.animID[0] + 21;
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] + 90) <= 45)
            {
               this._host.startFrame = this._host.animID[0] + 13;
            }
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] - 90) <= 45)
            {
               this._host.startFrame = this._host.animID[0] + 9;
            }
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] + 180) <= 45)
            {
               this._host.startFrame = this._host.animID[0] + 17;
            }
         }
         if (stance == 3)
         {
            this._host.startFrame = this._host.animID[1] + 100;
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] + 90) <= 45)
            {
               this._host.startFrame = this._host.animID[1] + 9;
            }
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] - 90) <= 45)
            {
               this._host.startFrame = this._host.animID[1] + 6;
            }
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] + 180) <= 45)
            {
               this._host.startFrame = this._host.animID[1] + 12;
            }
         }
         if (stance == 4)
         {
            this._host.startFrame = this._host.animID[5] + 15;
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] + 90) <= 45)
            {
               this._host.startFrame = this._host.animID[5] + 7;
            }
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] - 90) <= 45)
            {
               this._host.startFrame = this._host.animID[5] + 3;
            }
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] + 180) <= 45)
            {
               this._host.startFrame = this._host.animID[5] + 11;
            }
         }
         this._host.w = this._host.pHolding[cyc];
         if (this._host.w > 0 && this._host.weapHold[this._host.weapType[this._host.w]] == 2)
         {
            this._host.startFrame = this._host.animID[12] + 14;
            this._host.pRightSell[cyc] = 0;
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] + 90) <= 45)
            {
               this._host.startFrame = this._host.animID[12] + 6;
            }
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] - 90) <= 45)
            {
               this._host.startFrame = this._host.animID[12] + 2;
            }
            if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] + 180) <= 45)
            {
               this._host.startFrame = this._host.animID[12] + 10;
            }
         }
         if (this._host.pDizzy[cyc] > 0 || this._host.pInjured[cyc] != 0 || this._host.pHealth[cyc] < 100 * this._host.optLength && this._host.pSpecial[cyc] <= 0)
         {
            this._host.startFrame = this._host.animID[3] + 61;
         }
         if (this._host.pBlind[cyc] > 0)
         {
            this._host.startFrame = this._host.animID[9] + 75;
         }
         if (this._host.pInjured[cyc] == 10)
         {
            this._host.startFrame = this._host.animID[3] + 90;
         }
         for (this._host.count = 1; this._host.count <= 4; this._host.pAnimSeq[cyc][this._host.count] = this._host.startFrame + (this._host.count - 1), ++this._host.count)
         {
         }
         if (this._host.startFrame == this._host.animID[1] + 6 || this._host.startFrame == this._host.animID[1] + 9)
         {
            this._host.pAnimSeq[cyc][4] = this._host.animID[1] + 1;
         }
      }

      public function ChangeMeetingPosture(cyc:int):void
      {
         this._host.pStance[cyc] = 0;
         this._host.randy = this._host.Rnd(-3, 3);
         if (this._host.randy >= 1 && this._host.randy <= 3)
         {
            this._host.pStance[cyc] = 100 + this._host.randy;
         }
      }

      public function ChangeSittingPosture(cyc:int):void
      {
         if (cyc == 2 && this._host.pScale[cyc] < 1.05)
         {
            this._host.randy = this._host.Rnd(1, 9);
         }
         else
         {
            this._host.randy = this._host.Rnd(1, 6);
         }
         if (this._host.randy == 0)
         {
            this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 65;
            this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 65;
         }
         if (this._host.randy == 1)
         {
            this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 48;
            this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 49;
         }
         if (this._host.randy == 2)
         {
            this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 67;
            this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 68;
         }
         if (this._host.randy == 3)
         {
            this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 69;
            this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 70;
         }
         if (this._host.randy == 4)
         {
            this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 77;
            this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 78;
         }
         if (this._host.randy == 5)
         {
            this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 79;
            this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 80;
         }
         if (this._host.randy == 6)
         {
            this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 75;
            this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 76;
         }
         if (this._host.randy == 7)
         {
            this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 46;
            this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 47;
         }
         if (this._host.randy == 8)
         {
            this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 71;
            this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 72;
         }
         if (this._host.randy == 9)
         {
            this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 73;
            this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 74;
         }
      }

      public function ClimbingAnims(cyc:int):void
      {
         if (this._host.pAnim[cyc] == 20 || this._host.pAnim[cyc] == 21)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = Math.round(5 * this._host.GetWeightPhysics().getClimbSlowdownMultiplier(cyc));
            this._host.s = Math.round(4 * this._host.GetWeightPhysics().getClimbSlowdownMultiplier(cyc));
            if (this._host.animTim == 1)
            {
               this._host.RopeSound(cyc, 0.1);
               var climbSlip:Number = this._host.GetLimbDamageService().getClimbFallChance(cyc) + this._host.GetWeightPhysics().getSpringboardFailChance(cyc) * 0.5;
               if (Math.random() < climbSlip)
               {
                  this._host.pHP[cyc] = 0;
                  this._host.PainSound(cyc, 0.6);
                  this._host.ChangeAnim(cyc, 50);
                  return;
               }
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 1;
            }
            if (this._host.animTim == this._host.s * 2 || this._host.animTim >= this._host.s * 3.5)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 2;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 3;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 8;
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.pTravel[cyc] += 0.175;
            }
            if (this._host.animTim >= this._host.s * 3.5)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
               this._host.pExcusedWorld[cyc] = 0;
               this._host.pFriction[cyc] = 10;
            }
            if (this._host.animTim >= 1)
            {
               this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc] * this._host.ringSize);
            }
            this._host.range = 73 * this._host.ringSize;
            if (this._host.ringShape == 1)
            {
               if (this._host.pX[cyc] < -this._host.range)
               {
                  this._host.pX[cyc] = -this._host.range;
               }
               if (this._host.pX[cyc] > this._host.range)
               {
                  this._host.pX[cyc] = this._host.range;
               }
            }
            if (this._host.pZ[cyc] < -this._host.range)
            {
               this._host.pZ[cyc] = -this._host.range;
            }
            if (this._host.pZ[cyc] > this._host.range)
            {
               this._host.pZ[cyc] = this._host.range;
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.CreateSpace(cyc, this._host.pPlatform[cyc], this._host.pTravelA[cyc], 10);
            }
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 3);
            if (this._host.animTim >= 1 && this._host.animTim <= this._host.s * 3)
            {
               this._host.pA[cyc] -= 180 / (this._host.s * 3);
            }
            if (this._host.animTim == 3)
            {
               this._host.DropItem(cyc, this._host.pTravelA[cyc], 3);
            }
         }
         if (this._host.pAnim[cyc] == 22)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 79;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2 || this._host.animTim == this._host.s * 3 || this._host.animTim == this._host.s * 4)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 5;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 6;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 7;
            }
            if (this._host.animTim == this._host.s * 4)
            {
               this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 8;
               this._host.pLimbFrame[cyc][3] = this._host.animID[2] + 5;
               this._host.pLimbTransition[cyc][3] = this._host.pTransition[cyc];
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 180, this._host.s);
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc] * this._host.ringSize);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc] * this._host.ringSize);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 4);
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 3)
            {
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.arenaGround + 21, this._host.s);
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.arenaGround + 17, this._host.s);
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.GetSmartAI().getEliminationChamberGround(this._host.pX[cyc], this._host.pZ[cyc]), this._host.s);
            }
            this._host.ShadowTransition(cyc, 0, this._host.s);
            if (this._host.animTim >= this._host.s)
            {
               this._host.pGround[cyc] = this._host.GetSmartAI().getEliminationChamberGround(this._host.pX[cyc], this._host.pZ[cyc]);
            }
            if (this._host.animTim >= this._host.s * 5 - 1)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
               this._host.pBounceTY[cyc] = 1;
               this._host.pY[cyc] = this._host.arenaGround;
               this._host.pPlatform[cyc] = 0;
               this._host.pExcusedWorld[cyc] = 0;
            }
         }
         if (this._host.pAnim[cyc] == 23)
         {
            this._host.plat = this._host.pPlatform[cyc];
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 8;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 3 || this._host.animTim == this._host.s * 5)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 9;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 10;
               this._host.pTravel[cyc] = 0.3;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 11;
               this._host.pTravel[cyc] = 0.55;
               if (this._host.no_ropes == 0)
               {
                  this._host.pTravel[cyc] += 0.1;
               }
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 79;
               if (this._host.no_ropes > 0)
               {
                  this._host.pLimbFrame[cyc][3] = this._host.animID[2] + 8;
                  this._host.pLimbTransition[cyc][3] = this._host.pTransition[cyc];
               }
            }
            if (this._host.animTim == this._host.s * 5)
            {
               this._host.pTravel[cyc] = 1.25;
               this._host.ropeAnim[this._host.plat] = 30 + this._host.RopeSegment(this._host.plat, this._host.pX[cyc], this._host.pZ[cyc]);
               this._host.ropeAnimTim[this._host.plat] = 18;
               if (this._host.ringShape == 2)
               {
                  this._host.pTravel[cyc] += 0.25;
               }
               if (this._host.ringShape == 3)
               {
                  this._host.pTravel[cyc] += 0.75;
               }
               if (this._host.no_ropes == 0)
               {
                  this._host.pTravel[cyc] += 0.3;
               }
            }
            if (this._host.no_ropes > 0)
            {
               if (this._host.animTim >= this._host.s * 5 && this._host.animTim < Math.round(this._host.s * 5.5))
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 36;
                  this._host.pTransition[cyc] = 8;
               }
               if (this._host.animTim >= Math.round(this._host.s * 5.5) && this._host.animTim < Math.round(this._host.s * 6.5))
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 36;
                  this._host.pTransition[cyc] = 8;
               }
               if (this._host.animTim >= this._host.s * 6.5)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 8;
                  this._host.pTransition[cyc] = 8;
               }
            }
            else
            {
               if (this._host.animTim >= this._host.s * 5)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 32;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim >= this._host.s * 6.25)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[1] + 63;
                  this._host.pTransition[cyc] = 10;
               }
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc], this._host.s);
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc] * this._host.ringSize);
               if (this._host.animTim >= this._host.s * 5)
               {
                  this._host.pTravel[cyc] -= this._host.pTravel[cyc] / this._host.s;
               }
            }
            this._host.ConfineToRing(cyc, this._host.plat);
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.CreateSpace(cyc, this._host.plat, this._host.pTravelA[cyc], 10);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.arenaGround + 2, this._host.s);
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.arenaGround + 12, this._host.s);
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.arenaGround + 20, this._host.s);
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.ringGround, 3);
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pOffsetTY[cyc] = 2;
            }
            this._host.ShadowTransition(cyc, 12, 8);
            if (this._host.animTim >= this._host.s * 5)
            {
               this._host.pGround[cyc] = this._host.ringGround;
            }
            if (this._host.animTim >= this._host.s * 7.5)
            {
               this._host.pY[cyc] = this._host.ringGround;
            }
            if (this._host.animTim >= this._host.s * 7.5)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
               this._host.pExcusedWorld[cyc] = 0;
               this._host.pFriction[cyc] = 10;
               if (this._host.no_ropes == 0)
               {
                  this._host.pPlatform[cyc] = 0;
               }
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.DropItem(cyc, this._host.pA[cyc], 4 * this._host.ringSize);
            }
         }
         if (this._host.pAnim[cyc] == 24)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 62;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.ShakeRing(cyc, 3);
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 3 || this._host.animTim == this._host.s * 5 || this._host.animTim == this._host.s * 7)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 63;
            }
            if (this._host.animTim == this._host.s * 2 || this._host.animTim == this._host.s * 3 || this._host.animTim == this._host.s * 4 || this._host.animTim == this._host.s * 5 || this._host.animTim == this._host.s * 6 || this._host.animTim == this._host.s * 7)
            {
               this._host.KnockOffPlatform(cyc, this._host.pPlatform[cyc]);
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 64;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 65;
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 66;
            }
            if (this._host.animTim >= this._host.s * 5 && this._host.animTim < this._host.s * 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 67;
            }
            if (this._host.animTim >= this._host.s * 6 && this._host.animTim < this._host.s * 7)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 68;
            }
            if (this._host.animTim >= this._host.s * 7)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 69;
               this._host.pTransition[cyc] = 10;
            }
            this._host.angle = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pPlatformX[cyc], this._host.pPlatformZ[cyc]);
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.angle, this._host.s);
            if (this._host.animTim >= this._host.s * 5.5)
            {
               this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.pPlatformX[cyc], this._host.s * 2);
               this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.pPlatformZ[cyc], this._host.s * 2);
            }
            if (this._host.animTim >= this._host.s * 1.5 && this._host.pY[cyc] < this._host.pPlatformY[cyc])
            {
               this._host.pY[cyc] += (this._host.pPlatformY[cyc] - this._host.pGround[cyc]) / (this._host.s * 6);
            }
            if (this._host.animTim >= this._host.s * 8.5)
            {
               this._host.pY[cyc] = this._host.pPlatformY[cyc];
               this._host.ChangeAnim(cyc, 25);
            }
         }
         if (this._host.pAnim[cyc] == 25)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            if (this._host.pControl[cyc] > 0)
            {
               if (this._host.DirPressed(cyc))
               {
                  this._host.pTA[cyc] = this._host.RequestAngle(cyc);
               }
            }
            else if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], this._host.pFollow[cyc]) == 0)
            {
               this._host.pTA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
            }
            this._host.pTurnSpeed[cyc] = 10;
            this._host.pTransition[cyc] = this._host.pBreathe[cyc];
            if (this._host.pBreatheTim[cyc] <= this._host.pBreathe[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 56;
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 57;
            }
            if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTA[cyc]) > 25 || this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], 5) == 0)
            {
               this._host.PerchedMovement(cyc);
            }
            this._host.FindCornerDismounts(cyc);
         }
         if (this._host.pAnim[cyc] == 26)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 68;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.ShakeRing(cyc, 3);
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 3 || this._host.animTim == this._host.s * 5 || this._host.animTim == this._host.s * 7)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 67;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 66;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 65;
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 62;
            }
            if (this._host.animTim == this._host.s * 5)
            {
               this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
            }
            if (this._host.animTim >= this._host.s * 5 && this._host.animTim < this._host.s * 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 8;
            }
            this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.pPlatformX[cyc], this._host.s);
            this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.pPlatformZ[cyc], this._host.s);
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.speeder = this._host.s;
            }
            else
            {
               this._host.speeder = this._host.s * 4;
            }
            this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc], this._host.speeder);
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc], this._host.s);
            if (this._host.animTim >= this._host.s)
            {
               this._host.CreateSpace(cyc, this._host.pPlatform[cyc], this._host.pPlatformA[cyc] - 90, 10);
            }
            if (this._host.animTim >= this._host.s * 6)
            {
               this._host.pX[cyc] = this._host.pPlatformX[cyc];
               this._host.pZ[cyc] = this._host.pPlatformZ[cyc];
               this._host.pY[cyc] = this._host.pPlatformY[cyc];
               this._host.pA[cyc] = this._host.pPlatformA[cyc];
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 27)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 32;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim == 4)
            {
               this._host.ShakeRing(cyc, 3);
            }
            if (this._host.animTim == 4 || this._host.animTim == 8)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 33;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 5 || this._host.animTim == 10)
            {
               this._host.KnockOffPlatform(cyc, this._host.pPlatform[cyc]);
            }
            if (this._host.animTim >= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 28;
               this._host.pTransition[cyc] = 14;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc], 4);
            if (this._host.animTim >= 4)
            {
               this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.pPlatformX[cyc], 8);
               this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.pPlatformZ[cyc], 8);
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 9)
            {
               this._host.pY[cyc] += (this._host.pPlatformY[cyc] - this._host.pGround[cyc]) / 10;
            }
            if (this._host.animTim >= 10)
            {
               this._host.pY[cyc] += 1.2;
            }
            if (this._host.pY[cyc] > this._host.pPlatformY[cyc])
            {
               this._host.pY[cyc] = this._host.pPlatformY[cyc];
            }
            if (this._host.animTim >= 15)
            {
               this._host.pY[cyc] = this._host.pPlatformY[cyc];
               this._host.ChangeAnim(cyc, 28);
               this._host.pBreatheTim[cyc] = 0;
            }
         }
         if (this._host.pAnim[cyc] == 28)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.pTransition[cyc] = this._host.pBreathe[cyc];
            if (this._host.pBreatheTim[cyc] <= this._host.pBreathe[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 29;
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 28;
            }
            if (this._host.pDT[cyc] > 0)
            {
               if (this._host.pBreatheTim[cyc] <= this._host.pBreathe[cyc] / 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 30;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 31;
               }
            }
            else
            {
               this._host.pFriction[cyc] += 2;
               this._host.FindCornerDismounts(cyc);
               if (this._host.pControl[cyc] == 0 && this._host.pPlatform[cyc] >= 11 && this._host.pPlatform[cyc] <= 18 && this._host.Rnd(0, 100) == 0)
               {
                  this._host.corner = this._host.pPlatform[cyc] - 10;
                  this._host.pPlatformX[cyc] = this._host.cornerX[this._host.corner];
                  this._host.pPlatformZ[cyc] = this._host.cornerZ[this._host.corner];
                  this._host.pPlatformY[cyc] = this._host.ringTopRope;
                  this._host.pPlatformA[cyc] = this._host.cornerA[this._host.corner];
                  this._host.pPlatform[cyc] += 10;
                  this._host.ChangeAnim(cyc, 30);
               }
            }
         }
         if (this._host.pAnim[cyc] == 29)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 33;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.ShakeRing(cyc, 3);
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 32;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 8;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 3)
            {
               this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.pPlatformX[cyc], this._host.s * 2);
               this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.pPlatformZ[cyc], this._host.s * 2);
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc], 5);
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.pY[cyc] = this._host.pPlatformY[cyc];
               if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -23))
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
               else
               {
                  this._host.Advance(cyc, this._host.pA[cyc], 1);
                  trace("Advancing to stay within ring");
               }
            }
         }
         if (this._host.pAnim[cyc] == 30)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 6;
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 34;
            }
            if (this._host.animTim == 4)
            {
               this._host.ShakeRing(cyc, 2);
            }
            if (this._host.animTim == 4 || this._host.animTim == 8)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim == 5 || this._host.animTim == 10)
            {
               this._host.KnockOffPlatform(cyc, this._host.pPlatform[cyc]);
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 72;
               this._host.pTransition[cyc] = 12;
            }
            if (this._host.animTim >= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 56;
               this._host.pTransition[cyc] = 10;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc], 4);
            this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.pPlatformX[cyc], 8);
            this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.pPlatformZ[cyc], 8);
            if (this._host.pY[cyc] < this._host.pPlatformY[cyc])
            {
               this._host.pY[cyc] += 1;
            }
            if (this._host.animTim >= 15)
            {
               this._host.pY[cyc] = this._host.pPlatformY[cyc];
               this._host.ChangeAnim(cyc, 25);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
            }
         }
         if (this._host.pAnim[cyc] == 31)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 6;
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 34;
            }
            if (this._host.animTim == 4)
            {
               this._host.ShakeRing(cyc, 2);
            }
            if (this._host.animTim == 4)
            {
               this._host.KnockOffPlatform(cyc, this._host.pPlatform[cyc]);
            }
            if (this._host.animTim == 3)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 28;
               this._host.pTransition[cyc] = 15;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc], 4);
            this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.pPlatformX[cyc], 4);
            this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.pPlatformZ[cyc], 4);
            if (this._host.pY[cyc] > this._host.pPlatformY[cyc])
            {
               this._host.pY[cyc] = this._host.pY[cyc] - 1;
            }
            if (this._host.animTim >= 10)
            {
               this._host.pY[cyc] = this._host.pPlatformY[cyc];
               this._host.ChangeAnim(cyc, 28);
               this._host.pBreatheTim[cyc] = 0;
            }
         }
         if (this._host.pAnim[cyc] == 32)
         {
            this._host.plat = this._host.pPlatform[cyc];
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.pRunUp[cyc] > 0 && this._host.animTim < 1)
            {
               this._host.animTim = 1;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 36;
               this._host.pTransition[cyc] = 3;
               if (this._host.plat >= 21 || this._host.optRopes == 0)
               {
                  this._host.pTransition[cyc] = 5;
               }
            }
            if ((this._host.animTim == 1 || this._host.animTim == 15) && this._host.plat >= 1 && this._host.plat <= 8)
            {
               this._host.RopeSound(cyc, Math.random() / 4);
               this._host.ropeAnim[this._host.plat] = 50 + this._host.RopeSegment(this._host.plat, this._host.pX[cyc], this._host.pZ[cyc]);
               this._host.ropeAnimTim[this._host.plat] = 0;
            }
            if (this._host.animTim == 3)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 37;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 4)
            {
               this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
            }
            if (this._host.animTim == 9 && this._host.plat >= 21 && this._host.plat <= 28)
            {
               this._host.KnockOffPlatform(cyc, this._host.plat);
            }
            if (this._host.animTim >= 10 && this._host.animTim <= 15)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 79;
               this._host.pTransition[cyc] = 10;
            }
            this._host.pTravelA[cyc] = this._host.pPlatformA[cyc];
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc], 3);
            if (this._host.animTim >= 10)
            {
               this._host.range = 1;
               if (this._host.plat >= 1 && this._host.plat <= 28)
               {
                  this._host.range *= this._host.ringSize;
               }
               this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.range);
               this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.range);
            }
            if (this._host.animTim >= 9)
            {
               this._host.pY[cyc] += (this._host.pPlatformY[cyc] - this._host.pGround[cyc]) / 6;
            }
            if (this._host.pY[cyc] > this._host.pPlatformY[cyc])
            {
               this._host.pY[cyc] = this._host.pPlatformY[cyc];
            }
            if (this._host.animTim >= 15)
            {
               if (this._host.plat >= 21)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 0.2);
                  this._host.StepSound(cyc, 0.5);
                  this._host.pBounceTY[cyc] = 2;
                  if (this._host.plat >= 21 && this._host.plat <= 28)
                  {
                     this._host.ShakeRing(cyc, 3);
                  }
               }
               if (this._host.Rnd(-200, 100) > this._host.pStat[cyc][4] && this._host.pSpecial[cyc] <= 0)
               {
                  this._host.pHP[cyc] = 0;
                  this._host.pTravelA[cyc] = this._host.Rnd(0, 359);
               }
               if (this._host.plat >= 21 && this._host.plat <= 28)
               {
                  this._host.ChangeAnim(cyc, 25);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 1300);
               }
            }
         }
         if (this._host.pAnim[cyc] == 33)
         {
            this._host.v = this._host.pGrappling[cyc];
            this._host.plat = this._host.pPlatform[cyc];
            if (this._host.plat < 100 || this._host.plat > 1000)
            {
               this._host.pExcusedWorld[cyc] = 1;
            }
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 51;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 3 || this._host.animTim == this._host.s * 5)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 52;
               this._host.pTransition[cyc] *= 2;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 53;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 82;
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 79;
            }
            if (this._host.animTim == this._host.s * 4)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            this._host.tA = this._host.pPlatformA[cyc];
            if (this._host.v > 0)
            {
               this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
            }
            if (this._host.pGrappler[cyc] > 0)
            {
               this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.pGrappler[cyc]], this._host.pZ[this._host.pGrappler[cyc]]);
               if (this._host.AngleDistance(this._host.pA[cyc], this._host.tA + 180) < 90)
               {
                  this._host.tA += 180;
               }
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, this._host.s);
            if (this._host.animTim >= this._host.s)
            {
               if (this._host.plat > 100 && this._host.plat < 1000)
               {
                  if (this._host.iCarrier[this._host.plat - 100] > 0)
                  {
                     this._host.pPlatformX[cyc] = this._host.iX[this._host.plat - 100];
                     this._host.pPlatformZ[cyc] = this._host.iZ[this._host.plat - 100];
                  }
               }
               this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.pPlatformX[cyc], this._host.s * 3);
               this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.pPlatformZ[cyc], this._host.s * 3);
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.CreateSpace(cyc, this._host.pPlatform[cyc], this._host.pPlatformA[cyc], 10);
            }
            if (this._host.animTim == this._host.s * 3 && this._host.Rnd(0, 2) == 0)
            {
               this._host.KnockOffPlatform(cyc, this._host.pPlatform[cyc]);
            }
            if (this._host.pY[cyc] < this._host.pPlatformY[cyc])
            {
               if (this._host.pPlatformY[cyc] - this._host.pGround[cyc] > 20)
               {
                  this._host.pY[cyc] += (this._host.pPlatformY[cyc] - this._host.pGround[cyc]) / (this._host.s * 5);
               }
               else if (this._host.animTim >= this._host.s * 2)
               {
                  this._host.pY[cyc] += (this._host.pPlatformY[cyc] - this._host.pGround[cyc]) / (this._host.s * 2);
               }
            }
            if (this._host.animTim >= this._host.s * 5)
            {
               this._host.pY[cyc] = this._host.pPlatformY[cyc];
               if (this._host.v > 0)
               {
                  if (this._host.Facing(this._host.v, this._host.pX[cyc], this._host.pZ[cyc], 90) > 0)
                  {
                     this._host.ChangeAnim(cyc, 201);
                     this._host.pAnimTim[cyc] = -5;
                  }
                  else
                  {
                     this._host.ChangeAnim(cyc, 301);
                     this._host.pAnimTim[cyc] = -4;
                  }
                  this._host.ChangeAnim(this._host.v, -1);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 97);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.plat > 100 && this._host.plat < 1000)
            {
               if (this._host.iBroken[this._host.plat - 100] > 0)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pHP[cyc] = 0;
               }
            }
         }
         if (this._host.pAnim[cyc] == 34)
         {
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 68;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 3 || this._host.animTim == this._host.s * 5)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 67;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 66;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 65;
            }
            if (this._host.animTim == this._host.s * 4)
            {
               this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 8;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc] + 180, this._host.s);
            if (this._host.animTim >= this._host.s)
            {
               this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.pPlatformX[cyc], this._host.s * 4);
               this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.pPlatformZ[cyc], this._host.s * 4);
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.pY[cyc] -= (this._host.pPlatformY[cyc] - this._host.pGround[cyc]) / (this._host.s * 4);
            }
            if (this._host.pY[cyc] < this._host.pGround[cyc])
            {
               this._host.pY[cyc] = this._host.pGround[cyc];
            }
            if (this._host.animTim >= this._host.s * 5)
            {
               this._host.pY[cyc] = this._host.pGround[cyc];
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 35)
         {
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 56;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 3 || this._host.animTim == this._host.s * 5)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 57;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 59;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 60;
            }
            if (this._host.animTim == this._host.s * 3)
            {
               this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 1);
            }
            if (this._host.animTim == this._host.s * 3)
            {
               this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.pBounceTY[cyc] = 1;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc], this._host.s);
            if (this._host.animTim >= this._host.s)
            {
               this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.pPlatformX[cyc], this._host.s * 3);
               this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.pPlatformZ[cyc], this._host.s * 3);
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.pY[cyc] -= (this._host.pPlatformY[cyc] - this._host.pGround[cyc]) / (this._host.s * 2);
            }
            if (this._host.pY[cyc] < this._host.pGround[cyc])
            {
               this._host.pY[cyc] = this._host.pGround[cyc];
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.pY[cyc] = this._host.pGround[cyc];
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 36)
         {
            this._host.plat = this._host.pPlatform[cyc];
            if (this._host.plat < 100 || this._host.plat > 1000)
            {
               this._host.pExcusedWorld[cyc] = 1;
            }
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 32;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 3 || this._host.animTim == this._host.s * 5)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 33;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 28;
            }
            if (this._host.animTim == this._host.s * 3 && this._host.Rnd(0, 2) == 0)
            {
               this._host.KnockOffPlatform(cyc, this._host.pPlatform[cyc]);
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 50;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 72;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 83;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pPlatformA[cyc] + 180, this._host.s);
            if (this._host.animTim >= 0)
            {
               this._host.pX[cyc] = this._host.SmoothTransition(this._host.pX[cyc], this._host.pPlatformX[cyc], this._host.s * 3);
               this._host.pZ[cyc] = this._host.SmoothTransition(this._host.pZ[cyc], this._host.pPlatformZ[cyc], this._host.s * 3);
            }
            if (this._host.animTim >= this._host.s && this._host.pY[cyc] < this._host.pPlatformY[cyc])
            {
               this._host.pY[cyc] += (this._host.pPlatformY[cyc] - this._host.pGround[cyc]) / (this._host.s * 3);
            }
            if (this._host.animTim >= this._host.s * 6)
            {
               this._host.pY[cyc] = this._host.pPlatformY[cyc];
               this._host.ChangeAnim(cyc, 0);
               this._host.pAnimTim[cyc] = -4;
               this._host.pBounceTY[cyc] = 1;
            }
         }
         if (this._host.pAnim[cyc] == 37)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 3)
            {
               this._host.animTim = 2;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim == 5)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= 2 && this._host.animTim <= 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 10;
               this._host.pTransition[cyc] = 5;
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc], 12);
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc], 3);
            }
            if (this._host.animTim >= 6 && this._host.animTim <= 11)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 75;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 6)
            {
               this._host.pTravel[cyc] = 2.7 * this._host.ringSize;
               if (this._host.ringShape == 3)
               {
                  this._host.pTravel[cyc] *= 1.1;
               }
               if (this._host.ringShape == 4)
               {
                  this._host.pTravel[cyc] *= 1.2;
               }
            }
            if (this._host.animTim >= 6)
            {
               this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
               this._host.pTravel[cyc] -= this._host.pTravel[cyc] / 15;
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc], 4);
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 90, 6);
            }
            if (this._host.ringShape == 1 || this._host.ringShape == 4)
            {
               this._host.v = this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc]);
               this._host.ConfineToRing(cyc, this._host.v);
            }
            this._host.ShadowTransition(cyc, 6, 8);
            if (this._host.animTim >= 14)
            {
               this._host.pGround[cyc] = this._host.pPlatformY[cyc];
            }
            if (this._host.animTim == 8)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.RopeSound(cyc, 0.2);
               this._host.ropeAnim[this._host.v] = 70 + this._host.RopeSegment(this._host.v, this._host.pX[cyc], this._host.pZ[cyc]);
               this._host.ropeAnimTim[this._host.v] = 0;
               this._host.ShakeRing(cyc, 1);
               this._host.pBounceTY[cyc] = 3;
            }
            if (this._host.animTim >= 12 && this._host.animTim <= 14)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 74;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 15 && this._host.animTim <= 17)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 98;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 18 && this._host.animTim <= 20)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 65;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim == 21)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 21)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 75;
               this._host.pTransition[cyc] = 8;
               this._host.pOffsetTY[cyc] += 1;
               if (this._host.animTim <= 23)
               {
                  this._host.pLimbFrame[cyc][8] = this._host.animID[2] + 68;
                  this._host.pLimbTransition[cyc][8] = 4;
               }
               if (this._host.animTim == 24)
               {
                  this._host.pLimbFrame[cyc][8] = this._host.animID[2] + 75;
                  this._host.pLimbTransition[cyc][8] = 4;
               }
            }
            if (this._host.animTim >= 25)
            {
               this._host.pY[cyc] = this._host.pGround[cyc];
               this._host.ChangeAnim(cyc, 93);
               this._host.pRun[cyc] = 0;
            }
         }
         if (this._host.pAnim[cyc] == 38)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim >= 0 && this._host.animTim <= 2)
            {
               this._host.animTim = 3;
               this._host.pAnimTim[cyc] = 3;
            }
            if (this._host.animTim == 3 && this._host.no_ropes == 0)
            {
               if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -20) == 0)
               {
                  this._host.animTim = 13;
                  this._host.pAnimTim[cyc] = this._host.animTim;
               }
            }
            if (this._host.animTim >= -6 && this._host.animTim <= -4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 28;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= -3 && this._host.animTim <= -1)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 23;
               this._host.pTransition[cyc] = 4;
            }
            this._host.pTravel[cyc] = 1;
            if (this._host.ringShape == 3)
            {
               this._host.pTravel[cyc] *= 1.1;
            }
            if (this._host.ringShape == 4)
            {
               this._host.pTravel[cyc] *= 1.2;
            }
            if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -25))
            {
               this._host.Advance(cyc, this._host.pTravelA[cyc], 1);
            }
            if (this._host.animTim >= 0 && this._host.animTim <= 17)
            {
               if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -4))
               {
                  this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
               }
            }
            if (this._host.animTim >= 18)
            {
               if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 3))
               {
                  this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
               }
            }
            if (this._host.animTim <= 17)
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] - 90, 6);
            }
            if (this._host.animTim >= 3 && this._host.animTim <= 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 65;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 7 && this._host.animTim <= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 98;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 10 && this._host.animTim <= 12)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 74;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim == 4)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.RopeSound(cyc, 0.2);
               this._host.v = this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc]);
               this._host.ropeAnim[this._host.v] = 60 + this._host.RopeSegment(this._host.v, this._host.pX[cyc], this._host.pZ[cyc]);
               this._host.ropeAnimTim[this._host.v] = 0;
               this._host.pBounceTY[cyc] = 2;
            }
            if (this._host.animTim >= 13 && this._host.animTim <= 17)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 75;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.pHP[cyc] <= 0 || this._host.pDT[cyc] > 0)
            {
               this._host.chance = 1;
            }
            else
            {
               this._host.chance = Math.round(this._host.pStat[cyc][3] / 10);
            }
            if (this._host.animTim == 17 && this._host.Rnd(0, this._host.chance) == 0)
            {
               this._host.ChangeAnim(cyc, 683);
               this._host.pPlatform[cyc] = this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc]);
            }
            if (this._host.animTim == 18)
            {
               this._host.pBounceTY[cyc] = 5;
            }
            if (this._host.animTim >= 18 && this._host.animTim <= 22)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 10;
               this._host.pTransition[cyc] = 10;
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc] + 4, 5);
            }
            if (this._host.animTim >= 18)
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 180, 5);
            }
            this._host.ShadowTransition(cyc, 18, 4);
            if (this._host.animTim >= 22)
            {
               this._host.pGround[cyc] = this._host.pPlatformY[cyc];
            }
            if (this._host.animTim >= 23)
            {
               this._host.pY[cyc] = this._host.SmoothTransition(this._host.pY[cyc], this._host.pPlatformY[cyc], 2);
            }
            if (this._host.animTim >= 13 && this._host.animTim <= 25)
            {
               this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
            }
            if (this._host.animTim == 23)
            {
               this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
            }
            if (this._host.animTim >= 23 && this._host.animTim <= 26)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 9;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 27)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 8;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim == 27)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 29)
            {
               this._host.pY[cyc] = this._host.pGround[cyc];
               this._host.ChangeAnim(cyc, 0);
               if (this._host.pDT[cyc] > 0)
               {
                  this._host.pHP[cyc] = 0;
               }
               if (this._host.pControl[cyc] == 0)
               {
                  if (this._host.InsideRing(this._host.pTX[cyc], this._host.pTZ[cyc], 0))
                  {
                     this._host.pGoalX[cyc] = this._host.pX[cyc];
                     this._host.pGoalZ[cyc] = this._host.pZ[cyc];
                     this._host.pAgenda[cyc] = 0;
                     this._host.pOldAgenda[cyc] = 0;
                  }
               }
            }
         }
      }

      public function ShadowTransition(cyc:int, startTim:int, transition:int):void
      {
         var animTim:int = 0;
         if (this._host.optShadows == 1 && this._host.pShadow[cyc] != null)
         {
            animTim = int(this._host.pAnimTim[cyc]);
            this._host.scaler = this._host.pScale[cyc];
            if (animTim >= startTim && animTim < startTim + transition)
            {
               this._host.scaler *= 1 / transition * (startTim + transition - animTim);
            }
            if (animTim >= startTim + transition && animTim < startTim + transition * 2)
            {
               this._host.scaler *= 1 / transition * (animTim + 1 - (startTim + transition));
            }
            this._host.pShadow[cyc].setScale(this._host.scaler, this._host.scaler, this._host.scaler);
         }
      }

      public function FindCornerClimbing(cyc:int):void
      {
         var currentX:Number = NaN;
         var currentZ:Number = NaN;
         var tX:Number = NaN;
         var tZ:Number = NaN;
         var cornerAngle:Number = NaN;
         var targetAngle:Number = NaN;
         var angleRange:int = 0;
         var v:int = 0;
         currentX = Number(this._host.pX[cyc]);
         currentZ = Number(this._host.pZ[cyc]);
         tX = Number(this._host.pTX[cyc]);
         tZ = Number(this._host.pTZ[cyc]);
         cornerAngle = 0;
         targetAngle = 0;
         angleRange = 0;
         this._host.plat = this._host.pPlatform[cyc];
         if (this._host.no_ropes > 0 && this._host.pGround[cyc] == this._host.ringGround && this._host.plat <= 18)
         {
            this._host.blocked = 0;
            if (this._host.pControl[cyc] == 0 && this._host.arenaCage > 0 && this._host.plat >= 1 && this._host.plat <= 8)
            {
               if (this._host.InsideRing(tX, tZ, 0) == 0)
               {
                  this._host.blocked = 1;
                  trace("Preventing P" + cyc + " from climbing corner on the way out");
               }
            }
            if (this._host.blocked == 0)
            {
               for (v = 1; v <= this._host.no_corners; v++)
               {
                  this._host.range = 10 * this._host.ringSize;
                  if (this._host.ringShape == 2)
                  {
                     this._host.range = this._host.range = 12 * this._host.ringSize;
                  }
                  if (this._host.ringShape == 3)
                  {
                     this._host.range = this._host.range = 15 * this._host.ringSize;
                  }
                  if (this._host.ReachedCord(currentX, currentZ, this._host.cornerX[v], this._host.cornerZ[v], this._host.range))
                  {
                     cornerAngle = this._host.LookAngle(currentX, currentZ, this._host.cornerX[v], this._host.cornerZ[v]);
                     targetAngle = this._host.LookAngle(currentX, currentZ, tX, tZ);
                     if (this._host.plat >= 1 && this._host.plat <= 8)
                     {
                        angleRange = 45;
                     }
                     else
                     {
                        angleRange = 30;
                     }
                     if (this._host.AngleDistance(cornerAngle, targetAngle) <= angleRange)
                     {
                        if (this._host.plat == 0 && this._host.AngleDistance(this._host.pA[cyc], this._host.cornerA[v]) <= 45)
                        {
                           this._host.pPlatformX[cyc] = this._host.cornerX[v] + this._host.AdvanceX(this._host.cornerA[v], 7 * this._host.ringSize);
                           this._host.pPlatformZ[cyc] = this._host.cornerZ[v] + this._host.AdvanceZ(this._host.cornerA[v], 7 * this._host.ringSize);
                           this._host.pPlatformY[cyc] = this._host.ringMiddleRope;
                           this._host.pPlatformA[cyc] = this._host.cornerA[v];
                           this._host.pPlatform[cyc] = 10 + v;
                           this._host.ChangeAnim(cyc, 27);
                        }
                        else
                        {
                           this._host.pPlatformX[cyc] = this._host.cornerX[v];
                           this._host.pPlatformZ[cyc] = this._host.cornerZ[v];
                           this._host.pPlatformY[cyc] = this._host.ringTopRope;
                           this._host.pPlatformA[cyc] = this._host.cornerA[v];
                           this._host.pPlatform[cyc] = 20 + v;
                           this._host.ChangeAnim(cyc, 24);
                           if (this._host.pStat[cyc][4] >= 80 && this._host.Rnd(0, 1) == 0)
                           {
                              this._host.pAnim[cyc] = 32;
                              this._host.pPlatformA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.cornerX[v], this._host.cornerZ[v]);
                           }
                        }
                        this._host.pFriction[cyc] = 0;
                     }
                  }
               }
            }
         }
      }

      public function FindCornerDismounts(cyc:int):void
      {
         var targetAngle:Number = NaN;
         var dismountAngle:Number = NaN;
         var corner:int = 0;
         targetAngle = 0;
         dismountAngle = 0;
         this._host.plat = this._host.pPlatform[cyc];
         corner = this._host.plat - 20;
         if (this._host.plat >= 11 && this._host.plat <= 18)
         {
            corner = this._host.plat - 10;
         }
         if (Math.abs(this._host.pTX[cyc] - this._host.pX[cyc]) > 10 || Math.abs(this._host.pTZ[cyc] - this._host.pZ[cyc]) > 10)
         {
            this._host.pFriction[cyc] += 2;
            if (this._host.pFriction[cyc] >= 10)
            {
               this._host.pFriction[cyc] = 0;
               targetAngle = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
               if (Boolean(this._host.InsideRing(this._host.pTX[cyc], this._host.pTZ[cyc], -15)) && this._host.AngleDistance(targetAngle, this._host.cornerA[corner]) <= 45)
               {
                  this._host.offsetX = 0;
                  if (this._host.ringShape == 4)
                  {
                     this._host.inside = this._host.InsideRing(this._host.pTX[cyc], this._host.pTZ[cyc], -15);
                     if (this._host.inside == 1)
                     {
                        this._host.offsetX = -77 * this._host.ringSize;
                     }
                     else
                     {
                        this._host.offsetX = 77 * this._host.ringSize;
                     }
                  }
                  dismountAngle = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.offsetX, 0);
                  if (this._host.plat >= 21 && this._host.plat <= 28 && this._host.EntryBlock(cyc) != 1)
                  {
                     if (this._host.AngleDistance(this._host.pA[cyc], dismountAngle) <= 45)
                     {
                        this._host.range = 8 * this._host.ringSize;
                        this._host.pPlatformX[cyc] = this._host.pX[cyc] + this._host.AdvanceX(dismountAngle, this._host.range);
                        this._host.pPlatformZ[cyc] = this._host.pZ[cyc] + this._host.AdvanceZ(dismountAngle, this._host.range);
                        this._host.pPlatformY[cyc] = this._host.ringMiddleRope;
                        this._host.pPlatformA[cyc] = this._host.cornerA[corner];
                        this._host.pPlatform[cyc] -= 10;
                        this._host.ChangeAnim(cyc, 31);
                     }
                     else
                     {
                        this._host.range = 14 * this._host.ringSize;
                        this._host.pPlatformX[cyc] = this._host.pX[cyc] + this._host.AdvanceX(dismountAngle, this._host.range);
                        this._host.pPlatformZ[cyc] = this._host.pZ[cyc] + this._host.AdvanceZ(dismountAngle, this._host.range);
                        this._host.pPlatformY[cyc] = this._host.ringGround;
                        this._host.pPlatformA[cyc] = this._host.cornerA[corner] + 180;
                        this._host.pPlatform[cyc] = 0;
                        this._host.ChangeAnim(cyc, 26);
                     }
                  }
                  if (this._host.plat >= 11 && this._host.plat <= 18)
                  {
                     this._host.range = 7 * this._host.ringSize;
                     this._host.pPlatformX[cyc] = this._host.pX[cyc] + this._host.AdvanceX(dismountAngle, this._host.range);
                     this._host.pPlatformZ[cyc] = this._host.pZ[cyc] + this._host.AdvanceZ(dismountAngle, this._host.range);
                     this._host.pPlatformY[cyc] = this._host.ringGround;
                     this._host.pPlatformA[cyc] = this._host.cornerA[corner];
                     this._host.pPlatform[cyc] = 0;
                     this._host.ChangeAnim(cyc, 29);
                  }
               }
               else
               {
                  if (this._host.plat >= 21 && this._host.plat <= 28)
                  {
                     if (this._host.AngleDistance(targetAngle, this._host.cornerA[corner] + 90) <= 90)
                     {
                        this._host.DismountToRightApron(cyc, corner);
                     }
                     if (this._host.AngleDistance(targetAngle, this._host.cornerA[corner] - 90) <= 90)
                     {
                        this._host.DismountToLeftApron(cyc, corner);
                     }
                     if (this._host.pPlatform[cyc] >= 1 && this._host.pPlatform[cyc] <= 8)
                     {
                        this._host.pPlatformA[cyc] = this._host.LookAngle(this._host.pPlatformX[cyc], this._host.pPlatformZ[cyc], this._host.pX[cyc], this._host.pZ[cyc]);
                        this._host.pPlatformY[cyc] = this._host.ringGround;
                        this._host.ChangeAnim(cyc, 26);
                     }
                  }
                  if (this._host.plat >= 11 && this._host.plat <= 18)
                  {
                     this._host.pPlatformX[cyc] = this._host.cornerX[corner];
                     this._host.pPlatformZ[cyc] = this._host.cornerZ[corner];
                     this._host.pPlatformY[cyc] = this._host.ringTopRope;
                     this._host.pPlatformA[cyc] = this._host.cornerA[corner];
                     this._host.pPlatform[cyc] += 10;
                     this._host.ChangeAnim(cyc, 30);
                  }
               }
            }
         }
      }

      public function DismountToRightApron(cyc:int, corner:int):void
      {
         if (this._host.ringShape == 1 || this._host.ringShape == 4)
         {
            if (corner == 1 || corner == 5)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = 59 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 73 * this._host.ringSize;
            }
            if (corner == 2 || corner == 6)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = 73 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -59 * this._host.ringSize;
            }
            if (corner == 3 || corner == 7)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = -59 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -73 * this._host.ringSize;
            }
            if (corner == 4 || corner == 8)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = -73 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 59 * this._host.ringSize;
            }
            if (this._host.ringShape == 4)
            {
               if (corner <= 4)
               {
                  this._host.pPlatformX[cyc] -= 77 * this._host.ringSize;
               }
               if (corner >= 5)
               {
                  this._host.pPlatformX[cyc] += 77 * this._host.ringSize;
               }
            }
         }
         if (this._host.ringShape == 2)
         {
            if (corner == 1)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = 32 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 72 * this._host.ringSize;
            }
            if (corner == 2)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = 79 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 8 * this._host.ringSize;
            }
            if (corner == 3)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = 45 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -65 * this._host.ringSize;
            }
            if (corner == 4)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = -32 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -72 * this._host.ringSize;
            }
            if (corner == 5)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = -79 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -8 * this._host.ringSize;
            }
            if (corner == 6)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = -45 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 65 * this._host.ringSize;
            }
         }
         if (this._host.ringShape == 3)
         {
            if (corner == 1)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = 20 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 71 * this._host.ringSize;
            }
            if (corner == 2)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = 65 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 38 * this._host.ringSize;
            }
            if (corner == 3)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = 71 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -20 * this._host.ringSize;
            }
            if (corner == 4)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = 38 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -65 * this._host.ringSize;
            }
            if (corner == 5)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = -20 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -71 * this._host.ringSize;
            }
            if (corner == 6)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = -65 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -38 * this._host.ringSize;
            }
            if (corner == 7)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = -71 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 20 * this._host.ringSize;
            }
            if (corner == 8)
            {
               this._host.pPlatform[cyc] = corner;
               this._host.pPlatformX[cyc] = -38 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 65 * this._host.ringSize;
            }
         }
      }

      public function DismountToLeftApron(cyc:int, corner:int):void
      {
         if (this._host.ringShape == 1 || this._host.ringShape == 4)
         {
            if (corner == 1 || corner == 5)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = 73 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 59 * this._host.ringSize;
            }
            if (corner == 2 || corner == 6)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = 59 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -73 * this._host.ringSize;
            }
            if (corner == 3 || corner == 7)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = -73 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -59 * this._host.ringSize;
            }
            if (corner == 4)
            {
               this._host.pPlatform[cyc] = 1;
               this._host.pPlatformX[cyc] = -59 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 73 * this._host.ringSize;
            }
            if (corner == 8)
            {
               this._host.pPlatform[cyc] = 5;
               this._host.pPlatformX[cyc] = -59 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 73 * this._host.ringSize;
            }
            if (this._host.ringShape == 4)
            {
               if (corner <= 4)
               {
                  this._host.pPlatformX[cyc] -= 77 * this._host.ringSize;
               }
               if (corner >= 5)
               {
                  this._host.pPlatformX[cyc] += 77 * this._host.ringSize;
               }
            }
         }
         if (this._host.ringShape == 2)
         {
            if (corner == 1)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = 45 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 65 * this._host.ringSize;
            }
            if (corner == 2)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = 79 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -8 * this._host.ringSize;
            }
            if (corner == 3)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = 32 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -72 * this._host.ringSize;
            }
            if (corner == 4)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = -45 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -65 * this._host.ringSize;
            }
            if (corner == 5)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = -79 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 8 * this._host.ringSize;
            }
            if (corner == 6)
            {
               this._host.pPlatform[cyc] = 1;
               this._host.pPlatformX[cyc] = -32 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 72 * this._host.ringSize;
            }
         }
         if (this._host.ringShape == 3)
         {
            if (corner == 1)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = 38 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 65 * this._host.ringSize;
            }
            if (corner == 2)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = 71 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 20 * this._host.ringSize;
            }
            if (corner == 3)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = 65 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -38 * this._host.ringSize;
            }
            if (corner == 4)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = 20 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -71 * this._host.ringSize;
            }
            if (corner == 5)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = -38 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -65 * this._host.ringSize;
            }
            if (corner == 6)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = -71 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = -20 * this._host.ringSize;
            }
            if (corner == 7)
            {
               this._host.pPlatform[cyc] = corner + 1;
               this._host.pPlatformX[cyc] = -65 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 38 * this._host.ringSize;
            }
            if (corner == 8)
            {
               this._host.pPlatform[cyc] = 1;
               this._host.pPlatformX[cyc] = -20 * this._host.ringSize;
               this._host.pPlatformZ[cyc] = 71 * this._host.ringSize;
            }
         }
      }

      public function FindRollOuts(cyc:int):void
      {
         var v:int = 0;
         if (this._host.pGround[cyc] == this._host.ringGround && this._host.pPlatform[cyc] == 0 && this._host.ExitBlock(cyc) == 0)
         {
            if (this._host.pAnim[cyc] == 10)
            {
               this._host.chance = 0;
            }
            else
            {
               this._host.chance = 1;
            }
            if (this._host.Rnd(0, this._host.chance) == 0)
            {
               if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -30) == 0)
               {
                  if (this._host.pControl[cyc] == 0 && this._host.pRole[cyc] != 3 && this._host.pAgenda[cyc] < 11 && this._host.pAgenda[cyc] != 2)
                  {
                     this._host.pTX[cyc] = this._host.Rnd(-114, 114);
                     this._host.pTZ[cyc] = this._host.Rnd(-114, 114);
                     this._host.pGoalX[cyc] = this._host.pTX[cyc];
                     this._host.pGoalZ[cyc] = this._host.pTZ[cyc];
                     this._host.pAgenda[cyc] = 0;
                     this._host.pOldAgenda[cyc] = 0;
                  }
                  if (this._host.pControl[cyc] > 0)
                  {
                     this._host.range = -20;
                  }
                  else
                  {
                     this._host.range = 0;
                  }
                  if (this._host.InsideRing(this._host.pTX[cyc], this._host.pTZ[cyc], this._host.range) == 0)
                  {
                     v = this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc]);
                     this._host.blocked = 0;
                     if (this._host.arenaCage > 0 && this._host.FindCageGap(cyc, v) == 0)
                     {
                        this._host.blocked = 1;
                     }
                     if (this._host.ringShape == 4 && (v == 2 || v == 8))
                     {
                        this._host.blocked = 1;
                     }
                     if (this._host.TouchingCorner(this._host.pTX[cyc], this._host.pTZ[cyc], 15))
                     {
                        this._host.blocked = 1;
                        trace("Prevented roll out because of corner");
                     }
                     if (this._host.blocked == 0)
                     {
                        if (this._host.AngleDistance(this._host.pA[cyc], this._host.ropeA[v] - 90) <= 90 || this._host.AttackViable(cyc) == 1)
                        {
                           trace("Rolling out of ring");
                           this._host.pTravelA[cyc] = this._host.ropeA[v];
                           this._host.pPlatformY[cyc] = this._host.arenaGround;
                           if (this._host.AttackViable(cyc) == 1)
                           {
                              this._host.pAnimTim[cyc] = -6;
                           }
                           else
                           {
                              this._host.pAnimTim[cyc] = 0;
                           }
                           this._host.pAnim[cyc] = 38;
                        }
                     }
                  }
               }
            }
         }
      }

      public function CreateSpace(cyc:int, plat:int, travelA:Number, range:Number):void
      {
         var v:int = 0;
         var distanceLeft:Number = NaN;
         var distanceRight:Number = NaN;
         for (v = 1; v <= this._host.no_plays; v++)
         {
            if (cyc != v)
            {
               if (plat > 0 && this._host.pPlatform[v] == plat && (plat <= 8 || plat > 100))
               {
                  if ((this._host.pAnim[v] < 20 || this._host.pAnim[v] >= 50) && this._host.AttackViable(v) <= 2)
                  {
                     this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[v], this._host.pZ[v]);
                     if (this._host.distance < range)
                     {
                        this._host.projectX = this._host.pX[cyc] + this._host.AdvanceX(travelA - 90, 20);
                        this._host.projectZ = this._host.pZ[cyc] + this._host.AdvanceZ(travelA - 90, 20);
                        distanceLeft = this._host.GetDistance(this._host.pX[v], this._host.pZ[v], this._host.projectX, this._host.projectZ);
                        this._host.projectX = this._host.pX[cyc] + this._host.AdvanceX(travelA + 90, 20);
                        this._host.projectZ = this._host.pZ[cyc] + this._host.AdvanceZ(travelA + 90, 20);
                        distanceRight = this._host.GetDistance(this._host.pX[v], this._host.pZ[v], this._host.projectX, this._host.projectZ);
                        if (distanceLeft < distanceRight)
                        {
                           this._host.Advance(v, travelA - 90, 1);
                        }
                        else
                        {
                           this._host.Advance(v, travelA + 90, 1);
                        }
                        this._host.pSatisfied[v] = 10;
                        this._host.pExcusedPlays[v] = 1;
                        if (v < cyc)
                        {
                           this._host.ApronBlocks(v);
                        }
                     }
                  }
               }
            }
         }
      }

      public function KnockOffPlatform(cyc:int, plat:int):void
      {
         var v:int = 0;
         for (v = 1; v <= this._host.no_plays; v++)
         {
            if (cyc != v && this._host.pPlatform[v] == plat)
            {
               this._host.viable = this._host.AttackViable(v);
               if (cyc > 0)
               {
                  if (plat >= 1 && plat <= 8 && this._host.pAnim[v] != 32)
                  {
                     if (this._host.viable > 2)
                     {
                        this._host.viable = 0;
                     }
                  }
                  if (this._host.pAnim[cyc] == 45 || this._host.pAnim[cyc] == 47)
                  {
                     if (this._host.pY[cyc] > this._host.pY[v] || this._host.pY[cyc] < this._host.pY[v] - 20)
                     {
                        this._host.viable = 0;
                     }
                  }
               }
               if (this._host.viable > 0)
               {
                  if (this._host.CollapseViable(v))
                  {
                     if (cyc > 0)
                     {
                        this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[v], this._host.pZ[v]);
                     }
                     else
                     {
                        this._host.distance = 0;
                     }
                     if (this._host.distance < 15)
                     {
                        this._host.PainSound(v, 1);
                        this._host.Pop(cyc, -1, 1);
                        this._host.pHeat[v] -= 50;
                        this._host.entScore += this._host.pPop[v];
                        this._host.ImpactChecks(cyc, v);
                        this._host.pHP[v] = 0;
                        this._host.pTravelA[v] = this._host.Rnd(0, 359);
                        if (this._host.pAnim[cyc] == 15 && this._host.arenaCage == 0)
                        {
                           this._host.pTravelA[v] = this._host.pTravelA[cyc] + 90;
                        }
                        if (cyc > 0 && plat > 100 && plat < 1000 && this._host.pPlatform[v] == this._host.pPlatform[cyc] && this._host.Rnd(0, 1) == 0)
                        {
                           if (this._host.iType[plat - 100] == 2)
                           {
                              if (this._host.Facing(cyc, this._host.pX[v], this._host.pZ[v], 90) > 0 && this._host.Facing(v, this._host.pX[cyc], this._host.pZ[cyc], 90) > 0)
                              {
                                 this._host.ExecuteMove(cyc, v, this._host.Rnd(240, 243), 0);
                              }
                           }
                        }
                        if (cyc > 0 && plat >= 11 && plat <= 28 && this._host.Rnd(0, 1) == 0)
                        {
                           if (this._host.Facing(cyc, this._host.pX[v], this._host.pZ[v], 90) > 0)
                           {
                              if (this._host.charStat[this._host.pChar[cyc]][4] >= 75)
                              {
                                 this._host.anim = this._host.Rnd(511, 512);
                              }
                              else
                              {
                                 this._host.anim = 511;
                              }
                              this._host.ExecuteMove(cyc, v, this._host.anim, 200);
                              if (plat >= 21 && plat <= 28)
                              {
                                 this._host.pPlatform[v] = plat - 10;
                              }
                              else
                              {
                                 this._host.pPlatform[v] = plat;
                              }
                           }
                        }
                        if (this._host.pGrappler[v] > 0)
                        {
                           this._host.ProduceSound(this._host.sLowImpact[this._host.Rnd(1, 2)], this._host.pX[v], this._host.pZ[v], 0.5);
                        }
                        else
                        {
                           this._host.ProduceSound(this._host.sHighImpact[this._host.Rnd(3, 4)], this._host.pX[v], this._host.pZ[v], 0.5);
                        }
                     }
                  }
               }
            }
         }
      }

      public function FallAnims(cyc:int):void
      {
         if (this._host.pAnim[cyc] == 600)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 13;
               this._host.pTurnSpeed[cyc] = 20;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 14;
               this._host.pTurnSpeed[cyc] = 10;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 15;
               this._host.pTurnSpeed[cyc] = 3;
            }
            this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            if (this._host.animTim == this._host.s * 3)
            {
               this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               this._host.ShakeRing(cyc, 2);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.animTim == this._host.s * 3 && this._host.Rnd(0, 1) == 0)
            {
               this._host.SellFrontFall(cyc);
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 16;
               this._host.pTurnSpeed[cyc] = 5;
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.ChangeAnim(cyc, 91);
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] - 1, this._host.pTurnSpeed[cyc]);
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 4);
         }
         if (this._host.pAnim[cyc] == 601)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            this._host.pTurnSpeed[cyc] = 20;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 19;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 20;
            }
            if (this._host.animTim < this._host.s * 4)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 5), 0, 0);
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.pBounceTY[cyc] = 1;
               this._host.ShakeRing(cyc, 1);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 21;
               this._host.pTurnSpeed[cyc] = 10;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 22;
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 23;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= this._host.s * 5)
            {
               this._host.ChangeAnim(cyc, 93);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] - 1, this._host.pTurnSpeed[cyc]);
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc] / 2);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc] / 2);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 4);
         }
         if (this._host.pAnim[cyc] == 602)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTurnSpeed[cyc] = 20;
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 25;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 26;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim <= 8)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 5), 0, 0);
            }
            if (this._host.animTim == 8)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.pBounceTY[cyc] = 1;
               this._host.ShakeRing(cyc, 1);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.animTim >= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 29;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 13)
            {
               this._host.ChangeAnim(cyc, 96);
               this._host.pBreatheTim[cyc] = 1;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] - 1, this._host.pTurnSpeed[cyc]);
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc] / 2);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc] / 2);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / 10;
         }
         if (this._host.pAnim[cyc] == 610)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 34;
               this._host.pTurnSpeed[cyc] = 20;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 35;
               this._host.pTurnSpeed[cyc] = 5;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 36;
               this._host.pTurnSpeed[cyc] = 5;
            }
            this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            if (this._host.animTim == this._host.s * 3)
            {
               this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               this._host.ShakeRing(cyc, 2);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.animTim == this._host.s * 3 && this._host.Rnd(0, 1) == 0)
            {
               this._host.SellFrontFall(cyc);
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 16;
               this._host.pTurnSpeed[cyc] = 5;
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.ChangeAnim(cyc, 91);
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 1, this._host.pTurnSpeed[cyc]);
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 4);
         }
         if (this._host.pAnim[cyc] == 611)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            this._host.pTurnSpeed[cyc] = 20;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 37;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 38;
            }
            if (this._host.animTim < this._host.s * 4)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 5), 0, 0);
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.pBounceTY[cyc] = 1;
               this._host.ShakeRing(cyc, 1);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 39;
               this._host.pTurnSpeed[cyc] = 10;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 22;
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 23;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= this._host.s * 5)
            {
               this._host.ChangeAnim(cyc, 93);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 1, this._host.pTurnSpeed[cyc]);
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc] / 2);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc] / 2);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 4);
         }
         if (this._host.pAnim[cyc] == 612)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTurnSpeed[cyc] = 20;
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 40;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 41;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim <= 8)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 5), 0, 0);
            }
            if (this._host.animTim == 8)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.pBounceTY[cyc] = 1;
               this._host.ShakeRing(cyc, 1);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.animTim >= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 29;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 13)
            {
               this._host.ChangeAnim(cyc, 96);
               this._host.pBreatheTim[cyc] = 1;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 1, this._host.pTurnSpeed[cyc]);
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc] / 2);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc] / 2);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / 10;
         }
         if (this._host.pAnim[cyc] == 620)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim == 0 && this._host.Rnd(0, 1) == 0)
            {
               this._host.pAnimTim[cyc] = this._host.s;
               this._host.animTim = this._host.pAnimTim[cyc];
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 43;
            }
            if (this._host.animTim == 3)
            {
               this._host.FindFallOuts(cyc, this._host.pTravelA[cyc], 1, 2);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 44;
            }
            this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            if (this._host.animTim == this._host.s * 2)
            {
               if (this._host.pOldAnim[cyc] == 460)
               {
                  this._host.ProduceSound(this._host.sHardFall, this._host.pX[cyc], this._host.pZ[cyc], 1);
               }
               else
               {
                  this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               }
               this._host.ShakeRing(cyc, 2);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 45;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.SellBackFall(cyc);
            }
            if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTravelA[cyc]) <= 45)
            {
               this._host.tA = this._host.pTravelA[cyc];
            }
            else
            {
               this._host.tA = this._host.pTravelA[cyc] + 180;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 10);
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 4);
         }
         if (this._host.pAnim[cyc] == 621)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 10)
            {
               this._host.animTim = 10;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim >= 10 && this._host.animTim <= 14)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 79;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim >= 15 && this._host.animTim <= 20)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 80;
               this._host.pTransition[cyc] = 10;
            }
            this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 0, 0);
            if (this._host.animTim == 15)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.2);
               this._host.pBounceTY[cyc] = 4;
               this._host.ShakeRing(cyc, 1);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.animTim >= 21 && this._host.animTim <= 26)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 81;
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.animTim >= 27 && this._host.animTim <= 31)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 27)
            {
               this._host.StepSound(cyc, 0.5);
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 32)
            {
               this._host.ChangeAnim(cyc, 90);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
            }
            if (this._host.pTravel[cyc] > 2)
            {
               this._host.pTravel[cyc] = 2;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 180, 10);
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / 20;
         }
         if (this._host.pAnim[cyc] == 622)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 7;
            }
            this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            if (this._host.animTim == this._host.s)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.ShakeRing(cyc, 1);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.SellBackFall(cyc);
            }
            if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTravelA[cyc]) < 135)
            {
               this._host.tA = this._host.pTravelA[cyc];
            }
            else
            {
               this._host.tA = this._host.pTravelA[cyc] + 180;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 10);
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 2);
         }
         if (this._host.pAnim[cyc] == 623)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 0, 0);
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[34] + 34;
               this._host.pTransition[cyc] = 5;
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 180, 4);
            }
            if (this._host.animTim == 4)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.ShakeRing(cyc, 1);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[34] + 35;
               this._host.pTransition[cyc] = 10;
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 90, 5);
            }
            if (this._host.animTim >= 9 && this._host.animTim <= 13)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[34] + 36;
               this._host.pTransition[cyc] = 10;
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 90, 5);
            }
            if (this._host.animTim == 9 && this._host.Rnd(0, 1) == 0)
            {
               this._host.SellBackFall(cyc);
            }
            if (this._host.animTim >= 13)
            {
               this._host.ChangeAnim(cyc, 90);
            }
            this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / 10;
         }
         if (this._host.pAnim[cyc] == 624)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[36] + 87;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 4)
            {
               this._host.ChangeAnim(cyc, 620);
               this._host.pAnimTim[cyc] = 3;
               this._host.FindFallOuts(cyc, this._host.pTravelA[cyc], 1, 2);
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 180, 10);
            if (this._host.pTravel[cyc] > 1)
            {
               this._host.pTravel[cyc] = 1;
            }
            if (this._host.animTim >= 6)
            {
               this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
               this._host.pTravel[cyc] -= this._host.pTravel[cyc] / 10;
            }
         }
         if (this._host.pAnim[cyc] == 630 || this._host.pAnim[cyc] == 631)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 52;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 7)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 53;
            }
            if (this._host.animTim == 6)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
            }
            if (this._host.animTim == 7)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 8 && this._host.animTim <= 11)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 54;
            }
            if (this._host.animTim >= 12 && this._host.animTim <= 16)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 55;
               this._host.pTransition[cyc] = 10;
            }
            this._host.FindSmashes(cyc, this._host.LimbY(cyc, 5), 0, 0);
            if (this._host.animTim == 15)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.15);
               this._host.ShakeRing(cyc, 1);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.pAnim[cyc] == 630)
            {
               if (this._host.animTim >= 17 && this._host.animTim <= 21)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 56;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim == 21)
               {
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 22 && this._host.animTim <= 26)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 68;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim >= 26)
               {
                  this._host.ChangeAnim(cyc, 91);
                  this._host.pBreatheTim[cyc] = 1;
               }
            }
            if (this._host.pAnim[cyc] == 631)
            {
               if (this._host.animTim >= 16 && this._host.animTim <= 20)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 57;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim >= 21)
               {
                  this._host.ChangeAnim(cyc, 93);
                  this._host.pBreatheTim[cyc] = 1;
                  this._host.pBounceTY[cyc] = 1;
               }
            }
            this._host.pTravelA[cyc] = this._host.pA[cyc];
            this._host.pTravel[cyc] = 0;
         }
         if (this._host.pAnim[cyc] == 632)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 14;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 15;
            }
            if (this._host.animTim == this._host.s * 2 && this._host.Rnd(0, 2) == 0)
            {
               this._host.ChangeAnim(cyc, 700);
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 15;
            }
            this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.ShakeRing(cyc, 1);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.SellFrontFall(cyc);
            }
            if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTravelA[cyc]) < 135)
            {
               this._host.tA = this._host.pTravelA[cyc];
            }
            else
            {
               this._host.tA = this._host.pTravelA[cyc] + 180;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 10);
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 6);
         }
         if (this._host.pAnim[cyc] == 633)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 99;
            }
            this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            if (this._host.animTim == this._host.s)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.ShakeRing(cyc, 1);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.SellFrontFall(cyc);
            }
            if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTravelA[cyc]) < 135)
            {
               this._host.tA = this._host.pTravelA[cyc];
            }
            else
            {
               this._host.tA = this._host.pTravelA[cyc] + 180;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 10);
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 2);
         }
         if (this._host.pAnim[cyc] == 634)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[22] + 34;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 4)
            {
               this._host.FindFallOuts(cyc, this._host.pA[cyc], 0, 2);
            }
            if (this._host.animTim >= 5)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 0, 0);
            }
            if (this._host.animTim >= 5 && this._host.animTim <= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[22] + 35;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 9)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.ShakeRing(cyc, 1);
               this._host.ShakePlatform(cyc, 0);
            }
            if (this._host.animTim >= 10 && this._host.animTim <= 14)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[22] + 36;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 14)
            {
               if (this._host.Rnd(0, 1) == 0)
               {
                  this._host.SellBackFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 90);
               }
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 5)
            {
               this._host.pA[cyc] -= 10;
            }
            this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / 10;
         }
         if (this._host.pAnim[cyc] == 640)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim == 0 && this._host.Rnd(0, 1) == 0)
            {
               this._host.pAnimTim[cyc] = 4;
               this._host.animTim = this._host.pAnimTim[cyc];
            }
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 90;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 10)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 91;
               this._host.pTransition[cyc] = 15;
            }
            if (this._host.animTim == 6)
            {
               if (this._host.pOldAnim[cyc] == 460)
               {
                  this._host.ProduceSound(this._host.sHardFall, this._host.pX[cyc], this._host.pZ[cyc], 1);
               }
               else
               {
                  this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               }
               this._host.ShakeRing(cyc, 1);
               this._host.ShakePlatform(cyc, 0);
            }
            this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            if (this._host.animTim == 11)
            {
               this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
            }
            if (this._host.animTim >= 11)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 72;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 14)
            {
               this._host.SellBackFall(cyc);
               if (this._host.pAnim[cyc] == 730)
               {
                  this._host.pAnim[cyc] = 80;
               }
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 180, 10);
            this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / 14;
         }
         if (this._host.pAnim[cyc] == 641)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim == 0 && this._host.Rnd(0, 1) == 0)
            {
               this._host.pAnimTim[cyc] = 4;
               this._host.animTim = this._host.pAnimTim[cyc];
            }
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 92;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 10)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 93;
               this._host.pTransition[cyc] = 15;
            }
            if (this._host.animTim == 6)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.ShakeRing(cyc, 1);
               this._host.ShakePlatform(cyc, 0);
            }
            this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            if (this._host.animTim == 11)
            {
               this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
            }
            if (this._host.animTim >= 11)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 74;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 14)
            {
               this._host.SellFrontFall(cyc);
               if (this._host.pAnim[cyc] == 731)
               {
                  this._host.pAnimTim[cyc] = 10;
               }
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc], 10);
            this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / 14;
         }
         if (this._host.pAnim[cyc] == 680)
         {
            this._host.plat = this._host.pPlatform[cyc];
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim == this._host.s)
            {
               this._host.AgonyVoice(cyc, 1, Math.random() / 2);
               this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 60;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 61;
               this._host.pOffsetTY[cyc] += 5;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 62;
               this._host.pOffsetTY[cyc] += 15;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 63;
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 64;
            }
            if (this._host.animTim == this._host.s * 4)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 1);
               this._host.Pop(0, -1, 0.5);
               this._host.entScore += this._host.pPop[cyc];
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 0, 1);
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 1);
            }
            if (this._host.animTim < this._host.s * 2)
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 180, this._host.s);
               if (this._host.plat >= 1 && this._host.plat <= 8)
               {
                  if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -23))
                  {
                     this._host.Advance(cyc, this._host.pTravelA[cyc], 1);
                  }
               }
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 6)
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] - 90, this._host.s * 2);
               if (this._host.plat >= 1 && this._host.plat <= 8)
               {
                  if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -10))
                  {
                     this._host.Advance(cyc, this._host.pTravelA[cyc], 1);
                  }
               }
            }
            if (this._host.plat == 0 && this._host.animTim < this._host.s * 6)
            {
               if (this._host.animTim < this._host.s * 2 && (this._host.pGround[cyc] == this._host.arenaGround || (this._host.matchPreset == 26 && this._host.pGround[cyc] == 25)))
               {
                  this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc] / 4);
               }
               if (this._host.animTim >= this._host.s * 2)
               {
                  this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
               }
               if (this._host.animTim >= this._host.s * 4)
               {
                  this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 2);
               }
            }
            if (this._host.animTim == this._host.s * 5)
            {
               this._host.pBounceTY[cyc] = 2;
            }
            if (this._host.animTim == this._host.s * 5)
            {
               if (this._host.plat >= 1 && this._host.plat <= 8 && this._host.arenaCage == 0 && this._host.BetweenRings(this._host.pX[cyc], this._host.pZ[cyc]) == 0 && this._host.Rnd(0, 2) == 0)
               {
                  this._host.ChangeAnim(cyc, 683);
               }
               if (this._host.arenaShape == -1 && this._host.pZ[cyc] > 110)
               {
                  this._host.ChangeAnim(cyc, 683);
               }
            }
            if (this._host.animTim >= this._host.s * 5 && this._host.animTim < this._host.s * 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 57;
            }
            if (this._host.animTim == this._host.s * 6 && this._host.animTim < 100)
            {
               if (this._host.plat == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 95);
               }
            }
         }
         if (this._host.pAnim[cyc] == 681)
         {
            this._host.plat = this._host.pPlatform[cyc];
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim == this._host.s)
            {
               this._host.AgonyVoice(cyc, 1, Math.random() / 2);
               this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 102;
            }
            if (this._host.animTim > this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 103;
               this._host.pOffsetTY[cyc] += 15;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 104;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 77;
            }
            if (this._host.animTim < this._host.s * 2)
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc], this._host.s);
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 5)
            {
               if (this._host.plat == 0)
               {
                  this._host.tA = this._host.pTravelA[cyc];
               }
               else
               {
                  this._host.tA = this._host.pTravelA[cyc] - 90;
               }
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, this._host.s * 1.5);
            }
            if (this._host.plat >= 1 && this._host.plat <= 8)
            {
               if (this._host.animTim < this._host.s)
               {
                  if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -23))
                  {
                     this._host.Advance(cyc, this._host.pTravelA[cyc], 1);
                  }
               }
               else if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -10))
               {
                  this._host.Advance(cyc, this._host.pTravelA[cyc], 1);
               }
            }
            else
            {
               if (this._host.animTim < this._host.s && (this._host.pGround[cyc] == this._host.arenaGround || (this._host.matchPreset == 26 && this._host.pGround[cyc] == 25)))
               {
                  this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc] / 4);
               }
               if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 5)
               {
                  this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
               }
               if (this._host.animTim >= this._host.s * 3)
               {
                  this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 3);
               }
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= this._host.s * 5)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 0, 1);
            }
            if (this._host.animTim == this._host.s * 3)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 1);
               this._host.Pop(0, -1, 0.5);
               this._host.entScore += this._host.pPop[cyc];
            }
            if (this._host.animTim == this._host.s * 4)
            {
               if (this._host.plat >= 1 && this._host.plat <= 8 && this._host.arenaCage == 0 && this._host.BetweenRings(this._host.pX[cyc], this._host.pZ[cyc]) == 0 && this._host.Rnd(0, 2) == 0)
               {
                  this._host.ChangeAnim(cyc, 682);
               }
               if (this._host.arenaShape == -1 && this._host.pZ[cyc] > 110)
               {
                  this._host.ChangeAnim(cyc, 682);
               }
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
            }
            if (this._host.animTim == this._host.s * 5 && this._host.animTim < 100)
            {
               if (this._host.plat == 0)
               {
                  this._host.SellBackFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 98);
               }
               this._host.pBounceTY[cyc] = 2;
            }
         }
         if (this._host.pAnim[cyc] == 682)
         {
            this._host.plat = this._host.pPlatform[cyc];
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim < -3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[3] + 49;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= -3 && this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[3] + 50;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim == -1)
            {
               this._host.ShakeRing(cyc, 1);
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[3] + 51;
               this._host.pTravel[cyc] = this._host.RndDec(1.25, 2);
               this._host.pGravity[cyc] = 0;
            }
            if (this._host.animTim == -this._host.s || this._host.animTim == this._host.s)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
            }
            if (this._host.animTim == this._host.s - 1 && this._host.pOldAnim[cyc] != 90)
            {
               this._host.pBounceTY[cyc] = 3;
            }
            if (this._host.plat >= 1 && this._host.plat <= 8)
            {
               this._host.pTravelA[cyc] = this._host.ropeA[this._host.plat];
            }
            if (this._host.animTim < 0)
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] - 90, this._host.s * 2);
            }
            if (this._host.animTim >= 0)
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] - 90, this._host.s);
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
               this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 5);
               this._host.pGravity[cyc] -= 0.5;
               this._host.pY[cyc] += this._host.pGravity[cyc];
               if (this._host.pY[cyc] < this._host.arenaGround && (this._host.arenaShape != -1 || this._host.pZ[cyc] <= 110))
               {
                  this._host.pY[cyc] = this._host.arenaGround;
               }
            }
            else if (this._host.no_ropes == 0)
            {
               if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -10))
               {
                  this._host.Advance(cyc, this._host.pTravelA[cyc], 0.4);
               }
            }
            this._host.ShadowTransition(cyc, this._host.s, this._host.s);
            if (this._host.animTim >= this._host.s * 2)
            {
               if (this._host.arenaShape == -1 && this._host.pZ[cyc] > 110)
               {
                  this._host.pGround[cyc] = -100;
               }
               else
               {
                  this._host.pGround[cyc] = this._host.GetSmartAI().getEliminationChamberGround(this._host.pX[cyc], this._host.pZ[cyc]);
               }
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[3] + 52;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[3] + 53;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[3] + 54;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 5)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 1);
            }
            if (this._host.animTim == this._host.s * 4)
            {
               this._host.pain = this._host.Rnd(100, 500);
               this._host.PainSound(cyc, 1);
               this._host.ProduceSound(this._host.sHardFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5 + this._host.pain / 1000);
               this._host.pHealth[cyc] -= this._host.pain;
               this._host.pDT[cyc] = this._host.GetDT(cyc, this._host.pain);
               this._host.Pop(0, -1, 0.5);
               this._host.pHeat[cyc] -= 50;
               this._host.entScore += this._host.pPop[cyc] * 2;
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[3] + 55;
            }
            if (this._host.animTim >= this._host.s * 5)
            {
               this._host.pPlatform[cyc] = 0;
               this._host.pY[cyc] = this._host.pGround[cyc];
               this._host.SellBackFall(cyc);
               this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
            }
         }
         if (this._host.pAnim[cyc] == 683)
         {
            this._host.plat = this._host.pPlatform[cyc];
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim < -9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 25;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= -9 && this._host.animTim <= -7)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 26;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim == -7)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
               this._host.ShakeRing(cyc, 1);
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= -6 && this._host.animTim <= -4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 27;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= -3 && this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 23;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 100;
            }
            if (this._host.animTim == this._host.s - 1)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.pBounceTY[cyc] = 2;
            }
            if (this._host.plat >= 1 && this._host.plat <= 8)
            {
               this._host.pTravelA[cyc] = this._host.ropeA[this._host.plat];
            }
            if (this._host.animTim < 0)
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] - 90, 12);
            }
            if (this._host.animTim >= 0)
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] - 90, this._host.s);
            }
            if (this._host.animTim <= 1)
            {
               this._host.pTravel[cyc] = this._host.RndDec(1.5, 2);
               this._host.pGravity[cyc] = 0;
            }
            if (this._host.animTim >= 1)
            {
               this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
               this._host.pTravel[cyc] -= this._host.pTravel[cyc] / (this._host.s * 5);
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.pGravity[cyc] -= 0.5;
               this._host.pY[cyc] += this._host.pGravity[cyc];
               if (this._host.pY[cyc] < this._host.arenaGround && (this._host.arenaShape != -1 || this._host.pZ[cyc] <= 110))
               {
                  this._host.pY[cyc] = this._host.arenaGround;
               }
            }
            else if (this._host.no_ropes == 0)
            {
               if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -10))
               {
                  this._host.Advance(cyc, this._host.pTravelA[cyc], 0.25);
               }
            }
            this._host.ShadowTransition(cyc, this._host.s, this._host.s);
            if (this._host.animTim >= this._host.s * 2)
            {
               if (this._host.arenaShape == -1 && this._host.pZ[cyc] > 110)
               {
                  this._host.pGround[cyc] = -100;
               }
               else
               {
                  this._host.pGround[cyc] = this._host.GetSmartAI().getEliminationChamberGround(this._host.pX[cyc], this._host.pZ[cyc]);
               }
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 101;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 102;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 89;
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 1);
            }
            if (this._host.animTim == this._host.s * 4)
            {
               this._host.pain = this._host.Rnd(100, 500);
               this._host.PainSound(cyc, 1);
               this._host.ProduceSound(this._host.sHardFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5 + this._host.pain / 1000);
               this._host.pHealth[cyc] -= this._host.pain;
               this._host.pDT[cyc] = this._host.GetDT(cyc, this._host.pain);
               this._host.Pop(0, -1, 0.5);
               this._host.pHeat[cyc] -= 50;
               this._host.entScore += this._host.pPop[cyc] * 2;
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.pPlatform[cyc] = 0;
               this._host.pY[cyc] = this._host.pGround[cyc];
               this._host.SellFrontFall(cyc);
               this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
            }
         }
         if (this._host.pAnim[cyc] >= 690 && this._host.pAnim[cyc] <= 699)
         {
            this._host.plat = this._host.pPlatform[cyc];
            if (this._host.pAnimTim[cyc] < 1)
            {
               this._host.pAnimTim[cyc] = 1;
            }
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim == 1)
            {
               this._host.AgonyVoice(cyc, 1, Math.random());
               this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               this._host.Pop(cyc, -1, 1);
               this._host.entScore += this._host.pPop[cyc];
               if (this._host.plat >= 1 && this._host.plat <= 8 && this._host.pY[cyc] <= this._host.ringGround)
               {
                  if (this._host.ringShape != 4 || this._host.plat != 2 || this._host.plat != 8)
                  {
                     if (this._host.BetweenRings(this._host.pX[cyc], this._host.pZ[cyc]) == 0 && this._host.BetweenRings(this._host.pLandX[cyc], this._host.pLandZ[cyc]) == 0)
                     {
                        this._host.its = 0;
                        while (this._host.its < 100 && (this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], 0) || this._host.AngleDistance(this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pLandX[cyc], this._host.pLandZ[cyc]), this._host.ropeA[this._host.plat]) > 45))
                        {
                           this._host.pLandX[cyc] = this._host.pX[cyc] + this._host.Rnd(-40, 40);
                           this._host.pLandZ[cyc] = this._host.pZ[cyc] + this._host.Rnd(-40, 40);
                           this._host.its += 1;
                        }
                     }
                  }
               }
               this._host.CheckLanding(cyc);
               this._host.pTravelA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pLandX[cyc], this._host.pLandZ[cyc]);
               this._host.pHangTime[cyc] = (8 + (this._host.pY[cyc] - this._host.pLandY[cyc]) / 2) * 0.8;
               if (this._host.pHangTime[cyc] < 10)
               {
                  this._host.pHangTime[cyc] = 10;
               }
               if (this._host.pHangTime[cyc] > 20)
               {
                  this._host.pHangTime[cyc] = 20;
               }
               this._host.pGravity[cyc] = this._host.RndDec(3, 5);
               if (this._host.pAnim[cyc] == 692)
               {
                  if (this._host.plat >= 31 && this._host.plat <= 38 || this._host.plat >= 51 && this._host.plat <= 58)
                  {
                     this._host.pGravity[cyc] += 2;
                     trace("Increasing gravity to " + this._host.pGravity[cyc] + " to get over cage");
                  }
               }
               if (this._host.plat == 0)
               {
                  if (this._host.pY[cyc] < this._host.pGround[cyc] + 5)
                  {
                     this._host.pGravity[cyc] += this._host.Rnd(2, 3);
                     this._host.pHangTime[cyc] *= 1.5;
                  }
                  if (this._host.pLandY[cyc] > this._host.pGround[cyc])
                  {
                     this._host.pGravity[cyc] += this._host.Rnd(2, 3);
                     this._host.pHangTime[cyc] *= 1.5;
                  }
                  if (this._host.no_ropes == 0 && this._host.pGravity[cyc] > 5)
                  {
                     this._host.pGravity[cyc] *= 0.75;
                  }
               }
               this._host.pTravel[cyc] = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pLandX[cyc], this._host.pLandZ[cyc]) / 15;
               if (this._host.pTravel[cyc] < 1)
               {
                  this._host.pTravel[cyc] = 1;
               }
               if (this._host.pTravel[cyc] > 6)
               {
                  this._host.pTravel[cyc] = 6;
               }
               trace("Travel=" + this._host.pTravel[cyc] + " Gravity=" + this._host.pGravity[cyc] + " Hang=" + this._host.pHangTime[cyc]);
               if (this._host.pAnim[cyc] == 690)
               {
                  this._host.pAnim[cyc] = this._host.Rnd(690, 696);
                  if (this._host.pAnim[cyc] == 690)
                  {
                     this._host.pAnim[cyc] = 692;
                  }
                  if (this._host.plat >= 11 && this._host.plat <= 18)
                  {
                     if (this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], 0) == 0)
                     {
                        this._host.pAnim[cyc] = 694;
                     }
                  }
                  this._host.distance = this._host.AngleDistance(this._host.pA[cyc], this._host.pTravelA[cyc]);
                  if (this._host.distance <= 90)
                  {
                     if (this._host.pAnim[cyc] == 691 && this._host.Rnd(0, 1) == 0)
                     {
                        this._host.pAnim[cyc] = 693;
                     }
                     if (this._host.pAnim[cyc] == 694)
                     {
                        this._host.pAnim[cyc] = 692;
                     }
                     if (this._host.pAnim[cyc] == 695)
                     {
                        this._host.pAnim[cyc] = 696;
                     }
                  }
                  else
                  {
                     if (this._host.pAnim[cyc] == 693 && this._host.Rnd(0, 1) == 0)
                     {
                        this._host.pAnim[cyc] = 691;
                     }
                     if (this._host.pAnim[cyc] == 692)
                     {
                        this._host.pAnim[cyc] = 694;
                     }
                     if (this._host.pAnim[cyc] == 696)
                     {
                        this._host.pAnim[cyc] = 695;
                     }
                  }
                  this._host.pFallA[cyc] = this._host.Rnd(0, 359);
                  if (this._host.distance <= 90)
                  {
                     this._host.pFallA[cyc] = this._host.pTravelA[cyc];
                  }
                  if (this._host.distance > 90)
                  {
                     this._host.pFallA[cyc] = this._host.pTravelA[cyc] + 180;
                  }
               }
               this._host.pOldPlatform[cyc] = this._host.pPlatform[cyc];
               this._host.pPlatform[cyc] = 0;
               this._host.ResetStings(cyc);
            }
         }
         if (this._host.pAnim[cyc] == 691)
         {
            this._host.pTransition[cyc] = 8;
            this._host.s = 5;
            if (this._host.pHangTime[cyc] < 14 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] -= 2;
               --this._host.s;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 2;
               this._host.s += 1;
            }
            if (this._host.animTim <= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 5;
            }
            if (this._host.animTim > this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 6;
            }
            if (this._host.animTim > this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 7;
            }
            this._host.FlightPhysics(cyc);
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 1);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pTravel[cyc] *= 1.5;
               this._host.SellBackFall(cyc);
            }
         }
         if (this._host.pAnim[cyc] == 692)
         {
            this._host.pTransition[cyc] = 8;
            this._host.s = 5;
            if (this._host.pHangTime[cyc] < 14 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] -= 2;
               --this._host.s;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 2;
               this._host.s += 1;
            }
            if (this._host.animTim <= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 10;
            }
            if (this._host.animTim > this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 11;
            }
            if (this._host.animTim > this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 12;
            }
            this._host.FlightPhysics(cyc);
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 1);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pTravel[cyc] *= 1.5;
               this._host.SellBackFall(cyc);
               if (this._host.pAnim[cyc] == 710)
               {
                  this._host.pAnimTim[cyc] = -4;
               }
            }
         }
         if (this._host.pAnim[cyc] == 693)
         {
            this._host.pTransition[cyc] = 8;
            this._host.s = 5;
            if (this._host.pHangTime[cyc] < 14 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] -= 2;
               --this._host.s;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 2;
               this._host.s += 1;
            }
            if (this._host.animTim <= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 99;
            }
            if (this._host.animTim > this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 25;
            }
            if (this._host.animTim > this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 13;
               this._host.pTransition[cyc] = 10;
            }
            this._host.FlightPhysics(cyc);
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 1);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pTravel[cyc] *= 1.5;
               this._host.SellFrontFall(cyc);
            }
         }
         if (this._host.pAnim[cyc] == 694)
         {
            this._host.pTransition[cyc] = 8;
            this._host.s = 5;
            if (this._host.pHangTime[cyc] < 14 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] -= 2;
               --this._host.s;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 2;
               this._host.s += 1;
            }
            if (this._host.animTim <= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 7;
            }
            if (this._host.animTim > this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 95;
            }
            if (this._host.animTim > this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 99;
            }
            if (this._host.animTim > this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 13;
               this._host.pTransition[cyc] = 10;
            }
            this._host.FlightPhysics(cyc);
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 1);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pTravel[cyc] *= 1.5;
               this._host.SellFrontFall(cyc);
            }
         }
         if (this._host.pAnim[cyc] == 695)
         {
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.pHangTime[cyc] < 14 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] -= 2;
               --this._host.s;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 2;
               this._host.s += 1;
            }
            if (this._host.animTim <= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 90;
               this._host.pOffsetTY[cyc] += 10;
            }
            if (this._host.animTim > this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 91;
               this._host.pTransition[cyc] = 20;
            }
            this._host.FlightPhysics(cyc);
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 1);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 72;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 1003)
            {
               this._host.pTravel[cyc] *= 1.5;
               this._host.SellBackFall(cyc);
            }
         }
         if (this._host.pAnim[cyc] == 696)
         {
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.pHangTime[cyc] < 14 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] -= 2;
               --this._host.s;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 2;
               this._host.s += 1;
            }
            if (this._host.animTim <= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 92;
               this._host.pOffsetTY[cyc] += 10;
            }
            if (this._host.animTim > this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 93;
               this._host.pTransition[cyc] = 20;
            }
            this._host.FlightPhysics(cyc);
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 1);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 74;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 1003)
            {
               this._host.pTravel[cyc] *= 1.5;
               this._host.SellFrontFall(cyc);
            }
         }
         if (this._host.pPlatform[cyc] < 100)
         {
            this._host.pExcusedItems[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
         }
      }

      public function LandingAnims(cyc:int):void
      {
         this._host.pTravelTim[cyc] = 0;
         if (this._host.pAnim[cyc] == 700)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 79;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.animTim >= 0 && this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 76;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim == -1 || this._host.animTim == 3)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 77;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim == 4)
            {
               this._host.pBounceTY[cyc] = 2;
            }
            if (this._host.animTim == 8)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
            }
            if (this._host.animTim >= 9)
            {
               if (this._host.pHP[cyc] <= 0 || this._host.pDT[cyc] > this._host.optCrawlTim || this._host.Rnd(0, 9) == 0)
               {
                  this._host.SellBackFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 701);
               }
               if (this._host.pAnim[cyc] == 710)
               {
                  this._host.pAnimTim[cyc] = -4;
               }
            }
            if (this._host.animTim >= 0)
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc], 10);
               this._host.pTravelTim[cyc] = 20;
            }
         }
         if (this._host.pAnim[cyc] == 708)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 79;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.animTim >= 0 && this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 48;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim == -1 || this._host.animTim == 3)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim == 4)
            {
               this._host.pBounceTY[cyc] = 2;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 7)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 49;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 8 && this._host.animTim <= 11)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 50;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim == 8)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
            }
            if (this._host.animTim >= 11)
            {
               if (this._host.pHP[cyc] <= 0 || this._host.pDT[cyc] > this._host.optCrawlTim)
               {
                  this._host.SellBackFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 701);
               }
               if (this._host.pAnim[cyc] == 710)
               {
                  this._host.pAnimTim[cyc] = -4;
               }
            }
            if (this._host.animTim >= 0)
            {
               this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc], 10);
               this._host.pTravelTim[cyc] = 20;
            }
         }
         if (this._host.pAnim[cyc] == 701)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 78;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim == 3)
            {
               this._host.StepSound(cyc, Math.random() / 4);
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 3 && this._host.animTim <= 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 79;
               this._host.pTransition[cyc] = 5;
               if (this._host.pDT[cyc] > 0)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 28;
                  this._host.pTransition[cyc] = 8;
               }
               if (this._host.pAnimFrame[cyc] == this._host.animID[2] + 28 && this._host.pBounceTY[cyc] < 1)
               {
                  this._host.pBounceTY[cyc] = 2;
               }
            }
            if (this._host.animTim == 6 && this._host.pDT[cyc] > 0)
            {
               this._host.ChangeAnim(cyc, 96);
               this._host.pBounceTY[cyc] = 2;
            }
            if (this._host.animTim >= 7 && this._host.animTim <= 11)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 63;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim >= 11)
            {
               this._host.ChangeAnim(cyc, 0);
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc], 10);
            this._host.pTravelTim[cyc] = 8;
         }
         if (this._host.pAnim[cyc] == 702)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 47;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim >= 0 && this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 77;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim >= 5 && this._host.animTim <= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 76;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim == 5)
            {
               this._host.StepSound(cyc, 0.5);
               this._host.pBounceTY[cyc] = 4;
            }
            if (this._host.animTim == 10 && this._host.pDT[cyc] >= this._host.optCrawlTim && this._host.Rnd(0, 2) > 0)
            {
               this._host.ChangeAnim(cyc, 720);
               this._host.pAnimTim[cyc] = -4;
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.2);
            }
            if (this._host.animTim >= 10 && this._host.animTim <= 14)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 79;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim == 14 && this._host.pHP[cyc] > 0)
            {
               if (this._host.pDT[cyc] < this._host.optCrawlTim)
               {
                  this._host.ChangeAnim(cyc, 96);
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.pDT[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAnimTim[cyc] = -5;
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pBounceTY[cyc] = 1;
               }
            }
            if (this._host.animTim >= 15 && this._host.animTim <= 20)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 80;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 15)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.2);
               this._host.pBounceTY[cyc] = 4;
            }
            if (this._host.animTim >= 21 && this._host.animTim <= 26)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 81;
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.animTim == 27 && this._host.Rnd(0, 0) == 0)
            {
               this._host.SellBackFall(cyc);
            }
            if (this._host.animTim >= 27 && this._host.animTim <= 31)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 27)
            {
               this._host.StepSound(cyc, 0.5);
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 31)
            {
               this._host.ChangeAnim(cyc, 90);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc] + 180, 10);
            this._host.pTravelTim[cyc] = 20;
         }
         if (this._host.pAnim[cyc] == 703)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 8;
            this._host.s = 4;
            this._host.pTravelTim[cyc] = 20;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 81;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 78;
               this._host.pTravelTim[cyc] = 0;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.pBounceTY[cyc] = 5;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 82;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.randy = this._host.Rnd(1, 3);
               if (this._host.randy == 1)
               {
                  this._host.ChangeAnim(cyc, 700);
               }
               if (this._host.randy == 2)
               {
                  this._host.ChangeAnim(cyc, 705);
               }
               if (this._host.randy == 3)
               {
                  this._host.ChangeAnim(cyc, 707);
               }
            }
            this._host.pTravelA[cyc] = this._host.pA[cyc];
            if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTravelA[cyc]) <= 90)
            {
               this._host.tA = this._host.pTravelA[cyc];
            }
            else
            {
               this._host.tA = this._host.pTravelA[cyc] + 180;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 10);
         }
         if (this._host.pAnim[cyc] == 704)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 8;
            this._host.s = 4;
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 18;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 82;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.StepSound(cyc, Math.random() / 4);
               this._host.pBounceTY[cyc] = 2;
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 83;
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.randy = this._host.Rnd(0, 2);
               if (this._host.randy <= 1)
               {
                  this._host.ChangeAnim(cyc, 702);
               }
               if (this._host.randy == 2)
               {
                  this._host.ChangeAnim(cyc, 706);
               }
               this._host.pBounceTY[cyc] = 3;
            }
            this._host.pTravelA[cyc] = this._host.pA[cyc] + 180;
            if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTravelA[cyc]) <= 90)
            {
               this._host.tA = this._host.pTravelA[cyc];
            }
            else
            {
               this._host.tA = this._host.pTravelA[cyc] + 180;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 10);
            this._host.pTravelTim[cyc] = 30;
         }
         if (this._host.pAnim[cyc] == 705)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 8;
            this._host.s = 4;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 96;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.pBounceTY[cyc] = 3;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 95;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.1);
               this._host.pBounceTY[cyc] = 5;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 94;
            }
            if (this._host.animTim == this._host.s * 3)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.2);
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 77;
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.SellBackFall(cyc);
            }
            if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTravelA[cyc]) <= 90)
            {
               this._host.tA = this._host.pTravelA[cyc];
            }
            else
            {
               this._host.tA = this._host.pTravelA[cyc] + 180;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 10);
            this._host.pTravelTim[cyc] = this._host.s * 4;
         }
         if (this._host.pAnim[cyc] == 706)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 8;
            this._host.s = 4;
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 47;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 77;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.1);
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 94;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.pBounceTY[cyc] = 3;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 95;
            }
            if (this._host.animTim == this._host.s * 3)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.2);
               this._host.pBounceTY[cyc] = 5;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 96;
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.SellFrontFall(cyc);
            }
            if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTravelA[cyc]) <= 90)
            {
               this._host.tA = this._host.pTravelA[cyc];
            }
            else
            {
               this._host.tA = this._host.pTravelA[cyc] + 180;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 10);
            this._host.pTravelTim[cyc] = 23;
         }
         if (this._host.pAnim[cyc] == 707)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 8;
            this._host.s = 4;
            if (this._host.animTim < 1)
            {
               this._host.animTim = 1;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim <= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 76;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.pBounceTY[cyc] = 3;
            }
            if (this._host.animTim > this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 77;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.2);
               this._host.pBounceTY[cyc] = 4;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 86;
            }
            if (this._host.animTim == this._host.s * 3)
            {
               this._host.pBounceTY[cyc] = 2;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 85;
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 84;
            }
            if (this._host.animTim >= this._host.s * 5)
            {
               this._host.SellBackFall(cyc);
            }
            if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTravelA[cyc]) <= 90)
            {
               this._host.tA = this._host.pTravelA[cyc];
            }
            else
            {
               this._host.tA = this._host.pTravelA[cyc] + 180;
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.tA, 10);
            this._host.pTravelTim[cyc] = this._host.s * 5;
         }
         if (this._host.pAnim[cyc] == 709)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 47;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, 0.5);
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[38] + 12;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[38] + 13;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.pTravel[cyc] *= 2;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[38] + 14;
            }
            if (this._host.animTim == this._host.s * 3)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 106;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim <= this._host.s * 4)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 0, 1);
            }
            if (this._host.animTim == this._host.s * 4)
            {
               this._host.pBounceTY[cyc] = this._host.RndDec(1, 2);
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               if (this._host.Rnd(0, 1) == 0)
               {
                  this._host.ChangeAnim(cyc, 93);
               }
               else
               {
                  this._host.SellFrontFall(cyc);
               }
            }
            this._host.pTravelA[cyc] = this._host.pA[cyc] + 180;
            this._host.pTravelTim[cyc] = this._host.s * 4;
         }
         if (this._host.pAnim[cyc] == 710)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 45;
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
            }
            if (this._host.animTim == this._host.s && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = this._host.RndDec(1, 2);
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.ChangeAnim(cyc, 90);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
            }
            this._host.pTravelTim[cyc] = this._host.s;
         }
         if (this._host.pAnim[cyc] == 711)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 47;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1 && this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 78;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim == 5)
            {
               this._host.StepSound(cyc, 0.5);
            }
            if (this._host.animTim == 5 && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 5 && this._host.animTim <= 11)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 80;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 12 && this._host.animTim <= 17)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 81;
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.animTim >= 18 && this._host.animTim <= 22)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 22)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.1);
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 22)
            {
               this._host.ChangeAnim(cyc, 90);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
            }
            this._host.pTravelTim[cyc] = 12;
         }
         if (this._host.pAnim[cyc] == 712)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 84;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
            }
            if (this._host.animTim == this._host.s && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.ChangeAnim(cyc, 90);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
            }
            this._host.pTravelTim[cyc] = this._host.s * 2;
         }
         if (this._host.pAnim[cyc] == 713)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 47;
            }
            if (this._host.animTim == 1 && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 38;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 39;
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.ChangeAnim(cyc, 90);
            }
            this._host.pTravelTim[cyc] = this._host.s * 2;
         }
         if (this._host.pAnim[cyc] == 714)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 85;
            }
            if (this._host.animTim == 4 && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
            }
            if (this._host.animTim >= 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 10)
            {
               this._host.ChangeAnim(cyc, 90);
            }
            this._host.pTravelTim[cyc] = 8;
         }
         if (this._host.pAnim[cyc] == 715)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 85;
            }
            if (this._host.animTim == 4 && this._host.pBounceTY[cyc] < 2)
            {
               this._host.pBounceTY[cyc] = 2;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 7)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 86;
            }
            if (this._host.animTim >= 8 && this._host.animTim <= 13)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 84;
               this._host.pTransition[cyc] = 15;
            }
            if (this._host.animTim >= 16)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
            }
            if (this._host.animTim >= 20)
            {
               this._host.ChangeAnim(cyc, 90);
            }
            this._host.pTravelTim[cyc] = 8;
         }
         if (this._host.pAnim[cyc] == 716)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 47;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1 && this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 28;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim == 5)
            {
               this._host.StepSound(cyc, 0.5);
            }
            if (this._host.animTim == 5 && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 5 && this._host.animTim <= 11)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 29;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 12 && this._host.animTim <= 16)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 30;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 17 && this._host.animTim <= 21)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 31;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 22)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.1);
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 22)
            {
               this._host.ChangeAnim(cyc, 90);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
            }
            this._host.pTravelTim[cyc] = 12;
         }
         if (this._host.pAnim[cyc] == 720)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 15;
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 16;
            }
            if (this._host.animTim == 1 && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 68;
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.ChangeAnim(cyc, 91);
            }
            this._host.pTravelTim[cyc] = this._host.s * 2;
         }
         if (this._host.pAnim[cyc] == 721)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 15;
            }
            if (this._host.animTim == 1 && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 13;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 28;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 68;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.ChangeAnim(cyc, 91);
            }
            this._host.pTravelTim[cyc] = this._host.s * 3;
         }
         if (this._host.pAnim[cyc] == 730)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim == 1 && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 88;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 72;
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.animTim >= this._host.s * 2.5)
            {
               this._host.ChangeAnim(cyc, 80);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
            }
            this._host.pTravelTim[cyc] = this._host.s * 2;
         }
         if (this._host.pAnim[cyc] == 731)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim == 1 && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 89;
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 74;
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.ChangeAnim(cyc, 80);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
               this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
               this._host.pInstantFrame[cyc] = this._host.animID[2] + 72;
            }
            this._host.pTravelTim[cyc] = this._host.s * 3;
         }
         if (this._host.pAnim[cyc] == 740)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 18;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 3 && this._host.animTim <= 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 91;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 5)
            {
               this._host.StepSound(cyc, Math.random() / 2);
               this._host.ChangeAnim(cyc, 93);
            }
            this._host.pTravelTim[cyc] = 5;
         }
         if (this._host.pAnim[cyc] == 741)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.pAnimFrame[cyc] == this._host.animID[9] + 4 || this._host.pAnimFrame[cyc] == this._host.animID[9] + 90)
            {
               if (this._host.animTim <= 1)
               {
                  this._host.animTim = 4;
                  this._host.pAnimTim[cyc] = this._host.animTim;
               }
            }
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 4;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 3;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 6 && this._host.animTim <= 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 91;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 8)
            {
               this._host.StepSound(cyc, Math.random() / 2);
               this._host.ChangeAnim(cyc, 93);
            }
            this._host.pTravelTim[cyc] = 5;
         }
         if (this._host.pAnim[cyc] == 742)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 18;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 3 && this._host.animTim <= 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 57;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim == 6)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            if (this._host.animTim >= 6 && this._host.animTim <= 10)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 82;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 6 && this._host.Rnd(0, 2) == 0)
            {
               this._host.ChangeAnim(cyc, 704);
            }
            if (this._host.animTim >= 10)
            {
               this._host.ChangeAnim(cyc, 93);
            }
            this._host.pTravelTim[cyc] = 9;
         }
         if (this._host.pAnim[cyc] == 750)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[32] + 41;
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[32] + 42;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[32] + 43;
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.SellBackFall(cyc);
            }
            this._host.pA[cyc] = this._host.PursueAngle(this._host.pA[cyc], this._host.pTravelA[cyc], 10);
            this._host.pTravelTim[cyc] = this._host.s * 3;
         }
         if (this._host.pTravelTim[cyc] > 0)
         {
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / this._host.pTravelTim[cyc];
         }
      }

      public function LyingStates(cyc:int):void
      {
         this._host.pTravelTim[cyc] = 0;
         if (this._host.pAnim[cyc] == 70)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 68;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 75;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 4)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 23;
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.animTim >= 18)
            {
               this._host.ChangeAnim(cyc, 93);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
            }
            this._host.pTravelTim[cyc] = 10;
         }
         if (this._host.pAnim[cyc] == 71)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 68;
            }
            if (this._host.animTim >= 5 && this._host.animTim <= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 75;
            }
            if (this._host.animTim >= 10)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 74;
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.animTim == 10)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= 18)
            {
               this._host.ChangeAnim(cyc, 80);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
               this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
               this._host.pInstantFrame[cyc] = this._host.animID[2] + 72;
            }
            this._host.pTravelTim[cyc] = 10;
         }
         if (this._host.pAnim[cyc] == 72)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 49;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 50;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 3)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
               this._host.pInstantFrame[cyc] = this._host.animID[2] + 75;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 68;
            }
            if (this._host.animTim == this._host.s * 4 && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim > this._host.s * 3)
            {
               this._host.ChangeAnim(cyc, 91);
            }
            this._host.pTravelTim[cyc] = this._host.s * 2;
         }
         if (this._host.pAnim[cyc] == 73)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.pGrappler[cyc] > 0 || this._host.pPinner[cyc] > 0)
            {
               this._host.pTransition[cyc] = 5;
               this._host.s = 4;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.animTim = this._host.s;
               this._host.pAnimTim[cyc] = this._host.animTim;
               if (this._host.pAnimFrame[cyc] == this._host.animID[2] + 50 || this._host.pAnimFrame[cyc] == this._host.animID[2] + 75)
               {
                  this._host.animTim = this._host.s * 2;
                  this._host.pAnimTim[cyc] = this._host.animTim;
               }
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 68;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 75;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 3)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
               this._host.pInstantFrame[cyc] = this._host.animID[2] + 50;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 49;
            }
            if (this._host.animTim > this._host.s * 3 && this._host.animTim <= this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
            }
            if (this._host.animTim == this._host.s * 4 && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim > this._host.s * 4)
            {
               this._host.ChangeAnim(cyc, 90);
            }
            this._host.pTravelTim[cyc] = this._host.s * 2;
         }
         if (this._host.pAnim[cyc] == 74)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
            }
            if (this._host.animTim >= 5 && this._host.animTim <= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 49;
            }
            if (this._host.animTim == 5)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= 10)
            {
               this._host.ChangeAnim(cyc, 80);
            }
            this._host.pTravelTim[cyc] = 10;
         }
         if (this._host.pAnim[cyc] == 75)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 38;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 39;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 40;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 8;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2 || this._host.animTim == this._host.s * 3)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0;
            }
            this._host.pTravelTim[cyc] = 10;
         }
         if (this._host.pAnim[cyc] == 76)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 66;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
               this._host.pInstantFrame[cyc] = this._host.animID[2] + 65;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 106;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               if (this._host.pDT[cyc] > 0)
               {
                  this._host.ChangeAnim(cyc, 91);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 93);
               }
            }
            this._host.pTravelTim[cyc] = 10;
         }
         if (this._host.pAnim[cyc] == 77)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.pGrappler[cyc] > 0 || this._host.pPinner[cyc] > 0)
            {
               this._host.pTransition[cyc] = 5;
               this._host.s = 4;
            }
            if (this._host.animTim < 1)
            {
               this._host.animTim = 1;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim <= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 50;
            }
            if (this._host.animTim == 1)
            {
               this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
               this._host.pInstantFrame[cyc] = this._host.animID[2] + 51;
            }
            if (this._host.animTim == this._host.s)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim > this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 49;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
            }
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 48;
            }
            if (this._host.animTim == this._host.s * 3 && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim > this._host.s * 3 && this._host.animTim <= this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
            }
            if (this._host.animTim >= this._host.s * 4)
            {
               this._host.ChangeAnim(cyc, 90);
            }
            this._host.pTravelTim[cyc] = this._host.s * 3;
         }
         if (this._host.pAnim[cyc] == 78)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 15;
            }
            if (this._host.animTim >= 5 && this._host.animTim <= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 33;
            }
            if (this._host.animTim == 5)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 10)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 68;
            }
            if (this._host.animTim >= 14)
            {
               this._host.ChangeAnim(cyc, 91);
            }
            this._host.pTravelTim[cyc] = 10;
         }
         if (this._host.pAnim[cyc] == 79)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 31;
            }
            if (this._host.animTim >= 5 && this._host.animTim <= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 30;
            }
            if (this._host.animTim == 5)
            {
               this._host.ProduceSound(this._host.sFall, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 10)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 23;
            }
            if (this._host.animTim >= 13)
            {
               this._host.ChangeAnim(cyc, 93);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
            }
         }
         if (this._host.pAnim[cyc] == 80)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = this._host.pBreathe[cyc];
            if (this._host.animTim < 10 && this._host.pTransition[cyc] > 20)
            {
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.pBreatheTim[cyc] <= this._host.pTransition[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 72;
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 73;
            }
            if ((this._host.animTim >= 5 || this._host.pOldAnim[cyc] == 71) && this._host.pGrappler[cyc] == 0)
            {
               this._host.randy = this._host.Rnd(0, 200);
               if (this._host.randy == 0)
               {
                  this._host.ChangeAnim(cyc, 82);
               }
               if (this._host.randy == 1)
               {
                  this._host.ChangeAnim(cyc, 81);
               }
               if (this._host.pDT[cyc] < this._host.optLieTim)
               {
                  if (this._host.DirPressed(cyc) || this._host.ActionPressed(cyc) || this._host.pControl[cyc] == 0)
                  {
                     this._host.GetUp(cyc, 92);
                  }
                  this._host.TriggerGroundTaunt(cyc);
               }
            }
            this._host.pTravelTim[cyc] = 5;
         }
         if (this._host.pAnim[cyc] == 81)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < 2)
            {
               this._host.animTim = 2;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 49;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 50;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 3)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
               this._host.pInstantFrame[cyc] = this._host.animID[2] + 75;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 68;
            }
            if (this._host.animTim == this._host.s * 3 && this._host.pBounceTY[cyc] == 0)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim > this._host.s * 3)
            {
               this._host.ChangeAnim(cyc, 91);
            }
            this._host.pTravelTim[cyc] = 10;
         }
         if (this._host.pAnim[cyc] == 82)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 49;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 4)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 11)
            {
               this._host.ChangeAnim(cyc, 90);
               this._host.pBreatheTim[cyc] = 1;
            }
            this._host.pTravelTim[cyc] = 10;
         }
         if (this._host.pAnim[cyc] == 83)
         {
            if (this._host.pAnimTim[cyc] <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 51;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.pAnimTim[cyc] >= 5 && this._host.pAnimTim[cyc] <= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 52;
               this._host.pTransition[cyc] = 10;
               this._host.pWalkTim[cyc] = 0;
            }
            if (this._host.pAnimTim[cyc] == 5)
            {
               this._host.StepSound(cyc, 0.5);
            }
            if (this._host.pAnimTim[cyc] >= 10 && this._host.pAnimTim[cyc] < 1000)
            {
               this._host.angle = this._host.pA[cyc] + 180;
               this._host.speeder = this._host.pStat[cyc][4] / 250;
               if (this._host.pGamepad[cyc] > 0)
               {
                  this._host.speeder *= this._host.GetAnalog(this._host.pGamepad[cyc]);
               }
               if (this._host.pControl[cyc] > 0 && this._host.DirPressed(cyc))
               {
                  this._host.pTA[cyc] = this._host.RequestAngle(cyc);
               }
               if (this._host.pControl[cyc] == 0)
               {
                  if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], this._host.pFollow[cyc]) == 0)
                  {
                     this._host.pTA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
                  }
               }
               this._host.animTim = this._host.pWalkTim[cyc];
               this._host.pTransition[cyc] = 20;
               this._host.s = 9;
               if (this._host.animTim <= this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 53;
               }
               if (this._host.animTim > this._host.s && this._host.animTim <= this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 52;
               }
               if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 3)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 54;
               }
               if (this._host.animTim > this._host.s * 3 && this._host.animTim <= this._host.s * 4)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[0] + 52;
               }
               if (this._host.animTim >= this._host.s * 4)
               {
                  this._host.pWalkTim[cyc] = 0;
               }
               if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2 || this._host.animTim == this._host.s * 3 || this._host.animTim == this._host.s * 4)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               this._host.pWalkTim[cyc] += 1;
               this._host.pX[cyc] += this._host.AdvanceX(this._host.angle, this._host.speeder);
               this._host.pZ[cyc] += this._host.AdvanceZ(this._host.angle, this._host.speeder);
               if (this._host.pControl[cyc] > 0 && this._host.padTaunt[this._host.pGamepad[cyc]] == 0)
               {
                  this._host.pAnimTim[cyc] = 1000;
               }
               if (this._host.pControl[cyc] == 0 && this._host.Rnd(0, 100) <= 1)
               {
                  this._host.pAnimTim[cyc] = 1000;
               }
               if (this._host.pGrappler[cyc] > 0 || this._host.pPinner[cyc] > 0)
               {
                  this._host.pAnimTim[cyc] = 1000;
               }
            }
            if (this._host.pAnimTim[cyc] == 1000)
            {
               if (this._host.Rnd(0, 2) == 0 && this._host.pStat[cyc][4] >= 80)
               {
                  this._host.ChangeAnim(cyc, 702);
                  this._host.pTravelA[cyc] = this._host.pA[cyc] + 180;
                  this._host.pTravel[cyc] = 2;
               }
            }
            if (this._host.pAnimTim[cyc] >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 51;
               this._host.pTransition[cyc] = 10;
               if (this._host.pAnimTim[cyc] >= 1005)
               {
                  this._host.ChangeAnim(cyc, 92);
                  this._host.StepSound(cyc, 0.5);
                  this._host.pBounceTY[cyc] = 1;
               }
            }
            this._host.pTA[cyc] += 180;
            this._host.pTurnSpeed[cyc] = 90;
         }
         if (this._host.pAnim[cyc] == 84)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2 || this._host.animTim == this._host.s * 3)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            if (this._host.animTim == 1 && this._host.pBounceTY[cyc] < 2)
            {
               this._host.pBounceTY[cyc] = 2;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 4;
            }
            if (this._host.animTim == this._host.s && this._host.pBounceTY[cyc] < 1)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 5;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 8;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
            this._host.pTravelTim[cyc] = this._host.s * 2;
            this._host.pTurnSpeed[cyc] = this._host.s * 3;
         }
         if (this._host.pAnim[cyc] == 85)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 89;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 75;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 68;
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.ChangeAnim(cyc, 91);
               this._host.pBounceTY[cyc] = 1;
            }
            this._host.pTravelTim[cyc] = 10;
         }
         if (this._host.pAnim[cyc] == 86)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 65;
            }
            if (this._host.animTim == this._host.s - 1)
            {
               this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
               this._host.pInstantFrame[cyc] = this._host.animID[2] + 66;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
            }
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.ChangeAnim(cyc, 90);
               this._host.pBounceTY[cyc] = 1;
            }
            this._host.pTravelTim[cyc] = this._host.s * 2;
         }
         if (this._host.pAnim[cyc] == 87)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2 || this._host.animTim == this._host.s * 3)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 65;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 106;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 68;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.ChangeAnim(cyc, 91);
               this._host.pBounceTY[cyc] = 1;
            }
            this._host.pTravelTim[cyc] = this._host.s * 2;
         }
         if (this._host.pAnim[cyc] == 90)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = this._host.pBreathe[cyc];
            if (this._host.pAnimSeq[cyc][1] == this._host.animID[2] + 84 && this._host.pBreathe[cyc] > 20)
            {
               this._host.pBreathe[cyc] /= 2;
            }
            if (this._host.animTim < 10 && this._host.pTransition[cyc] > 20)
            {
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.pBreatheTim[cyc] <= this._host.pTransition[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][1];
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][2];
            }
            if (this._host.animTim >= 10000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.animTim >= 10010)
            {
               this._host.pAnimTim[cyc] = 100;
            }
            if (this._host.animTim >= 5 && this._host.pGrappler[cyc] == 0 && this._host.pPinner[cyc] == 0)
            {
               if (this._host.animTim < 10000)
               {
                  this._host.randy = this._host.Rnd(0, 300);
                  if (this._host.randy <= 1)
                  {
                     this._host.ChangePose(cyc, this._host.pAnim[cyc]);
                     this._host.pAnimTim[cyc] = 10000;
                  }
                  if (this._host.randy == 2)
                  {
                     this._host.ChangeAnim(cyc, 74);
                  }
                  if (this._host.randy == 3)
                  {
                     this._host.ChangeAnim(cyc, 72);
                  }
               }
               if (this._host.pDT[cyc] < this._host.optLieTim)
               {
                  if (this._host.DirPressed(cyc) || this._host.ActionPressed(cyc) || this._host.pControl[cyc] == 0)
                  {
                     this._host.GetUp(cyc, 92);
                  }
                  this._host.TriggerGroundTaunt(cyc);
               }
            }
            this._host.pTravelTim[cyc] = 5;
         }
         if (this._host.pAnim[cyc] == 91)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = this._host.pBreathe[cyc];
            if (this._host.animTim < 10 && this._host.pTransition[cyc] > 20)
            {
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.pBreatheTim[cyc] > this._host.pBreathe[cyc])
            {
               this._host.pBreatheTim[cyc] = 1;
            }
            if (this._host.pBreatheTim[cyc] <= this._host.pTransition[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][1];
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.pAnimSeq[cyc][2];
            }
            if (this._host.animTim >= 10000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 68;
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.animTim >= 10010)
            {
               this._host.pAnimTim[cyc] = 100;
            }
            if (this._host.animTim >= 5 && this._host.pGrappler[cyc] == 0)
            {
               if (this._host.animTim < 10000)
               {
                  this._host.randy = this._host.Rnd(0, 300);
                  if (this._host.randy <= 1)
                  {
                     this._host.ChangePose(cyc, this._host.pAnim[cyc]);
                     this._host.pAnimTim[cyc] = 10000;
                  }
                  if (this._host.randy == 2)
                  {
                     this._host.ChangeAnim(cyc, 71);
                  }
                  if (this._host.randy == 3)
                  {
                     this._host.ChangeAnim(cyc, 73);
                  }
               }
               if (this._host.pRopes[cyc] > 0 && this._host.pDT[cyc] >= this._host.optLieTim)
               {
                  this._host.pDT[cyc] = this._host.optLieTim - 1;
               }
               if (this._host.pDT[cyc] < this._host.optLieTim)
               {
                  if (this._host.DirPressed(cyc) || this._host.ActionPressed(cyc) || this._host.pControl[cyc] == 0)
                  {
                     this._host.GetUp(cyc, 70);
                  }
               }
            }
            if (this._host.pGrappler[cyc] > 0 || this._host.pPinner[cyc] > 0)
            {
               this._host.ChangeAnim(cyc, 73);
            }
            this._host.pTravelTim[cyc] = 5;
         }
         if (this._host.pAnim[cyc] == 92)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 10;
            this._host.s = 5;
            if (this._host.pDT[cyc] <= 0 && this._host.pOldAnim[cyc] != 319)
            {
               this._host.pTransition[cyc] = 5;
               this._host.s = 4;
            }
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
            }
            if (this._host.animTim >= 0 && this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 49;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 50;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 51;
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.ChangeAnim(cyc, 93);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
               this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
               this._host.pInstantFrame[cyc] = this._host.animID[2] + 23;
            }
            this._host.pTravelTim[cyc] = this._host.s * 2;
         }
         if (this._host.pAttack[cyc] > 0 && this._host.pAnim[cyc] >= 93 && this._host.pAnim[cyc] <= 94 && this._host.pDT[cyc] < this._host.optLieTim)
         {
            if (this._host.matchKOs != 2 || this._host.pDT[cyc] <= 0 || this._host.LegalMan(cyc) == 0)
            {
               this._host.v = this._host.pFoc[cyc];
               if (this._host.v > 0)
               {
                  this._host.viable = this._host.AttackViable(this._host.v);
                  if (this._host.viable >= 1 && this._host.viable <= 2 && this._host.pGround[cyc] == this._host.pGround[this._host.v])
                  {
                     if (this._host.Facing(cyc, this._host.pX[this._host.v], this._host.pZ[this._host.v], 90) < 0)
                     {
                        this._host.ChangeAnim(cyc, 1082);
                     }
                  }
               }
               else
               {
                  this._host.ChangeAnim(cyc, 1082);
               }
            }
         }
         if (this._host.pAnim[cyc] == 93)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = this._host.pBreathe[cyc];
            if (this._host.animTim < 10 && this._host.pTransition[cyc] > 20)
            {
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.pBreatheTim[cyc] <= this._host.pTransition[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 23;
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 24;
            }
            if (this._host.animTim >= 5 || this._host.pOldAnim[cyc] == 70 || this._host.pOldAnim[cyc] == 79 || this._host.pOldAnim[cyc] == 92 || this._host.pOldAnim[cyc] == 94)
            {
               if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], this._host.pFollow[cyc]) == 0)
               {
                  if (this._host.pOldAnim[cyc] != 94 || this._host.animTim > 10)
                  {
                     this._host.pWalkTim[cyc] = 0;
                  }
                  this._host.ChangeAnim(cyc, 94);
               }
               this._host.chance = 100 + this._host.pHealth[cyc] / 10;
               this._host.randy = this._host.Rnd(0, this._host.chance);
               if (this._host.randy == 0 && this._host.pDT[cyc] > 0)
               {
                  this._host.PainSound(cyc, 0.5);
                  this._host.pDT[cyc] = this._host.optLieTim + this._host.Rnd(0, 100);
                  this._host.entScore += this._host.pPop[cyc];
               }
               if (this._host.pDT[cyc] >= this._host.optLieTim)
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(77, 78));
               }
               if (this._host.pDT[cyc] < this._host.optCrawlTim)
               {
                  if (this._host.ActionPressed(cyc) || this._host.pControl[cyc] == 0)
                  {
                     this._host.GetUp(cyc, 95);
                  }
               }
               if (this._host.pGrappler[cyc] > 0 || this._host.pPinner[cyc] > 0)
               {
                  this._host.ChangeAnim(cyc, 77);
               }
            }
         }
         if (this._host.pAnim[cyc] == 94)
         {
            this._host.angle = this._host.pA[cyc];
            this._host.speeder = this._host.pStat[cyc][4] / 200;
            this._host.pTurnSpeed[cyc] = 45;
            if (this._host.pGamepad[cyc] > 0)
            {
               this._host.speeder *= this._host.GetAnalog(this._host.pGamepad[cyc]);
            }
            if (this._host.pControl[cyc] > 0 && this._host.DirPressed(cyc))
            {
               this._host.pTA[cyc] = this._host.RequestAngle(cyc);
            }
            if (this._host.pControl[cyc] == 0)
            {
               if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], this._host.pFollow[cyc]) == 0)
               {
                  this._host.pTA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
               }
            }
            this._host.animTim = this._host.pWalkTim[cyc];
            this._host.pTransition[cyc] = 20;
            if (this._host.animTim <= 10)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 59;
            }
            if (this._host.animTim >= 11 && this._host.animTim <= 17)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 23;
               this._host.pLimbFrame[cyc][10] = this._host.animID[2] + 58;
               this._host.pLimbTransition[cyc][10] = this._host.pTransition[cyc];
            }
            if (this._host.animTim >= 18 && this._host.animTim <= 27)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 58;
            }
            if (this._host.animTim >= 28 && this._host.animTim <= 34)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 23;
               this._host.pLimbFrame[cyc][13] = this._host.animID[2] + 59;
               this._host.pLimbTransition[cyc][13] = this._host.pTransition[cyc];
            }
            if (this._host.animTim >= 34)
            {
               this._host.pWalkTim[cyc] = 0;
            }
            if (this._host.animTim == 10 || this._host.animTim == 18 || this._host.animTim == 28 || this._host.animTim == 36)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            this._host.pWalkTim[cyc] += 1;
            if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], this._host.pFollow[cyc]))
            {
               this._host.ChangeAnim(cyc, 93);
               this._host.pSatisfied[cyc] = 10;
            }
            else
            {
               this._host.pX[cyc] += this._host.AdvanceX(this._host.angle, this._host.speeder);
               this._host.pZ[cyc] += this._host.AdvanceZ(this._host.angle, this._host.speeder);
            }
            if (this._host.pDT[cyc] < this._host.optCrawlTim)
            {
               this._host.GetUp(cyc, 95);
               this._host.pTA[cyc] = this._host.pA[cyc];
            }
            this._host.chance = 100 + this._host.pHealth[cyc] / 10;
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy == 0 && this._host.pDT[cyc] > 0)
            {
               this._host.PainSound(cyc, 0.5);
               this._host.pDT[cyc] = this._host.optLieTim + this._host.Rnd(0, 100);
               this._host.entScore += this._host.pPop[cyc];
            }
            if (this._host.pDT[cyc] >= this._host.optLieTim)
            {
               this._host.ChangeAnim(cyc, this._host.Rnd(77, 78));
            }
            if (this._host.pGrappler[cyc] > 0 || this._host.pPinner[cyc] > 0)
            {
               this._host.ChangeAnim(cyc, 77);
            }
         }
         if (this._host.pAnim[cyc] == 95)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim == 1 && this._host.pDT[cyc] > 0)
            {
               this._host.SellPain(cyc, 0);
            }
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 31;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim <= 6)
            {
               this._host.pOffsetTY[cyc] += 1;
            }
            if (this._host.animTim >= 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 28;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 8)
            {
               this._host.StepSound(cyc, Math.random() / 4);
               this._host.ChangeAnim(cyc, 96);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
               if (this._host.pHP[cyc] < 100)
               {
                  this._host.pHP[cyc] = 100;
               }
            }
            this._host.pTurnSpeed[cyc] = 20;
         }
         if (this._host.pAnim[cyc] == 96)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = this._host.pBreathe[cyc];
            if (this._host.animTim < 20 && this._host.pTransition[cyc] > 20)
            {
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.pBreatheTim[cyc] <= this._host.pTransition[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 28;
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 29;
            }
            if (this._host.animTim >= 5)
            {
               this._host.chance = 100 + this._host.pHealth[cyc] / 10;
               this._host.randy = this._host.Rnd(0, this._host.chance);
               if (this._host.randy == 0 && this._host.pDT[cyc] > 0)
               {
                  this._host.PainSound(cyc, 0.5);
                  this._host.pDT[cyc] = this._host.optCrawlTim + this._host.Rnd(0, 100);
                  this._host.entScore += this._host.pPop[cyc];
               }
               if (this._host.pDT[cyc] >= this._host.optCrawlTim && this._host.pRopes[cyc] == 0)
               {
                  this._host.ChangeAnim(cyc, 79);
               }
               if (this._host.pDT[cyc] <= 0)
               {
                  if (this._host.DirPressed(cyc) || this._host.ActionPressed(cyc) || this._host.pControl[cyc] == 0)
                  {
                     this._host.ChangeAnim(cyc, 97);
                     this._host.FindRollOuts(cyc);
                     if (this._host.matchState > 0 && this._host.matchKOs == 2 && this._host.LegalMan(cyc) && this._host.pOutCount[cyc] > 5)
                     {
                        this._host.Pop(cyc, -1, 1);
                     }
                  }
               }
               else
               {
                  if (this._host.Rnd(0, 200) == 0)
                  {
                     this._host.pDizzy[cyc] = this._host.Rnd(25, 125);
                  }
                  if (this._host.pDizzy[cyc] > 0)
                  {
                     this._host.ChangeAnim(cyc, 97);
                  }
               }
            }
         }
         if (this._host.pAnim[cyc] == 97)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 0)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 28;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 0 && this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 32;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 4)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim >= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[1] + 63;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 7)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
            this._host.chance = 100 + this._host.pHealth[cyc] / 10;
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy == 0 && this._host.pDT[cyc] > 0)
            {
               this._host.PainSound(cyc, 0.5);
               this._host.pHP[cyc] = 0;
            }
            this._host.pTurnSpeed[cyc] = 10;
         }
         if (this._host.pAnim[cyc] == 98)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim <= 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 35;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 4 || this._host.animTim == 12)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim == 5)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= 5 && this._host.animTim <= 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 87;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 10 && this._host.animTim <= 14)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 28;
               this._host.pTransition[cyc] = 20;
            }
            if (this._host.animTim >= 14)
            {
               this._host.ChangeAnim(cyc, 96);
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
               if (this._host.pHP[cyc] < 100)
               {
                  this._host.pHP[cyc] = 100;
               }
            }
            this._host.pTravelTim[cyc] = 10;
         }
         if (this._host.pAnim[cyc] == 99)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.animTim == this._host.s || this._host.animTim == this._host.s * 2)
            {
               this._host.StepSound(cyc, Math.random() / 4);
            }
            if (this._host.animTim <= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 107;
               this._host.pSting[cyc] = 1;
            }
            if (this._host.animTim == this._host.s + 1)
            {
               this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
            }
            if (this._host.animTim == this._host.s * 2)
            {
               this._host.animTim += 1;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim > this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 108;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= this._host.s * 3)
            {
               this._host.FindImpacts(cyc, 0, 20, 30, 3, 0);
            }
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 109;
               this._host.pOffsetTY[cyc] -= 5;
            }
            if (this._host.animTim == this._host.s * 3)
            {
               this._host.pOffsetTY[cyc] -= 5;
            }
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 4)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 0, 0);
            }
            if (this._host.animTim > this._host.s * 3 + 1 && this._host.animTim < this._host.s * 4)
            {
               this._host.animTim = this._host.s * 4;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim == this._host.s * 4)
            {
               this._host.ProduceSound(this._host.sHardFall, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
            }
            if (this._host.animTim > this._host.s * 3 && this._host.animTim <= this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 110;
            }
            if (this._host.animTim > this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 8;
               this._host.Advance(cyc, this._host.pA[cyc], 0.5);
               this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
            }
            if (this._host.animTim == this._host.s * 5)
            {
               this._host.pBounceTY[cyc] = 1;
            }
            if (this._host.animTim >= this._host.s * 5 && this._host.animTim <= this._host.s * 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 79;
            }
            if (this._host.animTim >= this._host.s * 6)
            {
               this._host.ChangeAnim(cyc, 97);
            }
            if (this._host.pAnim[cyc] != 99)
            {
               this._host.pBreatheTim[cyc] = this._host.pBreathe[cyc] / 2;
               if (this._host.pHP[cyc] < 100)
               {
                  this._host.pHP[cyc] = 100;
               }
            }
            if (this._host.animTim == this._host.s * 5 && this._host.Rnd(0, this._host.pStat[cyc][4]) < 10)
            {
               this._host.PainSound(cyc, 0.5);
               this._host.pHP[cyc] = 0;
            }
            if (this._host.animTim >= this._host.s * 5 && this._host.pHP[cyc] < 0)
            {
               this._host.ChangeAnim(cyc, 0);
            }
            this._host.pTurnSpeed[cyc] = 10;
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 4)
            {
               this._host.Advance(cyc, this._host.pA[cyc], 1);
            }
         }
         if (this._host.pTravelTim[cyc] > 0)
         {
            if (this._host.pOldAnim[cyc] == 265 && this._host.pTravel[cyc] > 0)
            {
               this._host.pA[cyc] -= this._host.pTravel[cyc] * 10;
            }
            this._host.pX[cyc] += this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pZ[cyc] += this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / this._host.pTravelTim[cyc];
         }
         else
         {
            this._host.pTravel[cyc] = 0;
         }
      }

      public function CollapseViable(cyc:int):int
      {
         var viable:int = 0;
         var anim:int = 0;
         viable = 0;
         anim = int(this._host.pAnim[cyc]);
         if (anim == 0)
         {
            viable = 1;
         }
         if (anim >= 10 && anim <= 15)
         {
            viable = 1;
         }
         if (anim == 24 || anim == 27 || anim >= 30 && anim <= 32)
         {
            viable = 1;
         }
         if (anim == 25 || anim == 28 || anim == 1300)
         {
            viable = 1;
         }
         if (anim >= 40 && anim <= 49)
         {
            viable = 1;
         }
         if (anim >= 50 && anim <= 51)
         {
            viable = 1;
         }
         if (anim == 96 || anim == 97)
         {
            viable = 1;
         }
         if (anim >= 102 && anim <= 104 && this._host.pAnimTim[cyc] >= 3)
         {
            viable = 1;
         }
         if (anim > 1000 && anim <= 1300)
         {
            if (this._host.AttackViable(cyc) == 1 || this._host.AttackViable(cyc) == 2)
            {
               viable = 1;
            }
         }
         if (anim >= 501 && anim <= 504)
         {
            viable = 1;
         }
         return viable;
      }

      public function TriggerFall(cyc:int):void
      {
         var bigFall:int = 0;
         var v:int = 0;
         var plat:int = 0;
         trace("Falling from anim " + this._host.pAnim[cyc]);
         if (this._host.pAnim[cyc] == 15)
         {
            this._host.pX[cyc] = this._host.pOldX[cyc];
            this._host.pZ[cyc] = this._host.pOldZ[cyc];
         }
         bigFall = 0;
         v = 0;
         plat = int(this._host.pPlatform[cyc]);
         if (plat > 10 && plat < 100)
         {
            bigFall = 1;
         }
         if (plat > 100 && plat < 1000 && this._host.pY[cyc] > this._host.pGround[cyc] + 5)
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               bigFall = 1;
            }
            if (this._host.pY[cyc] < this._host.iY[plat - 100] + this._host.iHeight[this._host.iType[plat - 100]])
            {
               bigFall = 1;
               if (this._host.Facing(cyc, this._host.iX[plat - 100], this._host.iZ[plat - 100], 90) > 0)
               {
                  if (this._host.iType[plat - 100] != 2)
                  {
                     this._host.pTravelA[cyc] = this._host.pA[cyc] + this._host.Rnd(90, 270);
                  }
                  else
                  {
                     this._host.pTravelA[cyc] = this._host.Rnd(0, 359);
                  }
               }
            }
         }
         if (plat > 1000 && this._host.Rnd(0, 1) == 0)
         {
            bigFall = 1;
         }
         if (plat >= 1 && plat <= 8)
         {
            if (this._host.Rnd(0, 2) == 0 || this._host.pY[cyc] > this._host.pGround[cyc] + 5)
            {
               bigFall = 1;
            }
            if (this._host.pAnim[cyc] == 32 && bigFall == 0)
            {
               if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -15))
               {
                  this._host.pPlatform[cyc] = 0;
                  plat = 0;
                  trace("Keeping springboarder inside");
               }
            }
         }
         if (plat == 0 && this._host.pY[cyc] > this._host.pGround[cyc] + 5)
         {
            bigFall = 1;
         }
         if (this._host.arenaCage > 0)
         {
            if (plat >= 1 && plat <= 8 && this._host.pY[cyc] < this._host.pGround[cyc] + 5)
            {
               bigFall = 0;
            }
            if (plat >= 31 && plat <= 38 && this._host.pY[cyc] < this._host.pGround[cyc] + 5 && this._host.pAnim[cyc] != 43)
            {
               if (this._host.matchState > 0 && this._host.matchCountOuts == 4 && Boolean(this._host.LegalMan(cyc)))
               {
                  this._host.chance = 4;
               }
               else
               {
                  this._host.chance = 1;
               }
               if (this._host.Rnd(0, this._host.chance) == 0)
               {
                  if (this._host.no_ropes > 0)
                  {
                     this._host.pPlatform[cyc] = plat - 30;
                  }
                  else
                  {
                     this._host.pPlatform[cyc] = 0;
                  }
                  bigFall = 0;
                  plat = int(this._host.pPlatform[cyc]);
               }
            }
         }
         if (this._host.ringShape == 4 && (plat == 2 || plat == 8) && this._host.pY[cyc] < this._host.pGround[cyc] + 5)
         {
            bigFall = 0;
         }
         if (this._host.no_ropes == 0 && plat == 0 && this._host.pGround[cyc] == this._host.ringGround && this._host.arenaCage == 0)
         {
            if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -30) == 0)
            {
               plat = this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc]);
               if (this._host.AngleDistance(this._host.pA[cyc], this._host.ropeA[plat] - 90) <= 90 && this._host.Rnd(0, 1) == 0)
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(682, 683));
                  this._host.pPlatform[cyc] = plat;
                  bigFall = 0;
               }
               else if (this._host.Rnd(0, 2) == 0)
               {
                  bigFall = 1;
                  this._host.pPlatform[cyc] = plat;
               }
               if (this._host.ringShape == 4 && (plat == 2 || plat == 8))
               {
                  this._host.ChangeAnim(cyc, 50);
                  bigFall = 0;
                  plat = 0;
                  this._host.pPlatform[cyc] = 0;
                  trace("Negating channel fall");
               }
            }
         }
         if (bigFall > 0)
         {
            this._host.pTravel[cyc] = this._host.Rnd(20, 40);
            if (this._host.pAnim[cyc] == 43 && this._host.pAnimTim[cyc] >= 15 && this._host.Rnd(0, 1) == 0)
            {
               this._host.ChangeAnim(cyc, 692);
               this._host.pTravelA[cyc] = this._host.pA[cyc];
               this._host.pFallA[cyc] = this._host.pTravelA[cyc];
               this._host.pTravel[cyc] = this._host.Rnd(20, 25);
               trace("Falling over edge of cage with travel of " + this._host.pTravel[cyc]);
            }
            this._host.pLandX[cyc] = this._host.pX[cyc] + this._host.AdvanceX(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pLandZ[cyc] = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            if (this._host.pAnim[cyc] != 692)
            {
               this._host.ChangeAnim(cyc, 690);
            }
         }
         if (bigFall == 0 && this._host.Rnd(0, 1) == 0)
         {
            this._host.FindCornerSlumps(cyc, this._host.pTravelA[cyc]);
         }
         if (bigFall == 0 && this._host.pAnim[cyc] != 500)
         {
            this._host.FindFallOuts(cyc, this._host.pTravelA[cyc], 1, 1);
         }
         if (bigFall == 0 && this._host.pAnim[cyc] != 500 && this._host.pAnim[cyc] != 680 && this._host.pAnim[cyc] != 681)
         {
            this._host.anim = 620;
            this._host.randy = this._host.Rnd(0, 5);
            if (this._host.randy <= 1)
            {
               this._host.anim = this._host.Rnd(630, 631);
            }
            if (this._host.randy == 2)
            {
               this._host.anim = 621;
            }
            if (this._host.AngleDistance(this._host.pTravelA[cyc], this._host.pA[cyc]) > 90)
            {
               this._host.randy = this._host.Rnd(1, 7);
               if (this._host.randy == 1)
               {
                  this._host.anim = 620;
               }
               if (this._host.randy == 2)
               {
                  this._host.anim = 622;
               }
               if (this._host.randy == 3)
               {
                  this._host.anim = 623;
               }
               if (this._host.randy == 4)
               {
                  this._host.anim = 624;
               }
               if (this._host.randy == 5)
               {
                  this._host.anim = 640;
               }
            }
            if (this._host.AngleDistance(this._host.pTravelA[cyc], this._host.pA[cyc]) <= 90)
            {
               this._host.randy = this._host.Rnd(0, 5);
               if (this._host.randy == 1)
               {
                  this._host.anim = 632;
               }
               if (this._host.randy == 2)
               {
                  this._host.anim = 633;
               }
               if (this._host.randy == 3)
               {
                  this._host.anim = 641;
               }
               if (this._host.randy == 4)
               {
                  this._host.anim = 634;
               }
            }
            if (this._host.Rnd(0, 2) == 0 || this._host.anim == 0 || plat >= 1 && plat <= 8 && this._host.BetweenRings(this._host.pX[cyc], this._host.pZ[cyc]) == 0)
            {
               if (this._host.AngleDistance(this._host.pTravelA[cyc], this._host.pA[cyc] + 90) <= 90)
               {
                  this._host.anim = this._host.Rnd(600, 602);
                  if (plat >= 1 && plat <= 8)
                  {
                     this._host.anim = 602;
                  }
                  if (this._host.anim == 600)
                  {
                     this._host.pTravelA[cyc] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.anim == 601)
                  {
                     this._host.pTravelA[cyc] = this._host.pA[cyc] + this._host.Rnd(45, 180);
                  }
                  if (this._host.anim == 602)
                  {
                     this._host.pTravelA[cyc] = this._host.pA[cyc] + this._host.Rnd(10, 180);
                  }
               }
               else
               {
                  this._host.anim = this._host.Rnd(610, 612);
                  if (plat >= 1 && plat <= 8)
                  {
                     this._host.anim = 612;
                  }
                  if (this._host.anim == 610)
                  {
                     this._host.pTravelA[cyc] = this._host.pA[cyc] - 180;
                  }
                  if (this._host.anim == 611)
                  {
                     this._host.pTravelA[cyc] = this._host.pA[cyc] - this._host.Rnd(45, 180);
                  }
                  if (this._host.anim == 612)
                  {
                     this._host.pTravelA[cyc] = this._host.pA[cyc] - this._host.Rnd(10, 180);
                  }
               }
            }
            if (this._host.arenaCage == 0 && plat >= 1 && plat <= 8 && this._host.Rnd(0, 1) == 0)
            {
               if (this._host.BetweenRings(this._host.pX[cyc], this._host.pZ[cyc]) == 0)
               {
                  this._host.anim = 682;
               }
            }
            this._host.ChangeAnim(cyc, this._host.anim);
            if (this._host.ScalingItem(cyc))
            {
               this._host.pPlatform[cyc] = 0;
            }
         }
         if (this._host.pAnim[cyc] == 682)
         {
            this._host.pAnimTim[cyc] = -6;
         }
         if (this._host.pAnim[cyc] == 683)
         {
            this._host.pAnimTim[cyc] = -12;
         }
         v = int(this._host.pGrappling[cyc]);
         if (v > 0)
         {
            this._host.ChangeAnim(v, 0);
            this._host.pAnimTim[v] = -5;
            this._host.pGrappler[v] = 0;
            this._host.pGrappling[cyc] = 0;
         }
         v = int(this._host.pGrappler[cyc]);
         if (v > 0)
         {
            this._host.ChangeAnim(v, 0);
            this._host.pAnimTim[v] = -5;
            this._host.pGrappling[v] = 0;
            this._host.pGrappler[cyc] = 0;
         }
         if (this._host.pDT[cyc] <= 0)
         {
            this._host.pDT[cyc] = this._host.GetDT(cyc, 100);
         }
         this._host.pHP[cyc] = this._host.pHealth[cyc] / 5;
         if (this._host.pHP[cyc] < 200)
         {
            this._host.pHP[cyc] = 200;
         }
         this._host.pBreathe[cyc] = this._host.Rnd(10, 20);
         this._host.pRun[cyc] = 0;
         this._host.ResetStings(cyc);
      }

      public function SellBackFall(cyc:int):void
      {
         var anim:int = 0;
         anim = this._host.Rnd(710, 715);
         if (anim == 711 && this._host.Rnd(0, 1) == 0)
         {
            anim = 716;
         }
         if (anim == 711 || anim == 716)
         {
            if (this._host.Rnd(0, 2) > 0 || this._host.pAnim[cyc] == 702)
            {
               anim = 710;
            }
         }
         if (this._host.pAnim[cyc] == 707)
         {
            if (anim >= 714 && anim <= 715)
            {
               anim = 710;
            }
            if (anim == 712)
            {
               anim = 713;
            }
         }
         if (this._host.pAnim[cyc] == 695 || this._host.pAnim[cyc] == 640)
         {
            this._host.chance = 1;
         }
         else
         {
            this._host.chance = 4;
         }
         if (this._host.pAnim[cyc] == 623)
         {
            this._host.chance = 2;
         }
         if (this._host.Rnd(0, this._host.chance) == 0)
         {
            anim = 730;
         }
         if (this._host.Rnd(0, this._host.chance * 2) == 0)
         {
            anim = 92;
         }
         if (this._host.pAnim[cyc] == 623)
         {
            this._host.chance = 2;
         }
         else
         {
            this._host.chance = 4;
         }
         if (this._host.Rnd(0, this._host.chance) == 0)
         {
            anim = 72;
         }
         if (this._host.pAnim[cyc] != 640 && this._host.pAnim[cyc] != 695 && this._host.pAnim[cyc] != 730)
         {
            if (this._host.Rnd(0, 10) == 0)
            {
               anim = 76;
            }
         }
         if (this._host.AngleDistance(this._host.pTravelA[cyc], this._host.pA[cyc]) > 90)
         {
            this._host.chance = 15;
         }
         else
         {
            this._host.chance = 45;
         }
         this._host.randy = this._host.Rnd(0, this._host.chance);
         if (this._host.randy <= 1 && this._host.pAnim[cyc] != 692 && this._host.pAnim[cyc] != 700 && this._host.pAnim[cyc] != 702 && this._host.pAnim[cyc] != 707)
         {
            anim = 702;
         }
         if (this._host.AngleDistance(this._host.pTravelA[cyc], this._host.pA[cyc]) <= 90)
         {
            this._host.chance = 15;
         }
         else
         {
            this._host.chance = 45;
         }
         this._host.randy = this._host.Rnd(0, this._host.chance);
         if (this._host.randy == 1 && this._host.pAnim[cyc] != 700 && this._host.pAnim[cyc] != 702 && this._host.pAnim[cyc] != 707 && this._host.pAnim[cyc] != 711)
         {
            anim = 703;
         }
         this._host.ChangeAnim(cyc, anim);
         if (anim == 702 || anim == 706)
         {
            this._host.pAnimTim[cyc] = -3;
         }
      }

      public function SellFrontFall(cyc:int):void
      {
         var anim:int = 0;
         anim = this._host.Rnd(720, 721);
         if (this._host.pAnim[cyc] == 693 && anim == 721)
         {
            anim = 700;
         }
         if (this._host.pAnim[cyc] == 696 || this._host.pAnim[cyc] == 641)
         {
            this._host.chance = 1;
         }
         else
         {
            this._host.chance = 4;
         }
         if (this._host.Rnd(0, this._host.chance) == 0 && this._host.pAnim[cyc] != 683 && this._host.pAnim[cyc] != 1221 && this._host.pAnim[cyc] != 1361)
         {
            anim = 731;
         }
         if (this._host.Rnd(0, 4) == 0)
         {
            anim = 73;
         }
         if (this._host.AngleDistance(this._host.pTravelA[cyc], this._host.pA[cyc]) <= 90)
         {
            this._host.chance = 15;
         }
         else
         {
            this._host.chance = 45;
         }
         this._host.randy = this._host.Rnd(0, this._host.chance);
         if (this._host.randy == 1)
         {
            anim = 700;
         }
         if (this._host.randy == 2)
         {
            anim = 707;
         }
         if (this._host.AngleDistance(this._host.pTravelA[cyc], this._host.pA[cyc]) > 90)
         {
            this._host.chance = 15;
         }
         else
         {
            this._host.chance = 45;
         }
         this._host.randy = this._host.Rnd(0, this._host.chance);
         if (this._host.randy == 1)
         {
            anim = 704;
         }
         this._host.ChangeAnim(cyc, anim);
      }

      public function SellBackLanding(seller:int):int
      {
         var sellFrame:int = 0;
         sellFrame = this._host.animID[7] + 96;
         if (seller == 2)
         {
            sellFrame = this._host.animID[2] + 77;
         }
         if (seller == 3)
         {
            sellFrame = this._host.animID[2] + 91;
         }
         if (seller == 4)
         {
            sellFrame = this._host.animID[8] + 83;
         }
         if (seller == 5)
         {
            sellFrame = this._host.animID[8] + 85;
         }
         return sellFrame;
      }

      public function ChangePose(cyc:int, anim:int):void
      {
         var oldAnim:int = 0;
         oldAnim = int(this._host.pAnimSeq[cyc][1]);
         do
         {
            if (anim == 90)
            {
               this._host.randy = this._host.Rnd(1, 4);
               if (this._host.randy == 1)
               {
                  this._host.pAnimSeq[cyc][1] = this._host.animID[2] + 47;
                  this._host.pAnimSeq[cyc][2] = this._host.animID[2] + 48;
               }
               if (this._host.randy == 2)
               {
                  this._host.pAnimSeq[cyc][1] = this._host.animID[2] + 69;
                  this._host.pAnimSeq[cyc][2] = this._host.animID[2] + 70;
               }
               if (this._host.randy == 3)
               {
                  this._host.pAnimSeq[cyc][1] = this._host.animID[0] + 38;
                  this._host.pAnimSeq[cyc][2] = this._host.animID[0] + 39;
               }
               if (this._host.randy == 4 || this._host.pInjured[cyc] == 10)
               {
                  this._host.pAnimSeq[cyc][1] = this._host.animID[0] + 45;
                  this._host.pAnimSeq[cyc][2] = this._host.animID[0] + 46;
               }
            }
            if (anim == 91)
            {
               this._host.randy = this._host.Rnd(1, 4);
               if (this._host.randy == 1)
               {
                  this._host.pAnimSeq[cyc][1] = this._host.animID[2] + 17;
                  this._host.pAnimSeq[cyc][2] = this._host.animID[2] + 18;
               }
               if (this._host.randy == 2)
               {
                  this._host.pAnimSeq[cyc][1] = this._host.animID[2] + 82;
                  this._host.pAnimSeq[cyc][2] = this._host.animID[2] + 83;
               }
               if (this._host.randy == 3)
               {
                  this._host.pAnimSeq[cyc][1] = this._host.animID[2] + 84;
                  this._host.pAnimSeq[cyc][2] = this._host.animID[2] + 85;
               }
               if (this._host.randy == 4 || this._host.pInjured[cyc] == 10)
               {
                  this._host.pAnimSeq[cyc][1] = this._host.animID[0] + 47;
                  this._host.pAnimSeq[cyc][2] = this._host.animID[0] + 48;
               }
            }
         }
         while (this._host.pAnimSeq[cyc][1] == oldAnim && this._host.pAnimTim[cyc] > 0 && this._host.pInjured[cyc] == 0);

         if (this._host.pPinner[cyc] == 0)
         {
            this._host.SellPain(cyc, 0);
         }
      }

      public function SellViable(cyc:int, side:int):int
      {
         var viable:int = 0;
         var anim:int = 0;
         viable = 1;
         anim = int(this._host.pAnim[cyc]);
         if (side > 0)
         {
            if (anim >= 1102 && anim <= 1109)
            {
               viable = 0;
            }
            if (anim == 1290)
            {
               viable = 0;
            }
            if (anim == 1302 || anim == 1304 || anim == 1305)
            {
               viable = 0;
            }
         }
         if (anim == 83)
         {
            viable = 0;
         }
         if (anim == 98)
         {
            viable = 0;
         }
         if (anim >= 201 && anim <= 209)
         {
            viable = 0;
         }
         if (anim >= 302 && anim <= 309)
         {
            viable = 0;
         }
         if (anim == 410 || anim == 450)
         {
            viable = 0;
         }
         if (anim >= 1001 && anim < 1100)
         {
            viable = 0;
         }
         return viable;
      }

      public function SellPain(cyc:int, area:int):void
      {
         var seller:int = 0;
         seller = 0;
         if (area == 0)
         {
            area = this._host.Rnd(2, 3);
         }
         if (area == 2)
         {
            this._host.randy = this._host.Rnd(1, 20);
            if (this._host.pAnim[cyc] == -1)
            {
               this._host.randy = this._host.Rnd(1, 10);
            }
            if (this._host.randy == 1 || this._host.pInjured[cyc] == 5)
            {
               seller = this._host.animID[2] + 84;
            }
            if (this._host.randy == 2 || this._host.pInjured[cyc] == 6)
            {
               seller = this._host.animID[0] + 40;
            }
            if (this._host.randy == 3 || this._host.pInjured[cyc] == 7)
            {
               seller = this._host.animID[0] + 41;
            }
            if (this._host.randy == 4 || this._host.pInjured[cyc] == 4)
            {
               seller = this._host.animID[0] + 44;
            }
            if (this._host.randy == 5 || this._host.pInjured[cyc] == 8)
            {
               seller = this._host.animID[0] + 49;
            }
            if (this._host.randy >= 2 && this._host.randy <= 3 && this._host.pAnim[cyc] == 90)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[0] + 38;
               this._host.pAnimSeq[cyc][2] = this._host.animID[0] + 39;
            }
            if ((this._host.randy == 1 || this._host.randy == 4 || this._host.randy == 5) && this._host.pAnim[cyc] == 91)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[2] + 84;
               this._host.pAnimSeq[cyc][2] = this._host.animID[2] + 85;
            }
         }
         if (area == 3)
         {
            this._host.randy = this._host.Rnd(1, 20);
            if (this._host.pAnim[cyc] == -1)
            {
               this._host.randy = this._host.Rnd(1, 8);
            }
            if (this._host.randy == 1 || this._host.pInjured[cyc] == 1)
            {
               seller = this._host.animID[11] + 87;
            }
            if (this._host.randy == 2 || this._host.pInjured[cyc] == 2)
            {
               seller = this._host.animID[0] + 42;
            }
            if (this._host.randy == 3 || this._host.pInjured[cyc] == 3)
            {
               seller = this._host.animID[0] + 43;
            }
            if (this._host.randy == 4 || this._host.pInjured[cyc] == 4)
            {
               seller = this._host.animID[0] + 44;
            }
         }
         if (seller > 0)
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.pLeftSell[cyc] = seller;
            }
            else
            {
               this._host.pRightSell[cyc] = seller;
            }
            this._host.pSellTim[cyc] = this._host.Rnd(20, 150);
         }
         if (this._host.pLeftSell[cyc] > 0 && this._host.pRightSell[cyc] > 0)
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.pLeftSell[cyc] = 0;
            }
            else
            {
               this._host.pRightSell[cyc] = 0;
            }
         }
      }

      public function RemoveSelling(cyc:int, risk:int):void
      {
         if (this._host.Rnd(0, risk) == 0)
         {
            this._host.pLeftSell[cyc] = 0;
         }
         if (this._host.Rnd(0, risk) == 0)
         {
            this._host.pRightSell[cyc] = 0;
         }
      }

      public function GetUp(cyc:int, prefer:int):void
      {
         var anim:int = 0;
         var v:int = 0;
         anim = prefer;
         v = int(this._host.pFoc[cyc]);
         if (this._host.pAnim[cyc] == 80 || this._host.pAnim[cyc] == 90)
         {
            if (this._host.pAnim[cyc] == 90 && this._host.Rnd(0, 2) == 0)
            {
               anim = 76;
               this._host.pTravelA[cyc] = this._host.pA[cyc] + 90;
               this._host.pTravel[cyc] = this._host.RndDec(0, 0.5);
            }
            if (this._host.pDT[cyc] < this._host.optCrawlTim && this._host.pHP[cyc] > 0 && this._host.pOldAnim[cyc] != 58 && this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0)
            {
               this._host.randy = this._host.Rnd(0, 10);
               if (this._host.randy <= 1)
               {
                  if (v == 0 || this._host.Facing(cyc, this._host.pX[v], this._host.pZ[v], 90) > 0)
                  {
                     anim = 75;
                  }
               }
               if (this._host.randy == 3)
               {
                  anim = 98;
               }
               if (this._host.randy == 4 && this._host.pStat[cyc][4] >= 75)
               {
                  if (this._host.Facing(cyc, this._host.pTX[cyc], this._host.pTZ[cyc], 90) < 0)
                  {
                     anim = 702;
                     this._host.pTravelA[cyc] = this._host.pA[cyc] + 180;
                     this._host.pTravel[cyc] = 2;
                  }
               }
               if (this._host.randy == 5 && this._host.pStat[cyc][4] >= 80)
               {
                  anim = 99;
               }
            }
            this._host.ChangeAnim(cyc, anim);
         }
         else
         {
            if (this._host.pDT[cyc] < this._host.optCrawlTim && this._host.pHP[cyc] > 0 && this._host.pOldAnim[cyc] != 59 && this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0)
            {
               this._host.randy = this._host.Rnd(0, 20);
               if (this._host.randy == 0 && this._host.pStat[cyc][4] >= 75)
               {
                  if (this._host.Facing(cyc, this._host.pTX[cyc], this._host.pTZ[cyc], 90) > 0)
                  {
                     anim = 700;
                     this._host.pTravelA[cyc] = this._host.pA[cyc];
                     this._host.pTravel[cyc] = 2;
                  }
               }
            }
            this._host.FindRollOuts(cyc);
         }
         if (this._host.pAnim[cyc] != 38)
         {
            this._host.ChangeAnim(cyc, anim);
         }
      }

      public function TriggerGroundTaunt(cyc:int):void
      {
         var anim:int = 0;
         var v:int = 0;
         anim = 83;
         v = int(this._host.pFoc[cyc]);
         if (this._host.pControl[cyc] > 0 && this._host.padTaunt[this._host.pGamepad[cyc]] > 0 || this._host.pControl[cyc] == 0 && this._host.Rnd(0, 100) == 0)
         {
            if (v == 0 || this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[v], this._host.pZ[v]) > 30)
            {
               this._host.ChangeAnim(cyc, anim);
            }
         }
      }

      public function FindFallOuts(cyc:int, travelA:Number, startTim:int, chance:int):void
      {
         var faller:int = 0;
         if (this._host.no_ropes > 0 && this._host.pGround[cyc] == this._host.ringGround && this._host.pY[cyc] == this._host.pGround[cyc] && this._host.pPlatform[cyc] == 0 && this._host.Rnd(0, chance) == 0)
         {
            if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -27) == 0)
            {
               this._host.projectX = this._host.pX[cyc] + this._host.AdvanceX(travelA, 10);
               this._host.projectZ = this._host.pZ[cyc] + this._host.AdvanceZ(travelA, 10);
               this._host.plat = this._host.NearestRopes(this._host.projectX, this._host.projectZ);
               if (this._host.AngleDistance(travelA, this._host.ropeA[this._host.plat]) < 90)
               {
                  if (this._host.AngleDistance(this._host.pA[cyc], this._host.ropeA[this._host.plat]) > 90 || this._host.pAnim[cyc] == 15 && this._host.pAnimTim[cyc] > 1)
                  {
                     this._host.ChangeAnim(cyc, 680);
                     this._host.pTravel[cyc] = 1;
                  }
                  else
                  {
                     this._host.ChangeAnim(cyc, 681);
                     this._host.pTravel[cyc] = 1.75;
                  }
                  this._host.pAnimTim[cyc] = startTim;
                  this._host.pTravelA[cyc] = this._host.ropeA[this._host.plat];
                  this._host.pPlatform[cyc] = this._host.plat;
                  if (startTim > 4)
                  {
                     this._host.AgonyVoice(cyc, 1, Math.random() / 2);
                     this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
                  }
                  this._host.ropeAnim[this._host.plat] = 50 + this._host.RopeSegment(this._host.plat, this._host.pX[cyc], this._host.pZ[cyc]);
                  this._host.ropeAnimTim[this._host.plat] = 0;
                  this._host.RopeSound(cyc, 0.2);
               }
            }
         }
         this._host.plat = this._host.pPlatform[cyc];
         if (this._host.no_ropes > 0 && this._host.pGround[cyc] == this._host.ringGround && this._host.pY[cyc] == this._host.pGround[cyc] && this._host.plat >= 1 && this._host.plat <= 8 && this._host.Rnd(0, chance) == 0)
         {
            if (this._host.AngleDistance(travelA, this._host.ropeA[this._host.plat]) > 90)
            {
               if (this._host.AngleDistance(this._host.pA[cyc], this._host.ropeA[this._host.plat]) < 90)
               {
                  this._host.ChangeAnim(cyc, 680);
                  this._host.pTravel[cyc] = 1.5;
               }
               else
               {
                  this._host.ChangeAnim(cyc, 681);
                  this._host.pTravel[cyc] = 1.75;
               }
               this._host.pAnimTim[cyc] = startTim;
               this._host.pTravelA[cyc] = this._host.ropeA[this._host.plat] + 180;
               this._host.pPlatform[cyc] = 0;
               if (startTim > 4)
               {
                  this._host.AgonyVoice(cyc, 1, Math.random() / 2);
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               }
               this._host.ropeAnim[this._host.plat] = 50 + this._host.RopeSegment(this._host.plat, this._host.pX[cyc], this._host.pZ[cyc]);
               this._host.ropeAnimTim[this._host.plat] = 0;
               this._host.RopeSound(cyc, 0.2);
            }
         }
         if (this._host.pGround[cyc] == this._host.arenaGround && this._host.pY[cyc] == this._host.pGround[cyc] && this._host.pPlatform[cyc] == 0 && this._host.Rnd(0, chance) == 0)
         {
            this._host.projectX = this._host.pX[cyc] + this._host.AdvanceX(travelA, 2);
            this._host.projectZ = this._host.pZ[cyc] + this._host.AdvanceZ(travelA, 2);
            if (this._host.projectZ < 155)
            {
               faller = 0;
               if (this._host.InsideBarriers(this._host.projectX, this._host.projectZ, 0) != this._host.InsideBarriers(this._host.pX[cyc], this._host.pZ[cyc], 0))
               {
                  faller = 1;
               }
               if (this._host.InsideBarriers(this._host.projectX, this._host.projectZ, 16) != this._host.InsideBarriers(this._host.pX[cyc], this._host.pZ[cyc], 16))
               {
                  faller = -1;
               }
               if (faller != 0)
               {
                  if (this._host.pZ[cyc] > 114)
                  {
                     this._host.offsetZ = this._host.pZ[cyc];
                  }
                  else
                  {
                     this._host.offsetZ = 0;
                  }
                  if (faller > 0)
                  {
                     this._host.pTravelA[cyc] = this._host.SnapAngle(0, this._host.LookAngle(0, this._host.offsetZ, this._host.pX[cyc], this._host.pZ[cyc]));
                  }
                  if (faller < 0)
                  {
                     this._host.pTravelA[cyc] = this._host.SnapAngle(0, this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], 0, this._host.offsetZ));
                  }
                  if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTravelA[cyc]) > 90)
                  {
                     this._host.ChangeAnim(cyc, 680);
                     this._host.pTravel[cyc] = 1.6;
                  }
                  else
                  {
                     this._host.ChangeAnim(cyc, 681);
                     this._host.pTravel[cyc] = 1.75;
                  }
                  this._host.pAnimTim[cyc] = startTim;
                  if (startTim > 4)
                  {
                     this._host.AgonyVoice(cyc, 1, Math.random() / 2);
                     this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
                  }
               }
            }
         }
         if (this._host.arenaShape == -1)
         {
            if (this._host.pGround[cyc] == this._host.arenaGround && this._host.pY[cyc] == this._host.pGround[cyc] && this._host.pPlatform[cyc] == 0 && this._host.Rnd(0, chance) == 0)
            {
               this._host.projectX = this._host.pX[cyc] + this._host.AdvanceX(travelA, 2);
               this._host.projectZ = this._host.pZ[cyc] + this._host.AdvanceZ(travelA, 2);
               if (this._host.projectZ > 110 && this._host.projectX > -55 && this._host.projectX < 55)
               {
                  this._host.pTravelA[cyc] = 0;
                  if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTravelA[cyc]) > 90)
                  {
                     this._host.ChangeAnim(cyc, 680);
                     this._host.pTravel[cyc] = 2;
                  }
                  else
                  {
                     this._host.ChangeAnim(cyc, 681);
                     this._host.pTravel[cyc] = 2;
                  }
                  this._host.pAnimTim[cyc] = startTim;
                  if (startTim > 4)
                  {
                     this._host.AgonyVoice(cyc, 1, Math.random() / 2);
                     this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
                  }
               }
            }
         }
         if (this._host.pAnim[cyc] == 680 || this._host.pAnim[cyc] == 681)
         {
            this._host.pExcusedWorld[cyc] = 1;
            this._host.pExcusedPlays[cyc] = 1;
            this._host.pExcusedItems[cyc] = 1;
            if (this._host.pGrappling[cyc] > 0)
            {
               var gVic:int = int(this._host.pGrappling[cyc]);
               this._host.pGrappler[gVic] = 0;
               this._host.pGrappling[cyc] = 0;
               if (this._host.pAnim[gVic] == -1)
               {
                  this._host.GroundReaction(gVic, 2);
                  this._host.pTravel[gVic] = 0;
               }
            }
            if (this._host.pGrappler[cyc] > 0)
            {
               var gOwn:int = int(this._host.pGrappler[cyc]);
               this._host.pGrappling[gOwn] = 0;
               this._host.pGrappler[cyc] = 0;
               if (this._host.pAnim[gOwn] >= 200)
               {
                  this._host.ChangeAnim(gOwn, 0);
                  this._host.pTravel[gOwn] = 0;
               }
            }
            this._host.pRun[cyc] = 0;
            this._host.ResetStings(cyc);
         }
      }
   }
}
