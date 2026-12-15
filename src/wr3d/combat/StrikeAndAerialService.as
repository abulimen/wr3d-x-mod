package wr3d.combat
{
   /**
    * Concrete strike, crush, flying, parry, and status monitoring subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving 100% exact combat behavior.
    */
   public class StrikeAndAerialService implements IStrikeAndAerialService
   {
      private var _host:Object;

      public function StrikeAndAerialService(host:Object)
      {
         this._host = host;
      }

      public function MonitorStatus(cyc:int):*
      {
         var tempSpecial:int = 0;
         var healthChunk:int = 0;
         tempSpecial = int(this._host.pSpecial[cyc]);
         if (this._host.pBlood[cyc] > 1)
         {
            this._host.chance = (150 - this._host.pStat[cyc][6]) * 10;
            if (this._host.Rnd(0, this._host.chance) == 0)
            {
               this._host.pBlood[cyc] = this._host.pBlood[cyc] - 1;
            }
         }
         if (this._host.pDizzy[cyc] > 0)
         {
            this._host.pDizzy[cyc] = this._host.pDizzy[cyc] - 1;
            if (this._host.optExpressions == 0)
            {
               if (this._host.pDizzy[cyc] > this._host.pBlind[cyc])
               {
                  this._host.pBlind[cyc] = this._host.pDizzy[cyc];
               }
               this._host.pDizzy[cyc] = 0;
            }
         }
         if (this._host.pBlind[cyc] > 0)
         {
            this._host.pBlind[cyc] = this._host.pBlind[cyc] - 1;
         }
         if (tempSpecial > 0)
         {
            this._host.pDizzy[cyc] = 0;
            this._host.pBlind[cyc] = 0;
         }
         this._host.chance = 0;
         if (this._host.pInjured[cyc] > 0)
         {
            this._host.chance = 1000;
         }
         if (this._host.pDizzy[cyc] > 0 || this._host.pBlind[cyc] > 0)
         {
            if (this._host.pAnim[cyc] == 10)
            {
               this._host.chance = 200;
            }
            else
            {
               this._host.chance = 400;
            }
         }
         if (this._host.chance > 0 && this._host.pSeat[cyc] == 0)
         {
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy <= 1 && Boolean(this._host.CollapseViable(cyc)))
            {
               this._host.PainSound(cyc, Math.random());
               this._host.pHP[cyc] = 0;
            }
         }
         this._host.randy = Math.random();
         if (this._host.randy < this._host.pStat[cyc][5] / 100 || tempSpecial > 0 || this._host.gamTutorial == 99)
         {
            if (this._host.pGrappler[cyc] == 0 && this._host.pInjured[cyc] == 0 && this._host.pDizzy[cyc] == 0 && this._host.pBlind[cyc] == 0)
            {
               this._host.pHealth[cyc] += 1;
            }
            if (this._host.pHP[cyc] > 0)
            {
               this._host.pHP[cyc] += 1;
            }
         }
         if (this._host.pHealthLimit[cyc] > this._host.pHealth[cyc])
         {
            this._host.pHealthLimit[cyc] = this._host.pHealthLimit[cyc] - 1;
         }
         if (this._host.pHealthLimit[cyc] < 1250 * this._host.optLength)
         {
            this._host.pHealthLimit[cyc] = 1250 * this._host.optLength;
         }
         if (this._host.pHealth[cyc] > this._host.pHealthLimit[cyc])
         {
            this._host.pHealth[cyc] = this._host.pHealthLimit[cyc];
         }
         if (this._host.pInjured[cyc] > 0)
         {
            this._host.pHealth[cyc] = this._host.pHealth[cyc] - 1;
         }
         if (this._host.pHealth[cyc] < 0)
         {
            this._host.pHealth[cyc] = 0;
         }
         healthChunk = this._host.pHealth[cyc] / 5;
         if (healthChunk < 200)
         {
            healthChunk = 200;
         }
         if (this._host.pHP[cyc] > healthChunk)
         {
            this._host.pHP[cyc] = healthChunk;
         }
         if (this._host.pInjured[cyc] > 0 || this._host.pHealth[cyc] <= 0)
         {
            this._host.pDT[cyc] -= this._host.Rnd(0, 1);
         }
         else
         {
            this._host.pDT[cyc] = this._host.pDT[cyc] - 1;
         }
         if (this._host.pAnim[cyc] == 96)
         {
            this._host.pDT[cyc] = this._host.pDT[cyc] - 1;
         }
         if (this._host.pPinner[cyc] > 0 && this._host.pPinCount[cyc] > 0)
         {
            this._host.pDT[cyc] -= this._host.Rnd(0, 8);
         }
         if (this._host.pDT[cyc] < 0)
         {
            this._host.pDT[cyc] = 0;
         }
         if (this._host.pDT[cyc] > 0 && this._host.pAnim[cyc] != 92)
         {
            this._host.chance = 300 - this._host.pPop[cyc] * 1.5;
            this._host.chance += (5000 * this._host.optLength - this._host.pHealth[cyc]) / (10 * this._host.optLength);
            if (this._host.pInjured[cyc] > 0 || this._host.pHealth[cyc] <= 0)
            {
               this._host.chance *= 2;
            }
            if (this._host.matchActive > 2 || this._host.matchType >= 2 && this._host.matchType <= 4)
            {
               this._host.chance *= 1.25;
            }
            if (this._host.matchKOs == 2)
            {
               this._host.chance *= 2;
            }
            if (tempSpecial > 0)
            {
               this._host.chance /= 10;
            }
            if (this._host.pPinCount[cyc] > 0)
            {
               this._host.chance /= 2;
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy <= 4)
            {
               this._host.pDT[cyc] *= 0.9;
            }
            if (this._host.randy == 5)
            {
               this._host.pDT[cyc] *= 0.75;
            }
            if (this._host.randy == 6)
            {
               this._host.pDT[cyc] *= 0.5;
            }
            if (this._host.randy == 7)
            {
               this._host.pDT[cyc] = 0;
            }
         }
         if (this._host.arenaShape == -1)
         {
            if (this._host.pY[cyc] < -50)
            {
               this._host.pHealth[cyc] = 0;
               this._host.pDT[cyc] = 1000;
            }
         }
         this._host.chance = 100 + this._host.pStat[cyc][1];
         if (this._host.gamTutorial == 99 && cyc == this._host.matchPlayer)
         {
            this._host.chance = 10;
         }
         this._host.randy = this._host.Rnd(0, this._host.chance);
         if (this._host.randy <= 1)
         {
            this._host.pHeat[cyc] = this._host.pHeat[cyc] - 1;
         }
         if (this._host.pHeat[cyc] < 0)
         {
            this._host.pHeat[cyc] = 0;
         }
         if (this._host.gamTutorial == 13 && cyc == this._host.matchPlayer && this._host.pHeat[cyc] < 900)
         {
            this._host.pHeat[cyc] = 900;
         }
         if (this._host.pHeat[cyc] > 1000 || tempSpecial > 0)
         {
            this._host.pHeat[cyc] = 1000;
         }
         if (tempSpecial == 1)
         {
            this._host.pHeat[cyc] = 250;
         }
         if (tempSpecial > 0)
         {
            this._host.pSpecial[cyc] = this._host.pSpecial[cyc] - 1;
            this._host.anim = this._host.pAnim[cyc];
            if (this._host.anim >= 210 && this._host.anim < 300 || this._host.anim >= 310 && this._host.anim < 400 || this._host.anim >= 410 && this._host.anim < 500 || this._host.anim >= 510 && this._host.anim < 600 || this._host.anim >= 900 && this._host.anim < 1000)
            {
               if (this._host.pStretched[this._host.pGrappling[cyc]] == 0 && this._host.pPinning[cyc] == 0)
               {
                  this._host.pSpecial[cyc] += 1;
               }
               if (this._host.pStretched[this._host.pGrappling[cyc]] != 0)
               {
                  this._host.pSpecial[cyc] += this._host.Rnd(0, 1);
               }
            }
         }
         this._host.char = this._host.pChar[cyc];
         for (this._host.count = 2; this._host.count <= 6; ++this._host.count)
         {
            if (this._host.count != 5)
            {
               if (tempSpecial > 0)
               {
                  this._host.factor = 1.25;
               }
               else
               {
                  this._host.factor = 0.75 + this._host.pHealth[cyc] / (this._host.optLength * 5000) / 4;
               }
               if (this._host.optLevel >= 5 && this._host.pRole[cyc] == 1)
               {
                  if (this._host.pControl[cyc] > 0 || this._host.pTeam[cyc] == this._host.pTeam[this._host.matchPlayer])
                  {
                     this._host.factor -= 0.05;
                  }
                  else
                  {
                     this._host.factor += 0.05;
                  }
               }
               this._host.pStat[cyc][this._host.count] = this._host.charStat[this._host.char][this._host.count] * this._host.factor;
               if (this._host.pStat[cyc][this._host.count] > 98)
               {
                  this._host.pStat[cyc][this._host.count] = 98;
               }
            }
         }
         if (this._host.pAnger[cyc] > 0)
         {
            this._host.pAnger[cyc] = this._host.pAnger[cyc] - 1;
         }
      }

      public function Facing(cyc:int, tX:Number, tZ:Number, range:Number):int
      {
         var facing:int = 0;
         var distance:Number = NaN;
         facing = 0;
         this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], tX, tZ);
         distance = this._host.AngleDistance(this._host.pA[cyc], this._host.tA);
         if (distance <= range)
         {
            facing = 1;
         }
         if (distance > 180 - range)
         {
            facing = -1;
         }
         return facing;
      }

      public function RiskHeadDamage(cyc:int, risk:int):void
      {
         if (cyc > 0)
         {
            this._host.chance = this._host.pStat[cyc][6];
            this._host.randy = this._host.Rnd(0, this._host.chance * 2);
            if (this._host.matchBlood > 0 && this._host.matchPins == 0 && this._host.matchSubs == 0 && this._host.matchKOs == 0)
            {
               this._host.randy = this._host.Rnd(0, this._host.chance);
            }
            if (this._host.randy <= risk && this._host.optGore > 0 && this._host.pBlood[cyc] < 5)
            {
               this._host.randy = this._host.Rnd(1, 5);
               if (this._host.pBlood[cyc] < this._host.randy)
               {
                  this._host.pBlood[cyc] = this._host.randy;
               }
               else
               {
                  this._host.pBlood[cyc] += 1;
               }
               this._host.ProduceSound(this._host.sBleed, this._host.pX[cyc], this._host.pZ[cyc], this._host.pBlood[cyc] * 0.2);
               this._host.Pop(0, -2, 1);
               this._host.entScore += this._host.pPop[cyc];
               this._host.entHardcore += 100;
               if (this._host.matchState > 0 && this._host.matchBlood > 0)
               {
                  if (this._host.LegalMan(cyc))
                  {
                     this._host.entScore += this._host.pPop[cyc] * 4;
                  }
               }
               this._host.pBlind[cyc] = this._host.Rnd(this._host.pBlood[cyc] * 10, this._host.pBlood[cyc] * 40);
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy <= risk && this._host.pBlind[cyc] <= 0)
            {
               this._host.Pop(0, -1, 0);
               this._host.pBlind[cyc] = this._host.Rnd(50, 200);
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy <= risk && this._host.pDizzy[cyc] <= 0)
            {
               this._host.Pop(0, -1, 0);
               this._host.pDizzy[cyc] = this._host.Rnd(50, 200);
            }
         }
      }

      public function RiskInjury(cyc:int, bodyPart:int, risk:int):void
      {
         if (cyc > 0)
         {
            if (bodyPart == 0)
            {
               bodyPart = this._host.Rnd(1, 3);
            }
            var injuredZone:int = 1;
            if (bodyPart == 3)
            {
               injuredZone = this._host.Rnd(0, 1) == 0 ? 0 : (this._host.Rnd(0, 1) == 0 ? 2 : 3);
            }
            else if (bodyPart == 2)
            {
               injuredZone = this._host.Rnd(0, 1) == 0 ? 1 : (this._host.Rnd(0, 1) == 0 ? 2 : 3);
            }
            else if (bodyPart == 1)
            {
               injuredZone = this._host.Rnd(0, 1) == 0 ? 4 : 5;
            }
            this._host.chance = this._host.pStat[cyc][6] * 5;
            if (risk < 0)
            {
               this._host.chance *= 10;
               risk = 0;
            }
            var riskMult:Number = this._host.GetLimbDamageService().getInjuryRiskMultiplier(cyc, injuredZone);
            if (riskMult > 1.0)
            {
               this._host.chance /= riskMult;
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy <= risk && !this._host.GetLimbDamageService().isZoneInjured(cyc, injuredZone))
            {
               this._host.ProduceSound(this._host.sBend, this._host.pX[cyc], this._host.pZ[cyc], 1);
               this._host.AgonyVoice(cyc, this._host.Rnd(2, 3), 1);
               this._host.Pop(0, -1, 1);
               this._host.entScore += this._host.pPop[cyc] * 10;
               this._host.entHardcore += 100;
               this._host.pHeat[cyc] /= 2;
               if (this._host.no_refs > 0 && cyc != this._host.no_wrestlers + 1)
               {
                  this._host.pReaction[this._host.no_wrestlers + 1] = -48;
               }
               var shouldKnockdown:Boolean = this._host.GetLimbDamageService().applyZoneInjury(cyc, injuredZone);
               if (shouldKnockdown)
               {
                  this._host.pHP[cyc] = 0;
               }
               trace("Applying zone injury " + injuredZone + " (legacy=" + this._host.pInjured[cyc] + ", knockdown=" + shouldKnockdown + ")");
            }
         }
      }

      public function AttackAnims(cyc:int):void
      {
         var weapon:Number = NaN;
         var linger:int = 0;
         this._host.pTravelTim[cyc] = 0;
         if (this._host.pAnim[cyc] != 1081 && this._host.pAnim[cyc] != 1104)
         {
            this._host.pTravelA[cyc] = this._host.pA[cyc];
         }
         if (this._host.pAnim[cyc] >= 1001 && this._host.pAnim[cyc] < 1050)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = this._host.GetAttackSpeed(this._host.pStat[cyc][4]);
            if (this._host.pHolding[cyc] > 0)
            {
               this._host.s = 5;
            }
            weapon = 1;
            linger = 0;
            if (this._host.pAnim[cyc] == 1001)
            {
               this._host.startFrame = this._host.animID[9] + 64;
               this._host.angle = 5;
               this._host.range = 20;
               this._host.rangeY = 30;
            }
            if (this._host.pAnim[cyc] == 1002)
            {
               this._host.startFrame = this._host.animID[7] + 45;
               this._host.angle = 10;
               this._host.range = 18;
               this._host.rangeY = 35;
            }
            if (this._host.pAnim[cyc] == 1003)
            {
               this._host.startFrame = this._host.animID[7] + 42;
               this._host.angle = 5;
               this._host.range = 18;
               this._host.rangeY = 35;
            }
            if (this._host.pAnim[cyc] == 1004)
            {
               this._host.startFrame = this._host.animID[7] + 21;
               this._host.angle = 0;
               this._host.range = 20;
               this._host.rangeY = 35;
            }
            if (this._host.pAnim[cyc] == 1005)
            {
               this._host.startFrame = this._host.animID[7] + 48;
               this._host.angle = 10;
               this._host.range = 22;
               this._host.rangeY = 35;
               --this._host.s;
            }
            if (this._host.pAnim[cyc] == 1006)
            {
               this._host.startFrame = this._host.animID[8] + 6;
               this._host.angle = 5;
               this._host.range = 22;
               this._host.rangeY = 35;
            }
            if (this._host.pAnim[cyc] == 1007)
            {
               this._host.startFrame = this._host.animID[9] + 67;
               this._host.angle = 10;
               this._host.range = 22;
               this._host.rangeY = 30;
            }
            if (this._host.pAnim[cyc] == 1008)
            {
               this._host.startFrame = this._host.animID[9] + 70;
               this._host.angle = 10;
               this._host.range = 22;
               this._host.rangeY = 35;
            }
            if (this._host.pAnim[cyc] == 1009)
            {
               this._host.startFrame = this._host.animID[1] + 32;
               this._host.angle = 10;
               this._host.range = 21;
               this._host.rangeY = 35;
            }
            if (this._host.pAnim[cyc] == 1010)
            {
               this._host.startFrame = this._host.animID[1] + 56;
               this._host.angle = 10;
               this._host.range = 23;
               this._host.rangeY = 35;
               this._host.s += 1;
            }
            if (this._host.pAnim[cyc] == 1011)
            {
               this._host.startFrame = this._host.animID[6] + 14;
               this._host.angle = 15;
               this._host.range = 20;
               this._host.rangeY = 35;
            }
            if (this._host.pAnim[cyc] == 1012)
            {
               this._host.startFrame = this._host.animID[1] + 79;
               this._host.angle = 5;
               this._host.range = 21;
               this._host.rangeY = 35;
            }
            if (this._host.pAnim[cyc] == 1013)
            {
               this._host.startFrame = this._host.animID[7] + 12;
               this._host.angle = 10;
               this._host.range = 21;
               this._host.rangeY = 35;
            }
            if (this._host.pAnim[cyc] == 1014)
            {
               this._host.startFrame = this._host.animID[11] + 16;
               this._host.angle = 10;
               this._host.range = 24;
               this._host.rangeY = 35;
            }
            if (this._host.pAnim[cyc] == 1015)
            {
               this._host.startFrame = this._host.animID[1] + 26;
               this._host.angle = 10;
               this._host.range = 23;
               this._host.rangeY = 35;
            }
            if (this._host.pAnim[cyc] == 1016)
            {
               this._host.startFrame = this._host.animID[7] + 26;
               this._host.angle = 5;
               this._host.range = 25;
               this._host.rangeY = 35;
            }
            if (this._host.pAnim[cyc] == 1017)
            {
               this._host.startFrame = this._host.animID[8] + 29;
               this._host.angle = 15;
               this._host.range = 23;
               this._host.rangeY = 35;
               this._host.s += 1;
            }
            if (this._host.pAnim[cyc] == 1018)
            {
               this._host.startFrame = this._host.animID[8] + 38;
               this._host.angle = 5;
               this._host.range = 25;
               this._host.rangeY = 35;
               this._host.s += 1;
            }
            if (this._host.pAnim[cyc] == 1019)
            {
               this._host.startFrame = this._host.animID[11] + 25;
               this._host.angle = 5;
               this._host.range = 25;
               this._host.rangeY = 35;
               weapon = 0;
               linger = 1;
            }
            if (this._host.pAnim[cyc] == 1024)
            {
               this._host.startFrame = this._host.animID[11] + 118;
               this._host.angle = 5;
               this._host.range = 24;
               this._host.rangeY = 35;
               weapon = 0;
               linger = 1;
            }
            if (this._host.pAnim[cyc] == 1020)
            {
               this._host.startFrame = this._host.animID[1] + 38;
               this._host.angle = -10;
               this._host.range = 22;
               this._host.rangeY = 35;
               weapon = 0;
            }
            if (this._host.pAnim[cyc] == 1021)
            {
               this._host.startFrame = this._host.animID[1] + 59;
               this._host.angle = -5;
               this._host.range = 23;
               this._host.rangeY = 35;
               this._host.s += 1;
               weapon = 0;
            }
            if (this._host.pAnim[cyc] == 1022)
            {
               this._host.startFrame = this._host.animID[1] + 35;
               this._host.angle = -5;
               this._host.range = 21;
               this._host.rangeY = 35;
               weapon = 0;
            }
            if (this._host.pAnim[cyc] == 1023)
            {
               this._host.startFrame = this._host.animID[1] + 82;
               this._host.angle = -5;
               this._host.range = 25;
               this._host.rangeY = 35;
               weapon = 0;
            }
            if (this._host.pAnim[cyc] == 1030)
            {
               this._host.startFrame = this._host.animID[1] + 41;
               this._host.angle = 5;
               this._host.range = 18;
               this._host.rangeY = 20;
               --this._host.s;
            }
            if (this._host.pAnim[cyc] == 1031)
            {
               this._host.startFrame = this._host.animID[1] + 50;
               this._host.angle = 5;
               this._host.range = 20;
               this._host.rangeY = 20;
            }
            if (this._host.pAnim[cyc] == 1032)
            {
               this._host.startFrame = this._host.animID[7] + 39;
               this._host.angle = 5;
               this._host.range = 20;
               this._host.rangeY = 20;
            }
            if (this._host.pAnim[cyc] == 1033)
            {
               this._host.startFrame = this._host.animID[6] + 17;
               this._host.angle = 5;
               this._host.range = 21;
               this._host.rangeY = 20;
            }
            if (this._host.pAnim[cyc] == 1034)
            {
               this._host.startFrame = this._host.animID[6] + 20;
               this._host.angle = 5;
               this._host.range = 25;
               this._host.rangeY = 20;
               this._host.s += 1;
            }
            if (this._host.pAnim[cyc] == 1035)
            {
               this._host.startFrame = this._host.animID[6] + 35;
               this._host.angle = 10;
               this._host.range = 22;
               this._host.rangeY = 20;
               this._host.s += 1;
               weapon = 0;
            }
            if (this._host.pAnim[cyc] == 1036)
            {
               this._host.startFrame = this._host.animID[11] + 124;
               this._host.angle = 5;
               this._host.range = 25;
               this._host.rangeY = 20;
               weapon = 0;
            }
            if (this._host.pAnim[cyc] == 1037)
            {
               this._host.startFrame = this._host.animID[11] + 127;
               this._host.angle = 10;
               this._host.range = 24;
               this._host.rangeY = 20;
               weapon = 0;
               linger = 1;
            }
            if (this._host.pAnim[cyc] == 1038)
            {
               this._host.startFrame = this._host.animID[11] + 130;
               this._host.angle = 10;
               this._host.range = 22;
               this._host.rangeY = 10;
               weapon = 0;
               linger = 1;
            }
            if (this._host.pAnim[cyc] == 1039)
            {
               this._host.startFrame = this._host.animID[5] + 38;
               this._host.angle = 10;
               this._host.range = 22;
               this._host.rangeY = 10;
               weapon = 0;
               linger = 1;
            }
            if (this._host.pAnim[cyc] == 1040)
            {
               this._host.startFrame = this._host.animID[1] + 47;
               this._host.angle = -5;
               this._host.range = 18;
               this._host.rangeY = 20;
               --this._host.s;
               weapon = 0;
            }
            if (this._host.pAnim[cyc] == 1041)
            {
               this._host.startFrame = this._host.animID[1] + 53;
               this._host.angle = -5;
               this._host.range = 20;
               this._host.rangeY = 20;
               weapon = 0;
            }
            if (this._host.pAnim[cyc] == 1042)
            {
               this._host.startFrame = this._host.animID[11] + 22;
               this._host.angle = -5;
               this._host.range = 25;
               this._host.rangeY = 20;
               weapon = 0;
            }
            if (this._host.pAnim[cyc] == 1043)
            {
               this._host.startFrame = this._host.animID[11] + 121;
               this._host.angle = -10;
               this._host.range = 24;
               this._host.rangeY = 20;
               weapon = 0;
               linger = 1;
            }
            if (this._host.pAnim[cyc] == 1044)
            {
               this._host.startFrame = this._host.animID[11] + 133;
               this._host.angle = -10;
               this._host.range = 22;
               this._host.rangeY = 10;
               weapon = 0;
               linger = 1;
            }
            if (this._host.pAnim[cyc] == 1045)
            {
               this._host.startFrame = this._host.animID[5] + 41;
               this._host.angle = -10;
               this._host.range = 22;
               this._host.rangeY = 10;
               weapon = 0;
               linger = 1;
            }
            if (this._host.s < 3)
            {
               this._host.s = 3;
            }
            if (this._host.s > 5)
            {
               this._host.s = 5;
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.startFrame;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 3 + linger, 1);
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.startFrame + 1;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
               }
               if (this._host.animTim >= 99 + this._host.s + linger && this._host.animTim <= 101 + this._host.s + linger)
               {
                  if (this._host.pAnim[cyc] >= 1035 && this._host.pAnim[cyc] <= 1039 || this._host.pAnim[cyc] >= 1042 && this._host.pAnim[cyc] <= 1045)
                  {
                     this._host.FindImpacts(cyc, this._host.angle, this._host.range + (this._host.animTim - (101 + this._host.s + linger)), this._host.rangeY, this._host.pCharge[cyc], weapon);
                  }
                  else
                  {
                     this._host.FindImpacts(cyc, this._host.angle, this._host.range, this._host.rangeY, this._host.pCharge[cyc], weapon);
                  }
               }
               if (this._host.animTim == 100 + this._host.s + linger)
               {
                  this._host.StepSound(cyc, Math.random() / 4);
               }
               if (this._host.animTim >= 100 + this._host.s + linger)
               {
                  this._host.pAnimFrame[cyc] = this._host.startFrame + 2;
               }
               if (this._host.animTim >= 100 + this._host.s * 1.5 + linger)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 1.5 + linger;
            }
         }
         if (this._host.pAnim[cyc] == 1050)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 8 - Math.round(this._host.pStat[cyc][4] / 18);
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 34;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 2, 1);
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 36;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 102 + this._host.s)
               {
                  this._host.FindImpacts(cyc, 5, 22, 20, this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 36;
               }
               if (this._host.animTim >= 100 + this._host.s * 1.5)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 37;
                  this._host.pTransition[cyc] = this._host.s * 1.5;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 2;
            }
         }
         if (this._host.pAnim[cyc] == 1051)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 7 - Math.round(this._host.pStat[cyc][4] / 18);
            if (this._host.s < 3)
            {
               this._host.s = 3;
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 19;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 2, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
               }
               if (this._host.animTim < 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 106;
                  this._host.pTransition[cyc] = this._host.s;
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 102 + this._host.s)
               {
                  this._host.FindImpacts(cyc, 0, 18, 30, this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 20;
                  this._host.pTransition[cyc] = this._host.s;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 21;
                  this._host.pTransition[cyc] = this._host.s * 2;
               }
               if (this._host.animTim >= 100 + this._host.s * 3)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 2;
            }
         }
         if (this._host.pAnim[cyc] == 1052)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 34;
               this._host.pTransition[cyc] = 5;
               this._host.CockAttack(cyc, 1, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 35;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 105)
               {
                  this._host.FindImpacts(cyc, 0, 127 - this._host.animTim, 35, this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 36;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 37;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 110)
               {
                  this._host.StepSound(cyc, 1);
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 38;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 113 || this._host.animTim >= 110 && this._host.pHP[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pStance[cyc] = 6;
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 14;
            }
         }
         if (this._host.pAnim[cyc] == 1080)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 4;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 1;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 3, 0.5);
               this._host.pTurnSpeed[cyc] = 20;
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 2;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
               }
               if (this._host.animTim > 101 && this._host.animTim < 100 + this._host.s - 1)
               {
                  this._host.FindImpacts(cyc, 30, 15, 20, this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 100 + this._host.s - 1 && this._host.animTim <= 100 + this._host.s + 2)
               {
                  this._host.FindImpacts(cyc, 0, 19, 20, this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, Math.random() / 4);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 3;
               }
               if (this._host.animTim >= 100 + this._host.s * 1.5)
               {
                  this._host.ChangeAnim(cyc, 96);
               }
               this._host.pTravelTim[cyc] = this._host.s * 1.5;
               this._host.pTurnSpeed[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1081)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 5;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 92;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 3, 0.5);
               this._host.pTurnSpeed[cyc] = 20;
               if (this._host.pFoc[cyc] > 0)
               {
                  this._host.pTA[cyc] += 180;
               }
               this._host.pTravelA[cyc] = this._host.pA[cyc] + 180;
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 93;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim > 101 && this._host.animTim < 100 + this._host.s * 1.5)
               {
                  this._host.FindImpacts(cyc, 135, 17, 20, this._host.pCharge[cyc] * 2, 0.5);
               }
               if (this._host.animTim == 100 + this._host.s || this._host.animTim == 100 + this._host.s * 2)
               {
                  this._host.StepSound(cyc, Math.random());
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 94;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.ChangeAnim(cyc, 96);
               }
               this._host.pTravelTim[cyc] = this._host.s * 2;
               this._host.pTurnSpeed[cyc] = 0;
               this._host.pA[cyc] += 90 / (this._host.s * 2);
            }
         }
         if (this._host.pAnim[cyc] == 1082)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 5;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 72;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 3, -0.5);
               this._host.pTurnSpeed[cyc] = 30;
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 73;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
               }
               if (this._host.animTim > 101 && this._host.animTim < 100 + this._host.s - 1)
               {
                  this._host.FindImpacts(cyc, 150, 15, 20, this._host.pCharge[cyc] * 1.25, 0);
               }
               if (this._host.animTim >= 100 + this._host.s - 1 && this._host.animTim <= 100 + this._host.s + 1)
               {
                  this._host.FindImpacts(cyc, 170, 20, 20, this._host.pCharge[cyc] * 2, 0);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 74;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.ChangeAnim(cyc, 93);
               }
               this._host.pTravelTim[cyc] = this._host.s * 2;
               this._host.pTurnSpeed[cyc] = 15;
            }
            if (this._host.pFoc[cyc] > 0)
            {
               this._host.pTA[cyc] -= 170;
            }
         }
         if (this._host.pAnim[cyc] == 1090)
         {
            this._host.w = this._host.pHolding[cyc];
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 4;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 61;
               this._host.pTransition[cyc] = 10;
               this._host.CockAttack(cyc, 3, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.1 + Math.random() / 4);
               }
               if (this._host.animTim < 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 62;
                  this._host.pTransition[cyc] = this._host.s;
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 102 + this._host.s && this._host.w > 0)
               {
                  this._host.FindImpacts(cyc, 10, 22 + this._host.weapSize[this._host.weapType[this._host.w]], 35, this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 63;
                  this._host.pTransition[cyc] = this._host.s;
               }
               if (this._host.animTim >= 100 + this._host.s * 1.5)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 1.5;
            }
         }
         if (this._host.pAnim[cyc] == 1101)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 8 - Math.round(this._host.pStat[cyc][4] / 18);
            if (this._host.s < 4)
            {
               this._host.s = 4;
            }
            if (this._host.pHolding[cyc] > 0)
            {
               this._host.s = 5;
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 32;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 1, 2);
            }
            else
            {
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 100)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 33;
               }
               if (this._host.animTim > 100 + this._host.s)
               {
                  this._host.range = 20;
               }
               else
               {
                  this._host.range = 15;
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 101 + this._host.s)
               {
                  this._host.FindImpacts(cyc, 10, 21, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 34;
               }
               if (this._host.animTim >= 100 + this._host.s * 1.75)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 1.5;
            }
         }
         if (this._host.pAnim[cyc] == 1102)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               if (this._host.pRunUp[cyc] > 0)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 42;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 88;
               }
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 85;
                  this._host.pTransition[cyc] = 5;
                  if (this._host.pRunUp[cyc] == 0)
                  {
                     this._host.pTransition[cyc] += 1;
                  }
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 86;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 111)
               {
                  this._host.FindImpacts(cyc, 10, 21, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 87;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 112)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pTravel[cyc] /= 2;
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim == 111 && this._host.Rnd(0, 5) == 0)
               {
                  this._host.ChangeAnim(cyc, 708);
               }
               if (this._host.animTim >= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 88;
                  this._host.pTransition[cyc] = 6;
               }
               if (this._host.animTim >= 116)
               {
                  this._host.ChangeAnim(cyc, 96);
                  this._host.pAnimTim[cyc] = 10;
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1103)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 8 - Math.round(this._host.pStat[cyc][4] / 18);
            if (this._host.s < 4)
            {
               this._host.s = 4;
            }
            this._host.startFrame = this._host.animID[6] + 38;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.startFrame;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 1, 3);
            }
            else
            {
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 100)
               {
                  this._host.pAnimFrame[cyc] = this._host.startFrame + 1;
               }
               if (this._host.animTim > 100 + this._host.s)
               {
                  this._host.range = 20;
               }
               else
               {
                  this._host.range = 15;
               }
               if (this._host.animTim <= 100 + this._host.s + 1)
               {
                  this._host.FindImpacts(cyc, 20, this._host.range, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.startFrame + 2;
               }
               if (this._host.animTim >= 100 + this._host.s * 1.75)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 1.5;
            }
         }
         if (this._host.pAnim[cyc] == 1104)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 5;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 89;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 3, 1.5);
               if (this._host.pFoc[cyc] > 0)
               {
                  this._host.pTA[cyc] += 180;
               }
               this._host.pTravelA[cyc] = this._host.pA[cyc] + 180;
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 90;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim > 101 && this._host.animTim < 100 + this._host.s * 1.5)
               {
                  this._host.FindImpacts(cyc, 90, 17, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 100 + this._host.s || this._host.animTim == 100 + this._host.s * 2)
               {
                  this._host.StepSound(cyc, Math.random());
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 91;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.ChangeAnim(cyc, 0);
               }
               this._host.pTravelTim[cyc] = this._host.s * 2;
               this._host.pTurnSpeed[cyc] = 0;
               this._host.pA[cyc] += 180 / (this._host.s * 2);
            }
         }
         if (this._host.pAnim[cyc] == 1105)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 8 - Math.round(this._host.pStat[cyc][4] / 18);
            if (this._host.s < 4)
            {
               this._host.s = 4;
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 92;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 1, 3);
            }
            else
            {
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 100)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 93;
               }
               if (this._host.animTim <= 100 + this._host.s + 1)
               {
                  this._host.FindImpacts(cyc, 5, 17, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 78;
               }
               if (this._host.animTim >= 100 + this._host.s * 1.75)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 1.75;
            }
         }
         if (this._host.pAnim[cyc] == 1106)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 3;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 92;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 1, 1);
            }
            else
            {
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
               }
               if (this._host.animTim >= 100)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 74;
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 75;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 76;
               }
               if (this._host.animTim == 100 + this._host.s || this._host.animTim == 100 + this._host.s * 2 || this._host.animTim == 100 + this._host.s * 3 || this._host.animTim == 100 + this._host.s * 4)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               if (this._host.animTim == 100 + this._host.s * 3)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
                  this._host.pTravel[cyc] = 1.5 * (this._host.pStat[cyc][4] / 100);
                  if (this._host.pRunUp[cyc] > 0)
                  {
                     this._host.pTravel[cyc] += this._host.pStat[cyc][4] / 100;
                  }
               }
               if (this._host.animTim >= 100 + this._host.s * 3)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 77;
               }
               if (this._host.animTim > 100 + this._host.s * 3 && this._host.animTim <= 101 + this._host.s * 4)
               {
                  this._host.FindImpacts(cyc, 5, 17, 30, 4 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 100 + this._host.s * 4)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 87;
               }
               if (this._host.animTim >= 100 + this._host.s * 4.75)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 5;
            }
         }
         if (this._host.pAnim[cyc] == 1107)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 3;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 92;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 1, 1);
            }
            else
            {
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
               }
               if (this._host.animTim >= 100)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 7;
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 8;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 9;
               }
               if (this._host.animTim == 100 + this._host.s || this._host.animTim == 100 + this._host.s * 2 || this._host.animTim == 100 + this._host.s * 3 || this._host.animTim == 100 + this._host.s * 4)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               if (this._host.animTim == 100 + this._host.s * 3)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
                  this._host.pTravel[cyc] = 1.5 * (this._host.pStat[cyc][4] / 100);
                  if (this._host.pRunUp[cyc] > 0)
                  {
                     this._host.pTravel[cyc] += this._host.pStat[cyc][4] / 100;
                  }
               }
               if (this._host.animTim >= 100 + this._host.s * 3)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[8] + 30;
               }
               if (this._host.animTim >= 100 + this._host.s * 3 && this._host.animTim <= 101 + this._host.s * 4)
               {
                  this._host.FindImpacts(cyc, 15, 23, 35, 4 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 100 + this._host.s * 4)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[8] + 31;
                  this._host.pTransition[cyc] = this._host.s * 2;
               }
               if (this._host.animTim >= 100 + this._host.s * 4.75)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 5;
            }
         }
         if (this._host.pAnim[cyc] == 1108)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 42;
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 43;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 44;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 104)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 20, 17, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 95;
                  this._host.pTransition[cyc] = 3;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 45;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 111)
               {
                  this._host.AttackFall(cyc, 0.6, 2);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
               }
               if (this._host.animTim == 111 && this._host.Rnd(0, 3) == 0)
               {
                  this._host.ChangeAnim(cyc, 708);
                  this._host.pAnimTim[cyc] = 3;
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 114)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 57;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 114)
               {
                  this._host.ChangeAnim(cyc, 93);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 14;
            }
         }
         if (this._host.pAnim[cyc] == 1109)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 62;
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 63;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 64;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 20, 17, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 96;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 110 && this._host.animTim <= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 45;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 111)
               {
                  this._host.AttackFall(cyc, 0.6, 2);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
               }
               if (this._host.animTim == 112 && this._host.Rnd(0, 3) == 0)
               {
                  this._host.ChangeAnim(cyc, 708);
                  this._host.pAnimTim[cyc] = 3;
               }
               if (this._host.animTim >= 113 && this._host.animTim <= 115)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 57;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 115)
               {
                  this._host.ChangeAnim(cyc, 93);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 14;
            }
         }
         if (this._host.pAnim[cyc] == 1110)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 4;
               this._host.pTransition[cyc] = 8;
               this._host.pSell[cyc] = this._host.Rnd(0, 3);
               this._host.CockAttack(cyc, 1, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 5;
                  this._host.pTransition[cyc] = 3;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 6;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[49] + 83;
                  this._host.pTransition[cyc] = 3;
                  if (this._host.pSell[cyc] >= 2)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[10] + 24;
                  }
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 23, 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim == 109)
               {
                  if (this._host.Rnd(0, this._host.charStat[this._host.pChar[cyc]][4]) > 50)
                  {
                     this._host.pSell[cyc] = 2;
                  }
                  else
                  {
                     this._host.pSell[cyc] = 1;
                  }
               }
               if (this._host.pSell[cyc] == 1)
               {
                  if (this._host.animTim >= 109 && this._host.animTim <= 111)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[10] + 98;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim == 111)
                  {
                     this._host.AttackFall(cyc, 0.75, 0);
                  }
                  if (this._host.animTim >= 112 && this._host.animTim <= 114)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[2] + 67;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim >= 114)
                  {
                     this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
                     this._host.pInstantFrame[cyc] = this._host.animID[2] + 68;
                     this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
                     if (this._host.pSting[cyc] > 0 || this._host.Rnd(0, 1) == 0)
                     {
                        this._host.SellFrontFall(cyc);
                     }
                     else
                     {
                        this._host.ChangeAnim(cyc, 91);
                     }
                  }
               }
               if (this._host.pSell[cyc] == 2)
               {
                  if (this._host.pSting[cyc] <= 0 && this._host.pRunUp[cyc] <= 0)
                  {
                     this._host.pTravelA[cyc] = this._host.pA[cyc] + 180;
                  }
                  if (this._host.animTim == 109)
                  {
                     this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
                  }
                  if (this._host.animTim >= 109 && this._host.animTim <= 111)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[10] + 97;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim >= 109 && this._host.animTim <= 112)
                  {
                     this._host.pOffsetTY[cyc] += 5;
                  }
                  if (this._host.animTim >= 110 && this._host.animTim <= 111)
                  {
                     this._host.pOffsetTY[cyc] += 5;
                  }
                  if (this._host.animTim >= 112 && this._host.animTim <= 114)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[2] + 96;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim >= 115 && this._host.animTim <= 117)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[2] + 68;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim == 114)
                  {
                     this._host.AttackFall(cyc, 0.75, 0);
                  }
                  if (this._host.animTim >= 117)
                  {
                     this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
                     if (this._host.pSting[cyc] > 0 || this._host.Rnd(0, 1) == 0)
                     {
                        this._host.SellFrontFall(cyc);
                     }
                     else
                     {
                        this._host.ChangeAnim(cyc, 91);
                     }
                  }
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 14;
            }
         }
         if (this._host.pAnim[cyc] == 1111)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 0;
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 1;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 2;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 15;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 23, 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 3;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 111)
               {
                  this._host.AttackFall(cyc, 0.75, 1);
                  this._host.pBounceTY[cyc] = this._host.RndDec(1, 3);
                  if (this._host.pSting[cyc] <= 0)
                  {
                     this._host.ChangeAnim(cyc, 84);
                     this._host.pAnimTim[cyc] = -1;
                  }
                  if (this._host.Rnd(0, 2) == 0)
                  {
                     this._host.ChangeAnim(cyc, 76);
                  }
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 11;
            }
         }
         if (this._host.pAnim[cyc] == 1112)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 39;
               this._host.pTransition[cyc] = 10;
               this._host.CockAttack(cyc, 1, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 40;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 41;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.FindImpacts(cyc, 0, 26 + (this._host.animTim - 108), 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 42;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 109)
               {
                  this._host.pOffsetTY[cyc] -= 10;
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 115)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 43;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 112)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim >= 115)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1113)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim == 3 || this._host.animTim == 104 || this._host.animTim == 111)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 28;
               this._host.pTransition[cyc] = 10;
               this._host.pSell[cyc] = this._host.Rnd(1, 8);
               this._host.CockAttack(cyc, 2, 2);
            }
            else
            {
               if (this._host.animTim >= 102 && this._host.animTim <= 103 && this._host.Rnd(0, 2) == 0)
               {
                  this._host.animTim += 1;
                  this._host.pAnimTim[cyc] = this._host.animTim;
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 29;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 105)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.pSell[cyc] >= 5 && this._host.animTim == 105)
               {
                  this._host.animTim += 1;
                  this._host.pAnimTim[cyc] = this._host.animTim;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  if (this._host.pSell[cyc] <= 2)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[11] + 30;
                  }
                  else
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[11] + 107;
                  }
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 26 + (this._host.animTim - 109), 35, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.pSell[cyc] == 1 || this._host.pSell[cyc] == 3)
               {
                  if (this._host.animTim >= 109 && this._host.animTim <= 111)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[11] + 31;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim >= 112 && this._host.animTim <= 114)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[11] + 32;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim >= 115 && this._host.animTim <= 117)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[11] + 33;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim >= 117 || this._host.animTim >= 114 && this._host.pHP[cyc] <= 0)
                  {
                     this._host.ChangeAnim(cyc, 0);
                     this._host.pAccel[cyc] = 0.5;
                  }
               }
               if (this._host.pSell[cyc] == 2 || this._host.pSell[cyc] == 4)
               {
                  if (this._host.animTim >= 109 && this._host.animTim <= 113)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[11] + 28;
                     this._host.pTransition[cyc] = 8;
                  }
                  if (this._host.animTim >= 113)
                  {
                     this._host.ChangeAnim(cyc, 0);
                     this._host.pAccel[cyc] = 0.5;
                  }
               }
               if (this._host.pSell[cyc] >= 5)
               {
                  if (this._host.animTim == 116 || this._host.animTim == 120 || this._host.animTim == 124)
                  {
                     this._host.StepSound(cyc, Math.random() / 2);
                  }
                  if (this._host.animTim >= 109 && this._host.pTravel[cyc] > 0)
                  {
                     this._host.pTravel[cyc] = -(this._host.pTravel[cyc] / 2);
                  }
                  if (this._host.animTim >= 109 && this._host.animTim <= 112)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[11] + 108;
                     this._host.pTransition[cyc] = 6;
                  }
                  if (this._host.animTim >= 113 && this._host.animTim <= 116)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[11] + 109;
                     this._host.pTransition[cyc] = 5;
                  }
                  if (this._host.animTim >= 117 && this._host.animTim <= 120)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[11] + 110;
                     this._host.pTransition[cyc] = 5;
                  }
                  if (this._host.animTim >= 121 && this._host.animTim <= 124)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[11] + 33;
                     this._host.pTransition[cyc] = 5;
                  }
                  if (this._host.animTim >= 124 || this._host.animTim >= 120 && this._host.pHP[cyc] <= 0)
                  {
                     this._host.ChangeAnim(cyc, 0);
                     this._host.pStance[cyc] = 4;
                     this._host.pAccel[cyc] = 0.5;
                  }
               }
            }
            if (this._host.animTim <= 4 || this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1114)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 102;
               this._host.pTransition[cyc] = 10;
               this._host.CockAttack(cyc, 2, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 103;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 104)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 104;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 24 + (this._host.animTim - 109), 35, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 104)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 103)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 105;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 111)
               {
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 114)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 101;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 114)
               {
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 115 && this._host.animTim <= 119)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 38;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim >= 119 || this._host.animTim >= 114 && this._host.pHP[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim <= 4 || this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1116)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 4;
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 2, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 98;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 99;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 20, 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 100;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 110)
               {
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim >= 110 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 101;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 113)
               {
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 114 && this._host.animTim <= 118)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 38;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim >= 118 || this._host.animTim >= 113 && this._host.pHP[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1117)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 92;
               this._host.pTransition[cyc] = 8;
               this._host.pSell[cyc] = this._host.Rnd(0, 5);
               this._host.CockAttack(cyc, 1, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 93;
                  this._host.pTransition[cyc] = 3;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 94;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[49] + 84;
                  this._host.pTransition[cyc] = 3;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 108)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 110)
               {
                  this._host.FindImpacts(cyc, 0, 24 - (110 - this._host.animTim), 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 110 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.SellBackLanding(this._host.pSell[cyc]);
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 113)
               {
                  this._host.AttackFall(cyc, 0.75, 0);
               }
               if (this._host.animTim >= 113)
               {
                  this._host.pBounceTY[cyc] = this._host.RndDec(1, 2);
                  if (this._host.pSting[cyc] > 0 || this._host.Rnd(0, 1) == 0)
                  {
                     this._host.SellBackFall(cyc);
                  }
                  else
                  {
                     this._host.randy = this._host.Rnd(1, 3);
                     if (this._host.randy == 1)
                     {
                        this._host.ChangeAnim(cyc, 75);
                     }
                     if (this._host.randy == 2)
                     {
                        this._host.ChangeAnim(cyc, 92);
                     }
                     if (this._host.randy == 3)
                     {
                        this._host.ChangeAnim(cyc, 98);
                     }
                  }
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 13;
            }
         }
         if (this._host.pAnim[cyc] == 1118)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 102;
               this._host.pTransition[cyc] = 8;
               this._host.pSell[cyc] = this._host.Rnd(0, 5);
               this._host.CockAttack(cyc, 1, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 97;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 98;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 15, 30, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.SellBackLanding(this._host.pSell[cyc]);
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 112)
               {
                  this._host.AttackFall(cyc, 0.75, 0);
               }
               if (this._host.animTim >= 112)
               {
                  this._host.pBounceTY[cyc] = this._host.RndDec(1, 2);
                  if (this._host.pSting[cyc] > 0 || this._host.Rnd(0, 1) == 0)
                  {
                     this._host.SellBackFall(cyc);
                  }
                  else
                  {
                     this._host.randy = this._host.Rnd(1, 3);
                     if (this._host.randy == 1)
                     {
                        this._host.ChangeAnim(cyc, 75);
                     }
                     if (this._host.randy == 2)
                     {
                        this._host.ChangeAnim(cyc, 92);
                     }
                     if (this._host.randy == 3)
                     {
                        this._host.ChangeAnim(cyc, 98);
                     }
                  }
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1119)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 103;
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 3, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim == 103)
               {
                  this._host.animTim += 1;
                  this._host.pAnimTim[cyc] = this._host.animTim;
               }
               if (this._host.animTim >= 100 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 104;
                  this._host.pTransition[cyc] = 5;
               }
               this._host.range = 20;
               if (this._host.animTim < 105)
               {
                  this._host.range -= 105 - this._host.animTim;
               }
               if (this._host.animTim > 105)
               {
                  this._host.range -= this._host.animTim - 105;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 107)
               {
                  this._host.FindImpacts(cyc, 0, this._host.range, 30, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim == 104)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
                  this._host.StepSound(cyc, 1);
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 105;
                  this._host.pTransition[cyc] = 8;
               }
               if (this._host.animTim == 112 && this._host.pSting[cyc] <= 0 && this._host.Rnd(0, 1) == 0)
               {
                  this._host.SellPain(cyc, 3);
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 116)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 25;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim >= 116)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 7;
            }
         }
         if (this._host.pAnim[cyc] == 1120)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 8 - Math.round(this._host.pStat[cyc][4] / 18);
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 111;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 2, 1);
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 112;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 100 + this._host.s * 2)
               {
                  this._host.FindImpacts(cyc, 10, 22, 20, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 113;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 32;
                  this._host.pTransition[cyc] = this._host.s * 1.5;
               }
               if (this._host.animTim >= 100 + this._host.s * 3)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 2;
            }
         }
         if (this._host.pAnim[cyc] == 1121)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 3;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 114;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 1, 2);
            }
            else
            {
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.5);
               }
               if (this._host.animTim >= 100)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 115;
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 116;
               }
               if (this._host.animTim >= 100 + this._host.s && this._host.animTim <= 101 + this._host.s * 2)
               {
                  this._host.FindImpacts(cyc, -10, 17, 30, 4 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 117;
                  this._host.pTransition[cyc] = this._host.s * 1.5;
               }
               if (this._host.animTim >= 100 + this._host.s * 3)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 3;
            }
         }
         if (this._host.pAnim[cyc] == 1122)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 130;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 3, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 131;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 132;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 10, 22, 34, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 133;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109 || this._host.animTim == 113 || this._host.animTim == 117)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 109)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1123)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 44;
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 2, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 103;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 99;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 20, 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 100;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 110)
               {
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim >= 110 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 101;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 113)
               {
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 114 && this._host.animTim <= 118)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 38;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim >= 118 || this._host.animTim >= 113 && this._host.pHP[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1124)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 126;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 3, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 127;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 128;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 10, 22, 30, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 12;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 129;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 102 || this._host.animTim == 104 || this._host.animTim == 106)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 108)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1125)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 39;
               this._host.pTransition[cyc] = 10;
               this._host.CockAttack(cyc, 1, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 40;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 99;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.FindImpacts(cyc, 0, 26 + (this._host.animTim - 108), 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 42;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 109)
               {
                  this._host.pOffsetTY[cyc] -= 10;
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 115)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 43;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 112)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim >= 115)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1126)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 102;
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 2, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 104;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 107)
               {
                  this._host.FindImpacts(cyc, 0, 22 + (this._host.animTim - 107), 35, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 105;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 110 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 106;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 113)
               {
                  this._host.StepSound(cyc, 1);
                  this._host.pTravel[cyc] /= 2;
               }
               if (this._host.animTim >= 114 && this._host.animTim <= 117)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 106;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 117 || this._host.animTim >= 114 && this._host.pHP[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pStance[cyc] = 6;
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1127)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 8 - Math.round(this._host.pStat[cyc][4] / 18);
            if (this._host.s < 4)
            {
               this._host.s = 4;
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 92;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 1, 3);
            }
            else
            {
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 100)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[8] + 30;
               }
               if (this._host.animTim <= 100 + this._host.s + 1)
               {
                  this._host.FindImpacts(cyc, 5, 17, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[8] + 31;
               }
               if (this._host.animTim >= 100 + this._host.s * 1.75)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 1.75;
            }
         }
         if (this._host.pAnim[cyc] == 1128)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 44;
               this._host.pTransition[cyc] = 10;
               this._host.CockAttack(cyc, 1, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 45;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 46;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.FindImpacts(cyc, 0, 26 + (this._host.animTim - 108), 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 47;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 109)
               {
                  this._host.pOffsetTY[cyc] -= 10;
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 115)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 48;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 112)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim >= 115)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1129)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 97;
               this._host.pTransition[cyc] = 8;
               this._host.pSell[cyc] = this._host.Rnd(0, 5);
               this._host.CockAttack(cyc, 1, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 41;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 42;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 15, 30, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.SellBackLanding(this._host.pSell[cyc]);
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 112)
               {
                  this._host.AttackFall(cyc, 0.75, 0);
               }
               if (this._host.animTim >= 112)
               {
                  this._host.pBounceTY[cyc] = this._host.RndDec(1, 2);
                  if (this._host.pSting[cyc] > 0 || this._host.Rnd(0, 1) == 0)
                  {
                     this._host.SellBackFall(cyc);
                  }
                  else
                  {
                     this._host.randy = this._host.Rnd(1, 3);
                     if (this._host.randy == 1)
                     {
                        this._host.ChangeAnim(cyc, 75);
                     }
                     if (this._host.randy == 2)
                     {
                        this._host.ChangeAnim(cyc, 75);
                     }
                     if (this._host.randy == 3)
                     {
                        this._host.ChangeAnim(cyc, 98);
                     }
                  }
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1130)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 138;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 3, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 139;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 140;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 10, 22, 30, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pOffsetTY[cyc] += 20;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 141;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 142;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 114 && this._host.animTim <= 116)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 143;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 102 || this._host.animTim == 104 || this._host.animTim == 106)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 116)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1131)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               if (this._host.pRunUp[cyc] > 0)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 42;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 88;
               }
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 85;
                  this._host.pTransition[cyc] = 5;
                  if (this._host.pRunUp[cyc] == 0)
                  {
                     this._host.pTransition[cyc] += 1;
                  }
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 93;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 111)
               {
                  this._host.FindImpacts(cyc, 10, 21, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 87;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 112)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pTravel[cyc] /= 2;
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim == 111 && this._host.Rnd(0, 5) == 0)
               {
                  this._host.ChangeAnim(cyc, 708);
               }
               if (this._host.animTim >= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 78;
                  this._host.pTransition[cyc] = 6;
               }
               if (this._host.animTim >= 116)
               {
                  this._host.ChangeAnim(cyc, 96);
                  this._host.pAnimTim[cyc] = 10;
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1132)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 3;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 111;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 1, 1);
            }
            else
            {
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
               }
               if (this._host.animTim >= 100)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 112;
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 113;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 119;
               }
               if (this._host.animTim == 100 + this._host.s || this._host.animTim == 100 + this._host.s * 2 || this._host.animTim == 100 + this._host.s * 3 || this._host.animTim == 100 + this._host.s * 4)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               if (this._host.animTim == 100 + this._host.s * 3)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
                  this._host.pTravel[cyc] = 1.5 * (this._host.pStat[cyc][4] / 100);
                  if (this._host.pRunUp[cyc] > 0)
                  {
                     this._host.pTravel[cyc] += this._host.pStat[cyc][4] / 100;
                  }
               }
               if (this._host.animTim >= 100 + this._host.s * 3)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 120;
               }
               if (this._host.animTim >= 100 + this._host.s * 3 && this._host.animTim <= 101 + this._host.s * 4)
               {
                  this._host.FindImpacts(cyc, 15, 23, 35, 4 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 100 + this._host.s * 4)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 114;
                  this._host.pTransition[cyc] = this._host.s * 2;
               }
               if (this._host.animTim >= 100 + this._host.s * 4.75)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 5;
            }
         }
         if (this._host.pAnim[cyc] == 1133)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 3;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 111;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 1, 1);
            }
            else
            {
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
               }
               if (this._host.animTim >= 100)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 112;
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 113;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 104;
               }
               if (this._host.animTim == 100 + this._host.s || this._host.animTim == 100 + this._host.s * 2 || this._host.animTim == 100 + this._host.s * 3 || this._host.animTim == 100 + this._host.s * 4)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               if (this._host.animTim == 100 + this._host.s * 3)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
                  this._host.pTravel[cyc] = 1.5 * (this._host.pStat[cyc][4] / 100);
                  if (this._host.pRunUp[cyc] > 0)
                  {
                     this._host.pTravel[cyc] += this._host.pStat[cyc][4] / 100;
                  }
               }
               if (this._host.animTim >= 100 + this._host.s * 3)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 105;
               }
               if (this._host.animTim >= 100 + this._host.s * 3 && this._host.animTim <= 101 + this._host.s * 4)
               {
                  this._host.FindImpacts(cyc, 15, 23, 35, 4 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 100 + this._host.s * 4)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 38;
                  this._host.pTransition[cyc] = this._host.s * 2;
               }
               if (this._host.animTim >= 100 + this._host.s * 4.75)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 5;
            }
         }
         if (this._host.pAnim[cyc] == 1134)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[0] + 3;
               this._host.pTransition[cyc] = 10;
               this._host.CockAttack(cyc, 2, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 103;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 104)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 34;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 24 + (this._host.animTim - 109), 35, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 104)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 103)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 36;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 111)
               {
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 114)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 37;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 114)
               {
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 115 && this._host.animTim <= 119)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 38;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim >= 119 || this._host.animTim >= 114 && this._host.pHP[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim <= 4 || this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1135)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 0;
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 1;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 2;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 15;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 23, 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 7;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 111)
               {
                  this._host.AttackFall(cyc, 0.75, 1);
                  this._host.pBounceTY[cyc] = this._host.RndDec(1, 3);
                  if (this._host.pSting[cyc] <= 0)
                  {
                     this._host.ChangeAnim(cyc, 84);
                     this._host.pAnimTim[cyc] = -1;
                  }
                  if (this._host.Rnd(0, 2) == 0)
                  {
                     this._host.ChangeAnim(cyc, 76);
                  }
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 11;
            }
         }
         if (this._host.pAnim[cyc] == 1136)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 3;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 0;
               this._host.pTransition[cyc] = this._host.s * 8;
               this._host.CockAttack(cyc, this._host.s - 1, 1);
            }
            else
            {
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
               }
               if (this._host.animTim >= 100)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 1;
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 2;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 7;
               }
               if (this._host.animTim == 100 + this._host.s || this._host.animTim == 100 + this._host.s * 2 || this._host.animTim == 100 + this._host.s * 3 || this._host.animTim == 100 + this._host.s * 4)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               if (this._host.animTim == 100 + this._host.s * 3)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
                  this._host.pTravel[cyc] = 1.5 * (this._host.pStat[cyc][4] / 100);
                  if (this._host.pRunUp[cyc] > 0)
                  {
                     this._host.pTravel[cyc] += this._host.pStat[cyc][4] / 100;
                  }
               }
               if (this._host.animTim >= 100 + this._host.s * 3)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 4;
               }
               if (this._host.animTim >= 100 + this._host.s * 3 && this._host.animTim <= 101 + this._host.s * 4)
               {
                  this._host.FindImpacts(cyc, 15, 23, 35, 4 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 100 + this._host.s * 4)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 5;
                  this._host.pTransition[cyc] = this._host.s * 5;
               }
               if (this._host.animTim >= 100 + this._host.s * 4.75)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 5;
            }
         }
         if (this._host.pAnim[cyc] == 1137)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim == 3 || this._host.animTim == 104 || this._host.animTim == 111)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 28;
               this._host.pTransition[cyc] = 10;
               this._host.pSell[cyc] = this._host.Rnd(1, 8);
               this._host.CockAttack(cyc, 2, 2);
            }
            else
            {
               if (this._host.animTim >= 102 && this._host.animTim <= 103 && this._host.Rnd(0, 2) == 0)
               {
                  this._host.animTim += 1;
                  this._host.pAnimTim[cyc] = this._host.animTim;
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 29;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 105)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.pSell[cyc] >= 5 && this._host.animTim == 105)
               {
                  this._host.animTim += 1;
                  this._host.pAnimTim[cyc] = this._host.animTim;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  if (this._host.pSell[cyc] <= 2)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 107;
                  }
                  else
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 107;
                  }
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 26 + (this._host.animTim - 109), 35, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.pSell[cyc] == 1 || this._host.pSell[cyc] == 3)
               {
                  if (this._host.animTim >= 109 && this._host.animTim <= 111)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 108;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim >= 112 && this._host.animTim <= 114)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 109;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim >= 115 && this._host.animTim <= 117)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 110;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim >= 117 || this._host.animTim >= 114 && this._host.pHP[cyc] <= 0)
                  {
                     this._host.ChangeAnim(cyc, 0);
                     this._host.pAccel[cyc] = 0.5;
                  }
               }
               if (this._host.pSell[cyc] == 2 || this._host.pSell[cyc] == 4)
               {
                  if (this._host.animTim >= 109 && this._host.animTim <= 113)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 28;
                     this._host.pTransition[cyc] = 8;
                  }
                  if (this._host.animTim >= 113)
                  {
                     this._host.ChangeAnim(cyc, 0);
                     this._host.pAccel[cyc] = 0.5;
                  }
               }
               if (this._host.pSell[cyc] >= 5)
               {
                  if (this._host.animTim == 116 || this._host.animTim == 120 || this._host.animTim == 124)
                  {
                     this._host.StepSound(cyc, Math.random() / 2);
                  }
                  if (this._host.animTim >= 109 && this._host.pTravel[cyc] > 0)
                  {
                     this._host.pTravel[cyc] = -(this._host.pTravel[cyc] / 2);
                  }
                  if (this._host.animTim >= 109 && this._host.animTim <= 112)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 108;
                     this._host.pTransition[cyc] = 6;
                  }
                  if (this._host.animTim >= 113 && this._host.animTim <= 116)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 109;
                     this._host.pTransition[cyc] = 5;
                  }
                  if (this._host.animTim >= 117 && this._host.animTim <= 120)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 110;
                     this._host.pTransition[cyc] = 5;
                  }
                  if (this._host.animTim >= 121 && this._host.animTim <= 124)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 33;
                     this._host.pTransition[cyc] = 5;
                  }
                  if (this._host.animTim >= 124 || this._host.animTim >= 120 && this._host.pHP[cyc] <= 0)
                  {
                     this._host.ChangeAnim(cyc, 0);
                     this._host.pStance[cyc] = 4;
                     this._host.pAccel[cyc] = 0.5;
                  }
               }
            }
            if (this._host.animTim <= 4 || this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1138)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 44;
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 2, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 46;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 107)
               {
                  this._host.FindImpacts(cyc, 0, 22 + (this._host.animTim - 107), 35, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 47;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 110 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 101;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 113)
               {
                  this._host.StepSound(cyc, 1);
                  this._host.pTravel[cyc] /= 2;
               }
               if (this._host.animTim >= 114 && this._host.animTim <= 117)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 38;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 117 || this._host.animTim >= 114 && this._host.pHP[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pStance[cyc] = 6;
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1139)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 0;
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 1;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 2;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 15;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 23, 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 3;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 111)
               {
                  this._host.AttackFall(cyc, 0.75, 1);
                  this._host.pBounceTY[cyc] = this._host.RndDec(1, 3);
                  if (this._host.pSting[cyc] <= 0)
                  {
                     this._host.ChangeAnim(cyc, 84);
                     this._host.pAnimTim[cyc] = -1;
                  }
                  if (this._host.Rnd(0, 2) == 0)
                  {
                     this._host.ChangeAnim(cyc, 76);
                  }
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 11;
            }
         }
         if (this._host.pAnim[cyc] == 1140)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 3;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 120;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 1, 1);
            }
            else
            {
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25);
               }
               if (this._host.animTim >= 100)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 6;
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 7;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 8;
               }
               if (this._host.animTim == 100 + this._host.s || this._host.animTim == 100 + this._host.s * 2 || this._host.animTim == 100 + this._host.s * 3 || this._host.animTim == 100 + this._host.s * 4)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               if (this._host.animTim == 100 + this._host.s * 3)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
                  this._host.pTravel[cyc] = 1.5 * (this._host.pStat[cyc][4] / 100);
                  if (this._host.pRunUp[cyc] > 0)
                  {
                     this._host.pTravel[cyc] += this._host.pStat[cyc][4] / 100;
                  }
               }
               if (this._host.animTim >= 100 + this._host.s * 3)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 9;
               }
               if (this._host.animTim >= 100 + this._host.s * 3 && this._host.animTim <= 101 + this._host.s * 4)
               {
                  this._host.FindImpacts(cyc, 15, 23, 35, 4 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 100 + this._host.s * 4)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 28;
                  this._host.pTransition[cyc] = this._host.s * 2;
               }
               if (this._host.animTim >= 100 + this._host.s * 4.75)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 5;
            }
         }
         if (this._host.pAnim[cyc] == 1141)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 4;
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 2, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 98;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 99;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 20, 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 100;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 110)
               {
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim >= 110 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 101;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 113)
               {
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 114 && this._host.animTim <= 118)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 38;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim >= 118 || this._host.animTim >= 113 && this._host.pHP[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1142)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 8 - Math.round(this._host.pStat[cyc][4] / 18);
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 114;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 2, 1);
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 115;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 100 + this._host.s * 2)
               {
                  this._host.FindImpacts(cyc, 10, 22, 20, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 116;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 117;
                  this._host.pTransition[cyc] = this._host.s * 1.5;
               }
               if (this._host.animTim >= 100 + this._host.s * 3)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 2;
            }
         }
         if (this._host.pAnim[cyc] == 1143)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               if (this._host.pRunUp[cyc] > 0)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 94;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 94;
               }
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 95;
                  this._host.pTransition[cyc] = 5;
                  if (this._host.pRunUp[cyc] == 0)
                  {
                     this._host.pTransition[cyc] += 1;
                  }
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 96;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 111)
               {
                  this._host.FindImpacts(cyc, 10, 21, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 40;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 112)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pTravel[cyc] /= 2;
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim == 111 && this._host.Rnd(0, 5) == 0)
               {
                  this._host.ChangeAnim(cyc, 708);
               }
               if (this._host.animTim >= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 40;
                  this._host.pTransition[cyc] = 6;
               }
               if (this._host.animTim >= 116)
               {
                  this._host.ChangeAnim(cyc, 96);
                  this._host.pAnimTim[cyc] = 10;
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1144)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim == 3 || this._host.animTim == 104 || this._host.animTim == 111)
            {
               this._host.StepSound(cyc, Math.random() / 2);
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 35;
               this._host.pTransition[cyc] = 10;
               this._host.pSell[cyc] = this._host.Rnd(1, 8);
               this._host.CockAttack(cyc, 2, 2);
            }
            else
            {
               if (this._host.animTim >= 102 && this._host.animTim <= 103 && this._host.Rnd(0, 2) == 0)
               {
                  this._host.animTim += 1;
                  this._host.pAnimTim[cyc] = this._host.animTim;
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 36;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 105)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.pSell[cyc] >= 5 && this._host.animTim == 105)
               {
                  this._host.animTim += 1;
                  this._host.pAnimTim[cyc] = this._host.animTim;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  if (this._host.pSell[cyc] <= 2)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 37;
                  }
                  else
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 37;
                  }
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 26 + (this._host.animTim - 109), 35, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.pSell[cyc] == 1 || this._host.pSell[cyc] == 3)
               {
                  if (this._host.animTim >= 109 && this._host.animTim <= 111)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 37;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim >= 112 && this._host.animTim <= 114)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 38;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim >= 115 && this._host.animTim <= 117)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 38;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim >= 117 || this._host.animTim >= 114 && this._host.pHP[cyc] <= 0)
                  {
                     this._host.ChangeAnim(cyc, 0);
                     this._host.pAccel[cyc] = 0.5;
                  }
               }
               if (this._host.pSell[cyc] == 2 || this._host.pSell[cyc] == 4)
               {
                  if (this._host.animTim >= 109 && this._host.animTim <= 113)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 35;
                     this._host.pTransition[cyc] = 8;
                  }
                  if (this._host.animTim >= 113)
                  {
                     this._host.ChangeAnim(cyc, 0);
                     this._host.pAccel[cyc] = 0.5;
                  }
               }
               if (this._host.pSell[cyc] >= 5)
               {
                  if (this._host.animTim == 116 || this._host.animTim == 120 || this._host.animTim == 124)
                  {
                     this._host.StepSound(cyc, Math.random() / 2);
                  }
                  if (this._host.animTim >= 109 && this._host.pTravel[cyc] > 0)
                  {
                     this._host.pTravel[cyc] = -(this._host.pTravel[cyc] / 2);
                  }
                  if (this._host.animTim >= 109 && this._host.animTim <= 112)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 37;
                     this._host.pTransition[cyc] = 6;
                  }
                  if (this._host.animTim >= 113 && this._host.animTim <= 116)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 37;
                     this._host.pTransition[cyc] = 5;
                  }
                  if (this._host.animTim >= 117 && this._host.animTim <= 120)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 38;
                     this._host.pTransition[cyc] = 5;
                  }
                  if (this._host.animTim >= 121 && this._host.animTim <= 124)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[46] + 38;
                     this._host.pTransition[cyc] = 5;
                  }
                  if (this._host.animTim >= 124 || this._host.animTim >= 120 && this._host.pHP[cyc] <= 0)
                  {
                     this._host.ChangeAnim(cyc, 0);
                     this._host.pStance[cyc] = 4;
                     this._host.pAccel[cyc] = 0.5;
                  }
               }
            }
            if (this._host.animTim <= 4 || this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1145)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 8 - Math.round(this._host.pStat[cyc][4] / 18);
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 111;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 2, 1);
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 112;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
               }
               this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 100 + this._host.s * 2)
               {
                  this._host.FindImpacts(cyc, 10, 22, 20, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 30;
               }
               if (this._host.animTim >= 100 + this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 32;
                  this._host.pTransition[cyc] = this._host.s * 1.5;
               }
               if (this._host.animTim >= 100 + this._host.s * 3)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 2;
            }
         }
         if (this._host.pAnim[cyc] == 1146)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 92;
               this._host.pTransition[cyc] = 8;
               this._host.pSell[cyc] = this._host.Rnd(0, 5);
               this._host.CockAttack(cyc, 1, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 104;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 95;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 15, 30, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.SellBackLanding(this._host.pSell[cyc]);
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 112)
               {
                  this._host.AttackFall(cyc, 0.75, 0);
               }
               if (this._host.animTim >= 112)
               {
                  this._host.pBounceTY[cyc] = this._host.RndDec(1, 2);
                  if (this._host.pSting[cyc] > 0 || this._host.Rnd(0, 1) == 0)
                  {
                     this._host.SellBackFall(cyc);
                  }
                  else
                  {
                     this._host.randy = this._host.Rnd(1, 3);
                     if (this._host.randy == 1)
                     {
                        this._host.ChangeAnim(cyc, 75);
                     }
                     if (this._host.randy == 2)
                     {
                        this._host.ChangeAnim(cyc, 92);
                     }
                     if (this._host.randy == 3)
                     {
                        this._host.ChangeAnim(cyc, 98);
                     }
                  }
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1147)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 102;
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 2, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 103;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 97;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 20, 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 100;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 110)
               {
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim >= 110 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 101;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 113)
               {
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 114 && this._host.animTim <= 118)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 38;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim >= 118 || this._host.animTim >= 113 && this._host.pHP[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1148)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               if (this._host.pRunUp[cyc] > 0)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[48] + 94;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[48] + 94;
               }
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[48] + 95;
                  this._host.pTransition[cyc] = 5;
                  if (this._host.pRunUp[cyc] == 0)
                  {
                     this._host.pTransition[cyc] += 1;
                  }
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 86;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 111)
               {
                  this._host.FindImpacts(cyc, 10, 21, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 87;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 112)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pTravel[cyc] /= 2;
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim == 111 && this._host.Rnd(0, 5) == 0)
               {
                  this._host.ChangeAnim(cyc, 708);
               }
               if (this._host.animTim >= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 78;
                  this._host.pTransition[cyc] = 6;
               }
               if (this._host.animTim >= 116)
               {
                  this._host.ChangeAnim(cyc, 96);
                  this._host.pAnimTim[cyc] = 10;
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1149)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 106;
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 2, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[48] + 107;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 107)
               {
                  this._host.FindImpacts(cyc, 0, 22 + (this._host.animTim - 107), 35, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[48] + 108;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 110 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[48] + 109;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 113)
               {
                  this._host.StepSound(cyc, 1);
                  this._host.pTravel[cyc] /= 2;
               }
               if (this._host.animTim >= 114 && this._host.animTim <= 117)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[48] + 109;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 117 || this._host.animTim >= 114 && this._host.pHP[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pStance[cyc] = 6;
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1150)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               if (this._host.pRunUp[cyc] > 0)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 88;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 88;
               }
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 13;
                  this._host.pTransition[cyc] = 5;
                  if (this._host.pRunUp[cyc] == 0)
                  {
                     this._host.pTransition[cyc] += 1;
                  }
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[46] + 14;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 111)
               {
                  this._host.FindImpacts(cyc, 10, 21, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 87;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 112)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pTravel[cyc] /= 2;
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim == 111 && this._host.Rnd(0, 5) == 0)
               {
                  this._host.ChangeAnim(cyc, 708);
               }
               if (this._host.animTim >= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 88;
                  this._host.pTransition[cyc] = 6;
               }
               if (this._host.animTim >= 116)
               {
                  this._host.ChangeAnim(cyc, 96);
                  this._host.pAnimTim[cyc] = 10;
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1151)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 92;
               this._host.pTransition[cyc] = 8;
               this._host.pSell[cyc] = this._host.Rnd(0, 5);
               this._host.CockAttack(cyc, 1, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[48] + 110;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[48] + 111;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 0, 15, 30, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.SellBackLanding(this._host.pSell[cyc]);
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 112)
               {
                  this._host.AttackFall(cyc, 0.75, 0);
               }
               if (this._host.animTim >= 112)
               {
                  this._host.pBounceTY[cyc] = this._host.RndDec(1, 2);
                  if (this._host.pSting[cyc] > 0 || this._host.Rnd(0, 1) == 0)
                  {
                     this._host.SellBackFall(cyc);
                  }
                  else
                  {
                     this._host.randy = this._host.Rnd(1, 3);
                     if (this._host.randy == 1)
                     {
                        this._host.ChangeAnim(cyc, 98);
                     }
                     if (this._host.randy == 2)
                     {
                        this._host.ChangeAnim(cyc, 98);
                     }
                     if (this._host.randy == 3)
                     {
                        this._host.ChangeAnim(cyc, 98);
                     }
                  }
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1152)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 0;
               this._host.pTransition[cyc] = 10;
               this._host.CockAttack(cyc, 1, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[49] + 14;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[49] + 15;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.FindImpacts(cyc, 0, 26 + (this._host.animTim - 108), 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[49] + 16;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 109)
               {
                  this._host.pOffsetTY[cyc] -= 10;
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 115)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[49] + 17;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 112)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim >= 115)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1153)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 8 - Math.round(this._host.pStat[cyc][4] / 18);
            if (this._host.s < 4)
            {
               this._host.s = 4;
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 89;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 1, 3);
            }
            else
            {
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 100)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[49] + 85;
               }
               if (this._host.animTim <= 100 + this._host.s + 1)
               {
                  this._host.FindImpacts(cyc, 5, 17, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[49] + 92;
               }
               if (this._host.animTim >= 100 + this._host.s * 1.75)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 1.75;
            }
         }
         if (this._host.pAnim[cyc] == 1154)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 114;
               this._host.pTransition[cyc] = 10;
               this._host.CockAttack(cyc, 1, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[49] + 115;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[49] + 116;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.FindImpacts(cyc, 0, 26 + (this._host.animTim - 108), 30, 3 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[49] + 117;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 109)
               {
                  this._host.pOffsetTY[cyc] -= 10;
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 115)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 43;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 112)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim >= 115)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1155)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 196;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 197;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 198;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.FindImpacts(cyc, 10, 21, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 199;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 2;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 200;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 109)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 112)
               {
                  this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
                  this._host.pTravel[cyc] = -30;
                  this._host.ChangeAnim(cyc, 95);
                  this._host.pAnimTim[cyc] = 10;
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 72;
            }
         }
         if (this._host.pAnim[cyc] == 1156)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 201;
               this._host.pTransition[cyc] = 5;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 202;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 203;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 7;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.FindImpacts(cyc, 10, 21, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 204;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 2;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 205;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 206;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 109)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 113)
               {
                  this._host.pTravel[cyc] = 20;
                  this._host.ChangeAnim(cyc, 92);
                  this._host.pAnimTim[cyc] = 10;
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 72;
            }
         }
         if (this._host.pAnim[cyc] == 1157)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 208;
               this._host.pTransition[cyc] = 5;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 208;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 209;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 7;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.FindImpacts(cyc, 20, 17, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 210;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 2;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 211;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 212;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 113 && this._host.animTim <= 114)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 213;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 109)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 113)
               {
                  this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
                  this._host.pTravelA[cyc] = this._host.pA[cyc] + 180;
                  this._host.pTravel[cyc] = 10;
                  this._host.ChangeAnim(cyc, 92);
                  this._host.pAnimTim[cyc] = 10;
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 72;
            }
         }
         if (this._host.pAnim[cyc] == 1158)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 215;
               this._host.pTransition[cyc] = 5;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 216;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 30;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 217;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 24;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 218;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 15;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 219;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 110)
               {
                  this._host.FindImpacts(cyc, 20, 17, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 220;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 114 && this._host.animTim <= 116)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 221;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 113 && this._host.animTim <= 114)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 222;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 115 && this._host.animTim <= 116)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 223;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 117 && this._host.animTim <= 118)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 224;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 119 && this._host.animTim <= 120)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 225;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 121 && this._host.animTim <= 123)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 226;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 109)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 124)
               {
                  this._host.Advance(cyc, this._host.pMoveA[cyc] + 90, 5);
                  this._host.pTravel[cyc] = 5;
                  this._host.ChangeAnim(cyc, 708);
                  this._host.pAnimTim[cyc] = 10;
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 72;
            }
         }
         if (this._host.pAnim[cyc] == 1159)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 228;
               this._host.pTransition[cyc] = 5;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 230;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 2;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 231;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 1;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 232;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 111)
               {
                  this._host.FindImpacts(cyc, 0, 26 + (this._host.animTim - 111), 35, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 233;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 109)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 114)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 72;
            }
         }
         if (this._host.pAnim[cyc] == 1160)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 235;
               this._host.pTransition[cyc] = 5;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 236;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 237;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 238;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 239;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 115)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 240;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 116 && this._host.animTim <= 118)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 241;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 116 && this._host.animTim <= 118)
               {
                  this._host.FindImpacts(cyc, 0, 26 + (this._host.animTim - 118), 35, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 119 && this._host.animTim <= 121)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 242;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 122 && this._host.animTim <= 124)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 243;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 109)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 125)
               {
                  this._host.Advance(cyc, this._host.pMoveA[cyc] + 90, 3);
                  this._host.pTravel[cyc] = 3;
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 72;
            }
         }
         if (this._host.pAnim[cyc] == 1161)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 257;
               this._host.pTransition[cyc] = 5;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 258;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 2;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 259;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 1;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 260;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 261;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.FindImpacts(cyc, 10, 20, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 114 && this._host.animTim <= 116)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 262;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 114)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 117)
               {
                  this._host.pStance[cyc] = 6;
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 72;
            }
         }
         if (this._host.pAnim[cyc] == 1162)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[13] + 245;
               this._host.pTransition[cyc] = 5;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 246;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 2;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 247;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 1;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 248;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 111)
               {
                  this._host.FindImpacts(cyc, 0, 26 + (this._host.animTim - 111), 35, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 249;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 114 && this._host.animTim <= 116)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 250;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 109)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 117)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 72;
            }
         }
         if (this._host.pAnim[cyc] == 1190)
         {
            this._host.w = this._host.pHolding[cyc];
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 4;
            if (this._host.pRunUp[cyc] > 0)
            {
               --this._host.s;
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 78;
               this._host.pTransition[cyc] = 10;
               this._host.CockAttack(cyc, 3, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim < 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 79;
                  this._host.pTransition[cyc] = this._host.s;
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 102 + this._host.s && this._host.w > 0)
               {
                  this._host.FindImpacts(cyc, 10, 22 + this._host.weapSize[this._host.weapType[this._host.w]], 35, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 80;
                  this._host.pTransition[cyc] = this._host.s;
               }
               if (this._host.animTim >= 100 + this._host.s * 1.5)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 1.5;
            }
         }
         if (this._host.pAnim[cyc] == 1191)
         {
            this._host.w = this._host.pHolding[cyc];
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 4;
            if (this._host.pRunUp[cyc] > 0)
            {
               --this._host.s;
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[12] + 22;
               this._host.pTransition[cyc] = 10;
               this._host.CockAttack(cyc, 3, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim < 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[12] + 23;
                  this._host.pTransition[cyc] = this._host.s;
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 102 + this._host.s && this._host.w > 0)
               {
                  this._host.FindImpacts(cyc, 5, 22 + this._host.weapSize[this._host.weapType[this._host.w]], 35, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 100 + this._host.s)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[12] + 24;
                  this._host.pTransition[cyc] = this._host.s - 1;
               }
               if (this._host.animTim >= 100 + this._host.s * 1.5)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[12] + 29;
                  this._host.pTransition[cyc] = this._host.s - 1;
               }
               if (this._host.animTim >= 100 + this._host.s * 2.25)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 2;
            }
         }
         if (this._host.pTravelTim[cyc] > 0)
         {
            if (this._host.pSting[cyc] < 0)
            {
               this._host.v = Math.abs(this._host.pSting[cyc]);
               if (this._host.pFriction[this._host.v] > 0 && this._host.pTravel[cyc] > 0 && this._host.pTravel[this._host.v] > 0 && this._host.pHP[this._host.v] > 0)
               {
                  this._host.pTravel[cyc] = -(this._host.pTravel[this._host.v] * 0.5 * this._host.pScale[cyc]);
                  if (this._host.pTravel[cyc] < -0.5)
                  {
                     this._host.pTravel[cyc] = -0.5;
                  }
                  if (this._host.pAnim[this._host.v] >= 503 && this._host.pAnim[this._host.v] <= 504)
                  {
                     this._host.pTravel[cyc] *= 0.5;
                  }
                  trace("Pressing back with travel " + this._host.pTravel[cyc]);
               }
            }
            this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / this._host.pTravelTim[cyc];
         }
         if (this._host.pAnimTim[cyc] > 100)
         {
            this._host.pTurnSpeed[cyc] *= 2;
         }
         if (this._host.pAnim[cyc] == 1163)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 252;
               this._host.pTransition[cyc] = 5;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 252;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 2;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 253;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 1;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 254;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 110)
               {
                  this._host.FindImpacts(cyc, 10, 10, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 256;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 117)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 114)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 72;
            }
         }
         if (this._host.pAnim[cyc] == 1164)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 263;
               this._host.pTransition[cyc] = 5;
               this._host.CockAttack(cyc, 0, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 264;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 2;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 265;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] += 1;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 266;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 111)
               {
                  this._host.FindImpacts(cyc, 10, 15, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 114)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 267;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 115 && this._host.animTim <= 117)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[15] + 268;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim == 109)
               {
                  this._host.StepSound(cyc, 0.25 + Math.random() / 4);
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 118)
               {
                  this._host.pStance[cyc] = 2;
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pHP[cyc] -= this._host.Rnd(0, 100);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 72;
            }
         }
         if (this._host.pAnim[cyc] == 1165)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 44;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 1, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 45;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 46;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 47;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pOffsetTY[cyc] += 30;
               }
               if (this._host.animTim >= 100 && this._host.animTim <= 102)
               {
                  this._host.FindImpacts(cyc, 20, 24, 30, 0.01 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 105)
               {
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
               }
               if (this._host.animTim == 107 && this._host.Rnd(0, 3) == 0)
               {
                  this._host.ChangeAnim(cyc, 708);
                  this._host.pAnimTim[cyc] = 3;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 57;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107)
               {
                  this._host.ChangeAnim(cyc, 93);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 14;
            }
         }
         if (this._host.pAnim[cyc] == 1166)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 30;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 2, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 31;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 14;
               }
               if (this._host.animTim == 104)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 32;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 108)
               {
                  this._host.FindImpacts(cyc, 0, 24 + (this._host.animTim - 108), 35, 50 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 34;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 113)
               {
                  this._host.pHP[cyc] -= this._host.Rnd(20, 50);
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 35;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 108)
               {
                  this._host.pBounceTY[cyc] = this._host.RndDec(1, 2);
                  if (this._host.pSting[cyc] > 0 || this._host.Rnd(0, 1) == 0)
                  {
                     this._host.ChangeAnim(cyc, 0);
                     this._host.pAccel[cyc] = 0.5;
                  }
                  else
                  {
                     this._host.randy = this._host.Rnd(1, 3);
                     if (this._host.randy == 1)
                     {
                        this._host.ChangeAnim(cyc, 0);
                     }
                     if (this._host.randy == 2)
                     {
                        this._host.ChangeAnim(cyc, 0);
                     }
                     if (this._host.randy == 3)
                     {
                        this._host.ChangeAnim(cyc, 0);
                     }
                  }
               }
            }
            if (this._host.animTim <= 4 || this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 112;
            }
         }
         if (this._host.pAnim[cyc] == 1167)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 23;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 2, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.StepSound(cyc, Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 24;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 104)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 25;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 107)
               {
                  this._host.FindImpacts(cyc, 0, 16 + (this._host.animTim - 107), 35, 60 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 26;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 111)
               {
                  this._host.pHP[cyc] -= this._host.Rnd(20, 50);
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], 1);
                  this._host.ShakePlatform(cyc, 0);
                  this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 27;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pOffsetTY[cyc] += 20;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 24;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 12;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 109)
               {
                  this._host.pOffsetTY[cyc] += 4;
               }
               if (this._host.animTim >= 110 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 29;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 111)
               {
                  this._host.pBounceTY[cyc] = this._host.RndDec(1, 2);
                  if (this._host.pSting[cyc] > 0 || this._host.Rnd(0, 1) == 0)
                  {
                     this._host.SellBackFall(cyc);
                  }
                  else
                  {
                     this._host.randy = this._host.Rnd(1, 3);
                     if (this._host.randy == 1)
                     {
                        this._host.ChangeAnim(cyc, 75);
                     }
                     if (this._host.randy == 2)
                     {
                        this._host.ChangeAnim(cyc, 92);
                     }
                     if (this._host.randy == 3)
                     {
                        this._host.ChangeAnim(cyc, 98);
                     }
                  }
               }
            }
            if (this._host.animTim <= 4 || this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1168)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 114;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 3, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 101)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 115;
                  this._host.pTransition[cyc] = 2;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 116;
                  this._host.pTransition[cyc] = 2;
               }
               if (this._host.animTim >= 110 && this._host.animTim <= 112)
               {
                  this._host.FindImpacts(cyc, 10, 32, 30, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 117;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 118;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 119;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 113 && this._host.animTim <= 114)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 120;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 102 || this._host.animTim == 104 || this._host.animTim == 106)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 114)
               {
                  this._host.SellBackFall(cyc);
                  this._host.ChangeAnim(cyc, 92);
                  this._host.pMoveA[cyc] = -180;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1169)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 61;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 1, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 62;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 63;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 19;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 107)
               {
                  this._host.FindImpacts(cyc, 20, 25, 30, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 64;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 65;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 110)
               {
                  this._host.AttackFall(cyc, 0.6, 2);
                  this._host.pTravel[cyc] += 2;
               }
               if (this._host.animTim == 111)
               {
                  this._host.ChangeAnim(cyc, 708);
                  this._host.pAnimTim[cyc] = 3;
                  this._host.pTravel[cyc] += 2;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 57;
                  this._host.pTransition[cyc] = 4;
                  this._host.pTravel[cyc] += 2;
               }
               if (this._host.animTim >= 113)
               {
                  this._host.ChangeAnim(cyc, 93);
                  this._host.pTravel[cyc] += 2;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 14;
            }
         }
         if (this._host.pAnim[cyc] == 1170)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 78;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 3, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 79;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 80;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 111)
               {
                  this._host.FindImpacts(cyc, 10, 26, 30, 40 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 81;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 102 || this._host.animTim == 104 || this._host.animTim == 106)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 82;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 83;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 113)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1171)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 84;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 3, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 85;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 86;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 114)
               {
                  this._host.FindImpacts(cyc, 10, 16, 35, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 87;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 102 || this._host.animTim == 104 || this._host.animTim == 106)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 88;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 110 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 89;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 114)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 90;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 115 && this._host.animTim <= 116)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 91;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 117)
               {
                  this._host.ChangeAnim(cyc, 75);
                  this._host.SellBackFall(cyc);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pA[cyc] -= 180;
               }
            }
            if (this._host.animTim <= 4 || this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1172)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 72;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 3, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 73;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 74;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 110)
               {
                  this._host.FindImpacts(cyc, 10, 22, 35, 70 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 75;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 109 || this._host.animTim == 113 || this._host.animTim == 117)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 76;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 77;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 113)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1173)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 100;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 3, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 101;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 102;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 109)
               {
                  this._host.FindImpacts(cyc, 10, 20, 35, 10 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 103;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 102 || this._host.animTim == 104 || this._host.animTim == 106)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 104;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 105;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 114)
               {
                  this._host.ChangeAnim(cyc, 705);
                  this._host.SellFrontFall(cyc);
                  this._host.pAccel[cyc] = 0.5;
                  this._host.pA[cyc] -= 180;
               }
            }
            if (this._host.animTim <= 4 || this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 12;
            }
         }
         if (this._host.pAnim[cyc] == 1174)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 92;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 3, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 93;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 94;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 115)
               {
                  this._host.FindImpacts(cyc, 10, 24, 30, 45 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 95;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 102 || this._host.animTim == 104 || this._host.animTim == 106)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 96;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 97;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 115)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 98;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 116 && this._host.animTim <= 117)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 99;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 117)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1175)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 106;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 3, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 107;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 108;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 107)
               {
                  this._host.FindImpacts(cyc, 10, 22, 30, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 109;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 102 || this._host.animTim == 104 || this._host.animTim == 106)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 108)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1176)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[19] + 110;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 3, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 2);
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 111;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 112;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 101 && this._host.animTim <= 103)
               {
                  this._host.pOffsetTY[cyc] += 15;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 16;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.FindImpacts(cyc, 10, 22, 30, 4 + this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[19] + 113;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 102 || this._host.animTim == 104 || this._host.animTim == 106)
               {
                  this._host.StepSound(cyc, 0.5);
               }
               if (this._host.animTim >= 110)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
      }

      public function AttackViable(cyc:int):int
      {
         var viable:int = 0;
         var anim:int = 0;
         var animTim:int = 0;
         var v:int = 0;
         viable = 1;
         anim = int(this._host.pAnim[cyc]);
         animTim = int(this._host.pAnimTim[cyc]);
         if (anim == 95)
         {
            if (animTim <= 4)
            {
               viable = 3;
            }
            else
            {
               viable = 2;
            }
         }
         if (anim == 96 || anim == 98 && animTim >= 10)
         {
            viable = 2;
         }
         if (anim >= 102 && anim <= 104)
         {
            viable = 2;
         }
         if (anim == 114)
         {
            viable = 2;
         }
         if (anim == 1080)
         {
            viable = 2;
         }
         if (anim >= 93 && anim <= 94)
         {
            viable = 3;
         }
         if (anim == 79)
         {
            viable = 3;
         }
         if (anim == 100)
         {
            viable = 3;
         }
         if (anim >= 109 && anim <= 111)
         {
            viable = 3;
         }
         if (anim == 1082)
         {
            viable = 3;
         }
         if (anim >= 58 && anim <= 59)
         {
            viable = 4;
         }
         if (anim >= 70 && anim <= 89 && anim != 75 && anim != 79 && anim != 84)
         {
            viable = 4;
         }
         if (anim == 75 && this._host.pAnimTim[cyc] < 15)
         {
            viable = 0;
         }
         if (anim >= 90 && anim <= 92 || anim == 98 && animTim < 10)
         {
            viable = 4;
         }
         if (anim == 101)
         {
            viable = 4;
         }
         if (anim >= 700 && anim < 800)
         {
            if (anim >= 740 && anim <= 742)
            {
               viable = 3;
            }
            else
            {
               viable = 4;
            }
            if (anim == 701)
            {
               viable = 2;
            }
         }
         if (anim >= 1108 && anim <= 1109 && animTim >= 107)
         {
            viable = 0;
         }
         if ((anim == 1110 || anim == 1111 || anim == 1117 || anim == 1118) && animTim >= 103)
         {
            viable = 0;
         }
         if (anim >= 1210 && anim < 1300)
         {
            if (animTim >= 104)
            {
               viable = 0;
            }
         }
         v = int(this._host.pGrappling[cyc]);
         if (anim >= 210 && anim < 300 || anim >= 310 && anim < 400 || anim >= 410 && anim < 500 || anim >= 510 && anim < 600 || anim >= 800 && anim < 1000 || anim >= 3000 && anim < 9000)
         {
            viable = 0;
            if (this._host.pStretched[v] != 0 || this._host.pPinning[cyc] > 0)
            {
               viable = 1;
               if (anim == 215 || anim == 280 || anim == 282 || anim == 321 || anim == 322 || anim == 412 || anim >= 416 && anim <= 418 || anim == 454 || anim == 813 || anim == 831)
               {
                  viable = 2;
               }
               if (anim == 320 || anim == 464 || anim >= 810 && anim <= 812 || anim >= 814 && anim <= 820)
               {
                  viable = 3;
               }
               if (anim == 216 || anim == 219 || anim == 251 || anim == 270 || anim == 311 || anim == 312 || anim == 315 || anim == 319 || anim == 413 || anim == 415 || anim == 420 || anim == 424 || anim == 462 || anim == 463 || anim >= 824 && anim <= 826 || anim == 828)
               {
                  viable = 4;
               }
            }
         }
         if (anim >= 400 && anim <= 402 || anim == 410 || anim == 450)
         {
            viable = 2;
         }
         if (anim == -1)
         {
            viable = 0;
            v = int(this._host.pGrappler[cyc]);
            if (v > 0)
            {
               if (this._host.pAnim[v] == 410 || this._host.pAnim[v] == 450)
               {
                  viable = 4;
               }
               if (this._host.pAnim[v] >= 201 && this._host.pAnim[v] <= 209 || this._host.pAnim[v] >= 301 && this._host.pAnim[v] <= 309)
               {
                  viable = 1;
               }
               if (this._host.pAnim[v] >= 210 && this._host.pAnim[v] < 300 || this._host.pAnim[v] >= 310 && this._host.pAnim[v] < 400 || this._host.pAnim[v] >= 410 && this._host.pAnim[v] < 500 || this._host.pAnim[v] >= 510 && this._host.pAnim[v] < 600 || this._host.pAnim[v] >= 800 && this._host.pAnim[v] < 1000 || this._host.pAnim[v] >= 3000 && this._host.pAnim[v] < 9000)
               {
                  if (this._host.pStretched[cyc] != 0 || this._host.pPinner[cyc] > 0)
                  {
                     viable = 4;
                     if (this._host.pAnim[v] == 417 || this._host.pAnim[v] == 418 || this._host.pAnim[v] == 420 || this._host.pAnim[v] >= 454 && this._host.pAnim[v] <= 459 || this._host.pAnim[v] == 464 || this._host.pAnim[v] >= 817 && this._host.pAnim[v] <= 820 || this._host.pAnim[v] >= 824 && this._host.pAnim[v] <= 826 || this._host.pAnim[v] == 831)
                     {
                        viable = 3;
                     }
                     if (this._host.pAnim[v] == 217 || this._host.pAnim[v] == 254 || this._host.pAnim[v] == 268 || this._host.pAnim[v] == 269 || this._host.pAnim[v] == 292 || this._host.pAnim[v] == 313 || this._host.pAnim[v] == 317 || this._host.pAnim[v] == 329 || this._host.pAnim[v] >= 821 && this._host.pAnim[v] <= 823 || this._host.pAnim[v] == 827 || this._host.pAnim[v] == 830)
                     {
                        viable = 1;
                     }
                  }
               }
            }
         }
         if (anim >= 20 && anim < 40)
         {
            viable = 0;
            if (anim == 25 || anim == 28)
            {
               viable = 1;
            }
            if (anim >= 24 && anim <= 36)
            {
               if (this._host.pY[cyc] > this._host.pGround[cyc] + 5)
               {
                  viable = 1;
               }
            }
            if (anim == 32)
            {
               if (this._host.pOldPlatform[cyc] > 0 || Boolean(this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -23)))
               {
                  viable = 1;
               }
            }
            if (anim == 23 && this._host.pY[cyc] >= this._host.ringGround)
            {
               viable = 1;
            }
         }
         if (anim == 99)
         {
            viable = 0;
         }
         if (anim == 84 && this._host.pAnimTim[cyc] < 10)
         {
            viable = 0;
         }
         if (anim == 500 && this._host.pAnimTim[cyc] <= 7)
         {
            viable = 0;
         }
         if (anim >= 510 && anim < 600)
         {
            viable = 0;
         }
         if (anim >= 600 && anim < 700)
         {
            viable = 0;
         }
         if (anim > 1300 && anim < 1400)
         {
            viable = 0;
         }
         return viable;
      }

      public function GrabViable(cyc:int):int
      {
         var viable:int = 0;
         var anim:int = 0;
         var animTim:int = 0;
         viable = this._host.AttackViable(cyc);
         anim = int(this._host.pAnim[cyc]);
         animTim = int(this._host.pAnimTim[cyc]);
         if (anim >= 20 && anim <= 21 && animTim >= 12)
         {
            if (this._host.pPlatform[cyc] > 0)
            {
               viable = 1;
            }
         }
         if (anim >= 22 && anim <= 36)
         {
            viable = 1;
         }
         if (anim == 37 && animTim <= 6)
         {
            viable = 1;
         }
         if (anim == 38 && animTim >= 23)
         {
            viable = 1;
         }
         trace("anim " + anim + " considered grab viable");
         return viable;
      }

      public function MidAttack(cyc:int):int
      {
         var mid:int = 0;
         var anim:int = 0;
         var animTim:int = 0;
         mid = 0;
         anim = int(this._host.pAnim[cyc]);
         animTim = int(this._host.pAnimTim[cyc]);
         if (this._host.pSting[cyc] > 0)
         {
            if (anim == 200 && animTim > 100)
            {
               mid = -1;
            }
            if (anim > 1000 && anim < 1300 && animTim > 100)
            {
               mid = -1;
               if (animTim >= 104)
               {
                  if (anim == 1102 || anim == 1108 || anim == 1109 || anim == 1110 || anim == 1111 || anim == 1112 || anim == 1116 || anim == 1117 || anim == 1118)
                  {
                     mid = 1;
                  }
                  if (anim >= 1210 && anim < 1300)
                  {
                     mid = 1;
                  }
               }
            }
            if (anim > 1300 && anim < 1400)
            {
               mid = 1;
            }
         }
         return mid;
      }

      public function AimLevel(cyc:int, v:int):int
      {
         var viable:int = 0;
         viable = 1;
         if (v > 0)
         {
            viable = this._host.AttackViable(v);
            if (this._host.pAnim[v] >= 600 && this._host.pAnim[v] < 800)
            {
               viable = 4;
            }
            if (this._host.pAnim[v] == 37 && this._host.pAnimTim[v] >= 6 || this._host.pAnim[v] == 38 && this._host.pAnimTim[v] <= 17)
            {
               viable = 4;
            }
            if (this._host.pAnim[cyc] != 1300)
            {
               if (this._host.pY[v] < this._host.pY[cyc] - 10)
               {
                  viable = 4;
               }
               if (this._host.pY[v] > this._host.pY[cyc] + 10)
               {
                  viable = 1;
               }
            }
            if (this._host.pAnim[cyc] == 47 && this._host.pStep[cyc] >= 2 && this._host.pStep[cyc] <= 5)
            {
               viable = 1;
            }
         }
         return viable;
      }

      public function SelectAttack(cyc:int, v:int, level:int):int
      {
         var attack:int = 0;
         var char:int = 0;
         attack = 1001;
         char = int(this._host.pChar[cyc]);
         this._host.distance = this._host.Rnd(15, 30);
         if (v > 0)
         {
            this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[v], this._host.pZ[v]);
            if (this._host.AttackViable(v) == 2)
            {
               level = 2;
            }
         }
         if (level == 0)
         {
            if (this._host.Rnd(0, 2) == 0)
            {
               level = 2;
            }
            else
            {
               level = 1;
            }
         }
         this._host.w = this._host.pHolding[cyc];
         if (this._host.w > 0 && this._host.weapWear[this._host.w] > 0)
         {
            this._host.w = 0;
         }
         do
         {
            if (level == 1)
            {
               if (this._host.Rnd(0, 2) == 0 && this._host.w == 0)
               {
                  attack = this._host.Rnd(1020, 1021);
                  if (this._host.distance > 25 || this._host.distance > 20 && this._host.Rnd(0, 1) == 0)
                  {
                     attack = this._host.Rnd(1022, 1023);
                  }
               }
               else
               {
                  attack = this._host.Rnd(1007, 1014);
                  if (this._host.distance < 15)
                  {
                     attack = this._host.Rnd(1001, 1006);
                     if (this._host.Rnd(0, 5) == 0)
                     {
                        attack = 1051;
                     }
                  }
                  if (this._host.distance > 25 || this._host.distance > 20 && this._host.Rnd(0, 1) == 0)
                  {
                     attack = this._host.Rnd(1015, 1019);
                  }
                  if (this._host.charStat[char][4] >= 80 && this._host.Rnd(0, 10) == 0 && this._host.charAttack[char][1] != 1019)
                  {
                     attack = 1019;
                  }
                  if (this._host.distance > 20 && this._host.distance < 25 && this._host.Rnd(0, 10) == 0)
                  {
                     attack = 1052;
                  }
                  if (attack >= 1002 && attack <= 1003 && this._host.Rnd(0, 1) == 0)
                  {
                     attack = 1010;
                  }
                  if (attack >= 1007 && attack <= 1009 && this._host.Rnd(0, 1) == 0)
                  {
                     attack = 1011;
                  }
               }
               if (this._host.Rnd(0, 2) == 0 && this._host.charAttack[char][1] > 0)
               {
                  attack = int(this._host.charAttack[char][1]);
               }
            }
            else
            {
               if (this._host.Rnd(0, 2) == 0 && this._host.w == 0)
               {
                  attack = this._host.Rnd(1040, 1041);
                  if (this._host.Rnd(0, 1) == 0 || this._host.distance > 25)
                  {
                     attack = this._host.Rnd(1042, 1045);
                  }
               }
               else
               {
                  attack = this._host.Rnd(1030, 1033);
                  if (this._host.distance > 25 || this._host.distance > 20 && this._host.Rnd(0, 2) == 0)
                  {
                     attack = 1034;
                  }
                  this._host.randy = this._host.Rnd(0, 5);
                  if (this._host.randy == 0)
                  {
                     attack = this._host.Rnd(1036, 1038);
                  }
                  if (this._host.randy == 1)
                  {
                     attack = 1035;
                  }
                  if (this._host.randy == 2)
                  {
                     attack = 1050;
                  }
               }
               if (this._host.Rnd(0, 2) == 0 && this._host.charAttack[char][2] > 0)
               {
                  attack = int(this._host.charAttack[char][2]);
               }
            }
            this._host.satisfied = 1;
            if (attack != 1019)
            {
               if (this._host.GetAttackRange(attack) <= 20 && this._host.distance > 20)
               {
                  this._host.satisfied = 0;
                  trace("Rejecting attack " + attack + " because of range " + this._host.distance);
               }
            }
         }
         while (this._host.satisfied == 0);

         return attack;
      }

      public function GetAttackRange(anim:int):int
      {
         var range:int = 0;
         range = 20;
         if (anim == 1001)
         {
            range = 20;
         }
         if (anim == 1002)
         {
            range = 18;
         }
         if (anim == 1003)
         {
            range = 18;
         }
         if (anim == 1004)
         {
            range = 20;
         }
         if (anim == 1005)
         {
            range = 22;
         }
         if (anim == 1006)
         {
            range = 22;
         }
         if (anim == 1007)
         {
            range = 22;
         }
         if (anim == 1008)
         {
            range = 22;
         }
         if (anim == 1009)
         {
            range = 21;
         }
         if (anim == 1010)
         {
            range = 23;
         }
         if (anim == 1011)
         {
            range = 20;
         }
         if (anim == 1012)
         {
            range = 21;
         }
         if (anim == 1013)
         {
            range = 21;
         }
         if (anim == 1014)
         {
            range = 24;
         }
         if (anim == 1015)
         {
            range = 23;
         }
         if (anim == 1016)
         {
            range = 25;
         }
         if (anim == 1017)
         {
            range = 23;
         }
         if (anim == 1018)
         {
            range = 25;
         }
         if (anim == 1019)
         {
            range = 25;
         }
         if (anim == 1024)
         {
            range = 25;
         }
         if (anim == 1020)
         {
            range = 22;
         }
         if (anim == 1021)
         {
            range = 23;
         }
         if (anim == 1022)
         {
            range = 21;
         }
         if (anim == 1023)
         {
            range = 25;
         }
         if (anim == 1030)
         {
            range = 18;
         }
         if (anim == 1031)
         {
            range = 20;
         }
         if (anim == 1032)
         {
            range = 20;
         }
         if (anim == 1033)
         {
            range = 20;
         }
         if (anim == 1034)
         {
            range = 25;
         }
         if (anim == 1035)
         {
            range = 22;
         }
         if (anim == 1036)
         {
            range = 25;
         }
         if (anim == 1037)
         {
            range = 25;
         }
         if (anim == 1038)
         {
            range = 20;
         }
         if (anim == 1039)
         {
            range = 23;
         }
         if (anim == 1040)
         {
            range = 18;
         }
         if (anim == 1041)
         {
            range = 20;
         }
         if (anim == 1042)
         {
            range = 25;
         }
         if (anim == 1043)
         {
            range = 25;
         }
         if (anim == 1044)
         {
            range = 20;
         }
         if (anim == 1045)
         {
            range = 23;
         }
         if (anim == 1050)
         {
            range = 22;
         }
         if (anim == 1051)
         {
            range = 18;
         }
         if (anim == 1052)
         {
            range = 22;
         }
         return range;
      }

      public function GetAttackSpeed(stat:int):int
      {
         var speed:int = 0;
         speed = 8 - Math.round(this._host.pStat[this._host.cyc][4] / 18);
         if (speed < 3)
         {
            speed = 3;
         }
         if (speed > 5)
         {
            speed = 5;
         }
         return speed;
      }

      public function CockAttack(cyc:int, minTim:int, travel:Number):void
      {
         this._host.v = this._host.pFoc[cyc];
         if (this._host.pAnimTim[cyc] <= 1)
         {
            this._host.pCharge[cyc] = 1;
         }
         else if (this._host.pCharge[cyc] < 2)
         {
            this._host.pCharge[cyc] += 0.1;
         }
         if (this._host.pAnim[cyc] != 1080 && this._host.pAnim[cyc] != 1081)
         {
            if (this._host.pOldAnim[cyc] == 96)
            {
               this._host.pTransition[cyc] *= 3;
               minTim += 3;
            }
            if (this._host.pOldAnim[cyc] == 97)
            {
               this._host.pTransition[cyc] *= 2;
               minTim += 2;
            }
         }
         travel *= this._host.pStat[cyc][4] / 90;
         if (this._host.pRunUp[cyc] > 0 && this._host.pOldAnim[cyc] != 701)
         {
            if (travel < 2)
            {
               travel = 2;
            }
            travel *= this._host.pStat[cyc][4] / 50;
         }
         if (this._host.v > 0)
         {
            this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
            this._host.divider = 10;
            if (this._host.pAnim[cyc] == 1211 || this._host.pAnim[cyc] == 1213 || this._host.pAnim[cyc] == 1218 || this._host.pAnim[cyc] == 1220)
            {
               this._host.divider = 5;
            }
            if (travel > 0 && travel > this._host.distance / this._host.divider)
            {
               travel = this._host.distance / this._host.divider;
            }
            if (travel < 0 && travel < -this._host.distance / this._host.divider)
            {
               travel = -this._host.distance / this._host.divider;
            }
            if (this._host.pAnim[cyc] >= 1201 && this._host.pAnim[cyc] <= 1209 && this._host.distance > 20)
            {
               travel /= 2;
            }
         }
         if (this._host.pOldAnim[cyc] == -1 || this._host.pOldAnim[cyc] == 47)
         {
            travel = 0;
         }
         this._host.pTravel[cyc] = travel;
         if (this._host.pRunUp[cyc] > 0 && this._host.pAnim[cyc] != 1119)
         {
            minTim--;
            if (this._host.pTransition[cyc] >= 8)
            {
               this._host.pTransition[cyc] /= 2;
            }
         }
         if (this._host.screen == 60 && this._host.screenPage == -1)
         {
            if (minTim < 4)
            {
               minTim = 4;
            }
         }
         if (this._host.screen == 50 && this._host.matchPromo > 0 && this._host.gamTutorial > 0 && this._host.pControl[cyc] == 0)
         {
            minTim = 10;
         }
         if (this._host.pAnimTim[cyc] > minTim)
         {
            if (this._host.pRunUp[cyc] > 0 || this._host.pOldAnim[cyc] < 0 || this._host.screen == 60)
            {
               this._host.pAnimTim[cyc] = 100;
            }
            if (this._host.pControl[cyc] == 0 && this._host.Rnd(0, 1) == 0)
            {
               this._host.pAnimTim[cyc] = 100;
            }
            if (this._host.pControl[cyc] > 0 && this._host.pAttack[cyc] == 0 && this._host.pGrapple[cyc] == 0)
            {
               this._host.pAnimTim[cyc] = 100;
            }
         }
         if (this._host.pAnimTim[cyc] >= 100)
         {
            this._host.ResetStings(cyc);
         }
         this._host.pSting[cyc] = 1;
         if (this._host.screen != 60 && this._host.v > 0 && this._host.pControl[cyc] > 0 && this._host.pRunUp[cyc] <= 0)
         {
            this._host.char = this._host.pChar[cyc];
            this._host.w = this._host.pHolding[cyc];
            if (this._host.weapWear[this._host.w] > 0)
            {
               this._host.w = 0;
            }
            if (this._host.pAnim[cyc] != 1080 && this._host.pAnim[cyc] != 1081 && this._host.pAnim[cyc] != 1082 && this._host.pAnim[cyc] != 1104)
            {
               if (this._host.AimLevel(cyc, this._host.v) >= 3)
               {
                  if (this._host.pAttack[cyc] > 0 && this._host.pGrapple[cyc] == 0)
                  {
                     if (this._host.pAnim[cyc] < 1200)
                     {
                        this._host.pAnim[cyc] = this._host.Rnd(1201, 1202);
                        this._host.pAnimTim[cyc] = 0;
                     }
                     if (this._host.pAttack[cyc] == 3 && this._host.charCrush[this._host.char][3] > 0 && this._host.pAnim[cyc] < 1210)
                     {
                        this._host.pAnim[cyc] = this._host.charCrush[this._host.char][3];
                        this._host.pAnimTim[cyc] = 0;
                     }
                     if (this._host.w > 0 && this._host.pAnim[cyc] < 1290)
                     {
                        if (this._host.weapHold[this._host.weapType[this._host.w]] == 1)
                        {
                           this._host.pAnim[cyc] = 1290;
                           this._host.pAnimTim[cyc] = 0;
                        }
                        if (this._host.weapHold[this._host.weapType[this._host.w]] == 2)
                        {
                           this._host.pAnim[cyc] = 1291;
                           this._host.pAnimTim[cyc] = 0;
                        }
                     }
                  }
                  if (this._host.pGrapple[cyc] > 0 && this._host.pAttack[cyc] == 0 && this._host.pAnim[cyc] != 400)
                  {
                     this._host.pAnim[cyc] = 400;
                     this._host.pAnimTim[cyc] = 0;
                  }
               }
               else
               {
                  if (this._host.pAttack[cyc] > 0 && this._host.pGrapple[cyc] == 0)
                  {
                     if (this._host.pAnim[cyc] == 200 || this._host.pAnim[cyc] >= 1200 && this._host.pAnim[cyc] < 1300)
                     {
                        this._host.pAnim[cyc] = this._host.SelectAttack(cyc, this._host.v, 0);
                        this._host.pAnimTim[cyc] = 0;
                     }
                     if (this._host.pAttack[cyc] == 3 && this._host.charAttack[this._host.char][3] > 0 && this._host.pAnim[cyc] < 1100)
                     {
                        this._host.pAnim[cyc] = this._host.charAttack[this._host.char][3];
                        this._host.pAnimTim[cyc] = 0;
                     }
                     if (this._host.w > 0 && this._host.pAnim[cyc] < 1100)
                     {
                        if (this._host.weapHold[this._host.weapType[this._host.w]] == 1)
                        {
                           if (this._host.pAttack[cyc] >= 3)
                           {
                              this._host.pAnim[cyc] = 1190;
                              this._host.pAnimTim[cyc] = 0;
                           }
                           if (this._host.pAttack[cyc] < 3 && this._host.pAnim[cyc] != 1090)
                           {
                              this._host.pAnim[cyc] = 1090;
                              this._host.pAnimTim[cyc] = 0;
                           }
                        }
                        if (this._host.weapHold[this._host.weapType[this._host.w]] == 2)
                        {
                           this._host.pAnim[cyc] = 1191;
                           this._host.pAnimTim[cyc] = 0;
                        }
                     }
                  }
                  if (this._host.pGrapple[cyc] > 0 && this._host.pAttack[cyc] == 0 && this._host.pAnim[cyc] != 200)
                  {
                     this._host.pAnim[cyc] = 200;
                     this._host.pAnimTim[cyc] = 0;
                  }
               }
            }
         }
      }

      public function HitReaction(cyc:int, contact:int):void
      {
         var anim:int = 0;
         if (contact <= 3)
         {
            this._host.GroundReaction(cyc, contact);
         }
         else if (this._host.pAnim[cyc] != 32 && this._host.pAnim[cyc] != 43)
         {
            anim = 51;
            if (contact == 11)
            {
               anim = 50;
            }
            this._host.GetSellSequence(cyc, anim);
            if (contact == 13)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[4] + 31;
               this._host.pAnimSeq[cyc][2] = this._host.animID[4] + 34;
            }
            if (contact == 13 && this._host.Rnd(0, 2) == 0)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[5] + 44;
               this._host.pAnimSeq[cyc][2] = this._host.animID[5] + 11;
            }
            if (contact == 14)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[5] + 46;
               this._host.pAnimSeq[cyc][2] = this._host.animID[5] + 47;
            }
            if (contact == 14 && this._host.Rnd(0, 2) == 0)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[5] + 45;
               this._host.pAnimSeq[cyc][2] = this._host.animID[5] + 3;
            }
            if (this._host.pAnim[cyc] >= 500 && this._host.pAnim[cyc] <= 504)
            {
               if (contact == 11)
               {
                  anim = 503;
               }
               else
               {
                  anim = 504;
               }
            }
            this._host.ChangeAnim(cyc, anim);
            if (contact == 11)
            {
               this._host.RiskHeadDamage(cyc, 1);
            }
            if (this._host.pHP[cyc] <= 0)
            {
               if (contact == 11)
               {
                  this._host.SellPain(cyc, 3);
               }
               if (contact == 12)
               {
                  this._host.SellPain(cyc, 2);
               }
            }
         }
      }

      public function GetSellSequence(cyc:int, anim:int):void
      {
         if (anim == 50)
         {
            this._host.randy = this._host.Rnd(1, 5);
            if (this._host.randy == 1)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[1] + 29;
               this._host.pAnimSeq[cyc][2] = this._host.animID[1] + 30;
            }
            if (this._host.randy == 2)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[3] + 75;
               this._host.pAnimSeq[cyc][2] = this._host.animID[3] + 76;
            }
            if (this._host.randy == 3)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[3] + 80;
               this._host.pAnimSeq[cyc][2] = this._host.animID[3] + this._host.Rnd(81, 82);
            }
            if (this._host.randy == 4)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[7] + 33;
               this._host.pAnimSeq[cyc][2] = this._host.animID[7] + 35;
            }
            if (this._host.randy == 5)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[7] + 37;
               this._host.pAnimSeq[cyc][2] = this._host.animID[7] + 38;
            }
         }
         if (anim == 51)
         {
            anim = 51;
            this._host.randy = this._host.Rnd(1, 7);
            if (this._host.randy == 1)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[1] + 44;
               this._host.pAnimSeq[cyc][2] = this._host.animID[1] + 45;
            }
            if (this._host.randy == 2)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[3] + 78;
               this._host.pAnimSeq[cyc][2] = this._host.animID[3] + 79;
            }
            if (this._host.randy == 3)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[3] + 83;
               this._host.pAnimSeq[cyc][2] = this._host.animID[3] + this._host.Rnd(84, 85);
            }
            if (this._host.randy == 4)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[7] + 36;
               this._host.pAnimSeq[cyc][2] = this._host.animID[7] + 37;
            }
            if (this._host.randy == 5)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[8] + 1;
               this._host.pAnimSeq[cyc][2] = this._host.animID[8] + 2;
            }
            if (this._host.randy == 6)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[8] + 2;
               this._host.pAnimSeq[cyc][2] = this._host.animID[8] + 3;
            }
            if (this._host.randy == 7)
            {
               this._host.pAnimSeq[cyc][1] = this._host.animID[8] + 4;
               this._host.pAnimSeq[cyc][2] = this._host.animID[8] + 5;
            }
         }
      }

      public function DoubleImpact(cyc:int, v:int):void
      {
         if (this._host.pFoc[v] == cyc && this._host.MidAttack(v) != 0 && this._host.pAnim[cyc] != 200 && this._host.pAnim[v] != 200)
         {
            this._host.chance = this._host.pStat[cyc][6] / 5;
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy <= 1)
            {
               if (this._host.Facing(v, this._host.pX[cyc], this._host.pZ[cyc], 45) > 0)
               {
                  if (this._host.AttackViable(cyc) >= 1 && this._host.AttackViable(cyc) <= 2 && this._host.AttackViable(v) >= 1 && this._host.AttackViable(v) <= 2)
                  {
                     this._host.PainSound(cyc, 0.5);
                     this._host.Pop(v, -1, 0.25);
                     this._host.ProduceSound(this._host.sHighImpact[this._host.Rnd(1, 2)], this._host.pX[cyc], this._host.pZ[cyc], 0.5);
                     this._host.pHealth[cyc] -= this._host.pStat[v][2];
                     this._host.pHP[cyc] = 0;
                     this._host.pHP[v] = 0;
                     this._host.pHeat[cyc] -= 25;
                     this._host.entScore += this._host.pPop[v];
                     this._host.HitReaction(cyc, 11);
                     this._host.pTravelA[cyc] = this._host.pA[v];
                     this._host.pTravel[cyc] = 1;
                  }
               }
            }
         }
      }

      public function RiskParry(cyc:int, v:int):void
      {
         var bodyPart:int = 0;
         var anim:int = 0;
         if (this._host.pPlatform[v] == this._host.pPlatform[cyc] && this._host.pY[cyc] == this._host.pY[v] && this._host.pGrappling[v] == 0 && this._host.pRun[v] >= 0 && this._host.pSpecial[cyc] == 0 && this._host.pDizzy[v] <= 0 && this._host.pBlind[v] <= 0 && this._host.pRole[cyc] != 3)
         {
            if (this._host.pGrappler[v] == 0 || this._host.pGrappler[v] == cyc)
            {
               this._host.chance = 150 - this._host.pStat[v][3];
               this._host.chance *= this._host.SizeDifference(cyc, v);
               if (this._host.pRunUp[cyc] > 0 || this._host.pRunUp[v] > 0)
               {
                  this._host.chance *= 2;
               }
               if (this._host.optLevel >= 5 && this._host.pControl[cyc] > 0)
               {
                  this._host.chance *= 0.75;
               }
               if (this._host.pSpecial[v] > 0 && this._host.pAnim[cyc] != 200)
               {
                  this._host.chance /= 10;
               }
               if (this._host.pHolding[cyc] > 0 && this._host.weapWear[this._host.pHolding[cyc]] == 0)
               {
                  this._host.chance /= 2;
               }
               if (this._host.pAnim[cyc] == 1082)
               {
                  this._host.chance /= 2;
               }
               if (this._host.pGrappling[cyc] == v)
               {
                  this._host.chance /= 2;
               }
               if (this._host.pAnim[v] == 200)
               {
                  this._host.chance /= 2;
               }
               this._host.randy = this._host.Rnd(0, this._host.chance);
               if (this._host.randy <= 3)
               {
                  bodyPart = 10;
                  anim = int(this._host.pAnim[cyc]);
                  if (anim == 200 || anim == 1090 || anim == 1091 || anim == 1101)
                  {
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        bodyPart = 13;
                     }
                  }
                  if (anim >= 1020 && anim <= 1029 || anim >= 1040 && anim <= 1049)
                  {
                     bodyPart = 13;
                  }
                  if (anim == 1019 || anim >= 1035 && anim <= 1039 || anim == 1050 || anim == 1052 || anim == 1112 || anim >= 1114 && anim <= 1116 || anim == 1122)
                  {
                     bodyPart = 5;
                  }
                  if (anim >= 1042 && anim <= 1045 || anim == 1113 || anim == 1120)
                  {
                     bodyPart = 7;
                  }
                  if (anim == 1082)
                  {
                     bodyPart = -1;
                  }
                  if (anim == 1109 || anim == 1110 || anim == 1111 || anim == 1117)
                  {
                     bodyPart = 0;
                  }
                  if (bodyPart > 0)
                  {
                     if (this._host.Facing(cyc, this._host.pX[v], this._host.pZ[v], 60) > 0 && this._host.Facing(v, this._host.pX[cyc], this._host.pZ[cyc], 60) > 0)
                     {
                        if (anim == 200 && this._host.pAnim[v] == 200 && this._host.pRunUp[cyc] == 0 && this._host.pRunUp[v] == 0)
                        {
                           this._host.ExecuteMove(v, cyc, 217, 0);
                        }
                        else
                        {
                           this._host.ExecuteMove(v, cyc, 209, 0);
                           if (bodyPart == 10)
                           {
                              this._host.pAnimSeq[v][1] = this._host.animID[37] + 49;
                              this._host.pAnimSeq[cyc][1] = this._host.animID[38] + 49;
                              this._host.pRightSell[cyc] = 0;
                           }
                           if (bodyPart == 13)
                           {
                              this._host.pAnimSeq[v][1] = this._host.animID[37] + 50;
                              this._host.pAnimSeq[cyc][1] = this._host.animID[38] + 50;
                              this._host.pLeftSell[cyc] = 0;
                           }
                           if (bodyPart == 5)
                           {
                              this._host.pAnimSeq[v][1] = this._host.animID[37] + 51;
                              this._host.pAnimSeq[cyc][1] = this._host.animID[38] + 51;
                              this._host.pRightSell[cyc] = 0;
                           }
                           if (bodyPart == 7)
                           {
                              this._host.pAnimSeq[v][1] = this._host.animID[37] + 52;
                              this._host.pAnimSeq[cyc][1] = this._host.animID[38] + 52;
                              this._host.pLeftSell[cyc] = 0;
                           }
                        }
                     }
                  }
                  if (bodyPart == -1 && this._host.pOldAnim[cyc] >= 0)
                  {
                     if (this._host.Facing(v, this._host.pX[cyc], this._host.pZ[cyc], 60) > 0)
                     {
                        if (this._host.Rnd(0, 2) == 0)
                        {
                           this._host.ExecuteMove(v, cyc, 464, 5);
                           this._host.pMoveA[v] = this._host.pA[cyc];
                        }
                        else
                        {
                           this._host.ExecuteMove(v, cyc, this._host.Rnd(454, 455), 5);
                           this._host.pMoveA[v] = this._host.pA[cyc];
                        }
                     }
                  }
                  if (this._host.pAnim[cyc] == -1)
                  {
                     if (this._host.pAnim[v] == 217)
                     {
                        this._host.ExecuteMove(cyc, v, 217, this._host.Rnd(4, 16));
                        this._host.pOldAnim[cyc] = 217;
                        this._host.pOldAnim[v] = 217;
                        this._host.ProduceSound(this._host.sHighImpact[this._host.Rnd(1, 4)], this._host.pX[v], this._host.pZ[v], 0.5);
                        this._host.PainSound(v, this._host.RndDec(0.5, 1));
                        this._host.pHeat[cyc] += 25;
                        this._host.pHeat[v] -= 25;
                        this._host.Pop(cyc, -1, 0);
                        this._host.entScore += this._host.pPop[cyc];
                     }
                     else
                     {
                        this._host.ProduceSound(this._host.sLowImpact[5], this._host.pX[v], this._host.pZ[v], this._host.RndDec(0.5, 1));
                     }
                     this._host.PainSound(cyc, this._host.RndDec(0.5, 1));
                     this._host.pHeat[cyc] -= 25;
                     this._host.pHeat[v] += 25;
                     this._host.Pop(v, -1, 0);
                     this._host.entScore += this._host.pPop[v];
                     this._host.pOffsetTY[cyc] = 0;
                     this._host.pOffsetY[cyc] /= 2;
                     if (bodyPart >= 8)
                     {
                        this._host.ProduceSound(this._host.weapSound[this._host.weapType[this._host.pHolding[cyc]]], this._host.pX[cyc], this._host.pZ[cyc], 0.25);
                        this._host.Pop(v, -1, 0);
                        this._host.entScore += this._host.pPop[v];
                     }
                  }
               }
            }
         }
      }

      public function TriggerAttackMoves(cyc:int, v:int):void
      {
         var anim:int = 0;
         if (this._host.pTeam[cyc] != this._host.pTeam[v] && this._host.pPlatform[v] == this._host.pPlatform[cyc])
         {
            anim = int(this._host.pAnim[cyc]);
            this._host.chance = -1;
            if (anim == 1108 || anim == 1304 || anim == 1311)
            {
               this._host.chance = 2;
            }
            if (anim == 1109 || anim == 1305)
            {
               this._host.chance = 1;
            }
            if (this._host.chance >= 0)
            {
               if (this._host.charMove[this._host.pChar[cyc]][15] != 263 || this._host.pSpecial[cyc] > 0)
               {
                  if (this._host.Rnd(-(this._host.pStat[cyc][2] * this._host.chance), this._host.pStat[cyc][2]) > 50 || this._host.pGrapple[cyc] > 0)
                  {
                     this._host.ExecuteMove(cyc, v, 263, 7);
                     this._host.pRunUp[cyc] = 5;
                  }
               }
            }
            this._host.chance = -1;
            if (anim == 1102 || anim >= 1105 && anim <= 1109 || anim >= 1302 && anim <= 1305 || anim == 1311)
            {
               this._host.chance = 2;
            }
            if (anim == 1103 || anim == 1304)
            {
               this._host.chance = 1;
            }
            if (this._host.chance >= 0)
            {
               if (this._host.charMove[this._host.pChar[cyc]][15] != 264 || this._host.pSpecial[cyc] > 0)
               {
                  if (this._host.Rnd(-(this._host.pStat[cyc][4] * this._host.chance), this._host.pStat[cyc][4]) > 50 || this._host.pGrapple[cyc] > 0)
                  {
                     this._host.ExecuteMove(cyc, v, 264, this._host.Rnd(0, 3));
                     this._host.pRunUp[cyc] = 5;
                  }
               }
            }
            this._host.chance = -1;
            if (anim >= 1105 && anim <= 1107)
            {
               this._host.chance = 2;
            }
            if (anim == 1102 || anim == 1103)
            {
               this._host.chance = 1;
            }
            if (this._host.chance >= 0)
            {
               if (this._host.charMove[this._host.pChar[cyc]][15] != 265 || this._host.pSpecial[cyc] > 0)
               {
                  if (this._host.Rnd(-(this._host.pStat[cyc][2] * this._host.chance), this._host.pStat[cyc][2]) > 50 || this._host.pGrapple[cyc] > 0)
                  {
                     this._host.ExecuteMove(cyc, v, 265, this._host.Rnd(5, 8));
                     this._host.pRunUp[cyc] = 5;
                  }
               }
            }
            this._host.chance = -1;
            if (anim == 1110 || anim == 1111 || anim == 1306 || anim == 1307)
            {
               this._host.chance = 3;
            }
            if (anim == 99 || anim == 1117 || anim == 1118 || anim == 1321 || anim == 1322)
            {
               this._host.chance = 3;
            }
            if (this._host.chance >= 0)
            {
               if (this._host.charMove[this._host.pChar[cyc]][15] != 280 || this._host.pSpecial[cyc] > 0)
               {
                  if (this._host.Rnd(-(this._host.pStat[cyc][4] * this._host.chance), this._host.pStat[cyc][4]) > 50 || this._host.pGrapple[cyc] > 0)
                  {
                     this._host.ExecuteMove(cyc, v, 280, this._host.Rnd(14, 17));
                     this._host.pRunUp[cyc] = 5;
                  }
               }
            }
            this._host.chance = -1;
            if (anim == 1351 || anim >= 1354 && anim <= 1357)
            {
               this._host.chance = 0;
            }
            if (anim == 1311)
            {
               this._host.chance = this._host.Rnd(-3, 0);
            }
            if (this._host.chance >= 0)
            {
               if (this._host.charMove[this._host.pChar[cyc]][15] != 287 || this._host.pSpecial[cyc] > 0)
               {
                  this._host.ExecuteMove(cyc, v, 287, this._host.Rnd(2, 5));
                  this._host.pRunUp[cyc] = 5;
               }
            }
            if (this._host.pAnim[cyc] != anim)
            {
               this._host.pOldAnim[cyc] = anim;
            }
         }
      }

      public function GetDT(cyc:int, pain:int):int
      {
         var newDT:int = 0;
         this._host.factor = this._host.pHealth[cyc] / (this._host.optLength * 5000) * 100;
         this._host.factor = (250 - this._host.factor) / 5;
         newDT = pain / 100 * this._host.factor;
         newDT = int(newDT * this._host.GetLimbDamageService().getStunDurationMultiplier(cyc));
         return int(newDT * (0.75 + Math.random() * 0.5));
      }

      public function AddDT(pain:int):int
      {
         var newDT:int = 0;
         this._host.factor = 0.5 + Math.random() * 0.5;
         return int(pain * this._host.factor);
      }

      public function CrushAnims(cyc:int):void
      {
         this._host.pTravelTim[cyc] = 0;
         if (this._host.pAnim[cyc] != 1213)
         {
            this._host.pTravelA[cyc] = this._host.pA[cyc];
         }
         if (this._host.pAnim[cyc] == 1201)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 7 - Math.round(this._host.pStat[cyc][4] / 18);
            if (this._host.s < 3)
            {
               this._host.s = 3;
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 41;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 1, 1);
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 42;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
               }
               if (this._host.animTim <= 101)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 102 + this._host.s)
               {
                  this._host.FindGroundImpacts(cyc, 6, 10, 0, this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim == 101 + this._host.s)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
                  this._host.StepSound(cyc, 1);
                  this._host.pBounceTY[cyc] = 1;
               }
               if (this._host.animTim >= 101 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 43;
               }
               if (this._host.animTim >= 101 + this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[1] + 63;
                  this._host.pTransition[cyc] = this._host.s * 2;
               }
               if (this._host.animTim >= 101 + this._host.s * 3)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 2;
            }
         }
         if (this._host.pAnim[cyc] == 1202)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 8 - Math.round(this._host.pStat[cyc][4] / 18);
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 13;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 2, 1);
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 14;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 102 + this._host.s)
               {
                  this._host.FindGroundImpacts(cyc, 6, 10, 0, this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim == 101 + this._host.s)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
                  this._host.StepSound(cyc, 1);
               }
               if (this._host.animTim >= 101 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[11] + 15;
               }
               if (this._host.animTim >= 101 + this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[1] + 63;
                  this._host.pTransition[cyc] = this._host.s * 2;
               }
               if (this._host.animTim >= 101 + this._host.s * 3)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 2;
            }
         }
         if (this._host.pAnim[cyc] == 1203)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 8 - Math.round(this._host.pStat[cyc][4] / 18);
            if (this._host.pHolding[cyc] > 0)
            {
               this._host.s = 5;
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 95;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 2, 1);
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 96;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 102 + this._host.s)
               {
                  this._host.FindGroundImpacts(cyc, 6, 12, 0, 1 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 101 + this._host.s)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
                  this._host.StepSound(cyc, 1);
               }
               if (this._host.animTim >= 101 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 97;
               }
               if (this._host.animTim >= 101 + this._host.s * 1.5)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 1.5;
            }
         }
         if (this._host.pAnim[cyc] == 1204)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = this._host.GetAttackSpeed(this._host.pStat[cyc][4]);
            if (this._host.pHolding[cyc] > 0)
            {
               this._host.s = 5;
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[5] + 48;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 2, 1);
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[5] + 49;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 3);
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 100 + this._host.s)
               {
                  this._host.FindGroundImpacts(cyc, 7, 12, 10, this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 101 + this._host.s && this._host.animTim <= 102 + this._host.s)
               {
                  this._host.FindGroundImpacts(cyc, 7, 12, 0, this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 101 + this._host.s)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
                  this._host.StepSound(cyc, 1);
               }
               if (this._host.animTim >= 101 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[5] + 50;
               }
               if (this._host.animTim >= 101 + this._host.s * 1.5)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 1.5;
            }
         }
         if (this._host.pAnim[cyc] == 1205)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = this._host.GetAttackSpeed(this._host.pStat[cyc][4]);
            if (this._host.pHolding[cyc] > 0)
            {
               this._host.s = 5;
            }
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[5] + 51;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 2, 1);
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[5] + 52;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 3);
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 100 + this._host.s)
               {
                  this._host.FindGroundImpacts(cyc, 7, 12, 10, this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim >= 101 + this._host.s && this._host.animTim <= 102 + this._host.s)
               {
                  this._host.FindGroundImpacts(cyc, 7, 12, 0, this._host.pCharge[cyc], 0);
               }
               if (this._host.animTim == 101 + this._host.s)
               {
                  this._host.ProduceSound(this._host.sThud, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
                  this._host.StepSound(cyc, 1);
               }
               if (this._host.animTim >= 101 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[5] + 53;
               }
               if (this._host.animTim >= 101 + this._host.s * 1.5)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 1.5;
            }
         }
         if (this._host.pAnim[cyc] == 1210)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9];
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
               }
               if (this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 34;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 35;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 7;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 7;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 104)
               {
                  this._host.pOffsetTY[cyc] += 7;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 36;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (109 - this._host.animTim) * 5, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 109)
               {
                  this._host.AttackFall(cyc, 0.6, 0);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim >= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 37;
                  this._host.pTransition[cyc] = 8;
               }
               if (this._host.animTim == 111 && this._host.pSting[cyc] > 0 || this._host.animTim >= 109 && this._host.pHP[cyc] <= 0)
               {
                  this._host.SellBackFall(cyc);
                  this._host.pOffsetY[cyc] = 0;
               }
               if (this._host.animTim >= 114)
               {
                  this._host.ChangeAnim(cyc, 75);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 11;
            }
         }
         if (this._host.pAnim[cyc] == 1211)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9];
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 25;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 104)
               {
                  this._host.pSell[cyc] = 0;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  if (this._host.pSell[cyc] == 2)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[9] + 95;
                     this._host.pTransition[cyc] = 5;
                  }
                  else
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[10] + 26;
                     this._host.pTransition[cyc] = 5;
                  }
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 27;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 108 || this._host.animTim == 110)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (110 - this._host.animTim) * 3, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 110)
               {
                  this._host.AttackFall(cyc, 0.75, 0);
               }
               if (this._host.animTim >= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 47;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 111 && this._host.pSting[cyc] > 0)
               {
                  this._host.SellBackFall(cyc);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim >= 113)
               {
                  this._host.SellSentonLanding(cyc, 0);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1212)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9];
               this._host.pTransition[cyc] = 8;
               this._host.pSell[cyc] = this._host.Rnd(1, 2);
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 88;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 2;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 104)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  if (this._host.pSell[cyc] == 1)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[9] + 4;
                  }
                  else
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[9] + 91;
                  }
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (110 - this._host.animTim) * 2, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 110)
               {
                  this._host.AttackFall(cyc, 0.5, 2);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim >= 110 && this._host.pSting[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1213)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 106;
               this._host.pTransition[cyc] = 8;
               if (this._host.pFoc[cyc] > 0)
               {
                  this._host.pTA[cyc] += 180;
               }
               this._host.pTravelA[cyc] = this._host.CleanAngle(this._host.pTA[cyc] + 180);
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.screen != 60)
               {
                  this._host.pTA[cyc] = this._host.CleanAngle(this._host.pTravelA[cyc] + 180);
               }
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 92;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 93;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 96;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 107 || this._host.animTim == 109)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (109 - this._host.animTim) * 3, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 111)
               {
                  this._host.AttackFall(cyc, 0.75, 2);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim >= 111 && this._host.pSting[cyc] <= 0)
               {
                  if (this._host.Rnd(0, 1) == 1)
                  {
                     this._host.ChangeAnim(cyc, 742);
                  }
                  else
                  {
                     this._host.ChangeAnim(cyc, this._host.Rnd(740, 741));
                  }
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1214)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9];
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 88;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 89;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 20;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 90;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (110 - this._host.animTim) * 2, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 110)
               {
                  this._host.AttackFall(cyc, 0.5, 2);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim >= 110 && this._host.pSting[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1215)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9];
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 94;
                  this._host.pTransition[cyc] = 3;
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 95;
                  this._host.pTransition[cyc] = 3;
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 96;
                  this._host.pTransition[cyc] = 3;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 97;
                  this._host.pTransition[cyc] = 3;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 108)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 90;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (111 - this._host.animTim) * 2, 4 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 111)
               {
                  this._host.AttackFall(cyc, 0.75, 2);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim >= 111 && this._host.pSting[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
                  if (this._host.Rnd(0, 2) == 0)
                  {
                     this._host.ChangeAnim(cyc, 700);
                  }
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 11;
            }
         }
         if (this._host.pAnim[cyc] == 1216)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9];
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 92;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 93;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 96;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (110 - this._host.animTim) * 2, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 110)
               {
                  this._host.AttackFall(cyc, 0.75, 2);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim >= 110 && this._host.pSting[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
         }
         if (this._host.pAnim[cyc] == 1217)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9];
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 107;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 108;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 106 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 109;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 14;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 14;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 14;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 90;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (111 - this._host.animTim) * 2, 4 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 111)
               {
                  this._host.AttackFall(cyc, 0.75, 2);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim >= 111 && this._host.pSting[cyc] <= 0)
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 11;
            }
         }
         if (this._host.pAnim[cyc] == 1218)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9];
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 94;
                  this._host.pTransition[cyc] = 3;
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 95;
                  this._host.pTransition[cyc] = 3;
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 96;
                  this._host.pTransition[cyc] = 3;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 97;
                  this._host.pTransition[cyc] = 3;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 98;
                  this._host.pTransition[cyc] = 3;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 109)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 108)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 27;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 108 || this._host.animTim == 111)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (112 - this._host.animTim) * 3, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 113)
               {
                  this._host.AttackFall(cyc, 0.75, 1);
               }
               if (this._host.animTim >= 114)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 46;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 116)
               {
                  this._host.SellSentonLanding(cyc, 0);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1219)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9];
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 94;
                  this._host.pTransition[cyc] = 3;
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 95;
                  this._host.pTransition[cyc] = 3;
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 96;
                  this._host.pTransition[cyc] = 3;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 36;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 109)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (109 - this._host.animTim) * 5, 4 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 109)
               {
                  this._host.AttackFall(cyc, 0.6, 1);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim >= 110)
               {
                  this._host.ChangeAnim(cyc, 75);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 11;
            }
         }
         if (this._host.pAnim[cyc] == 1220)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9];
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
               }
               if (this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 99;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 107)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 97;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 16;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 16;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 109)
               {
                  this._host.pOffsetTY[cyc] -= 10;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 21;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 108 || this._host.animTim == 110)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (110 - this._host.animTim) * 3, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 111)
               {
                  this._host.AttackFall(cyc, 0.5, 1);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim >= 108 && this._host.pSting[cyc] <= 0)
               {
                  this._host.pOffsetTY[cyc] += 3;
               }
               if (this._host.animTim >= 112)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 47;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim >= 114)
               {
                  if (this._host.Rnd(0, 1) == 0 && this._host.pHP[cyc] > 0)
                  {
                     this._host.ChangeAnim(cyc, 75);
                  }
                  else
                  {
                     this._host.SellSentonLanding(cyc, 0);
                  }
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 2);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1221)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 58;
               this._host.pTransition[cyc] = 8;
               this._host.pSell[cyc] = this._host.Rnd(1, 2);
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 53;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 106)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 59;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 106)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 103 && this._host.animTim <= 104)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 105)
               {
                  this._host.pOffsetTY[cyc] += 8;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 54;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 107 || this._host.animTim == 109)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (109 - this._host.animTim) * 3, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.pSell[cyc] == 1)
               {
                  if (this._host.animTim == 109 && this._host.pOldAnim[cyc] != 1361)
                  {
                     this._host.AttackFall(cyc, 0.75, 0);
                     this._host.pBounceTY[cyc] = this._host.RndDec(1, 3);
                  }
                  if (this._host.animTim >= 111 && this._host.animTim <= 113)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[10] + 60;
                     this._host.pTransition[cyc] = 4;
                  }
                  if (this._host.animTim >= 113)
                  {
                     this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
                     this._host.pInstantFrame[cyc] = this._host.animID[10] + 61;
                     this._host.pTravelA[cyc] = this._host.pA[cyc] + 90;
                     this._host.pTravel[cyc] = 0;
                     this._host.pBounceTY[cyc] = 1;
                     if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0)
                     {
                        this._host.SellBackFall(cyc);
                     }
                     else
                     {
                        this._host.ChangeAnim(cyc, 92);
                        this._host.pAnimTim[cyc] = -5;
                     }
                  }
               }
               if (this._host.pSell[cyc] == 2)
               {
                  if (this._host.animTim == 109 && this._host.pOldAnim[cyc] != 1361)
                  {
                     this._host.AttackFall(cyc, 0.75, 2);
                     this._host.pBounceTY[cyc] = this._host.RndDec(1, 3);
                  }
                  if (this._host.animTim == 111 && this._host.Rnd(0, 2) == 0)
                  {
                     this._host.animTim = 114;
                     this._host.pAnimTim[cyc] = this._host.animTim;
                  }
                  if (this._host.animTim >= 111 && this._host.animTim <= 113)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[10] + 55;
                     this._host.pTransition[cyc] = 4;
                     if (this._host.pSting[cyc] <= 0)
                     {
                        this._host.pOffsetTY[cyc] += 4;
                     }
                  }
                  if (this._host.animTim >= 114 && this._host.animTim <= 118)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[10] + 56;
                     this._host.pTransition[cyc] = 10;
                  }
                  if (this._host.animTim == 119)
                  {
                     this._host.pBounceTY[cyc] = 2;
                  }
                  if (this._host.animTim >= 119 && this._host.animTim <= 123)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[10] + 57;
                     this._host.pTransition[cyc] = 10;
                  }
                  if (this._host.animTim >= 124 && this._host.animTim <= 128)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[1] + 63;
                     this._host.pTransition[cyc] = 10;
                  }
                  if (this._host.animTim >= 128)
                  {
                     this._host.ChangeAnim(cyc, 0);
                  }
               }
               if (this._host.animTim == 109 && this._host.pSting[cyc] > 0)
               {
                  this._host.animTim += 1;
                  this._host.pAnimTim[cyc] = this._host.animTim;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 10;
            }
            this._host.pRightSell[cyc] = 0;
         }
         if (this._host.pAnim[cyc] == 1222)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9];
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
               }
               if (this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 49;
                  this._host.pTransition[cyc] = 5;
                  this._host.pOffsetTY[cyc] = (this._host.animTim - 100) * 6;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 50;
                  this._host.pTransition[cyc] = 6;
               }
               if (this._host.animTim == 105)
               {
                  this._host.pOffsetTY[cyc] = 40;
               }
               if (this._host.animTim == 106)
               {
                  this._host.pOffsetTY[cyc] = 20;
               }
               if (this._host.animTim == 107)
               {
                  this._host.pOffsetTY[cyc] = -10;
               }
               if (this._host.animTim >= 107 && this._host.animTim <= 110)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (110 - this._host.animTim) * 5, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 51;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 110)
               {
                  this._host.AttackFall(cyc, 0.6, 2);
                  this._host.pBounceTY[cyc] = this._host.RndDec(1, 3);
               }
               if (this._host.animTim >= 110 && (this._host.Rnd(0, 2) == 0 || this._host.pHP[cyc] <= 0 || this._host.pRunUp[cyc] > 0))
               {
                  this._host.ChangeAnim(cyc, 700);
                  this._host.pTravel[cyc] += 2;
                  if (this._host.Rnd(0, 4) == 0 || this._host.pDT[cyc] > 0)
                  {
                     this._host.pHP[cyc] = 0;
                  }
               }
               if (this._host.animTim >= 111)
               {
                  this._host.ChangeAnim(cyc, 95);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 11;
            }
         }
         if (this._host.pAnim[cyc] == 1223)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9];
               this._host.pTransition[cyc] = 8;
               this._host.CockAttack(cyc, 1, 3);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 4);
               }
               if (this._host.animTim <= 103)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 99;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 104 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 100;
                  this._host.pTransition[cyc] = 5;
               }
               if (this._host.animTim == 103)
               {
                  this._host.pOffsetTY[cyc] += 15;
               }
               if (this._host.animTim == 104)
               {
                  this._host.pOffsetTY[cyc] += 55;
               }
               if (this._host.animTim == 105)
               {
                  this._host.pOffsetTY[cyc] += 35;
               }
               if (this._host.animTim == 106)
               {
                  this._host.pOffsetTY[cyc] += 15;
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.FindGroundImpacts(cyc, 2, 15, (111 - this._host.animTim) * 3, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim >= 109 && this._host.animTim <= 111)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 101;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 112 && this._host.animTim <= 115)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 102;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim == 111)
               {
                  this._host.AttackFall(cyc, 0.6, -1);
                  this._host.pTravelA[cyc] = this._host.Rnd(0, 359);
                  this._host.pBounceTY[cyc] = -this._host.RndDec(1, 3);
               }
               if (this._host.animTim == 111 && this._host.pSting[cyc] > 0)
               {
                  this._host.pOffsetTY[cyc] -= 10;
               }
               if (this._host.animTim >= 115 || this._host.animTim == 112 && this._host.Rnd(0, 2) == 0)
               {
                  this._host.randy = this._host.Rnd(1, 5);
                  if (this._host.randy == 1)
                  {
                     this._host.ChangeAnim(cyc, 700);
                     this._host.pTravel[cyc] += 2;
                  }
                  if (this._host.randy == 2 || this._host.randy == 3)
                  {
                     this._host.ChangeAnim(cyc, 97);
                  }
                  if (this._host.randy >= 4)
                  {
                     this._host.ChangeAnim(cyc, 98);
                  }
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 11;
            }
         }
         if (this._host.pAnim[cyc] == 1224)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[55] + 95;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 94;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 96;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 97;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 98;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 99;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 7;
               }
               if (this._host.animTim >= 113 && this._host.animTim <= 115)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 100;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 3;
               }
               if (this._host.animTim >= 115 && this._host.animTim <= 117)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 101;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 115 && this._host.animTim <= 117)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (117 - this._host.animTim) * 2, 5 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 117)
               {
                  this._host.AttackFall(cyc, 0.6, 0);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim == 117 && this._host.pSting[cyc] > 0 || this._host.animTim >= 118 && this._host.pHP[cyc] <= 0)
               {
                  this._host.SellBackFall(cyc);
               }
               if (this._host.animTim >= 117)
               {
                  this._host.ChangeAnim(cyc, 75);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1225)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[55] + 29;
               this._host.pTransition[cyc] = 4;
               if (this._host.pFoc[cyc] > 0)
               {
                  this._host.pTA[cyc] += 180;
               }
               this._host.pTravelA[cyc] = this._host.CleanAngle(this._host.pTA[cyc] + 180);
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.screen != 60)
               {
                  this._host.pTA[cyc] = this._host.CleanAngle(this._host.pTravelA[cyc] + 180);
               }
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 30;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 31;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 32;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 33;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 10;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 34;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 7;
               }
               if (this._host.animTim >= 113 && this._host.animTim <= 115)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 35;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 3;
               }
               if (this._host.animTim >= 115 && this._host.animTim <= 117)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 36;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 115 && this._host.animTim <= 117)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (117 - this._host.animTim) * 2, 35 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 117)
               {
                  this._host.AttackFall(cyc, 0.6, 0);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim == 117 && this._host.pSting[cyc] > 0 || this._host.animTim >= 118 && this._host.pHP[cyc] <= 0)
               {
                  this._host.SellBackFall(cyc);
               }
               if (this._host.animTim >= 117)
               {
                  this._host.ChangeAnim(cyc, 93);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1226)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[55] + 102;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 103;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 104;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 105;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 7;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 106;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 107;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (113 - this._host.animTim) * 2, 4 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 113)
               {
                  this._host.AttackFall(cyc, 0.6, 0);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim == 113 && this._host.pSting[cyc] > 0 || this._host.animTim >= 113 && this._host.pHP[cyc] <= 0)
               {
                  this._host.SellBackFall(cyc);
               }
               if (this._host.animTim >= 113)
               {
                  this._host.ChangeAnim(cyc, 94);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1227)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[55] + 108;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 109;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 110;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 111;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 7;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 112;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 7;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 113;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (113 - this._host.animTim) * 2, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 113)
               {
                  this._host.AttackFall(cyc, 0.6, 0);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim == 113 && this._host.pSting[cyc] > 0 || this._host.animTim >= 113 && this._host.pHP[cyc] <= 0)
               {
                  this._host.SellBackFall(cyc);
               }
               if (this._host.animTim >= 113)
               {
                  this._host.ChangeAnim(cyc, 92);
                  this._host.pAnimTim[cyc] = -5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1228)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[55] + 114;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 114;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 115;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 116;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 7;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 117;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 117;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (113 - this._host.animTim) * 2, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 113)
               {
                  this._host.AttackFall(cyc, 0.6, 0);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim == 113 && this._host.pSting[cyc] > 0 || this._host.animTim >= 113 && this._host.pHP[cyc] <= 0)
               {
                  this._host.SellBackFall(cyc);
               }
               if (this._host.animTim >= 113)
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1229)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[55] + 118;
               this._host.pTransition[cyc] = 4;
               this._host.CockAttack(cyc, 1, 2);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], Math.random() / 2);
               }
               if (this._host.animTim <= 102)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 119;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 102 && this._host.animTim <= 104)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 120;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 6;
               }
               if (this._host.animTim >= 105 && this._host.animTim <= 108)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 121;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 7;
               }
               if (this._host.animTim >= 108 && this._host.animTim <= 110)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 122;
                  this._host.pTransition[cyc] = 4;
                  this._host.pOffsetTY[cyc] += 5;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[55] + 123;
                  this._host.pTransition[cyc] = 4;
               }
               if (this._host.animTim >= 111 && this._host.animTim <= 113)
               {
                  this._host.FindGroundImpacts(cyc, 5, 12, (113 - this._host.animTim) * 2, 3 + this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 113)
               {
                  this._host.AttackFall(cyc, 0.6, 0);
                  this._host.pBounceTY[cyc] = this._host.Rnd(1, 3);
               }
               if (this._host.animTim == 113 && this._host.pSting[cyc] > 0 || this._host.animTim >= 113 && this._host.pHP[cyc] <= 0)
               {
                  this._host.SellBackFall(cyc);
               }
               if (this._host.animTim >= 113)
               {
                  this._host.ChangeAnim(cyc, 75);
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = 15;
            }
         }
         if (this._host.pAnim[cyc] == 1290)
         {
            this._host.w = this._host.pHolding[cyc];
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 5;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 86;
               this._host.pTransition[cyc] = this._host.s * 2;
               this._host.CockAttack(cyc, this._host.s - 1, 1);
            }
            else
            {
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim < 101 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 87;
                  this._host.pTransition[cyc] = this._host.s + 1;
               }
               if (this._host.animTim >= 99 + this._host.s && this._host.animTim <= 102 + this._host.s && this._host.w > 0)
               {
                  this._host.FindGroundImpacts(cyc, 6, 10 + this._host.weapSize[this._host.weapType[this._host.w]], 0, this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 102 + this._host.s)
               {
                  this._host.StepSound(cyc, 1);
                  if (this._host.pSting[cyc] > 0 && this._host.w > 0)
                  {
                     this._host.ProduceSound(this._host.weapSound[this._host.weapType[this._host.w]], this._host.pX[cyc], this._host.pZ[cyc], 0.25);
                  }
               }
               if (this._host.pSting[cyc] <= 0 && this._host.animTim == 101 + this._host.s)
               {
                  this._host.animTim += 1;
                  this._host.pAnimTim[cyc] = this._host.animTim;
               }
               if (this._host.animTim >= 101 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[6] + 88;
                  this._host.pTransition[cyc] = this._host.s;
               }
               if (this._host.animTim >= 101 + this._host.s * 1.5)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 1.5;
            }
         }
         if (this._host.pAnim[cyc] == 1291)
         {
            this._host.w = this._host.pHolding[cyc];
            this._host.animTim = this._host.pAnimTim[cyc];
            this._host.s = 3;
            if (this._host.animTim < 100)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[12] + 25;
               this._host.pTransition[cyc] = 10;
               this._host.CockAttack(cyc, this._host.s, 1);
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[12] + 26;
               this._host.pTransition[cyc] = this._host.s;
               if (this._host.animTim == 101)
               {
                  this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.25 + Math.random() / 4);
               }
               if (this._host.animTim >= 101 + this._host.s && this._host.animTim < 100 + this._host.s * 2 && this._host.w > 0)
               {
                  this._host.FindGroundImpacts(cyc, 6, 10 + this._host.weapSize[this._host.weapType[this._host.w]], 0, this._host.pCharge[cyc], 1);
               }
               if (this._host.animTim == 99 + this._host.s * 2)
               {
                  this._host.StepSound(cyc, 1);
                  if (this._host.pSting[cyc] > 0 && this._host.w > 0)
                  {
                     this._host.ProduceSound(this._host.weapSound[this._host.weapType[this._host.w]], this._host.pX[cyc], this._host.pZ[cyc], 0.25);
                  }
               }
               if (this._host.animTim >= 100 + this._host.s)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[12] + 27;
               }
               if (this._host.animTim >= 100 + this._host.s * 1.75)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[12] + 28;
               }
               if (this._host.animTim >= 100 + this._host.s * 2.5)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[12] + 29;
               }
               if (this._host.animTim >= 100 + this._host.s * 3.25)
               {
                  this._host.ChangeAnim(cyc, 0);
                  this._host.pAccel[cyc] = 0.5;
               }
            }
            if (this._host.animTim >= 100 || this._host.pRunUp[cyc] > 0)
            {
               this._host.pTravelTim[cyc] = this._host.s * 2;
            }
         }
         if (this._host.pTravelTim[cyc] > 0)
         {
            this._host.Advance(cyc, this._host.pTravelA[cyc], this._host.pTravel[cyc]);
            this._host.pTravel[cyc] -= this._host.pTravel[cyc] / this._host.pTravelTim[cyc];
         }
         if (this._host.pAnimTim[cyc] > 100)
         {
            this._host.pTurnSpeed[cyc] = 10;
         }
      }

      public function RisingImmunity(cyc:int):int
      {
         var rising:int = 0;
         rising = 0;
         if (this._host.pDT[cyc] <= 0 && this._host.gamTutorial == 0)
         {
            this._host.anim = this._host.pAnim[cyc];
            if (this._host.anim >= 70 && this._host.anim <= 98 && this._host.anim != 83)
            {
               if (this._host.pControl[cyc] == 0)
               {
                  rising = 1;
               }
               if (this._host.pControl[cyc] > 0)
               {
                  if (this._host.DirPressed(cyc) || this._host.ActionPressed(cyc))
                  {
                     rising = 1;
                  }
               }
            }
         }
         return rising;
      }

      public function GroundReaction(cyc:int, contact:int):void
      {
         var anim:int = 0;
         var animTim:int = 0;
         var animFrame:int = 0;
         var orient:int = 0;
         var viable:int = 0;
         var reaction:int = 0;
         if (this._host.pInstantFrame[cyc] == 0)
         {
            anim = int(this._host.pAnim[cyc]);
            animTim = int(this._host.pAnimTim[cyc]);
            animFrame = int(this._host.pAnimFrame[cyc]);
            orient = this._host.LyingOrientation(cyc);
            viable = this._host.AttackViable(cyc);
            reaction = 58;
            if (contact == 0 && anim != 90)
            {
               reaction = 90;
            }
            if (orient == -2)
            {
               trace("Correcting reversed front frame " + animFrame);
               this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
               if (animFrame == this._host.animID[2] + 50)
               {
                  this._host.pInstantFrame[cyc] = this._host.animID[2] + 75;
               }
               if (animFrame == this._host.animID[2] + 51)
               {
                  this._host.pInstantFrame[cyc] = this._host.animID[2] + 23;
               }
               if (animFrame == this._host.animID[2] + 67)
               {
                  this._host.pInstantFrame[cyc] = this._host.animID[2] + 68;
               }
               orient = 2;
            }
            if (orient == 2)
            {
               if (contact > 0)
               {
                  reaction = 59;
               }
               else
               {
                  reaction = 73;
               }
               if (viable == 3)
               {
                  if (this._host.Rnd(0, 1) == 0 || contact == 0)
                  {
                     reaction = 77;
                  }
               }
            }
            if (contact > 0 && orient == 1)
            {
               this._host.randy = this._host.Rnd(0, 16);
               if (this._host.randy == 1)
               {
                  reaction = 710;
               }
               if (this._host.randy == 2 && contact != 3)
               {
                  reaction = 711;
               }
               if (this._host.randy == 2 && contact == 3)
               {
                  reaction = 712;
               }
               if (this._host.randy == 3 && contact == 2)
               {
                  reaction = 713;
               }
               if (this._host.randy == 4 && contact != 1)
               {
                  reaction = this._host.Rnd(714, 715);
               }
               if (this._host.randy == 5 && contact != 3)
               {
                  reaction = 716;
               }
               if (this._host.randy == 5 && contact == 3)
               {
                  reaction = 706;
               }
               if (this._host.randy == 6 && contact == 3)
               {
                  reaction = 702;
               }
               if (this._host.randy == 7)
               {
                  reaction = 730;
               }
               if (this._host.randy == 8)
               {
                  reaction = 72;
               }
            }
            if (contact > 0 && orient == 2)
            {
               this._host.randy = this._host.Rnd(0, 16);
               if (this._host.randy == 1)
               {
                  reaction = 720;
               }
               if (this._host.randy == 2)
               {
                  reaction = 721;
               }
               if (this._host.randy == 3 && contact == 3)
               {
                  reaction = 705;
               }
               if (this._host.randy == 4 && contact == 3)
               {
                  reaction = 707;
               }
               if (this._host.randy == 5 || this._host.randy == 6)
               {
                  reaction = 731;
               }
               if (this._host.randy == 7 || this._host.randy == 8)
               {
                  reaction = 73;
               }
            }
            if (reaction > 0)
            {
               this._host.ChangeAnim(cyc, reaction);
               if (orient == 1)
               {
                  this._host.pAnimSeq[cyc][1] = this._host.animID[6] + 44;
                  this._host.pAnimSeq[cyc][2] = this._host.animID[6] + 45;
                  if (contact == 1 && this._host.Rnd(0, 1) == 0)
                  {
                     this._host.pAnimSeq[cyc][1] = this._host.animID[0] + 45;
                     this._host.pAnimSeq[cyc][2] = this._host.animID[0] + 46;
                     this._host.pRightSell[cyc] = 0;
                  }
               }
               if (orient == 2)
               {
                  this._host.pAnimSeq[cyc][1] = this._host.animID[6] + 46;
                  this._host.pAnimSeq[cyc][2] = this._host.animID[6] + 47;
                  if (contact == 1 && this._host.Rnd(0, 1) == 0)
                  {
                     this._host.pAnimSeq[cyc][1] = this._host.animID[0] + 47;
                     this._host.pAnimSeq[cyc][2] = this._host.animID[0] + 48;
                     this._host.pRightSell[cyc] = 0;
                  }
               }
               if (contact > 0)
               {
                  this._host.SellPain(cyc, contact);
               }
            }
         }
      }

      public function AttackFall(cyc:int, vol:Number, dir:int):void
      {
         this._host.ProduceSound(this._host.sHardFall, this._host.pX[cyc], this._host.pZ[cyc], vol);
         if (this._host.pAnim[cyc] < 1200 || this._host.pSting[cyc] > 0)
         {
            this._host.ShakePlatform(cyc, 1);
            this._host.FindSmashes(cyc, this._host.pY[cyc], 0, 0);
         }
         if (this._host.pSting[cyc] > 0)
         {
            this._host.PainSound(cyc, vol);
            this._host.pHealth[cyc] -= 100;
            this._host.pDT[cyc] += this._host.GetDT(cyc, this._host.Rnd(100, 200));
            if (this._host.pAnim[cyc] >= 1200 && this._host.pAnim[cyc] < 1300 && this._host.pAnim[cyc] != 1213)
            {
               this._host.pTravel[cyc] /= 2;
            }
            if (dir == -1)
            {
               this._host.pHP[cyc] = 0;
               this._host.ChangeAnim(cyc, 0);
            }
            if (dir == 1)
            {
               this._host.SellBackFall(cyc);
            }
            if (dir == 2)
            {
               this._host.SellFrontFall(cyc);
            }
         }
         this._host.DropWeapon(cyc, 2);
      }

      public function SellSentonLanding(cyc:int, flatten:int = 0):void
      {
         this._host.randy = this._host.Rnd(0, 7);
         if (this._host.randy <= 1)
         {
            this._host.ChangeAnim(cyc, 716);
         }
         if (this._host.randy == 2 || this._host.randy == 3)
         {
            this._host.ChangeAnim(cyc, 711);
         }
         if (this._host.randy == 4)
         {
            this._host.ChangeAnim(cyc, 72);
         }
         if (this._host.randy == 5)
         {
            this._host.ChangeAnim(cyc, 75);
         }
         if (this._host.randy == 6)
         {
            this._host.ChangeAnim(cyc, 98);
         }
         if (this._host.randy == 7)
         {
            this._host.ChangeAnim(cyc, 703);
         }
         if (this._host.pAnim[cyc] == 711 || this._host.pAnim[cyc] == 716)
         {
            if (flatten == 0)
            {
               this._host.pAnimTim[cyc] = 0;
            }
            if (flatten < 0)
            {
               this._host.pAnimTim[cyc] = 4;
            }
         }
      }

      public function FlyingAnims(cyc:int):void
      {
         var randomized:int = 0;
         var level:int = 0;
         var launch:int = 0;
         if (this._host.pAnim[cyc] == 1300)
         {
            this._host.plat = int(this._host.pPlatform[cyc]);
            this._host.v = int(this._host.pFoc[cyc]);
            this._host.char = int(this._host.pChar[cyc]);
            this._host.viable = this._host.AttackViable(this._host.v);
            randomized = 0;
            level = 5;
            if (this._host.plat >= 11 && this._host.plat <= 18)
            {
               level = 6;
            }
            if (this._host.pOldAnim[cyc] == 32)
            {
               level = 7;
            }
            if (this._host.plat == 0)
            {
               level = 8;
            }
            if (this._host.AimLevel(cyc, this._host.v) >= 3)
            {
               if (this._host.charCrush[this._host.char][level] > 0)
               {
                  this._host.anim = int(this._host.charCrush[this._host.char][level]);
               }
               else
               {
                  this._host.anim = int(this._host.libCrush[level][this._host.Rnd(1, this._host.libCrush[level].length - 1)]);
                  randomized = 1;
               }
               if (this._host.pControl[cyc] == 0)
               {
                  this._host.pAttackMode[cyc] = 1;
               }
            }
            else
            {
               if (this._host.charAttack[this._host.char][level] > 0)
               {
                  this._host.anim = int(this._host.charAttack[this._host.char][level]);
               }
               else
               {
                  this._host.anim = int(this._host.libAttack[level][this._host.Rnd(1, this._host.libAttack[level].length - 1)]);
                  randomized = 1;
               }
               if (this._host.pHolding[cyc] > 0)
               {
                  this._host.anim = 1303;
               }
            }
            if (this._host.pAttackMode[cyc] == 2)
            {
               this._host.anim = 1301;
            }
            if (this._host.plat == 0)
            {
               if (this._host.anim == 1302 || this._host.anim == 1303)
               {
                  this._host.anim = this._host.Rnd(1304, 1305);
               }
               this._host.Advance(cyc, this._host.pTA[cyc], 1);
            }
            this._host.pTransition[cyc] = this._host.pBreathe[cyc] * 1.5;
            this._host.pTurnSpeed[cyc] = 5;
            if (this._host.pAnimTim[cyc] < 5 && this._host.pTransition[cyc] > 10)
            {
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.pBreatheTim[cyc] <= this._host.pTransition[cyc] / 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9];
            }
            else
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 101;
            }
            if (this._host.anim == 1311)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 89;
            }
            if ((this._host.plat < 11 || this._host.plat > 18) && randomized == 0)
            {
               if (this._host.anim == 1352 || this._host.anim == 1376 || this._host.anim == 1377)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 106;
                  if (this._host.animTim > 0 || this._host.pOldAnim[cyc] != 32)
                  {
                     this._host.pTA[cyc] += 180;
                  }
               }
            }
            if (this._host.AngleDistance(this._host.pA[cyc], this._host.pTA[cyc]) > 25)
            {
               this._host.PerchedMovement(cyc);
            }
            if (this._host.plat >= 31 && this._host.plat <= 38 || this._host.plat >= 51 && this._host.plat <= 58)
            {
               this._host.pY[cyc] += 2;
            }
            if (this._host.plat == 0 && this._host.pAnimFrame[cyc] != this._host.animID[7] + 89)
            {
               this._host.tim = 1;
            }
            else
            {
               this._host.tim = 3;
            }
            if (this._host.pAnimTim[cyc] >= this._host.tim || this._host.plat >= 11 && this._host.plat <= 28 && this._host.AngleDistance(this._host.pA[cyc], this._host.pTA[cyc]) <= 25)
            {
               launch = 0;
               if (this._host.pControl[cyc] > 0 && this._host.pAttack[cyc] == 0 && this._host.pGrapple[cyc] == 0)
               {
                  launch = 1;
               }
               if (this._host.pControl[cyc] == 0 && this._host.Rnd(0, 2) == 0)
               {
                  launch = 1;
               }
               if (this._host.pOldAnim[cyc] == 32 && this._host.pAnimTim[cyc] >= 8)
               {
                  launch = 1;
               }
               if (this._host.plat == 0 || this._host.plat >= 31 && this._host.plat <= 38 || this._host.plat >= 51 && this._host.plat <= 58)
               {
                  launch = 1;
               }
               if (launch > 0)
               {
                  if (this._host.v > 0)
                  {
                     this._host.pLandX[cyc] = this._host.pX[this._host.v];
                     this._host.pLandZ[cyc] = this._host.pZ[this._host.v];
                  }
                  else
                  {
                     this._host.pLandX[cyc] = this._host.pX[cyc] + this._host.AdvanceX(this._host.pA[cyc], 100);
                     this._host.pLandZ[cyc] = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.pA[cyc], 100);
                  }
                  if (this._host.ringShape == 4)
                  {
                     if (this._host.plat >= 11 && this._host.plat <= 14 && this._host.pLandX[cyc] > -20 * this._host.ringSize)
                     {
                        this._host.pLandX[cyc] = -20 * this._host.ringSize;
                     }
                     if (this._host.plat >= 15 && this._host.plat <= 18 && this._host.pLandX[cyc] < 20 * this._host.ringSize)
                     {
                        this._host.pLandX[cyc] = 20 * this._host.ringSize;
                     }
                  }
                  if (this._host.plat >= 11 && this._host.plat <= 18)
                  {
                     if (this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], 0) == 0)
                     {
                        this._host.tA = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pLandX[cyc], this._host.pLandZ[cyc]);
                        if (this._host.AngleDistance(this._host.pA[cyc], this._host.tA) > 45)
                        {
                           this._host.pLandX[cyc] = this._host.pX[cyc];
                           this._host.pLandZ[cyc] = this._host.pZ[cyc];
                        }
                     }
                  }
                  this._host.CheckLanding(cyc);
                  this._host.pTravelA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pLandX[cyc], this._host.pLandZ[cyc]);
                  this._host.pGravity[cyc] = 1 + this._host.pStat[cyc][4] / 25;
                  this._host.pHangTime[cyc] = (8 + (this._host.pY[cyc] - this._host.pLandY[cyc]) / 2) * 0.8;
                  if (this._host.plat == 0)
                  {
                     this._host.pGravity[cyc] += 1;
                     this._host.pHangTime[cyc] *= 1.5;
                  }
                  if (this._host.anim == 1311)
                  {
                     this._host.pGravity[cyc] /= 2;
                     this._host.pHangTime[cyc] /= 2;
                  }
                  if (this._host.pHangTime[cyc] < 10)
                  {
                     this._host.pHangTime[cyc] = 10;
                  }
                  if (this._host.pHangTime[cyc] > 20)
                  {
                     this._host.pHangTime[cyc] = 20;
                  }
                  this._host.pTravel[cyc] = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pLandX[cyc], this._host.pLandZ[cyc]) / 15;
                  if (this._host.pTravel[cyc] < 1)
                  {
                     this._host.pTravel[cyc] = 1;
                  }
                  if (this._host.pTravel[cyc] > this._host.pStat[cyc][4] / 20)
                  {
                     this._host.pTravel[cyc] = this._host.pStat[cyc][4] / 20;
                  }
                  if (this._host.plat >= 11 && this._host.plat <= 18 || this._host.pOldAnim[cyc] == 32)
                  {
                     if (this._host.pTravel[cyc] > this._host.pStat[cyc][4] / 25)
                     {
                        this._host.pTravel[cyc] = this._host.pStat[cyc][4] / 25;
                     }
                     this._host.pGravity[cyc] *= 0.9;
                  }
                  if (this._host.anim == 1311 && this._host.pTravel[cyc] < 2)
                  {
                     this._host.pTravel[cyc] = 2;
                  }
                  if (this._host.anim == 1355 || this._host.anim >= 1357 && this._host.anim <= 1359)
                  {
                     this._host.pGravity[cyc] += 1;
                     this._host.pTravel[cyc] *= 0.95;
                  }
                  if (this._host.anim == 1307)
                  {
                     this._host.pGravity[cyc] *= 0.9;
                  }
                  trace("Travel=" + this._host.pTravel[cyc] + " Gravity=" + this._host.pGravity[cyc] + " Hang=" + this._host.pHangTime[cyc] + " LandY=" + this._host.pLandY[cyc]);
                  this._host.abort = 0;
                  if (this._host.arenaCage > 0 && (this._host.plat < 40 || this._host.plat >= 60))
                  {
                     if (this._host.FindCageGap(cyc, this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc])) == 0)
                     {
                        if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 0) > 0 && this._host.InsideRing(this._host.pLandX[cyc], this._host.pLandZ[cyc], 0) == 0)
                        {
                           this._host.abort = 1;
                           trace("Cancelled jump because of cage");
                        }
                     }
                  }
                  if (this._host.abort > 0)
                  {
                     if (this._host.pOldAnim[cyc] == 32)
                     {
                        this._host.pHP[cyc] = 0;
                     }
                     this._host.ChangeAnim(cyc, this._host.pOldAnim[cyc]);
                  }
                  else
                  {
                     if (this._host.plat == 0 && this._host.no_ropes > 0)
                     {
                        this._host.n = this._host.NearestRopes(this._host.pX[cyc], this._host.pZ[cyc]);
                        this._host.ropeAnim[this._host.n] = 30 + this._host.RopeSegment(this._host.n, this._host.pX[cyc], this._host.pZ[cyc]);
                        this._host.ropeAnimTim[this._host.n] = 0;
                     }
                     this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 1);
                     this._host.Pop(cyc, -1, 0);
                     this._host.offset = 1;
                     if (this._host.plat >= 41 && this._host.plat <= 48)
                     {
                        this._host.offset = 0.9;
                     }
                     if (this._host.anim >= 1302 && this._host.anim < 1350 && this._host.anim != 1304 && this._host.anim != 1305)
                     {
                        this._host.offset = 0.9;
                     }
                     if (this._host.anim == 1350 || this._host.anim == 1352)
                     {
                        this._host.offset = 1.1;
                     }
                     this._host.pTravel[cyc] *= this._host.offset;
                     this._host.ChangeAnim(cyc, this._host.anim);
                     this._host.pOldPlatform[cyc] = this._host.pPlatform[cyc];
                     this._host.pPlatform[cyc] = 0;
                     this._host.ResetStings(cyc);
                  }
               }
            }
            if (this._host.plat > 100 && this._host.plat < 1000)
            {
               if (this._host.iBroken[this._host.plat - 100] > 0)
               {
                  this._host.pHP[cyc] = 0;
               }
            }
            if (this._host.plat >= 1 && this._host.plat <= 8 && this._host.pY[cyc] == this._host.ringGround)
            {
               if (this._host.AngleDistance(this._host.pA[cyc], this._host.ropeA[this._host.plat]) > 90 || this._host.pGround[this._host.v] == this._host.ringGround)
               {
                  trace("Converting apron jump to springboard");
                  this._host.ChangeAnim(cyc, 32);
                  this._host.pPlatformA[cyc] = this._host.ropeA[this._host.plat] + 180;
                  this._host.pPlatformY[cyc] = this._host.ringTopRope;
               }
            }
         }
         if (this._host.pAnim[cyc] == 1301)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim < this._host.pHangTime[cyc] / 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 79;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.animTim >= this._host.pHangTime[cyc] / 3 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 80;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.animTim >= this._host.pHangTime[cyc] * 0.75 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 70;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.pHangTime[cyc] / 3 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 20, 25, 5, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim < 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 70;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.animTim >= 1002)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1302)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= this._host.pHangTime[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 85;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc];
            }
            if (this._host.animTim > this._host.pHangTime[cyc] / 2 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 86;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.pHangTime[cyc] / 2 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 20, 25, 5, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim < 1003)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 87;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 88;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim >= 1007 || this._host.animTim >= 1000 && this._host.pHP[cyc] == 0)
            {
               this._host.ChangeAnim(cyc, 96);
               this._host.pAnimTim[cyc] = 10;
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1303)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.pHangTime[cyc] < 14 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] -= 1;
               this._host.s -= 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 73;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 74;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 75;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim <= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 76;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 10 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 20, 25, 5, 1);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 77;
            }
            if (this._host.animTim >= 1003 || this._host.animTim >= 1000 && this._host.pHP[cyc] == 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAnimTim[cyc] = -5;
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1304)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 3;
               this._host.s += 1;
            }
            if (this._host.animTim <= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 43;
            }
            if (this._host.animTim > this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 47;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim > this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 95;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 17, 15, 5, 1);
            }
            if (this._host.animTim == 1000 && this._host.pAnimFrame[cyc] == this._host.animID[10] + 95)
            {
               this._host.animTim = 1003;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim >= 1000 && this._host.animTim <= 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 95;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 1003 && this._host.animTim <= 1005)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 45;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 1005)
            {
               if (this._host.pSting[cyc] > 0 || this._host.Rnd(0, 1) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 708);
                  this._host.pAnimTim[cyc] = 3;
               }
            }
         }
         if (this._host.pAnim[cyc] == 1305)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 3;
               this._host.s += 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 63;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 64;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim > this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 96;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 17, 15, 5, 1);
            }
            if (this._host.animTim == 1000 && this._host.pAnimFrame[cyc] == this._host.animID[10] + 96)
            {
               this._host.animTim = 1003;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim >= 1000 && this._host.animTim <= 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 96;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 1003 && this._host.animTim <= 1006)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 45;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1006)
            {
               if (this._host.pSting[cyc] > 0 || this._host.Rnd(0, 1) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 708);
                  this._host.pAnimTim[cyc] = 3;
               }
            }
         }
         if (this._host.pAnim[cyc] == 1306)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 2;
               this._host.s += 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 5;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 6;
            }
            if (this._host.animTim <= this._host.s * 2)
            {
               this._host.pSell[cyc] = this._host.Rnd(3, 3);
            }
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 3)
            {
               if (this._host.pFoc[cyc] > 0 && this._host.pY[cyc] < this._host.pY[this._host.pFoc[cyc]] + 20)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 7;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 99;
               }
            }
            if (this._host.animTim > this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 98;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.FindFlyingImpacts(cyc, 15, 15, 5, 0);
            }
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 23, 10, 5, 0);
            }
            if (this._host.animTim == 1000 && this._host.pAnimFrame[cyc] == this._host.animID[10] + 98)
            {
               this._host.animTim = 1003;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim >= 1000 && this._host.animTim <= 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 98;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 1003 && this._host.animTim <= 1005)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 67;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 1005)
            {
               this._host.pA[cyc] = this._host.CleanAngle(this._host.pA[cyc] + 180);
               this._host.pInstantFrame[cyc] = this._host.animID[2] + 68;
               this._host.SellFrontFall(cyc);
            }
         }
         if (this._host.pAnim[cyc] == 1307)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.s = 4;
            if (this._host.pHangTime[cyc] < 13 && this._host.animTim < 1000)
            {
               this._host.s -= 1;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.s += 1;
            }
            this._host.pTransition[cyc] = this._host.s + 1;
            if (this._host.animTim < this._host.s - 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 5;
               this._host.pTransition[cyc] -= 1;
            }
            if (this._host.animTim >= this._host.s - 2 && this._host.animTim < this._host.s * 2 - 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 1;
            }
            if (this._host.animTim >= this._host.s * 2 - 2 && this._host.animTim < this._host.s * 3 - 1)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 2;
            }
            if (this._host.animTim >= this._host.s * 3 - 1)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 3;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 23, 20, 5, 0);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 3;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 1001 || this._host.animTim >= 1000 && this._host.pSting[cyc] > 0)
            {
               if (this._host.pSting[cyc] > 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellBackFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 84);
                  this._host.pAnimTim[cyc] = -1;
               }
               if (this._host.Rnd(0, 2) == 0)
               {
                  this._host.ChangeAnim(cyc, 76);
               }
            }
         }
         if (this._host.pAnim[cyc] == 1308)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.s = 4;
            if (this._host.pHangTime[cyc] < 13 && this._host.animTim < 1000)
            {
               this._host.s -= 1;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.s += 1;
            }
            this._host.pTransition[cyc] = this._host.s + 2;
            if (this._host.animTim <= this._host.s - 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 5;
               this._host.pTransition[cyc] -= 1;
            }
            if (this._host.animTim > this._host.s - 2 && this._host.animTim <= this._host.s * 2 - 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 40;
            }
            if (this._host.animTim > this._host.s * 2 - 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 41;
               this._host.pOffsetTY[cyc] -= 5;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 42;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 26, 25, 5, 0);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 43;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003 || this._host.animTim >= 1000 && this._host.pHP[cyc] <= 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1309)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.s = 4;
            this._host.pTransition[cyc] = 5;
            if (this._host.pHangTime[cyc] < 13 && this._host.animTim < 1000)
            {
               this._host.s -= 1;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.s += 1;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 102;
               this._host.pTransition[cyc] -= 1;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 103;
            }
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 104;
            }
            if (this._host.animTim > this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 105;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 23, 25, 6, 0);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 101;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003 || this._host.animTim >= 1000 && this._host.pHP[cyc] <= 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1310)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.s = 5;
            this._host.pTransition[cyc] = 8;
            if (this._host.pHangTime[cyc] < 13 && this._host.animTim < 1000)
            {
               this._host.s -= 1;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.s += 1;
               this._host.pTransition[cyc] = 12;
            }
            if (this._host.animTim < this._host.s - 1)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 98;
               this._host.pTransition[cyc] -= 1;
            }
            if (this._host.animTim >= this._host.s - 1 && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 99;
            }
            if (this._host.animTim >= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 100;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 20, 20, 5, 0);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 101;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003 || this._host.animTim >= 1000 && this._host.pHP[cyc] <= 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1311)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 90;
            }
            if (this._host.animTim >= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 91;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s - 1 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 24, 15, 5, 1);
            }
            this._host.pBounceTY[cyc] = 0;
            if (this._host.animTim == 1000 && this._host.pAnimFrame[cyc] == this._host.animID[10] + 96)
            {
               this._host.animTim = 1003;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim >= 1000 && this._host.animTim <= 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 18;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 1002)
            {
               this._host.SellFrontFall(cyc);
               this._host.pBounceTY[cyc] = this._host.RndDec(2, 3);
            }
            if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -23) == 0)
            {
               this._host.pGround[cyc] = this._host.GetSmartAI().getEliminationChamberGround(this._host.pX[cyc], this._host.pZ[cyc]);
            }
         }
         if (this._host.pAnim[cyc] == 1321)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 5;
            this._host.s = 4;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 2;
               this._host.s += 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 93;
               this._host.pSell[cyc] = this._host.Rnd(0, 5);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 94;
               this._host.pOffsetTY[cyc] -= 5;
            }
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 95;
               this._host.pOffsetTY[cyc] -= 5;
            }
            if (this._host.animTim > this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.SellBackLanding(this._host.pSell[cyc]);
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.FindFlyingImpacts(cyc, 15, 15, 5, 0);
            }
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 23, 15, 5, 0);
            }
            if (this._host.animTim == 1000 && this._host.pAnimFrame[cyc] != this._host.animID[7] + 95)
            {
               this._host.animTim = 1003;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim >= 1000 && this._host.animTim <= 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.SellBackLanding(this._host.pSell[cyc]);
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 1002)
            {
               this._host.SellBackFall(cyc);
            }
         }
         if (this._host.pAnim[cyc] == 1322)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 8;
            this._host.s = 5;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 2;
               this._host.s += 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 97;
               this._host.pSell[cyc] = this._host.Rnd(0, 5);
            }
            if (this._host.animTim >= this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 98;
               this._host.pOffsetTY[cyc] -= 5;
            }
            if (this._host.animTim > this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[8] + 83;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s - 1 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 15, 15, 6, 0);
            }
            if (this._host.animTim == 1000 && this._host.pAnimFrame[cyc] != this._host.animID[7] + 95)
            {
               this._host.animTim = 1003;
               this._host.pAnimTim[cyc] = this._host.animTim;
            }
            if (this._host.animTim >= 1000 && this._host.animTim <= 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.SellBackLanding(this._host.pSell[cyc]);
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 1002)
            {
               this._host.SellBackFall(cyc);
            }
         }
         if (this._host.pAnim[cyc] == 1323)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.s = 4;
            this._host.pTransition[cyc] = 5;
            if (this._host.pHangTime[cyc] < 13 && this._host.animTim < 1000)
            {
               this._host.s -= 1;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.s += 1;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 98;
               this._host.pTransition[cyc] -= 1;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 102;
            }
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 99;
            }
            if (this._host.animTim > this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 105;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 23, 25, 6, 0);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 101;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003 || this._host.animTim >= 1000 && this._host.pHP[cyc] <= 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1324)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.s = 4;
            if (this._host.pHangTime[cyc] < 13 && this._host.animTim < 1000)
            {
               this._host.s -= 1;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.s += 1;
               this._host.pTransition[cyc] = this._host.s + 2;
            }
            if (this._host.animTim <= this._host.s - 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 5;
               this._host.pTransition[cyc] -= 1;
            }
            if (this._host.animTim > this._host.s - 2 && this._host.animTim <= this._host.s * 2 - 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 40;
            }
            if (this._host.animTim > this._host.s * 2 - 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 99;
               this._host.pOffsetTY[cyc] -= 5;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 99;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 26, 25, 5, 0);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 43;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003 || this._host.animTim >= 1000 && this._host.pHP[cyc] <= 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1325)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.s = 4;
            this._host.pTransition[cyc] = 5;
            if (this._host.pHangTime[cyc] < 13 && this._host.animTim < 1000)
            {
               this._host.s -= 1;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.s += 1;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 13;
               this._host.pTransition[cyc] -= 1;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 13;
            }
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 105;
            }
            if (this._host.animTim > this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 105;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 23, 25, 6, 0);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[11] + 105;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003 || this._host.animTim >= 1000 && this._host.pHP[cyc] <= 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1326)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= this._host.pHangTime[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 13;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc];
            }
            if (this._host.animTim > this._host.pHangTime[cyc] / 2 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 14;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.pHangTime[cyc] / 2 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 20, 25, 5, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim < 1003)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 87;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 88;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim >= 1007 || this._host.animTim >= 1000 && this._host.pHP[cyc] == 0)
            {
               this._host.ChangeAnim(cyc, 96);
               this._host.pAnimTim[cyc] = 10;
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1327)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.s = 4;
            this._host.pTransition[cyc] = 5;
            if (this._host.pHangTime[cyc] < 13 && this._host.animTim < 1000)
            {
               this._host.s -= 1;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.s += 1;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 102;
               this._host.pTransition[cyc] -= 1;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim <= this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 103;
            }
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 104;
            }
            if (this._host.animTim > this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 105;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 23, 25, 6, 0);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 106;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003 || this._host.animTim >= 1000 && this._host.pHP[cyc] <= 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1328)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= this._host.pHangTime[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 119;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc];
            }
            if (this._host.animTim > this._host.pHangTime[cyc] / 2 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 97;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.pHangTime[cyc] / 2 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 20, 25, 5, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim < 1003)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[46] + 96;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 40;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim >= 1007 || this._host.animTim >= 1000 && this._host.pHP[cyc] == 0)
            {
               this._host.ChangeAnim(cyc, 96);
               this._host.pAnimTim[cyc] = 10;
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1329)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.s = 4;
            if (this._host.pHangTime[cyc] < 13 && this._host.animTim < 1000)
            {
               this._host.s -= 1;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.s += 1;
            }
            this._host.pTransition[cyc] = this._host.s + 1;
            if (this._host.animTim < this._host.s - 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 5;
               this._host.pTransition[cyc] -= 1;
            }
            if (this._host.animTim >= this._host.s - 2 && this._host.animTim < this._host.s * 2 - 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 83;
            }
            if (this._host.animTim >= this._host.s * 2 - 2 && this._host.animTim < this._host.s * 3 - 1)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 84;
            }
            if (this._host.animTim >= this._host.s * 3 - 1)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 8;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 23, 20, 5, 0);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 8;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 1001 || this._host.animTim >= 1000 && this._host.pSting[cyc] > 0)
            {
               if (this._host.pSting[cyc] > 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellBackFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 84);
                  this._host.pAnimTim[cyc] = -1;
               }
               if (this._host.Rnd(0, 2) == 0)
               {
                  this._host.ChangeAnim(cyc, 76);
               }
            }
         }
         if (this._host.pAnim[cyc] == 1330)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.s = 4;
            if (this._host.pHangTime[cyc] < 13 && this._host.animTim < 1000)
            {
               this._host.s -= 1;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.s += 1;
            }
            this._host.pTransition[cyc] = this._host.s + 2;
            if (this._host.animTim <= this._host.s - 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 96;
               this._host.pTransition[cyc] -= 1;
            }
            if (this._host.animTim > this._host.s - 2 && this._host.animTim <= this._host.s * 2 - 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 97;
            }
            if (this._host.animTim > this._host.s * 2 - 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 98;
               this._host.pOffsetTY[cyc] -= 5;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 99;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 26, 25, 5, 0);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 100;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003 || this._host.animTim >= 1000 && this._host.pHP[cyc] <= 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1331)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.s = 4;
            if (this._host.pHangTime[cyc] < 13 && this._host.animTim < 1000)
            {
               this._host.s -= 1;
            }
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.s += 1;
            }
            this._host.pTransition[cyc] = this._host.s + 2;
            if (this._host.animTim <= this._host.s - 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 86;
               this._host.pTransition[cyc] -= 1;
            }
            if (this._host.animTim > this._host.s - 2 && this._host.animTim <= this._host.s * 2 - 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 86;
            }
            if (this._host.animTim > this._host.s * 2 - 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 87;
               this._host.pOffsetTY[cyc] -= 5;
            }
            if (this._host.animTim >= this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 88;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.s * 2 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 26, 25, 5, 0);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 88;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003 || this._host.animTim >= 1000 && this._host.pHP[cyc] <= 0)
            {
               this._host.ChangeAnim(cyc, 0);
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1332)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= this._host.pHangTime[cyc] / 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[18] + 190;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc];
            }
            if (this._host.animTim > this._host.pHangTime[cyc] / 2 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[18] + 197;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.pHangTime[cyc] / 2 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 20, 25, 5, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim < 1003)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[18] + 201;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[18] + 213;
               this._host.pTransition[cyc] = 8;
            }
            if (this._host.animTim >= 1007 || this._host.animTim >= 1000 && this._host.pHP[cyc] == 0)
            {
               this._host.ChangeAnim(cyc, 742);
               this._host.pAnimTim[cyc] = 10;
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1350)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 25;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim == 4)
            {
               this._host.pSell[cyc] = this._host.Rnd(0, 2);
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8)
            {
               if (this._host.pSell[cyc] == 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 95;
                  this._host.pTransition[cyc] = 10;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[10] + 26;
                  this._host.pTransition[cyc] = 10;
               }
            }
            if (this._host.animTim >= 9 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 27;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 9 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 12, 0, 7, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim <= 1003)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 47;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0)
               {
                  this._host.SellBackFall(cyc);
               }
               else
               {
                  this._host.SellSentonLanding(cyc, 1);
               }
            }
         }
         if (this._host.pAnim[cyc] == 1351)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 1;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pHangTime[cyc] > 16)
            {
               this._host.delay = 2;
            }
            else
            {
               this._host.delay = 0;
            }
            if (this._host.animTim == 4)
            {
               this._host.pSell[cyc] = this._host.Rnd(0, 1);
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8 + this._host.delay)
            {
               if (this._host.pSell[cyc] <= 1)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 2;
                  this._host.pTransition[cyc] = 10;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 99;
                  this._host.pTransition[cyc] = 15;
               }
            }
            if (this._host.animTim == 9 + this._host.delay)
            {
               this._host.pSell[cyc] = this._host.Rnd(1, 2);
            }
            if (this._host.animTim >= 9 + this._host.delay && this._host.animTim < 1000)
            {
               if (this._host.pSell[cyc] == 1)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 4;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 3;
               }
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 4 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 6, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
         }
         if (this._host.pAnim[cyc] == 1352)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 92;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pHangTime[cyc] > 16)
            {
               this._host.delay = 2;
            }
            else
            {
               this._host.delay = 0;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8 + this._host.delay)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 93;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 9 + this._host.delay)
            {
               this._host.pSell[cyc] = this._host.Rnd(1, 2);
            }
            if (this._host.animTim >= 9 + this._host.delay && this._host.animTim < 1000)
            {
               if (this._host.pSell[cyc] == 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 90;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 96;
               }
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 8 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 7, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else if (this._host.Rnd(0, 1) == 1)
               {
                  this._host.ChangeAnim(cyc, 742);
               }
               else
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 741));
               }
            }
         }
         if (this._host.pAnim[cyc] == 1353)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 34;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pHangTime[cyc] > 16)
            {
               this._host.delay = 2;
            }
            else
            {
               this._host.delay = 0;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8 + this._host.delay)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 35;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 9 + this._host.delay && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 36;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 4 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 6, 1);
            }
            if (this._host.animTim == 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellBackFall(cyc);
               }
            }
            if (this._host.animTim >= 1000 && this._host.animTim <= 1003)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 37;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1003)
            {
               this._host.ChangeAnim(cyc, 75);
            }
         }
         if (this._host.pAnim[cyc] == 1354)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 88;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pHangTime[cyc] > 16)
            {
               this._host.delay = 2;
            }
            else
            {
               this._host.delay = 0;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8 + this._host.delay)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 89;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 9 + this._host.delay)
            {
               this._host.pSell[cyc] = this._host.Rnd(0, 1);
            }
            if (this._host.animTim >= 9 + this._host.delay && this._host.animTim < 1000)
            {
               if (this._host.pSell[cyc] <= 1)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 90;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 3;
               }
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 4 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 6, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
         }
         if (this._host.pAnim[cyc] == 1355)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 1;
               this._host.s += 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 94;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 95;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 96;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 97;
            }
            if (this._host.animTim == this._host.s * 4)
            {
               this._host.pSell[cyc] = this._host.Rnd(1, 2);
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < 1000)
            {
               if (this._host.pSell[cyc] == 1)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 90;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 3;
               }
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 3;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 8, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
               if (this._host.Rnd(0, 2) == 0)
               {
                  this._host.ChangeAnim(cyc, 700);
               }
            }
         }
         if (this._host.pAnim[cyc] == 1356)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 92;
               this._host.pTransition[cyc] = 4;
               this._host.pSell[cyc] = this._host.Rnd(0, 3);
            }
            if (this._host.pSell[cyc] <= 1)
            {
               if (this._host.animTim >= 3 && this._host.animTim <= 7)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 93;
                  this._host.pTransition[cyc] = 10;
               }
               if (this._host.animTim >= 8 && this._host.animTim < 11)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[2] + 96;
                  this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
               }
               if (this._host.animTim >= 12 && this._host.animTim < 1000)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 90;
                  this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
               }
            }
            else
            {
               this._host.pTransition[cyc] = 4;
               this._host.s = 3;
               if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 96;
               }
               if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 95;
               }
               if (this._host.pSell[cyc] == 2)
               {
                  if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[9] + 98;
                  }
                  if (this._host.animTim >= this._host.s * 4 && this._host.animTim < 1000)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[9] + 90;
                     this._host.pTransition[cyc] = 5;
                  }
               }
               else
               {
                  if (this._host.animTim >= 9 && this._host.animTim <= 11)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[2] + 96;
                     this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 3;
                  }
                  if (this._host.animTim >= 12 && this._host.animTim < 1000)
                  {
                     this._host.pAnimFrame[cyc] = this._host.animID[9] + 90;
                     this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 3;
                  }
               }
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 8 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 8, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
         }
         if (this._host.pAnim[cyc] == 1357)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 1;
               this._host.s += 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 107;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 108;
               this._host.pOffsetTY[cyc] += 20;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 109;
               this._host.pOffsetTY[cyc] += 10;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 90;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 8, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
         }
         if (this._host.pAnim[cyc] == 1358)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 3;
            this._host.s = 2;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 1;
               this._host.s += 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 94;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 95;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 96;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 4)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 97;
            }
            if (this._host.animTim >= this._host.s * 4 && this._host.animTim < this._host.s * 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 98;
            }
            if (this._host.animTim >= this._host.s * 5 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 27;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 12, 0, 8, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim <= 1003)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 47;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0)
               {
                  this._host.SellBackFall(cyc);
               }
               else
               {
                  this._host.randy = this._host.Rnd(0, 4);
                  if (this._host.randy <= 1)
                  {
                     this._host.ChangeAnim(cyc, 716);
                  }
                  if (this._host.randy == 2)
                  {
                     this._host.ChangeAnim(cyc, 711);
                  }
                  if (this._host.randy == 3)
                  {
                     this._host.ChangeAnim(cyc, 72);
                  }
                  if (this._host.randy == 4)
                  {
                     this._host.ChangeAnim(cyc, 75);
                  }
               }
            }
         }
         if (this._host.pAnim[cyc] == 1359)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 1;
               this._host.s += 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 94;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 95;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 96;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < this._host.s * 3.5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 97;
            }
            if (this._host.animTim >= this._host.s * 3.5 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 36;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 1, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 8, 1);
            }
            if (this._host.animTim == 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0)
               {
                  this._host.SellBackFall(cyc);
               }
               else if (this._host.Rnd(0, 2) == 0)
               {
                  this._host.ChangeAnim(cyc, 711 + this._host.Rnd(0, 1) * 5);
                  this._host.pAnimTim[cyc] = 4;
               }
               else
               {
                  this._host.ChangeAnim(cyc, 75);
               }
            }
         }
         if (this._host.pAnim[cyc] == 1360)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 99;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pHangTime[cyc] > 16)
            {
               this._host.delay = 2;
            }
            else
            {
               this._host.delay = 0;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8 + this._host.delay)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 97;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 9 + this._host.delay && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 21;
               this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 4 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 12, 0, 6, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim <= 1003)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[2] + 47;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0)
               {
                  this._host.SellBackFall(cyc);
               }
               else
               {
                  this._host.SellSentonLanding(cyc, 1);
               }
            }
         }
         if (this._host.pAnim[cyc] == 1361)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 53;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pHangTime[cyc] > 16)
            {
               this._host.delay = 2;
            }
            else
            {
               this._host.delay = 0;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8 + this._host.delay)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 100;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 9 + this._host.delay && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[10] + 54;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 4 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 6, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 1221);
                  this._host.pAnimTim[cyc] = 110;
                  this._host.pSell[cyc] = this._host.Rnd(1, 2);
               }
            }
         }
         if (this._host.pAnim[cyc] == 1362)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            this._host.s = Math.round(this._host.pHangTime[cyc] / 3);
            if (this._host.animTim <= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 49;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 3;
            }
            if (this._host.animTim > this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 50;
            }
            if (this._host.animTim == this._host.s + 1)
            {
               this._host.pOffsetTY[cyc] = 20;
            }
            if (this._host.animTim == this._host.s + 2)
            {
               this._host.pOffsetTY[cyc] = 10;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.s && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 6, 1);
            }
            if (this._host.animTim >= 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[6] + 51;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 1002)
            {
               if (this._host.pSting[cyc] > 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 700);
                  this._host.pTravel[cyc] += 2;
               }
               if (this._host.pAnim[cyc] == 700 && this._host.Rnd(0, 2) == 0)
               {
                  this._host.pHP[cyc] = 0;
               }
            }
         }
         if (this._host.pAnim[cyc] == 1363)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            this._host.s = Math.round(this._host.pHangTime[cyc] / 4);
            if (this._host.animTim <= this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 99;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 3;
            }
            if (this._host.animTim > this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 100;
            }
            if (this._host.animTim == this._host.s + 1)
            {
               this._host.pOffsetTY[cyc] += 35;
            }
            if (this._host.animTim == this._host.s + 2)
            {
               this._host.pOffsetTY[cyc] += 25;
            }
            if (this._host.animTim == this._host.s + 3)
            {
               this._host.pOffsetTY[cyc] += 15;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > this._host.s && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 10, 0, 7, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim <= 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 101;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 1003 && this._host.animTim <= 1006)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 102;
               this._host.pTransition[cyc] = 4;
            }
            if (this._host.animTim >= 1006 || this._host.animTim == 1003 && this._host.Rnd(0, 1) == 0)
            {
               this._host.randy = this._host.Rnd(1, 6);
               if (this._host.randy == 1)
               {
                  this._host.ChangeAnim(cyc, 700);
                  this._host.pTravel[cyc] += 2;
               }
               if (this._host.randy == 2)
               {
                  this._host.ChangeAnim(cyc, 97);
               }
               if (this._host.randy == 3)
               {
                  this._host.ChangeAnim(cyc, 98);
               }
               if (this._host.randy >= 4 || this._host.randy >= 2 && this._host.pHP[cyc] <= 0)
               {
                  this._host.pTravelA[cyc] = this._host.Rnd(0, 359);
                  this._host.TriggerFall(cyc);
                  this._host.pDT[cyc] = 0;
               }
            }
         }
         if (this._host.pAnim[cyc] == 1364)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 61;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pHangTime[cyc] > 16)
            {
               this._host.delay = 2;
            }
            else
            {
               this._host.delay = 0;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8 + this._host.delay)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 53;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 9 + this._host.delay)
            {
               this._host.pSell[cyc] = this._host.Rnd(0, 1);
            }
            if (this._host.animTim >= 9 + this._host.delay && this._host.animTim < 1000)
            {
               if (this._host.pSell[cyc] <= 1)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 2;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[7] + 72;
               }
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 4 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 6, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
         }
         if (this._host.pAnim[cyc] == 1365)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 1;
               this._host.s += 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 107;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 54;
               this._host.pOffsetTY[cyc] += 20;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 55;
               this._host.pOffsetTY[cyc] += 10;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 90;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 8, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
         }
         if (this._host.pAnim[cyc] == 1366)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[7] + 61;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pHangTime[cyc] > 16)
            {
               this._host.delay = 2;
            }
            else
            {
               this._host.delay = 0;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8 + this._host.delay)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 53;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 9 + this._host.delay)
            {
               this._host.pSell[cyc] = this._host.Rnd(0, 1);
            }
            if (this._host.animTim >= 9 + this._host.delay && this._host.animTim < 1000)
            {
               if (this._host.pSell[cyc] <= 1)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[48] + 67;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 3;
               }
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 4 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 6, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
         }
         if (this._host.pAnim[cyc] == 1367)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 88;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pHangTime[cyc] > 16)
            {
               this._host.delay = 2;
            }
            else
            {
               this._host.delay = 0;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8 + this._host.delay)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 89;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 9 + this._host.delay && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 89;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 4 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 6, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 1221);
                  this._host.pAnimTim[cyc] = 110;
                  this._host.pSell[cyc] = this._host.Rnd(1, 2);
               }
            }
         }
         if (this._host.pAnim[cyc] == 1368)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 1;
               this._host.s += 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 90;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 91;
               this._host.pOffsetTY[cyc] += 20;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 92;
               this._host.pOffsetTY[cyc] += 10;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 93;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 8, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellBackFall(cyc);
               }
               else
               {
                  this._host.SellSentonLanding(cyc, 1);
               }
            }
         }
         if (this._host.pAnim[cyc] == 1369)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 1;
               this._host.s += 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 101;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 104;
               this._host.pOffsetTY[cyc] += 20;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 105;
               this._host.pOffsetTY[cyc] += 10;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[9] + 90;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 8, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
         }
         if (this._host.pAnim[cyc] == 1370)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 101;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pHangTime[cyc] > 16)
            {
               this._host.delay = 2;
            }
            else
            {
               this._host.delay = 0;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8 + this._host.delay)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 102;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim >= 9 + this._host.delay && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 103;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 4 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 6, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, 1221);
                  this._host.pAnimTim[cyc] = 110;
                  this._host.pSell[cyc] = this._host.Rnd(1, 2);
               }
            }
         }
         if (this._host.pAnim[cyc] == 1371)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 1;
               this._host.s += 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 27;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 28;
               this._host.pOffsetTY[cyc] += 20;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 29;
               this._host.pOffsetTY[cyc] += 10;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 30;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 8, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
         }
         if (this._host.pAnim[cyc] == 1372)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            if (this._host.animTim <= 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 90;
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pHangTime[cyc] > 16)
            {
               this._host.delay = 2;
            }
            else
            {
               this._host.delay = 0;
            }
            if (this._host.animTim >= 4 && this._host.animTim <= 8 + this._host.delay)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 91;
               this._host.pTransition[cyc] = 10;
            }
            if (this._host.animTim == 9 + this._host.delay)
            {
               this._host.pSell[cyc] = this._host.Rnd(0, 1);
            }
            if (this._host.animTim >= 9 + this._host.delay && this._host.animTim < 1000)
            {
               if (this._host.pSell[cyc] <= 1)
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 4;
               }
               else
               {
                  this._host.pAnimFrame[cyc] = this._host.animID[9] + 4;
               }
               this._host.pTransition[cyc] = 5;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= 4 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 6, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellFrontFall(cyc);
               }
               else
               {
                  this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               }
            }
         }
         if (this._host.pAnim[cyc] == 1373)
         {
            this._host.animTim = int(this._host.pAnimTim[cyc]);
            this._host.pTransition[cyc] = 4;
            this._host.s = 3;
            if (this._host.pHangTime[cyc] > 16 && this._host.animTim < 1000)
            {
               this._host.pTransition[cyc] += 1;
               this._host.s += 1;
            }
            if (this._host.animTim < this._host.s)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 109;
            }
            if (this._host.animTim >= this._host.s && this._host.animTim < this._host.s * 2)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 110;
               this._host.pOffsetTY[cyc] += 20;
            }
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim < this._host.s * 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[49] + 111;
               this._host.pOffsetTY[cyc] += 10;
            }
            if (this._host.animTim >= this._host.s * 3 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[48] + 93;
               this._host.pTransition[cyc] = this._host.pHangTime[cyc] / 2;
            }
            if (this._host.pGravity[cyc] < 0)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim >= this._host.s * 2 && this._host.animTim <= 1000 && this._host.pGravity[cyc] < 0)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 8, 1);
            }
            if (this._host.animTim >= 1000)
            {
               if (this._host.pSting[cyc] > 0 || this._host.pHP[cyc] <= 0 || this._host.Rnd(0, 2) == 0)
               {
                  this._host.SellBackFall(cyc);
               }
               else
               {
                  this._host.SellSentonLanding(cyc, 1);
               }
            }
         }
         if (this._host.pAnim[cyc] == 1374)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim >= 1 && this._host.animTim < 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 175;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 10;
            }
            if (this._host.animTim >= 5 && this._host.animTim < 8)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 176;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 10;
            }
            if (this._host.animTim >= 8 && this._host.animTim < 12)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 177;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 10;
            }
            if (this._host.animTim >= 12 && this._host.animTim < 18)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 178;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = this._host.r5;
            }
            if (this._host.animTim >= 18 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 178;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > 13 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 8, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim < 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 179;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.animTim >= 1003 && this._host.animTim < 1006)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 180;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.animTim >= 1007 && this._host.animTim < 1009)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 181;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.animTim >= 1010)
            {
               this._host.Advance(cyc, this._host.pA[cyc] + 130, 20);
               this._host.ChangeAnim(cyc, this._host.Rnd(92, 91));
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1375)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim >= 1 && this._host.animTim < 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 162;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 15;
            }
            if (this._host.animTim >= 6 && this._host.animTim < 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 164;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 20;
            }
            if (this._host.animTim >= 10 && this._host.animTim < 14)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 165;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 20;
            }
            if (this._host.animTim >= 15 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 165;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > 15 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 8, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim < 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 166;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.animTim >= 1002)
            {
               this._host.ChangeAnim(cyc, this._host.Rnd(740, 742));
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1376)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim >= 1 && this._host.animTim < 3)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 172;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.animTim >= 3 && this._host.animTim < 5)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 167;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 4;
            }
            if (this._host.animTim >= 5 && this._host.animTim < 7)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 168;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 4;
            }
            if (this._host.animTim >= 8 && this._host.animTim < 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 169;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 2;
            }
            if (this._host.animTim >= 10 && this._host.animTim < 11)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 170;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 2;
            }
            if (this._host.animTim >= 12 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 170;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > 12 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 8, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim < 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 171;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.animTim >= 1002)
            {
               this._host.ChangeAnim(cyc, this._host.Rnd(71, 80));
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1377)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim >= 1 && this._host.animTim < 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 184;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = -20;
            }
            if (this._host.animTim >= 6 && this._host.animTim < 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 185;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 5;
            }
            if (this._host.animTim >= 10 && this._host.animTim < 14)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 186;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 5;
            }
            if (this._host.animTim >= 15 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 170;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > 15 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 8, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim < 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 171;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.animTim >= 1002)
            {
               this._host.ChangeAnim(cyc, this._host.Rnd(71, 80));
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pAnim[cyc] == 1378)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim >= 1 && this._host.animTim < 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 187;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 4;
            }
            if (this._host.animTim >= 6 && this._host.animTim < 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 188;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 4;
            }
            if (this._host.animTim >= 10 && this._host.animTim < 14)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 189;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 4;
            }
            if (this._host.animTim >= 15 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 189;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > 15 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 10, 0, 7, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim < 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 190;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.animTim >= 1002)
            {
               this._host.SellBackFall(cyc);
               this._host.pTravel[cyc] -= 4;
            }
         }
         if (this._host.pAnim[cyc] == 1379)
         {
            this._host.animTim = this._host.pAnimTim[cyc];
            if (this._host.animTim >= 1 && this._host.animTim < 6)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 191;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 4;
            }
            if (this._host.animTim >= 6 && this._host.animTim < 9)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 192;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 4;
            }
            if (this._host.animTim >= 10 && this._host.animTim < 14)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 193;
               this._host.pTransition[cyc] = 6;
               this._host.pOffsetTY[cyc] = 4;
            }
            if (this._host.animTim >= 15 && this._host.animTim < 1000)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 193;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.pGravity[cyc] < 0 && this._host.animTim < 1000)
            {
               this._host.FindSmashes(cyc, this._host.LimbY(cyc, 1), 2, 0);
            }
            this._host.FlightPhysics(cyc);
            if (this._host.animTim > 15 && this._host.animTim <= 1000)
            {
               this._host.FindFlyingImpacts(cyc, 15, 0, 6, 1);
            }
            if (this._host.animTim >= 1000 && this._host.animTim < 1002)
            {
               this._host.pAnimFrame[cyc] = this._host.animID[15] + 194;
               this._host.pTransition[cyc] = 6;
            }
            if (this._host.animTim >= 1002)
            {
               this._host.SellFrontFall(cyc);
               this._host.pTravelA[cyc] = this._host.Rnd(90, 90);
            }
         }
      }

      public function FlyViable(cyc:int):int
      {
         var viable:int = 0;
         var anim:int = 0;
         viable = 0;
         anim = int(this._host.pAnim[cyc]);
         if (anim >= 22 && anim < 50 && anim != 25 && anim != 28 && anim != 42)
         {
            viable = 1;
         }
         if (anim >= 510 && anim < 600)
         {
            viable = 1;
         }
         if (this._host.pGrappler[cyc] > 0)
         {
            if (this._host.pAnim[this._host.pGrappler[cyc]] >= 510 && this._host.pAnim[this._host.pGrappler[cyc]] < 600)
            {
               viable = 1;
            }
         }
         if (anim >= 682 && anim < 700)
         {
            viable = 1;
         }
         if (anim >= 1300 && anim < 1400)
         {
            viable = 1;
         }
         return viable;
      }

      public function PerchedMovement(cyc:int):void
      {
         var animTim:int = 0;
         this._host.pTransition[cyc] = 4;
         this._host.s = 3;
         animTim = int(this._host.pWalkTim[cyc]);
         if (animTim <= this._host.s)
         {
            this._host.pAnimFrame[cyc] = this._host.animID[6] + 72;
         }
         if (animTim > this._host.s && animTim <= this._host.s * 2)
         {
            this._host.pAnimFrame[cyc] = this._host.animID[6] + 71;
         }
         if (animTim > this._host.s * 2 && animTim <= this._host.s * 3)
         {
            this._host.pAnimFrame[cyc] = this._host.animID[6] + 72;
         }
         if (animTim > this._host.s * 3 && animTim <= this._host.s * 4)
         {
            this._host.pAnimFrame[cyc] = this._host.animID[6] + 69;
         }
         if (animTim >= this._host.s * 4)
         {
            this._host.pWalkTim[cyc] = 0;
         }
         if (animTim == this._host.s * 2 || animTim == this._host.s * 4)
         {
            this._host.StepSound(cyc, Math.random() / 4);
         }
         this._host.pWalkTim[cyc] += 1;
      }

      public function ResetStings(cyc:int):void
      {
         var v:int = 0;
         this._host.pSting[cyc] = 1;
         for (v = 1; v <= this._host.no_plays; this._host.pMultiSting[cyc][v] = 1, v++)
         {
         }
         this._host.ResetItemStings(cyc);
      }

      public function RideVictim(cyc:int, v:int, elevation:Number):void
      {
         if (cyc > 0)
         {
            this._host.pOffsetY[cyc] = elevation;
            this._host.pOffsetTY[cyc] = this._host.pOffsetY[cyc];
         }
         if (v > 0)
         {
            this._host.pOffsetY[v] = -(elevation / 2);
            this._host.pOffsetTY[v] = this._host.pOffsetY[v];
         }
      }

   }
}
