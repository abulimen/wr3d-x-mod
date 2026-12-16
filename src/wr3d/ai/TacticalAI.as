package wr3d.ai
{
   /**
    * Concrete tactical AI decision-making and targeting subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving exact gameplay behavior.
    */
   public class TacticalAI implements ITacticalAI
   {
      private var _host:Object;

      public function TacticalAI(host:Object)
      {
         this._host = host;
      }

      public function AI(cyc:int):void
      {
         var threat:int = 0;
         var duty:int = 0;
         var countTim:int = 0;
         var intensity:int = 0;
         var rapid:int = 0;
         var changeX:int = 0;
         var changeZ:int = 0;
         var partner:int = 0;
         this._host.v = this._host.pFoc[cyc];
         this._host.chance = 200;
         if (this._host.matchState > 0 && this._host.LegalMan(cyc) == 0 && this._host.pChaosTim[cyc] <= 0)
         {
            this._host.chance *= 2;
         }
         if (this._host.matchState == 0 || this._host.matchPromo > 0 || this._host.pEliminated[cyc] > 0)
         {
            this._host.chance *= 10;
         }
         this._host.randy = int(Math.random() * this._host.chance);
         if (this._host.randy <= this._host.chance / 10 && this._host.pAgenda[cyc] != 2)
         {
            if (this._host.FocViable(cyc))
            {
               if (this._host.v > 0)
               {
                  if (this._host.matchState > 0 && this._host.v > 0 && this._host.LegalMan(this._host.v) == 0 && this._host.pChaosTim[this._host.v] <= 0)
                  {
                     this._host.randy = this._host.Rnd(0, 2);
                  }
                  if (this._host.pTeam[this._host.v] == this._host.pTeam[cyc] && this._host.pAnger[cyc] <= 0)
                  {
                     this._host.randy = this._host.Rnd(0, 2);
                  }
                  if (this._host.pActive[this._host.v] < 0)
                  {
                     this._host.randy = this._host.Rnd(0, 2);
                  }
               }
               if (this._host.randy <= 1)
               {
                  this._host.pFoc[cyc] = this._host.NearestOpponent(cyc);
                  if (this._host.pRole[cyc] != 3)
                  {
                     this._host.pAgenda[cyc] = 1;
                  }
               }
               if (this._host.randy == 2)
               {
                  this._host.its = 0;
                  do
                  {
                     this._host.satisfied = 1;
                     this._host.v = this._host.Rnd(1, this._host.no_plays);
                     this._host.its += 1;
                     if (this._host.v > 0)
                     {
                        if (this._host.matchState > 0)
                        {
                           if (this._host.LegalMan(cyc) || this._host.pRole[cyc] == 3 || this._host.matchTeams == 2 && this._host.pChaosTim[cyc] <= 0)
                           {
                              if (this._host.LegalMan(this._host.v) == 0)
                              {
                                 this._host.satisfied = 0;
                              }
                           }
                        }
                        if (this._host.v == cyc || this._host.pTeam[this._host.v] == this._host.pTeam[cyc] || this._host.pActive[this._host.v] <= 0)
                        {
                           this._host.satisfied = 0;
                        }
                     }
                     if (this._host.its > this._host.no_plays * 10)
                     {
                        this._host.v = 0;
                        this._host.satisfied = 1;
                     }
                  }
                  while (this._host.satisfied == 0);

                  if (this._host.v > 0)
                  {
                     this._host.pFoc[cyc] = this._host.v;
                     if (this._host.pRole[cyc] != 3)
                     {
                        this._host.pAgenda[cyc] = 1;
                     }
                  }
               }
               if (this._host.matchState > 0 && this._host.pRole[cyc] != 3)
               {
                  if (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10)
                  {
                     if (Boolean(this._host.LegalMan(cyc)) || this._host.pChaosTim[cyc] > 0)
                     {
                        for (this._host.v = 1; this._host.v <= this._host.no_wrestlers; ++this._host.v)
                        {
                           threat = 0;
                           if (this._host.pPinning[this._host.v] > 0 && this._host.matchPins > 0)
                           {
                              if (Boolean(this._host.LegalMan(this._host.v)) && Boolean(this._host.LegalMan(this._host.pPinning[this._host.v])))
                              {
                                 if (this._host.pTeam[cyc] == this._host.pTeam[this._host.pPinning[this._host.v]] || this._host.pTeam[cyc] != this._host.pTeam[this._host.v] && this._host.matchRules != 5 && this._host.pRole[cyc] == 1)
                                 {
                                    threat = 1;
                                 }
                              }
                           }
                           if (this._host.pGrappling[this._host.v] > 0 && this._host.pStretched[this._host.pGrappling[this._host.v]] != 0 && this._host.matchSubs > 0)
                           {
                              if (Boolean(this._host.LegalMan(this._host.v)) && Boolean(this._host.LegalMan(this._host.pGrappling[this._host.v])))
                              {
                                 if (this._host.pTeam[cyc] == this._host.pTeam[this._host.pGrappling[this._host.v]] || this._host.pTeam[cyc] != this._host.pTeam[this._host.v] && this._host.matchRules != 5 && this._host.pRole[cyc] == 1)
                                 {
                                    threat = 1;
                                 }
                              }
                           }
                           if (this._host.pFoc[this._host.v] > 0 && cyc != this._host.pFoc[this._host.v] && this._host.pTeam[this._host.pFoc[this._host.v]] == this._host.pTeam[cyc] && this._host.pAgenda[this._host.v] == 1)
                           {
                              if (this._host.LegalMan(this._host.pFoc[this._host.v]))
                              {
                                 if (this._host.pPinning[this._host.pFoc[this._host.v]] > 0)
                                 {
                                    threat = 1;
                                 }
                                 if (this._host.pGrappling[this._host.pFoc[this._host.v]] > 0 && this._host.pStretched[this._host.pGrappling[this._host.pFoc[this._host.v]]] != 0 && this._host.matchSubs > 0)
                                 {
                                    threat = 1;
                                 }
                              }
                           }
                           if (this._host.arenaCage > 0 && this._host.matchCountOuts == 4 && this._host.pPlatform[this._host.v] >= 31 && this._host.pPlatform[this._host.v] <= 48)
                           {
                              if (this._host.LegalMan(this._host.v) && this._host.pGround[cyc] == this._host.ringGround && this._host.pPlatform[cyc] <= 8)
                              {
                                 threat = 1;
                              }
                           }
                           if (this._host.matchPreset == 27 && this._host.pPlatform[this._host.v] >= 100 && this._host.pPlatform[this._host.v] <= 1000)
                           {
                              if (this._host.LegalMan(this._host.v) && this._host.pGround[cyc] == this._host.ringGround && this._host.pPlatform[cyc] <= 8)
                              {
                                 threat = 1;
                              }
                           }
                           if (threat > 0)
                           {
                              this._host.pFoc[cyc] = this._host.v;
                              this._host.pAgenda[cyc] = 1;
                              if (this._host.pCarrying[cyc] > 0)
                              {
                                 this._host.pPickUp[cyc] = -1;
                              }
                              this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
                              if (this._host.distance > 30 && this._host.Rnd(0, 100 - this._host.distance) <= 10)
                              {
                                 this._host.pRun[cyc] = this._host.Rnd(10, this._host.distance / 2);
                              }
                           }
                        }
                     }
                  }
               }
               if (this._host.matchState > 0 && this._host.pRole[cyc] == 3 && this._host.pPin[cyc] == 0)
               {
                  duty = 0;
                  for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
                  {
                     this._host.viable = this._host.RefViable(this._host.v);
                     if (this._host.viable > 0 && this._host.pChecked[this._host.v] == 0 && (duty == 0 || duty > 20))
                     {
                        this._host.pFoc[cyc] = this._host.v;
                        this._host.pAgenda[cyc] = 1;
                        if (this._host.viable > 20)
                        {
                           this._host.pAnger[cyc] = 10;
                        }
                        if (this._host.pCarrying[cyc] > 0)
                        {
                           this._host.pPickUp[cyc] = -1;
                        }
                        duty = this._host.viable;
                     }
                     else if (this._host.GetDistance(this._host.pGoalX[cyc], this._host.pGoalZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]) < 35 && Math.abs(this._host.pGround[cyc] - this._host.pGround[this._host.v]) < 5)
                     {
                        if (Boolean(this._host.LegalMan(this._host.v)) && duty == 0)
                        {
                           this._host.pAgenda[cyc] = 0;
                           this._host.pOldAgenda[cyc] = -1;
                        }
                     }
                  }
               }
            }
         }
         this._host.v = this._host.pFoc[cyc];
         if (this._host.pRole[cyc] == 3 && this._host.v > 0 && this._host.matchPromo == 0 && this._host.matchState > 0)
         {
            this._host.viable = this._host.RefViable(this._host.v);
            if (this._host.viable >= 1 && this._host.viable <= 4 || this._host.viable >= 11 && this._host.viable <= 14)
            {
               if (this._host.viable != 3 && this._host.viable != 13 || this._host.matchKOs < 2)
               {
                  if (this._host.pChecked[this._host.v] == 0)
                  {
                     this._host.pPin[cyc] = this._host.v;
                     this._host.pAgenda[cyc] = 1;
                     var pinnerCyc:int = this._host.pPinner[this._host.v];
                     if (pinnerCyc > 0)
                     {
                        if (this._host.GetSmartAI().shouldRefSprintToPin(cyc, pinnerCyc))
                        {
                           this._host.pRun[cyc] = 1;
                        }
                        else
                        {
                           this._host.pRun[cyc] = 0;
                        }
                     }
                  }
               }
            }
            if (this._host.viable == 5 || this._host.viable == 3 && this._host.matchKOs == 2)
            {
               if (this._host.matchCounter == 0 || this._host.matchCounter == cyc)
               {
                  this._host.pCountTim[cyc] += 1;
                  if (this._host.viable == 5)
                  {
                     countTim = 50;
                     if (this._host.FindCorruption(cyc, this._host.v, 0))
                     {
                        countTim /= 2;
                     }
                     if (this._host.FindCorruption(cyc, 0, this._host.v))
                     {
                        countTim *= 2;
                     }
                     if (this._host.pCountTim[cyc] > countTim * this._host.matchCountOuts)
                     {
                        this._host.pPin[cyc] = this._host.v;
                     }
                  }
                  if (this._host.viable == 3 && this._host.matchKOs == 2)
                  {
                     countTim = 15;
                     if (this._host.FindCorruption(cyc, this._host.v, 0))
                     {
                        countTim /= 2;
                     }
                     if (this._host.FindCorruption(cyc, 0, this._host.v))
                     {
                        countTim *= 2;
                     }
                     if (this._host.viable == 3 && this._host.pCountTim[cyc] > countTim)
                     {
                        this._host.pPin[cyc] = this._host.v;
                     }
                  }
               }
            }
            if (this._host.viable > 20)
            {
               if (this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]) < 35 && Math.abs(this._host.pGround[cyc] - this._host.pGround[this._host.v]) < 5)
               {
                  if (this._host.pReaction[cyc] == 0 && this._host.pTaunt[cyc] <= 0)
                  {
                     this._host.pReaction[cyc] = this._host.GetTaunt(this._host.tauntReferee);
                  }
                  if (this._host.pRole[this._host.v] == 2 && this._host.pEliminated[this._host.v] == 0 || this._host.pRole[this._host.v] == 1 && this._host.pEliminated[this._host.v] > 0)
                  {
                     if (this._host.Rnd(0, 10000) == 0)
                     {
                        this._host.TriggerPromo(307);
                        this._host.promoActor[1] = cyc;
                        this._host.promoActor[2] = this._host.v;
                     }
                  }
               }
            }
         }
         this._host.chance = 600;
         if (this._host.pAgenda[cyc] >= 2 || this._host.matchPromo > 0)
         {
            this._host.chance *= 10;
         }
         if (this._host.pEliminated[cyc] > 0 && this._host.pAgenda[cyc] == 0)
         {
            this._host.chance *= 10;
         }
         this._host.randy = int(Math.random() * this._host.chance);
         if (this._host.randy <= 4 || this._host.matchState == 0)
         {
            this._host.pAgenda[cyc] = 0;
         }
         if (this._host.randy >= 5 && this._host.randy <= 6 && this._host.v > 0 && this._host.matchState != 0 && this._host.pRole[cyc] != 3 && this._host.matchPromo == 0)
         {
            if (Boolean(this._host.LegalMan(cyc)) || this._host.pChaosTim[cyc] > 0)
            {
               this._host.pAgenda[cyc] = 1;
            }
         }
         if (this._host.randy <= 2 && this._host.matchSmashes > 0 && this._host.matchState > 0 && this._host.pCarrying[cyc] == 0 && this._host.pPlatform[cyc] <= 8)
         {
            if (this._host.LegalMan(cyc))
            {
               this._host.randy = 7;
            }
         }
         if (this._host.randy == 7 && this._host.no_items > 0 && this._host.pCarrying[cyc] == 0 && this._host.pPlatform[cyc] <= 8)
         {
            this._host.pAgenda[cyc] = 3;
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.pPickUp[cyc] = this._host.NearestItem(cyc);
            }
            else
            {
               this._host.pPickUp[cyc] = this._host.Rnd(1, this._host.no_items);
            }
         }
         if (this._host.randy >= 9 && this._host.randy <= 10)
         {
            if (this._host.matchRules < 2 || this._host.pGround[cyc] == this._host.arenaGround)
            {
               this._host.randy = 8;
            }
         }
         if (this._host.randy == 8 && this._host.no_weaps > 0 && this._host.pHolding[cyc] == 0)
         {
            this._host.pAgenda[cyc] = 4;
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.pPickUp[cyc] = 100 + this._host.NearestWeapon(cyc);
            }
            else
            {
               this._host.pPickUp[cyc] = 100 + this._host.Rnd(1, this._host.no_weaps);
            }
            if (this._host.Rnd(0, 1) == 0 && this._host.v > 0 && this._host.pHolding[this._host.v] > 0)
            {
               this._host.pPickUp[cyc] = 100 + this._host.pHolding[this._host.v];
            }
            if (this._host.pPickUp[cyc] == 100)
            {
               this._host.pPickUp[cyc] = 0;
               this._host.pAgenda[cyc] = 0;
            }
         }
         if (this._host.matchState < 0 && this._host.matchWinner > 0 && this._host.pHolding[cyc] == 0)
         {
            if (this._host.matchTrophy > 0 && this._host.matchWinner == cyc)
            {
               this._host.pAgenda[cyc] = 4;
               this._host.pPickUp[cyc] = 100 + this._host.matchTrophy;
            }
            if (this._host.matchTeamTrophy > 0 && this._host.pTeam[cyc] == this._host.pTeam[this._host.matchWinner] && this._host.matchWinner != cyc)
            {
               if (this._host.weapHolder[this._host.matchTeamTrophy] == 0)
               {
                  this._host.pAgenda[cyc] = 4;
                  this._host.pPickUp[cyc] = 100 + this._host.matchTeamTrophy;
               }
            }
         }
         if (this._host.matchPreset == 27)
         {
            if (this._host.matchState > 0 && this._host.pHolding[cyc] == 0)
            {
               if (this._host.matchTrophy > 0)
               {
                  this._host.pAgenda[cyc] = 4;
                  this._host.pPickUp[cyc] = 100 + this._host.matchTrophy;
               }
            }
         }
         if (this._host.randy >= 11 && this._host.randy <= 10 + this._host.no_wrestlers && this._host.matchState > 0 && this._host.matchTeams == 2 && this._host.matchPromo == 0)
         {
            if (this._host.LegalMan(cyc) && this._host.pGround[cyc] == this._host.ringGround && this._host.pPlatform[cyc] == 0)
            {
               trace("Finding somebody to tag");
               for (this._host.count = 1; this._host.count <= 4; ++this._host.count)
               {
                  this._host.newbie = this._host.Rnd(1, this._host.no_wrestlers);
                  if (this._host.TagViable(this._host.newbie) == this._host.pTeam[cyc] && this._host.pAgenda[cyc] != 2 && this._host.newbie != cyc)
                  {
                     trace("Deciding to tag P" + this._host.newbie);
                     this._host.pGoalX[cyc] = this._host.pX[this._host.newbie];
                     this._host.pGoalZ[cyc] = this._host.pZ[this._host.newbie];
                     this._host.pAgenda[cyc] = 2;
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        this._host.pFoc[cyc] = this._host.newbie;
                        this._host.v = this._host.pFoc[cyc];
                     }
                  }
               }
            }
         }
         if (this._host.v > 0 && this._host.ringShape > 0 && this._host.no_ropes > 0 && this._host.matchState > 0 && this._host.matchPromo == 0 && this._host.pRole[cyc] != 3 && this._host.pPlatform[cyc] <= 8)
         {
            if (this._host.pGround[cyc] == this._host.ringGround)
            {
               this._host.chance = (1000 - this._host.pDT[this._host.v]) * 10;
               if (this._host.matchCountOuts == 3)
               {
                  this._host.chance *= 2;
               }
               this._host.randy = int(Math.random() * this._host.chance);
               if (this._host.randy <= this._host.pStat[cyc][4] - 50)
               {
                  this._host.pAgenda[cyc] = 10 + this._host.NearestCorner(this._host.pX[this._host.v], this._host.pZ[this._host.v]);
                  trace("Making P" + cyc + " climb turnbuckle!");
               }
            }
         }
         if (this._host.matchPromo > 0)
         {
            this._host.randy = int(Math.random() * 100);
            if (this._host.randy <= 1)
            {
               this._host.pGoalX[cyc] = this._host.pX[cyc];
               this._host.pGoalZ[cyc] = this._host.pZ[cyc];
               this._host.pAgenda[cyc] = 0;
               this._host.pOldAgenda[cyc] = 0;
            }
         }
         if (this._host.pNowhere[cyc] > 10)
         {
            this._host.pGoalX[cyc] = this._host.pX[cyc];
            this._host.pGoalZ[cyc] = this._host.pZ[cyc];
            this._host.pAgenda[cyc] = 0;
            this._host.pOldAgenda[cyc] = -this._host.Rnd(0, 1);
            this._host.pNowhere[cyc] = 0;
            trace(this._host.charName[this._host.pChar[cyc]] + " was getting nowhere.");
         }
         if (this._host.pBlind[cyc] > 0 || this._host.pDizzy[cyc] > 0)
         {
            this._host.pAgenda[cyc] = 0;
         }
         if (this._host.pAgenda[cyc] != this._host.pOldAgenda[cyc])
         {
            this._host.pCheckpoint[cyc] = 0;
         }
         this._host.pFollow[cyc] = 5;
         if (this._host.pSatisfied[cyc] > 0)
         {
            this._host.pSatisfied[cyc] = this._host.pSatisfied[cyc] - 1;
         }
         if (this._host.pAgenda[cyc] == 0)
         {
            this._host.chance = 200;
            if (this._host.matchState != 0 || this._host.matchPromo > 0)
            {
               this._host.chance *= 5;
            }
            if (this._host.matchState > 0 && this._host.pRole[cyc] != 3 && this._host.pChaosTim[cyc] <= 0)
            {
               if (this._host.LegalMan(cyc) == 0)
               {
                  if (this._host.pGround[cyc] == this._host.ringGround)
                  {
                     if (this._host.pPlatform[cyc] == 0)
                     {
                        this._host.chance /= 2;
                     }
                  }
                  else if (this._host.pPlatform[cyc] == 0 && this._host.pEliminated[cyc] == 0)
                  {
                     this._host.chance *= 5;
                  }
                  else
                  {
                     this._host.chance /= 2;
                  }
               }
            }
            this._host.randy = int(Math.random() * this._host.chance);
            if (this._host.randy <= 1 || this._host.randy <= 3 && this._host.pSatisfied[cyc] > 0 || this._host.pAgenda[cyc] != this._host.pOldAgenda[cyc])
            {
               this._host.randy = this._host.Rnd(0, 3);
               if (this._host.matchRules == 0 && this._host.matchState > 0)
               {
                  this._host.randy = this._host.Rnd(0, 5);
               }
               if (this._host.matchState == 0)
               {
                  this._host.randy = this._host.Rnd(0, 4);
               }
               if (this._host.pPlatform[cyc] < 100 || this._host.pPlatform[cyc] > 1000)
               {
                  if (this._host.matchState > 0 && this._host.gamTutorial > 0 && this._host.pRole[cyc] != 2)
                  {
                     this._host.randy = this._host.Rnd(0, 2);
                  }
                  if (this._host.matchState > 0 && this._host.matchCountOuts == 3)
                  {
                     this._host.randy = 0;
                  }
                  if (this._host.matchState > 0 && this._host.pRole[cyc] == 3)
                  {
                     this._host.randy = 0;
                  }
                  if (this._host.matchState == 0 && this._host.pActive[cyc] >= 3)
                  {
                     this._host.randy = 0;
                  }
                  if (this._host.matchState == 0 && this._host.arenaCage > 0 && this._host.pRole[cyc] != 2)
                  {
                     this._host.randy = 0;
                  }
               }
               if (this._host.randy <= 2 && this._host.ringShape > 0)
               {
                  this._host.range = 60 * this._host.ringSize;
                  do
                  {
                     this._host.pGoalX[cyc] = this._host.Rnd(-this._host.range, this._host.range);
                     this._host.pGoalZ[cyc] = this._host.Rnd(-this._host.range, this._host.range);
                     if (this._host.ringShape == 4)
                     {
                        if (this._host.pX[cyc] < 0)
                        {
                           this._host.pGoalX[cyc] -= 77 * this._host.ringSize;
                        }
                        else
                        {
                           this._host.pGoalX[cyc] += 77 * this._host.ringSize;
                        }
                     }
                  }
                  while (this._host.InsideRing(this._host.pGoalX[cyc], this._host.pGoalZ[cyc], -23) == 0);

               }
               else
               {
                  this._host.rangeX = 114;
                  if (this._host.Rnd(0, 2) == 0)
                  {
                     this._host.rangeX = 80 * this._host.ringSize;
                  }
                  if (this._host.Rnd(0, 3) == 0)
                  {
                     this._host.rangeX = 155;
                  }
                  this._host.rangeZ = this._host.rangeX;
                  if (this._host.arenaShape <= 0)
                  {
                     this._host.rangeX = this._host.arenaWidth;
                     this._host.rangeZ = this._host.arenaDepth;
                  }
                  this._host.pGoalX[cyc] = this._host.Rnd(-this._host.rangeX, this._host.rangeX);
                  this._host.pGoalZ[cyc] = this._host.Rnd(-this._host.rangeZ, this._host.rangeZ);
                  if (this._host.arenaShape == 4)
                  {
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        this._host.pGoalX[cyc] -= 77 * this._host.ringSize;
                     }
                     else
                     {
                        this._host.pGoalX[cyc] += 77 * this._host.ringSize;
                     }
                  }
                  if (this._host.arenaShape > 0 && this._host.matchState != 0 && this._host.Rnd(0, 10) == 0)
                  {
                     this._host.pGoalX[cyc] = this._host.Rnd(-15, 15);
                     this._host.pGoalZ[cyc] = this._host.Rnd(114, 350);
                  }
               }
               if (this._host.arenaCage > 0 && this._host.matchCountOuts == 4 && this._host.matchState > 0)
               {
                  if (this._host.LegalMan(cyc))
                  {
                     this._host.range = 114;
                     while (this._host.InsideRing(this._host.pGoalX[cyc], this._host.pGoalZ[cyc], 0))
                     {
                        this._host.pGoalX[cyc] = this._host.Rnd(-this._host.range, this._host.range);
                        this._host.pGoalZ[cyc] = this._host.Rnd(-this._host.range, this._host.range);
                        if (this._host.arenaShape == 4)
                        {
                           if (this._host.Rnd(0, 1) == 0)
                           {
                              this._host.pGoalX[cyc] -= 77 * this._host.ringSize;
                           }
                           else
                           {
                              this._host.pGoalX[cyc] += 77 * this._host.ringSize;
                           }
                        }
                     }
                  }
               }
               if (this._host.pRole[cyc] == 3 && this._host.matchState > 0 && this._host.matchRules == 0)
               {
                  this._host.v = this._host.pFoc[cyc];
                  if (this._host.v > 0 && this._host.LegalMan(this._host.v) && this._host.pGround[this._host.v] != this._host.ringGround)
                  {
                     this._host.pGoalX[cyc] = this._host.pX[this._host.v] + this._host.Rnd(-100, 100);
                     this._host.pGoalZ[cyc] = this._host.pZ[this._host.v] + this._host.Rnd(-100, 100);
                  }
               }
               if (this._host.matchState == 0 && this._host.matchTeams > 0 && this._host.pRole[cyc] != 3 && this._host.ringShape > 0 && this._host.pZ[cyc] < 155)
               {
                  if (this._host.pPlatform[cyc] < 100 || this._host.pPlatform[cyc] > 1000)
                  {
                     if (this._host.ringShape == 4)
                     {
                        this._host.range = 60 * this._host.ringSize;
                        this._host.pGoalX[cyc] = this._host.Rnd(-this._host.range, this._host.range);
                        this._host.pGoalZ[cyc] = this._host.Rnd(-this._host.range, this._host.range);
                        if (this._host.pTeam[cyc] == 1)
                        {
                           this._host.pGoalX[cyc] -= 77 * this._host.ringSize;
                        }
                        else
                        {
                           this._host.pGoalX[cyc] += 77 * this._host.ringSize;
                        }
                     }
                     else
                     {
                        if (this._host.Rnd(0, 1) == 0 || this._host.pActive[cyc] >= 3)
                        {
                           this._host.range = 60 * this._host.ringSize;
                        }
                        else
                        {
                           this._host.range = 114 * this._host.ringSize;
                        }
                        if (this._host.pTeam[cyc] == 1)
                        {
                           this._host.pGoalX[cyc] = this._host.Rnd(-this._host.range, 0);
                           this._host.pGoalZ[cyc] = this._host.Rnd(-this._host.range, 0);
                        }
                        else
                        {
                           this._host.pGoalX[cyc] = this._host.Rnd(0, this._host.range);
                           this._host.pGoalZ[cyc] = this._host.Rnd(0, this._host.range);
                        }
                     }
                  }
               }
               if (this._host.ringShape > 0)
               {
                  if (this._host.EntryBlock(cyc) == 2 || this._host.pRole[cyc] == 3 && this._host.matchState > 0 && this._host.matchRules >= 2 && this._host.pCarrying[cyc] > 0)
                  {
                     this._host.range = 114;
                     while (this._host.InsideRing(this._host.pGoalX[cyc], this._host.pGoalZ[cyc], 0))
                     {
                        this._host.pGoalX[cyc] = this._host.Rnd(-this._host.range, this._host.range);
                        this._host.pGoalZ[cyc] = this._host.Rnd(-this._host.range, this._host.range);
                     }
                  }
               }
               if (this._host.matchState > 0 && this._host.matchTeams == 2)
               {
                  if (this._host.pPlatform[cyc] < 100 || this._host.pPlatform[cyc] > 1000)
                  {
                     if (this._host.pRole[cyc] == 1 && cyc != this._host.teamLegal[this._host.pTeam[cyc]] && this._host.pEliminated[cyc] == 0 && this._host.pChaosTim[cyc] <= 0)
                     {
                        if (this._host.TagViable(cyc) == 0)
                        {
                           if (this._host.InsideRing(this._host.pGoalX[cyc], this._host.pGoalZ[cyc], -23))
                           {
                              this._host.team = this._host.pTeam[cyc];
                              this._host.range = 50 * this._host.ringSize;
                              if (this._host.ringShape == 4)
                              {
                                 this._host.corner = this._host.NearestCorner(this._host.pX[cyc], this._host.pZ[cyc]);
                              }
                              else
                              {
                                 this._host.corner = this._host.TagCorner(this._host.team);
                              }
                              this._host.its = 0;
                              do
                              {
                                 this._host.pGoalX[cyc] = this._host.cornerX[this._host.corner] * 1.07;
                                 this._host.pGoalZ[cyc] = this._host.cornerZ[this._host.corner] * 1.07;
                                 this._host.randy = this._host.Rnd(0, 1);
                                 if (this._host.ringShape == 4)
                                 {
                                    if (this._host.corner == 1 || this._host.corner == 5)
                                    {
                                       if (this._host.randy == 0)
                                       {
                                          this._host.pGoalX[cyc] -= this._host.Rnd(15, this._host.range);
                                       }
                                       else
                                       {
                                          this._host.pGoalZ[cyc] -= this._host.Rnd(15, this._host.range);
                                       }
                                    }
                                    if (this._host.corner == 2 || this._host.corner == 6)
                                    {
                                       if (this._host.randy == 0)
                                       {
                                          this._host.pGoalX[cyc] -= this._host.Rnd(15, this._host.range);
                                       }
                                       else
                                       {
                                          this._host.pGoalZ[cyc] += this._host.Rnd(15, this._host.range);
                                       }
                                    }
                                    if (this._host.corner == 3 || this._host.corner == 7)
                                    {
                                       if (this._host.randy == 0)
                                       {
                                          this._host.pGoalX[cyc] += this._host.Rnd(15, this._host.range);
                                       }
                                       else
                                       {
                                          this._host.pGoalZ[cyc] += this._host.Rnd(15, this._host.range);
                                       }
                                    }
                                    if (this._host.corner == 4 || this._host.corner == 8)
                                    {
                                       if (this._host.randy == 0)
                                       {
                                          this._host.pGoalX[cyc] += this._host.Rnd(15, this._host.range);
                                       }
                                       else
                                       {
                                          this._host.pGoalZ[cyc] -= this._host.Rnd(15, this._host.range);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    if (this._host.team == 1)
                                    {
                                       if (this._host.randy == 0)
                                       {
                                          this._host.pGoalX[cyc] += this._host.Rnd(15, this._host.range);
                                       }
                                       else
                                       {
                                          this._host.pGoalZ[cyc] += this._host.Rnd(15, this._host.range);
                                       }
                                    }
                                    if (this._host.team == 2)
                                    {
                                       if (this._host.randy == 0)
                                       {
                                          this._host.pGoalX[cyc] -= this._host.Rnd(15, this._host.range);
                                       }
                                       else
                                       {
                                          this._host.pGoalZ[cyc] -= this._host.Rnd(15, this._host.range);
                                       }
                                    }
                                 }
                                 if (this._host.ringShape >= 2 && this._host.ringShape <= 3 && this._host.randy > 0)
                                 {
                                    if (this._host.team == 1)
                                    {
                                       this._host.pGoalX[cyc] = this._host.AngleEdgeX(this._host.cornerX[this._host.corner] * 1.07, this._host.cornerZ[this._host.corner] * 1.07, this._host.cornerX[this._host.corner + 1] * 1.07, this._host.cornerZ[this._host.corner + 1] * 1.07, this._host.pGoalZ[cyc]);
                                    }
                                    if (this._host.team == 2)
                                    {
                                       this._host.pGoalX[cyc] = this._host.AngleEdgeX(this._host.cornerX[this._host.corner + 1] * 1.07, this._host.cornerZ[this._host.corner + 1] * 1.07, this._host.cornerX[this._host.corner] * 1.07, this._host.cornerZ[this._host.corner] * 1.07, this._host.pGoalZ[cyc]);
                                    }
                                    trace("Changing TX to " + this._host.pGoalX[cyc] + " based on angle of Z " + this._host.pGoalZ[cyc]);
                                 }
                                 this._host.satisfied = 1;
                                 this._host.its += 1;
                                 if (this._host.satisfied > 0 && this._host.no_wrestlers > 4)
                                 {
                                    for (this._host.count = 1; this._host.count <= this._host.no_wrestlers; ++this._host.count)
                                    {
                                       if (this._host.count != cyc)
                                       {
                                          if (this._host.GetDistance(this._host.pGoalX[cyc], this._host.pGoalZ[cyc], this._host.pX[this._host.count], this._host.pZ[this._host.count]) < 15)
                                          {
                                             this._host.satisfied = 0;
                                             trace("Tag position conflicts with P" + this._host.count);
                                          }
                                       }
                                    }
                                 }
                              }
                              while (this._host.its < 100 && this._host.satisfied == 0);

                              trace(this._host.its + " its to assign tag position of X=" + this._host.pGoalX[cyc] + " Z=" + this._host.pGoalZ[cyc] + " to P" + cyc);
                           }
                        }
                     }
                  }
               }
               if (this._host.matchState < 0 && this._host.matchPromo == 0 || this._host.pEliminated[cyc] > 0 || this._host.pRole[cyc] == 2 && this._host.pClient[cyc] > 0 && this._host.pEliminated[this._host.pClient[cyc]] > 0)
               {
                  if (this._host.arenaShape >= 0)
                  {
                     if (this._host.ringShape != 4 || this._host.pGround[cyc] == this._host.arenaGround)
                     {
                        this._host.pGoalX[cyc] = 0;
                     }
                     this._host.pGoalZ[cyc] = 350;
                     if (this._host.arenaShape <= 0)
                     {
                        this._host.pGoalZ[cyc] = -350;
                     }
                  }
               }
            }
         }
         this._host.pOldAgenda[cyc] = this._host.pAgenda[cyc];
         if (this._host.pAgenda[cyc] == 1 && this._host.v > 0)
         {
            this._host.pGoalX[cyc] = this._host.pX[this._host.v];
            this._host.pGoalZ[cyc] = this._host.pZ[this._host.v];
            if (this._host.pPlatform[this._host.v] != this._host.pPlatform[cyc] || this._host.pGround[this._host.v] != this._host.pGround[cyc])
            {
               this._host.pFollow[cyc] = 1;
            }
            else
            {
               this._host.pFollow[cyc] = 15;
            }
            if (this._host.pAnger[cyc] <= 0)
            {
               if (this._host.pRole[cyc] == 3 || this._host.pTeam[this._host.v] == this._host.pTeam[cyc])
               {
                  this._host.pFollow[cyc] = 30;
               }
            }
            if (this._host.matchPromo > 0)
            {
               this._host.pFollow[cyc] = 30;
            }
            if (this._host.v == this._host.matchPlayer && this._host.gamTutorial > 0)
            {
               this._host.pFollow[cyc] = 30;
            }
            if (this._host.matchState > 0 && this._host.pRole[cyc] != 3 && this._host.pChaosTim[cyc] <= 0)
            {
               if (this._host.LegalMan(cyc) == 0 && this._host.pGround[this._host.v] == this._host.ringGround)
               {
                  this._host.pAgenda[cyc] = 0;
                  if (this._host.pGround[cyc] != this._host.ringGround)
                  {
                     this._host.pGoalX[cyc] = this._host.pX[this._host.v];
                     this._host.pGoalZ[cyc] = this._host.pZ[this._host.v];
                     this._host.pOldAgenda[cyc] = 0;
                  }
               }
            }
            if (this._host.matchState > 0 && this._host.matchCountOuts == 3)
            {
               if (this._host.pGround[cyc] == this._host.ringGround && this._host.pGround[this._host.v] != this._host.ringGround)
               {
                  this._host.pAgenda[cyc] = 0;
               }
            }
         }
         if (this._host.pAgenda[cyc] == 2)
         {
         }
         if (this._host.pAgenda[cyc] >= 11 && this._host.pAgenda[cyc] <= 18)
         {
            this._host.plat = this._host.pAgenda[cyc] - 10;
            this._host.pGoalX[cyc] = this._host.cornerX[this._host.plat];
            this._host.pGoalZ[cyc] = this._host.cornerZ[this._host.plat];
            if (this._host.pPlatform[cyc] >= 11 && this._host.pPlatform[cyc] <= 28)
            {
               this._host.pSatisfied[cyc] = 10;
            }
         }
         if (this._host.pAgenda[cyc] == 3)
         {
            this._host.v = this._host.pPickUp[cyc];
            if (this._host.v > 0 && this._host.v < 100)
            {
               this._host.pGoalX[cyc] = this._host.iX[this._host.v];
               this._host.pGoalZ[cyc] = this._host.iZ[this._host.v];
               if (this._host.iCarrier[this._host.v] > 0 || this._host.iStacked[this._host.v] > 0)
               {
                  this._host.pAgenda[cyc] = 0;
               }
               this._host.randy = this._host.Rnd(0, 100);
               if (this._host.matchCountOuts == 3)
               {
                  this._host.randy = 0;
               }
               if (this._host.randy <= 1 && this._host.pRole[cyc] == 1 || this._host.pRole[cyc] == 3)
               {
                  if (this._host.matchPreset != 27 && (this._host.matchRules > 0 || this._host.matchCountOuts == 3 || this._host.arenaCage > 0))
                  {
                     if (this._host.pGround[cyc] != this._host.iGround[this._host.v])
                     {
                        this._host.pAgenda[cyc] = 0;
                     }
                  }
               }
            }
         }
         if (this._host.pCarrying[cyc] > 0)
         {
            var carryingLadderInLadderMatch:Boolean = (this._host.matchPreset == 27 && this._host.pRole[cyc] == 1 && this._host.GetLadderAI() && this._host.GetLadderAI().isLadderItem(this._host.pCarrying[cyc]));
            if (!carryingLadderInLadderMatch)
            {
               this._host.chance = 100;
               if (this._host.pRole[cyc] == 3 && this._host.matchState > 0 && this._host.matchRules >= 2)
               {
                  if (this._host.pGround[cyc] == this._host.arenaGround || (this._host.matchPreset == 26 && this._host.pGround[cyc] == 25))
                  {
                     this._host.chance /= 4;
                  }
               }
               this._host.randy = this._host.Rnd(0, this._host.chance);
               if (this._host.randy <= 1)
               {
                  this._host.pPickUp[cyc] = -1;
               }
            }
            if (this._host.pAgenda[cyc] == 3)
            {
               this._host.pAgenda[cyc] = 0;
            }
         }
         if (this._host.pAgenda[cyc] == 4)
         {
            this._host.v = this._host.pPickUp[cyc] - 100;
            if (this._host.v > 0)
            {
               this._host.pGoalX[cyc] = this._host.weapX[this._host.v];
               this._host.pGoalZ[cyc] = this._host.weapZ[this._host.v];
               if (this._host.weapHolder[this._host.v] > 0 && this._host.pTeam[this._host.weapHolder[this._host.v]] == this._host.pTeam[cyc] && this._host.v != this._host.matchTrophy)
               {
                  this._host.pAgenda[cyc] = 0;
               }
               this._host.randy = this._host.Rnd(0, 100);
               if (this._host.matchCountOuts == 3)
               {
                  this._host.randy = 0;
               }
               if (this._host.randy <= 1 && this._host.pRole[cyc] == 1 || this._host.pRole[cyc] == 3)
               {
                  if (this._host.matchRules > 0 || this._host.matchCountOuts == 3 || this._host.arenaCage > 0)
                  {
                     if (this._host.pGround[cyc] == this._host.ringGround && this._host.weapGround[this._host.v] != this._host.ringGround)
                     {
                        this._host.pAgenda[cyc] = 0;
                     }
                  }
               }
            }
         }
         if (this._host.pHolding[cyc] > 0)
         {
            this._host.randy = this._host.Rnd(0, 1000);
            if (this._host.matchState > 0 && this._host.matchRules >= 2 && this._host.pCarrying[cyc] == 0)
            {
               if (this._host.randy <= 10 && this._host.pRole[cyc] == 3)
               {
                  if (this._host.pGround[cyc] == this._host.ringGround)
                  {
                     this._host.randy = 2;
                  }
                  else
                  {
                     this._host.randy = 0;
                  }
               }
               if (Boolean(this._host.LegalMan(cyc)) && this._host.pGround[cyc] == this._host.ringGround)
               {
                  this._host.randy = this._host.Rnd(-1, 2);
               }
            }
            if (this._host.randy <= 1)
            {
               this._host.pPickUp[cyc] = -1;
            }
            if (this._host.randy == 2)
            {
               this._host.pPickUp[cyc] = -2;
            }
            if (this._host.matchPromo > 0 || this._host.matchState == 0)
            {
               if (this._host.weapType[this._host.pHolding[cyc]] == 4 || this._host.weapType[this._host.pHolding[cyc]] == this._host.charProp[this._host.pChar[cyc]] || this._host.TitleHolder(this._host.pChar[cyc]) > 0)
               {
                  if (this._host.pCarrying[cyc] == 0 && this._host.pPickUp[cyc] < 0)
                  {
                     this._host.pPickUp[cyc] = 0;
                  }
               }
            }
            if (this._host.pAgenda[cyc] == 4)
            {
               this._host.pAgenda[cyc] = 0;
            }
         }
         this._host.v = this._host.pFoc[cyc];
         // Smart AI (All/Average+/Hard+/VeryHard+):
         // - Tag/Multi-man pin-save sprint
         // - Ref-aware DQ weapon drop for Heels
         // - Rope-break drag-to-center guidance when grappling a downed foe near ropes
         // - Count-out IQ & Anti-Special defense
         if (this._host.v > 0 && this._host.pControl[cyc] == 0 && this._host.pRole[cyc] == 1 && this._host.matchState > 0)
         {
            // #3 Tag/Multi-man: sprint immediately to break up opponent pins
            if (int(this._host.optLevel) >= 2 && this._host.pPinning[this._host.v] > 0 && this._host.pTeam[this._host.v] != this._host.pTeam[cyc])
            {
               this._host.pRun[cyc] = 1;
            }
            // #5 Ref-aware DQ cheating: drop weapon immediately if ref is awake in a DQ match
            if (int(this._host.optLevel) >= 3 && this._host.pHolding[cyc] > 0 && this._host.matchDQs > 0 && !this._host.GetSmartAI().canHeelCheatSafely(cyc))
            {
               this._host.DropWeapon(cyc, 0);
            }
            // #2 Rope-break IQ: if dragging/grappling a downed foe near the ropes, steer toward ring center (0, 0)
            if (this._host.matchCountOuts != 3 && this._host.pGrappling[cyc] == this._host.v && this._host.GetSmartAI().shouldDragAwayFromRopes(cyc, this._host.v))
            {
               this._host.pTX[cyc] = 0;
               this._host.pTZ[cyc] = 0;
            }
            // Royal Rumble / Battle Royal AI (matchCountOuts == 3): herd foes to ropes/corners, self-preserve when weak
            if (this._host.matchCountOuts == 3)
            {
               if (this._host.GetSmartAI().shouldRetreatToCenterInRumble(cyc))
               {
                  this._host.pTX[cyc] = 0;
                  this._host.pTZ[cyc] = 0;
               }
               else if (this._host.pGrappling[cyc] == this._host.v)
               {
                  // Herd grappled opponent toward nearest ring edge/corner for over-the-top elimination!
                  var edgeTarget:Number = (this._host.ringSize > 0 ? this._host.ringSize : 100) * 0.92;
                  this._host.pTX[cyc] = (this._host.pX[cyc] >= 0) ? edgeTarget : -edgeTarget;
                  this._host.pTZ[cyc] = (this._host.pZ[cyc] >= 0) ? edgeTarget : -edgeTarget;
               }
            }
            // Full Ladder Match AI (matchPreset == 27): deterministic priority state machine
            // Handles: Climb Alarm (preempts pins/holds/outside-ring), Carry-to-Center, Sneak Climb,
            // Clear Base, Safe Broken-Ladder Auto-Repair, and Single-Owner Claimed Ringside/In-Ring Fetch.
            if (this._host.matchPreset == 27 && this._host.GetLadderAI())
            {
               var ladAI:ILadderMatchAIService = this._host.GetLadderAI();
               var ladAct:int = ladAI.evaluateAction(cyc);
               if (ladAct == LadderMatchAIService.ACT_KEEP_CLIMBING)
               {
                  var climbPlat:int = int(this._host.pPlatform[cyc]) - 100;
                  var prizeW:int = ladAI.findSuspendedPrizeWeapon();
                  var trophyDist:Number = 9999;
                  if (prizeW > 0)
                  {
                     trophyDist = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.weapX[prizeW], this._host.weapZ[prizeW]);
                  }
                  var atLadderTop:Boolean = (this._host.pPlatform[cyc] > 100 && this._host.pPlatform[cyc] < 1000 &&
                     (this._host.pStep[cyc] >= 5 || this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 97 || this._host.pAnim[cyc] == 151));
                  if (atLadderTop && prizeW > 0)
                  {
                     if (ladAI.shouldClimbDownToReposition(cyc))
                     {
                        // Ladder is too far from the briefcase/belt (or grab failed) -> climb DOWN to reposition it!
                        if (climbPlat > 0 && climbPlat <= this._host.no_items)
                        {
                           this._host.pGoalX[cyc] = this._host.iX[climbPlat] - this._host.AdvanceX(this._host.pPlatformA[cyc], 25);
                           this._host.pGoalZ[cyc] = this._host.iZ[climbPlat] - this._host.AdvanceZ(this._host.pPlatformA[cyc], 25);
                        }
                        this._host.pTX[cyc] = this._host.pGoalX[cyc];
                        this._host.pTZ[cyc] = this._host.pGoalZ[cyc];
                        this._host.pAgenda[cyc] = 0;
                        this._host.pPickUp[cyc] = 0;
                     }
                     else
                     {
                        // Hold position at the top of the ladder, face the suspended prize, and grab it!
                        this._host.pGoalX[cyc] = this._host.pX[cyc];
                        this._host.pGoalZ[cyc] = this._host.pZ[cyc];
                        this._host.pTX[cyc] = this._host.pX[cyc];
                        this._host.pTZ[cyc] = this._host.pZ[cyc];
                        this._host.pTA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.weapX[prizeW], this._host.weapZ[prizeW]);
                        this._host.pAgenda[cyc] = 0;
                        this._host.pAttack[cyc] = 0;
                        this._host.pGrapple[cyc] = 0;
                        this._host.pPickUp[cyc] = 100 + prizeW;
                        if (this._host.pHolding[cyc] == 0 && this._host.pAnim[cyc] != 150 && this._host.pAnim[cyc] != 151)
                        {
                           this._host.ChangeAnim(cyc, 151);
                           this._host.pTravel[cyc] = 1;
                        }
                     }
                  }
                  else
                  {
                     // Still climbing up: keep pGoalX/pGoalZ strictly IN FRONT of the climber along pPlatformA
                     // so AnimationService NEVER reverses them down the ladder!
                     if (climbPlat > 0 && climbPlat <= this._host.no_items)
                     {
                        this._host.pGoalX[cyc] = this._host.iX[climbPlat] + this._host.AdvanceX(this._host.pPlatformA[cyc], 15);
                        this._host.pGoalZ[cyc] = this._host.iZ[climbPlat] + this._host.AdvanceZ(this._host.pPlatformA[cyc], 15);
                     }
                     else
                     {
                        this._host.pGoalX[cyc] = 0;
                        this._host.pGoalZ[cyc] = 0;
                     }
                     this._host.pTX[cyc] = this._host.pGoalX[cyc];
                     this._host.pTZ[cyc] = this._host.pGoalZ[cyc];
                     this._host.pAgenda[cyc] = 0;
                     if (prizeW > 0)
                     {
                        this._host.pPickUp[cyc] = 100 + prizeW;
                     }
                  }
               }
               else if (ladAct == LadderMatchAIService.ACT_CLIMB_ALARM_INTERCEPT)
               {
                  // Arena-Wide Climb Alarm: break pins, lockups, submissions, or sprint in from ringside!
                  if (ladAI.shouldPreemptCurrentLock(cyc))
                  {
                     if (this._host.pPinning[cyc] > 0)
                     {
                        var pinnedVic:int = int(this._host.pPinning[cyc]);
                        this._host.pPinning[cyc] = 0;
                        if (pinnedVic > 0)
                        {
                           this._host.pPinner[pinnedVic] = 0;
                           this._host.ChangeAnim(pinnedVic, 90);
                        }
                        this._host.ChangeAnim(cyc, 0);
                     }
                     else if (this._host.pGrappling[cyc] > 0)
                     {
                        var heldVic:int = int(this._host.pGrappling[cyc]);
                        var wasGroundOrSub:Boolean = (this._host.pAnim[cyc] >= 300 || (heldVic > 0 && this._host.pStretched[heldVic] != 0));
                        this._host.pGrappling[cyc] = 0;
                        if (heldVic > 0)
                        {
                           this._host.pGrappler[heldVic] = 0;
                           this._host.pStretched[heldVic] = 0;
                           this._host.pTravel[heldVic] = 0;
                           // Always transition victim to a safe standalone anim (90 lying or 0 standing),
                           // NEVER a stale paired pReleaseAnim that dereferences pGrappler[v] == 0!
                           this._host.ChangeAnim(heldVic, wasGroundOrSub ? 90 : 0);
                        }
                        this._host.pTravel[cyc] = 0;
                        this._host.ChangeAnim(cyc, 0);
                     }
                  }
                  if (this._host.pCarrying[cyc] > 0)
                  {
                     this._host.pPickUp[cyc] = -1;
                  }
                  var climber:int = ladAI.getTargetClimber(cyc);
                  if (climber > 0)
                  {
                     this._host.pFoc[cyc] = climber;
                     this._host.v = climber;
                     this._host.pAgenda[cyc] = 1;
                     this._host.pRun[cyc] = 1;
                     if (Math.abs(this._host.pGround[cyc] - this._host.ringGround) >= 1.5)
                     {
                        // Outside the ring -> sprint straight back into the ring!
                        this._host.pGoalX[cyc] = 0;
                        this._host.pGoalZ[cyc] = 0;
                        this._host.pTX[cyc] = 0;
                        this._host.pTZ[cyc] = 0;
                     }
                     else
                     {
                        this._host.pGoalX[cyc] = this._host.pX[climber];
                        this._host.pGoalZ[cyc] = this._host.pZ[climber];
                        this._host.pTX[cyc] = this._host.pX[climber];
                        this._host.pTZ[cyc] = this._host.pZ[climber];
                     }
                  }
               }
               else if (ladAct == LadderMatchAIService.ACT_CARRY_TO_CENTER)
               {
                  // Deliberately steer carried ladder into ring center (0,0) and set it upright!
                  // If stuck (e.g. blocked by ropes/apron), drop it temporarily instead of looping forever!
                  this._host.pAgenda[cyc] = 0;
                  this._host.pGoalX[cyc] = 0;
                  this._host.pGoalZ[cyc] = 0;
                  this._host.pTX[cyc] = 0;
                  this._host.pTZ[cyc] = 0;
                  if (ladAI.shouldDropCarriedLadderAtCenter(cyc) || ladAI.shouldAbandonCarriedLadder(cyc))
                  {
                     this._host.pPickUp[cyc] = -1;
                  }
                  else
                  {
                     this._host.pPickUp[cyc] = 0;
                  }
               }
               else if (ladAct == LadderMatchAIService.ACT_SNEAK_CLIMB)
               {
                  // Rivals are stunned, outside, or distracted fighting -> rush centered ladder & mount!
                  var cenLad:int = ladAI.getCenteredLadder();
                  if (cenLad > 0)
                  {
                     this._host.pAgenda[cyc] = 0;
                     this._host.pPickUp[cyc] = 0;
                     this._host.pGoalX[cyc] = this._host.iX[cenLad];
                     this._host.pGoalZ[cyc] = this._host.iZ[cenLad];
                     this._host.pTX[cyc] = this._host.iX[cenLad];
                     this._host.pTZ[cyc] = this._host.iZ[cenLad];
                     this._host.pRun[cyc] = 1;
                     if (Math.abs(this._host.pGround[cyc] - this._host.ringGround) < 1.5 && this._host.pPlatform[cyc] <= 8 && this._host.pCarrying[cyc] == 0)
                     {
                        var distCen:Number = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.iX[cenLad], this._host.iZ[cenLad]);
                        if (distCen < 26 && (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10 || this._host.pAnim[cyc] == 11))
                        {
                           this._host.MountItem(cyc, cenLad);
                        }
                     }
                  }
               }
               else if (ladAct == LadderMatchAIService.ACT_CLEAR_BASE)
               {
                  // Fight off standing rivals near the ladder base before climbing!
                  var baseThreat:int = ladAI.getBaseThreat(cyc);
                  if (baseThreat > 0)
                  {
                     this._host.pFoc[cyc] = baseThreat;
                     this._host.v = baseThreat;
                     this._host.pAgenda[cyc] = 1;
                  }
               }
               else if (ladAct == LadderMatchAIService.ACT_REPAIR_LADDER)
               {
                  // Safely walk over to a broken in-ring ladder and fix it back upright!
                  var repLad:int = ladAI.getClaimedLadder(cyc);
                  if (repLad > 0)
                  {
                     this._host.pAgenda[cyc] = 0;
                     this._host.pGoalX[cyc] = this._host.iX[repLad];
                     this._host.pGoalZ[cyc] = this._host.iZ[repLad];
                     this._host.pTX[cyc] = this._host.iX[repLad];
                     this._host.pTZ[cyc] = this._host.iZ[repLad];
                     this._host.pRun[cyc] = 1;
                     if (Math.abs(this._host.pGround[cyc] - this._host.iGround[repLad]) < 2)
                     {
                        var distRep:Number = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.iX[repLad], this._host.iZ[repLad]);
                        if (distRep < 30 && (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10 || this._host.pAnim[cyc] == 11))
                        {
                           ladAI.repairLadder(repLad);
                           this._host.ChangeAnim(cyc, 143);
                           this._host.MeasureItem(repLad);
                           this._host.ProduceSound(this._host.iSound[this._host.iType[repLad]], this._host.iX[repLad], this._host.iZ[repLad], 0.7);
                           this._host.RockItem(repLad, 0, 0);
                        }
                     }
                  }
               }
               else if (ladAct == LadderMatchAIService.ACT_FETCH_LADDER)
               {
                  // Optional high-spot exception: if a rival is lying stunned right next to an off-center ladder,
                  // climb it to dive onto them instead of moving it!
                  var diveLad:int = ladAI.getDiveTargetLadder(cyc);
                  if (diveLad > 0 && Math.abs(this._host.pGround[cyc] - this._host.ringGround) < 1.5 && this._host.pPlatform[cyc] <= 8 && this._host.pCarrying[cyc] == 0)
                  {
                     this._host.pAgenda[cyc] = 0;
                     this._host.pPickUp[cyc] = 0;
                     this._host.pGoalX[cyc] = this._host.iX[diveLad];
                     this._host.pGoalZ[cyc] = this._host.iZ[diveLad];
                     this._host.pTX[cyc] = this._host.iX[diveLad];
                     this._host.pTZ[cyc] = this._host.iZ[diveLad];
                     this._host.pRun[cyc] = 1;
                     if (this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.iX[diveLad], this._host.iZ[diveLad]) < 26 &&
                        (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10 || this._host.pAnim[cyc] == 11))
                     {
                        this._host.MountItem(cyc, diveLad);
                     }
                  }
                  else
                  {
                     // Go fetch claimed off-center or ringside ladder and bring it to the ring center!
                     var fetchLad:int = ladAI.getClaimedLadder(cyc);
                     if (fetchLad > 0)
                     {
                        this._host.pAgenda[cyc] = 3;
                        this._host.pPickUp[cyc] = fetchLad;
                        this._host.pGoalX[cyc] = this._host.iX[fetchLad];
                        this._host.pGoalZ[cyc] = this._host.iZ[fetchLad];
                        this._host.pTX[cyc] = this._host.iX[fetchLad];
                        this._host.pTZ[cyc] = this._host.iZ[fetchLad];
                        this._host.pRun[cyc] = 1;
                        if (Math.abs(this._host.pGround[cyc] - this._host.iGround[fetchLad]) < 2 && this._host.pCarrying[cyc] == 0)
                        {
                           // Only trigger pickup anim 140 when genuinely inside the item's pickup box AND off retry cooldown
                           // (prevents infinite bending-over loop when ropes block the ladder!)
                           if (this._host.InsideItem(fetchLad, this._host.pX[cyc], this._host.pZ[cyc], 5) &&
                              ladAI.canAttemptPickup(cyc, fetchLad) &&
                              (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10 || this._host.pAnim[cyc] == 11))
                           {
                              ladAI.recordPickupAttempt(cyc, fetchLad);
                              this._host.ChangeAnim(cyc, 140);
                           }
                        }
                     }
                  }
               }
            }
            // #4 Anti-Special defense: back off/block while opponent's Special bar is active (unless urgent Ladder Match action)
            if (this._host.matchPreset != 27 && this._host.GetSmartAI().shouldPlayDefensivelyAgainstSpecial(cyc, this._host.v))
            {
               this._host.pRun[cyc] = 0;
            }
            // #6 Stamina breather on Very Hard / Legendary: avoid sprinting when gassed (unless urgent Ladder Match action)
            if (this._host.matchPreset != 27 && this._host.GetSmartAI().shouldTakeStaminaBreather(cyc))
            {
               this._host.pRun[cyc] = 0;
            }
            // Legendary-tier (optLevel >= 6) agile side-step / dodge / mid-air counter vs running or flying attacks
            var dodgeChance:Number = this._host.GetSmartAI().getLegendaryDodgeChance(cyc, this._host.v);
            if (dodgeChance > 0 && this._host.pAnim[cyc] < 50 && this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]) < 65)
            {
               if (Math.random() < dodgeChance * 0.35)
               {
                  if (this._host.pAnim[this._host.v] >= 1300 && this._host.pAnim[this._host.v] < 1400 && Math.random() < 0.55)
                  {
                     // Time an active mid-air counter (Big Attack or Grapple)
                     if (Math.random() < 0.5)
                     {
                        this._host.pAttack[cyc] = 2;
                     }
                     else
                     {
                        this._host.pGrapple[cyc] = this._host.v;
                     }
                  }
                  else
                  {
                     // Agile side-step perpendicular to incoming runner/flyer
                     this._host.pTravelA[cyc] = this._host.pA[this._host.v] + (Math.random() < 0.5 ? 90 : -90);
                     this._host.pTravel[cyc] = 4.5;
                     this._host.ChangeAnim(cyc, 11);
                  }
               }
            }
            // Ground-crawling leg takedown for AI (ALL difficulties)
            if (this._host.GetSmartAI().canPerformGroundLegTakedown(cyc, this._host.v) && Math.random() < 0.12)
            {
               this._host.pGrapple[cyc] = this._host.v;
            }
         }
         // Legendary-tier (optLevel >= 6) adversarial pre-commit feint to bait reversal mashing
         if (this._host.v > 0 && this._host.GetImmuneAI().isEnabled() && this._host.pControl[cyc] == 0 && this._host.pControl[this._host.v] > 0)
         {
            if (this._host.pAnim[cyc] >= 1001 && this._host.pAnim[cyc] <= 1049 && this._host.pAnimTim[cyc] >= 2 && this._host.pAnimTim[cyc] <= 4)
            {
               if (this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]) < 35)
               {
                  if (Math.random() < this._host.GetImmuneAI().getFeintProbability(cyc, this._host.v) * 0.25)
                  {
                     this._host.ChangeAnim(cyc, 0);
                     this._host.pGrapple[cyc] = this._host.v;
                  }
               }
            }
         }
         if (this._host.v > 0 && this._host.pPickUp[cyc] >= 0 && this._host.gamTutorial == 0)
         {
            this._host.viable = this._host.AttackViable(this._host.v);
            if (this._host.viable > 0)
            {
               intensity = 25;
               if (this._host.pControl[this._host.v] > 0)
               {
                  if (this._host.optLevel == 0)
                  {
                     intensity = 200;
                  }
                  if (this._host.optLevel == 1)
                  {
                     intensity = 100;
                  }
                  if (this._host.optLevel == 2)
                  {
                     intensity = 50;
                  }
                  if (this._host.optLevel == 3)
                  {
                     intensity = 25;
                  }
                  if (this._host.optLevel >= 4)
                  {
                     intensity = 10;
                  }
                  if (this._host.matchRated > 0 && intensity > 50)
                  {
                     intensity = 50;
                  }
                  if (this._host.gamMode > 0 && this._host.gamSchedule[this._host.gamDate] == 4 && intensity > 10)
                  {
                     intensity = 10;
                  }
               }
               if (this._host.pAnger[cyc] <= 0)
               {
                  if (this._host.viable > 1 && this._host.pGrappling[this._host.v] == 0 && this._host.pPinning[this._host.v] == 0)
                  {
                     intensity *= 2;
                     if (this._host.pDT[this._host.v] <= 0)
                     {
                        intensity *= 2;
                     }
                  }
                  if (this._host.pOutCount[cyc] > 5)
                  {
                     intensity *= 2;
                  }
                  if (this._host.pOutCount[cyc] >= 8)
                  {
                     intensity += 1000;
                  }
                  if (this._host.pTaunt[cyc] > 0)
                  {
                     intensity += 1000;
                  }
                  if (this._host.LegalMan(cyc) == 0 && this._host.pChaosTim[cyc] <= 0)
                  {
                     intensity += 1000;
                  }
                  if (this._host.LegalMan(this._host.v) == 0 && this._host.pChaosTim[this._host.v] <= 0)
                  {
                     intensity += 1000;
                  }
                  if (this._host.matchState <= 0)
                  {
                     intensity += 1000;
                  }
                  if (this._host.pPlatform[this._host.v] > 10 && this._host.pPlatform[cyc] != this._host.pPlatform[this._host.v] || this._host.pGround[cyc] != this._host.pGround[this._host.v])
                  {
                     intensity *= 2;
                  }
                  if (this._host.pAnim[cyc] == 47)
                  {
                     intensity += 1000;
                  }
                  if (this._host.arenaCage > 0 && this._host.matchCountOuts == 4 && this._host.matchState > 0 && this._host.pAgenda[cyc] == 0 && this._host.viable > 1)
                  {
                     if (this._host.LegalMan(cyc))
                     {
                        intensity += 1000;
                     }
                  }
                  if (this._host.pAgenda[cyc] >= 11 && this._host.pAgenda[cyc] <= 18 && this._host.pPlatform[cyc] <= 8)
                  {
                     intensity *= 2;
                  }
               }
               if (this._host.matchPreset == 27 && this._host.matchState > 0 && this._host.pAgenda[cyc] == 0 && this._host.viable > 1)
               {
                  if (this._host.LegalMan(cyc))
                  {
                     intensity += 1000;
                  }
               }
               if (this._host.pAgenda[cyc] >= 11 && this._host.pAgenda[cyc] <= 18 && this._host.pPlatform[cyc] <= 8)
               {
                  intensity *= 2;
               }
               if (this._host.arenaCage > 0)
               {
                  if (this._host.CageDivide(cyc, this._host.v))
                  {
                     intensity += 1000;
                  }
                  if (this._host.pPlatform[cyc] >= 31 && this._host.pPlatform[cyc] <= 38)
                  {
                     intensity += 1000;
                  }
                  if (this._host.pPlatform[cyc] >= 51 && this._host.pPlatform[cyc] <= 58)
                  {
                     intensity += 1000;
                  }
                  if (this._host.matchCountOuts == 4 && this._host.matchState > 0 && Boolean(this._host.LegalMan(cyc)))
                  {
                     if (this._host.pPlatform[cyc] >= 31 && this._host.pPlatform[cyc] <= 58)
                     {
                        intensity *= 100;
                     }
                  }
               }
               if (this._host.matchTrophy > 0 && this._host.pPlatform[cyc] > 100 && this._host.pPlatform[cyc] < 1000)
               {
                  // Never dive off a centered ladder onto opponents when the prize is right overhead!
                  var goalDistDive:Number = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.weapX[this._host.matchTrophy], this._host.weapZ[this._host.matchTrophy]);
                  if (goalDistDive < 42)
                  {
                     intensity += 100000;
                  }
               }
               if (this._host.matchPreset == 28)
               {
                  if (this._host.pPlatform[cyc] > 100 && this._host.pPlatform[cyc] < 1000)
                  {
                     intensity += 1000;
                  }
                  if (this._host.pAnim[cyc] == 301)
                  {
                     intensity += 1000;
                  }
                  if (this._host.pAnim[cyc] == 201)
                  {
                     intensity += 1000;
                  }
               }
               this._host.randy = int(Math.random() * intensity);
               if (this._host.randy <= 10)
               {
                  this._host.range = this._host.Rnd(15, 25) * this._host.pScale[cyc];
                  if (this._host.Rnd(0, 10) == 0 && this._host.pAnim[cyc] != 96)
                  {
                     this._host.range += 5;
                  }
                  if (this._host.pAnim[cyc] >= 10 && this._host.pAnim[cyc] <= 11 && this._host.pRunUp[cyc] > 0)
                  {
                     this._host.range *= 2;
                  }
                  if (this._host.pAnim[this._host.v] >= 10 && this._host.pAnim[this._host.v] <= 11 && this._host.pRunUp[this._host.v] > 0)
                  {
                     if (this._host.Facing(this._host.v, this._host.pX[cyc], this._host.pZ[cyc], 90) > 0)
                     {
                        this._host.range *= 2;
                     }
                     else
                     {
                        this._host.range /= 2;
                     }
                  }
                  this._host.blocked = 0;
                  if (this._host.pPlatform[cyc] >= 1 && this._host.pPlatform[cyc] <= 8)
                  {
                     if ((this._host.EntryBlock(cyc) == 0 || this._host.pGround[this._host.v] == this._host.arenaGround) && this._host.Rnd(0, 10) == 0)
                     {
                        this._host.range = this._host.Rnd(this._host.pStat[cyc][4] / 3, this._host.pStat[cyc][4] * 0.75);
                     }
                  }
                  if (this._host.pPlatform[cyc] >= 11)
                  {
                     this._host.range = this._host.pStat[cyc][4] / 2 + (this._host.pY[cyc] - this._host.pGround[this._host.v]);
                     this._host.range = this._host.Rnd(this._host.range / 2, this._host.range);
                  }
                  this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
                  if (this._host.distance < this._host.range)
                  {
                     if (this._host.pY[cyc] > this._host.pY[this._host.v] - 35 * this._host.pScale[cyc] && this._host.pY[cyc] < this._host.pY[this._host.v] + 20 * this._host.pScale[this._host.v] || this._host.pPlatform[cyc] >= 11)
                     {
                        if (this._host.pAnim[cyc] == 93 || this._host.pAnim[cyc] == 94)
                        {
                           this._host.dir = -1;
                        }
                        else
                        {
                           this._host.dir = 1;
                        }
                        if (this._host.Facing(cyc, this._host.pX[this._host.v], this._host.pZ[this._host.v], 90) == this._host.dir || this._host.dir > 0 || this._host.pPlatform[cyc] > 0)
                        {
                           if (this._host.AttackSensible(cyc, this._host.v))
                           {
                              rapid = 1;
                              if (this._host.range > 30 || this._host.viable != 1 || this._host.pPlatform[this._host.v] >= 11)
                              {
                                 rapid = -1;
                              }
                              if (rapid > 0)
                              {
                                 if (this._host.randy <= 4)
                                 {
                                    this._host.pAttack[cyc] = 1;
                                 }
                                 if (this._host.randy >= 5 && this._host.randy <= 6)
                                 {
                                    this._host.pAttack[cyc] = 2;
                                 }
                                 if (this._host.randy == 7 && this._host.dir > 0 && this._host.pRole[cyc] != 3)
                                 {
                                    this._host.pAttack[cyc] = 3;
                                 }
                                 if (this._host.randy >= 8 && this._host.randy <= 10 && this._host.dir > 0 && this._host.matchFists == 0 && this._host.pGrappling[this._host.v] == 0 && this._host.pGrappler[this._host.v] == 0)
                                 {
                                    this._host.pGrapple[cyc] = this._host.v;
                                 }
                              }
                              else
                              {
                                 if (this._host.randy <= 1)
                                 {
                                    this._host.pAttack[cyc] = 1;
                                 }
                                 if (this._host.randy >= 2 && this._host.randy <= 3)
                                 {
                                    this._host.pAttack[cyc] = 2;
                                 }
                                 if (this._host.randy >= 4 && this._host.randy <= 6 && this._host.dir > 0 && this._host.pRole[cyc] != 3)
                                 {
                                    this._host.pAttack[cyc] = 3;
                                 }
                                 if (this._host.randy >= 7 && this._host.randy <= 10 && this._host.dir > 0 && this._host.matchFists == 0 && this._host.pGrappling[this._host.v] == 0 && this._host.pGrappler[this._host.v] == 0)
                                 {
                                    this._host.pGrapple[cyc] = this._host.v;
                                 }
                              }
                              // Royal Rumble rope-elimination bias: near ropes/corners, prioritize throws/suplexes/big clotheslines out
                              if (this._host.pControl[cyc] == 0 && this._host.GetSmartAI().shouldPrioritizeRopeElimination(cyc, this._host.v))
                              {
                                 if (this._host.matchFists == 0 && this._host.pGrappling[this._host.v] == 0 && this._host.pGrappler[this._host.v] == 0 && Math.random() < 0.65)
                                 {
                                    this._host.pAttack[cyc] = 0;
                                    this._host.pGrapple[cyc] = this._host.v;
                                 }
                                 else
                                 {
                                    this._host.pAttack[cyc] = 3;
                                 }
                              }
                              // Signature Milestone AI: immediately go for Signature Grapple or Signature Attack when ready!
                              if (this._host.pControl[cyc] == 0 && this._host.pRole[cyc] == 1 && this._host.GetSignatureFinisher().isSignatureReady(cyc))
                              {
                                 var aiSigType:int = this._host.GetSignatureFinisher().getSignatureType(this._host.pChar[cyc]);
                                 if (aiSigType == 0 && this._host.matchFists == 0 && this._host.pGrappling[this._host.v] == 0 && this._host.pGrappler[this._host.v] == 0)
                                 {
                                    this._host.pAttack[cyc] = 0;
                                    this._host.pGrapple[cyc] = this._host.v;
                                 }
                                 else if (aiSigType == 1)
                                 {
                                    this._host.pAttack[cyc] = 3;
                                 }
                              }
                              // #1 Wrestling Style Personalities (Average+ / optLevel >= 2) & #4 Finisher Setup (Hard+)
                              if (int(this._host.optLevel) >= 2 && this._host.pControl[cyc] == 0 && this._host.pRole[cyc] == 1)
                              {
                                 var style:int = this._host.GetSmartAI().getStyleArchetype(cyc);
                                 if (this._host.GetSmartAI().shouldSetupFinisher(cyc, this._host.v) && this._host.matchFists == 0 && this._host.pGrappling[this._host.v] == 0 && this._host.pGrappler[this._host.v] == 0)
                                 {
                                    // Finisher setup: prioritize grapple/finisher over random jabs
                                    if (Math.random() < 0.70)
                                    {
                                       this._host.pAttack[cyc] = 0;
                                       this._host.pGrapple[cyc] = this._host.v;
                                    }
                                 }
                                 else if (style == 2 && Math.random() < 0.35)
                                 {
                                    // Powerhouse: favor heavy strikes or power grapples
                                    if (this._host.matchFists == 0 && this._host.pGrappling[this._host.v] == 0 && this._host.pGrappler[this._host.v] == 0 && Math.random() < 0.60)
                                    {
                                       this._host.pAttack[cyc] = 0;
                                       this._host.pGrapple[cyc] = this._host.v;
                                    }
                                    else
                                    {
                                       this._host.pAttack[cyc] = 3;
                                    }
                                 }
                                 else if (style == 3 && this._host.matchFists == 0 && this._host.pGrappling[this._host.v] == 0 && this._host.pGrappler[this._host.v] == 0 && Math.random() < 0.40)
                                 {
                                    // Technician: favor technical grapples & submissions
                                    this._host.pAttack[cyc] = 0;
                                    this._host.pGrapple[cyc] = this._host.v;
                                 }
                              }
                              // Legendary-tier (optLevel >= 6) body-part-aware limb targeting (amplified for Heels & Feuds)
                              if (this._host.GetImmuneAI().isEnabled() && this._host.pControl[cyc] == 0)
                              {
                                 var tgtZone:int = this._host.GetImmuneAI().chooseTargetLimb(cyc, this._host.v);
                                 if (tgtZone >= 0 && Math.random() < this._host.GetImmuneAI().getLimbTargetingAggression(cyc, this._host.v))
                                 {
                                    if (tgtZone == 4 || tgtZone == 5)
                                    {
                                       if (this._host.matchFists == 0 && this._host.pGrappling[this._host.v] == 0 && this._host.pGrappler[this._host.v] == 0 && Math.random() < 0.55)
                                       {
                                          this._host.pAttack[cyc] = 0;
                                          this._host.pGrapple[cyc] = this._host.v;
                                       }
                                       else
                                       {
                                          this._host.pAttack[cyc] = 2;
                                       }
                                    }
                                    else if (tgtZone == 0)
                                    {
                                       this._host.pAttack[cyc] = (Math.random() < 0.65) ? 1 : 3;
                                    }
                                    else
                                    {
                                       if (this._host.matchFists == 0 && this._host.pGrappling[this._host.v] == 0 && this._host.pGrappler[this._host.v] == 0)
                                       {
                                          this._host.pAttack[cyc] = 0;
                                          this._host.pGrapple[cyc] = this._host.v;
                                       }
                                    }
                                 }
                              }
                              if (this._host.matchCountOuts == 3 && this._host.pGround[cyc] == this._host.ringGround)
                              {
                                 if (this._host.pPlatform[this._host.v] >= 1 && this._host.pPlatform[this._host.v] <= 8 && this._host.pPlatform[cyc] == 0)
                                 {
                                    this._host.pGrapple[cyc] = 0;
                                 }
                              }
                           }
                        }
                     }
                  }
               }
               this._host.chance = 1000;
               if (this._host.pRun[this._host.v] > 0)
               {
                  this._host.chance /= 2;
               }
               this._host.randy = int(Math.random() * this._host.chance);
               if (this._host.randy <= 1 && this._host.pPlatform[cyc] == 0)
               {
                  if (this._host.LegalMan(cyc) || this._host.pRole[cyc] == 3 || this._host.pChaosTim[cyc] > 0)
                  {
                     if (this._host.AttackViable(this._host.v) == 1)
                     {
                        this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
                        if (this._host.distance < 30)
                        {
                           this._host.pDashState[cyc] = -1000;
                           this._host.pDashState[cyc] -= this._host.pA[cyc] + this._host.Rnd(90, 270);
                           this._host.pDashTim[cyc] = 5;
                        }
                        if (this._host.randy == 0 && this._host.distance >= 30 && this._host.distance < 50 && this._host.pRole[cyc] != 3)
                        {
                           this._host.pDashState[cyc] = -1000;
                           this._host.pDashState[cyc] -= this._host.pA[cyc];
                           this._host.pDashTim[cyc] = 5;
                        }
                     }
                  }
               }
               if (this._host.matchState > 0 && this._host.matchPins > 0 && this._host.viable >= 3 && this._host.pDT[this._host.v] > 100 && this._host.pPinning[cyc] == 0 && this._host.pPinner[this._host.v] == 0)
               {
                  this._host.chance = 500 - this._host.pDT[this._host.v] + this._host.pHealth[this._host.v] / 100;
                  this._host.randy = int(Math.random() * this._host.chance);
                  if (this._host.randy <= 5)
                  {
                     if (this._host.PinViable(cyc, this._host.v))
                     {
                        this._host.pPin[cyc] = this._host.v;
                        this._host.pAttack[cyc] = 0;
                        this._host.pGrapple[cyc] = 0;
                     }
                  }
               }
            }
         }
         if (this._host.ringShape > 0 && this._host.matchState > 0 && this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
         {
            if (this._host.pOutCount[cyc] > 5 && this._host.pGround[cyc] == this._host.arenaGround)
            {
               while (this._host.InsideRing(this._host.pGoalX[cyc], this._host.pGoalZ[cyc], 0) == 0)
               {
                  this._host.range = 60 * this._host.ringSize;
                  this._host.pGoalX[cyc] = this._host.Rnd(-this._host.range, this._host.range);
                  this._host.pGoalZ[cyc] = this._host.Rnd(-this._host.range, this._host.range);
                  if (this._host.ringShape == 4)
                  {
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        this._host.pGoalX[cyc] -= 77 * this._host.ringSize;
                     }
                     else
                     {
                        this._host.pGoalX[cyc] += 77 * this._host.ringSize;
                     }
                  }
                  if (this._host.pRun[cyc] == 0 && this._host.Rnd(0, 1) == 0)
                  {
                     this._host.pRun[cyc] = this._host.Rnd(10, 50);
                  }
                  this._host.pAgenda[cyc] = 0;
               }
            }
         }
         if (this._host.matchState > 0 && this._host.matchTeams == 2)
         {
            if (this._host.pRole[cyc] == 1 && cyc != this._host.teamLegal[this._host.pTeam[cyc]] && this._host.pEliminated[cyc] == 0)
            {
               if (this._host.TagViable(cyc) == this._host.pTeam[cyc])
               {
                  if (this._host.pChaosTim[cyc] > 0)
                  {
                     if (this._host.Rnd(0, 100) <= 1)
                     {
                        this._host.pAgenda[cyc] = 1;
                     }
                  }
                  else
                  {
                     this._host.pGoalX[cyc] = this._host.pX[cyc];
                     this._host.pGoalZ[cyc] = this._host.pZ[cyc];
                     this._host.pAgenda[cyc] = 0;
                     this._host.pOldAgenda[cyc] = 0;
                  }
               }
            }
         }
         if (this._host.pGround[cyc] == this._host.arenaGround || (this._host.matchPreset == 26 && this._host.pGround[cyc] == 25))
         {
            if (this._host.EntryBlock(cyc) > 0)
            {
               if (this._host.InsideRing(this._host.pGoalX[cyc], this._host.pGoalZ[cyc], -23))
               {
                  trace("Giving up on unattainable goal");
                  this._host.pGoalX[cyc] = this._host.pX[cyc];
                  this._host.pGoalZ[cyc] = this._host.pZ[cyc];
                  this._host.pAgenda[cyc] = 0;
                  this._host.pOldAgenda[cyc] = 0;
               }
            }
         }
         this._host.pTX[cyc] = this._host.pGoalX[cyc];
         this._host.pTZ[cyc] = this._host.pGoalZ[cyc];
         if (this._host.ringShape > 0 && this._host.EntryBlock(cyc) > 0)
         {
            if (this._host.pGround[cyc] == this._host.arenaGround || (this._host.matchPreset == 26 && this._host.pGround[cyc] == 25) || this._host.pPlatform[cyc] >= 1 && this._host.pPlatform[cyc] <= 28)
            {
               this._host.nearest = this._host.NearestCorner(this._host.pX[cyc], this._host.pZ[cyc]);
               this._host.mag = 1.22;
               if (this._host.ringShape == 4)
               {
                  this._host.nearest = this._host.TranslateDoubleCorner(this._host.nearest);
               }
               changeX = 0;
               changeZ = 0;
               if (this._host.pX[cyc] > this._host.cornerX[this._host.nearest] * this._host.mag && this._host.pGoalX[cyc] < this._host.cornerX[this._host.nearest] * this._host.mag || this._host.pX[cyc] < this._host.cornerX[this._host.nearest] * this._host.mag && this._host.pGoalX[cyc] > this._host.cornerX[this._host.nearest] * this._host.mag)
               {
                  changeZ = 1;
               }
               if (this._host.pZ[cyc] > this._host.cornerZ[this._host.nearest] * this._host.mag && this._host.pGoalZ[cyc] < this._host.cornerZ[this._host.nearest] * this._host.mag || this._host.pZ[cyc] < this._host.cornerZ[this._host.nearest] * this._host.mag && this._host.pGoalZ[cyc] > this._host.cornerZ[this._host.nearest] * this._host.mag)
               {
                  changeX = 1;
               }
               if (this._host.no_ropes > 0)
               {
                  if (this._host.pX[cyc] > this._host.cornerX[this._host.nearest] && this._host.pGoalX[cyc] < this._host.cornerX[this._host.nearest] || this._host.pX[cyc] < this._host.cornerX[this._host.nearest] && this._host.pGoalX[cyc] > this._host.cornerX[this._host.nearest])
                  {
                     changeZ = 1;
                  }
                  if (this._host.pZ[cyc] > this._host.cornerZ[this._host.nearest] && this._host.pGoalZ[cyc] < this._host.cornerZ[this._host.nearest] || this._host.pZ[cyc] < this._host.cornerZ[this._host.nearest] && this._host.pGoalZ[cyc] > this._host.cornerZ[this._host.nearest])
                  {
                     changeX = 1;
                  }
                  if (this._host.pPlatform[cyc] == 10 + this._host.nearest || this._host.pPlatform[cyc] == 20 + this._host.nearest)
                  {
                     changeX = 1;
                     changeZ = 1;
                  }
               }
               if (changeX != 0 || changeZ != 0)
               {
                  if (this._host.InsideRing(this._host.pGoalX[cyc], this._host.pGoalZ[cyc], -23) == 0)
                  {
                     if (this._host.ringShape == 4)
                     {
                        this._host.corner = this._host.nearest;
                     }
                     else if (this._host.pGround[cyc] == this._host.ringGround || this._host.pPlatform[cyc] == 10 + this._host.nearest || this._host.pPlatform[cyc] == 20 + this._host.nearest)
                     {
                        this._host.corner = this._host.NearestOfCorners(this._host.nearest - 1, this._host.nearest + 1, 0, this._host.pGoalX[cyc], this._host.pGoalZ[cyc]);
                     }
                     else if (this._host.pCheckpoint[cyc] == 0)
                     {
                        this._host.corner = this._host.nearest;
                     }
                     else
                     {
                        this._host.corner = this._host.NearestOfCorners(this._host.nearest - 1, this._host.nearest + 1, this._host.nearest, this._host.pGoalX[cyc], this._host.pGoalZ[cyc]);
                     }
                     if (this._host.corner != this._host.pCheckpoint[cyc])
                     {
                        if (this._host.arenaCage > 0 && this._host.pGround[cyc] == this._host.ringGround)
                        {
                           this._host.mag = 1.08;
                        }
                        else
                        {
                           this._host.mag = 1.35;
                        }
                        this._host.pTX[cyc] = this._host.cornerX[this._host.corner] * this._host.mag;
                        this._host.pTZ[cyc] = this._host.cornerZ[this._host.corner] * this._host.mag;
                        this._host.pFollow[cyc] = 2;
                        if (this._host.arenaCage > 0 && this._host.pGround[cyc] == this._host.ringGround)
                        {
                           this._host.pFollow[cyc] = 15;
                        }
                        if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], this._host.pFollow[cyc]))
                        {
                           this._host.pCheckpoint[cyc] = this._host.corner;
                        }
                     }
                  }
               }
            }
         }
         if (this._host.pActive[cyc] <= 2)
         {
            if (this._host.pZ[cyc] > 114 && (this._host.pPlatform[cyc] < 100 || this._host.pPlatform[cyc] > 1000))
            {
               if (this._host.pTX[cyc] < -20)
               {
                  this._host.pTX[cyc] = -20;
               }
               if (this._host.pTX[cyc] > 20)
               {
                  this._host.pTX[cyc] = 20;
               }
            }
         }
         if (this._host.randy <= 1 && this._host.pRun[cyc] == 0 && this._host.pAgenda[cyc] != 2)
         {
            this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc]);
            this._host.chance = 500 - this._host.distance;
            if (this._host.matchState > 0 && this._host.pRole[cyc] == 3)
            {
               this._host.viable = this._host.RefViable(this._host.v);
               if (this._host.viable >= 1 && this._host.viable <= 4 || this._host.viable >= 11 && this._host.viable <= 14)
               {
                  this._host.chance /= 10;
               }
            }
            if (this._host.matchState > 0 && this._host.matchCountOuts == 4)
            {
               if (this._host.pPlatform[this._host.v] >= 31 && this._host.pPlatform[this._host.v] <= 48)
               {
                  this._host.chance /= 10;
               }
            }
            this._host.randy = int(Math.random() * this._host.chance);
            if (this._host.randy <= 1 && this._host.distance > 30)
            {
               this._host.pRun[cyc] = this._host.Rnd(10, this._host.distance / 2);
            }
         }
         this._host.chance = 500;
         if (this._host.matchPromo > 0)
         {
            this._host.chance *= 10;
         }
         else
         {
            if (this._host.matchState < 0 || this._host.matchState == 0 && cyc == this._host.matchEnter)
            {
               this._host.chance /= 2;
            }
            if (this._host.matchRated > 0)
            {
               if (this._host.LegalMan(cyc))
               {
                  this._host.chance /= 2;
               }
            }
         }
         this._host.randy = int(Math.random() * this._host.chance);
         if (this._host.randy <= 1)
         {
            this._host.TriggerTaunt(cyc, 0);
         }
         if (this._host.matchState > 0 && this._host.matchPromo == 0 && this._host.optPromos > 0 && (this._host.pChar[cyc] != this._host.gamChar || this._host.gamMode == 0))
         {
            this._host.chance = 500000 * this._host.no_plays;
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.pRole[cyc] == 1 && this._host.pEliminated[cyc] == 0)
            {
               if (this._host.randy == 2)
               {
                  this._host.TriggerPromo(344);
                  this._host.promoActor[1] = cyc;
               }
               if (this._host.matchActive == 2 || this._host.matchTeams == 2)
               {
                  if (this._host.randy == 3 && this._host.LegalMan(cyc) && this._host.LegalMan(this._host.v) && this._host.pActive[this._host.v] > 0)
                  {
                     if (this._host.v == this._host.matchPlayer || this._host.gamMode != 1)
                     {
                        this._host.TriggerPromo(345);
                        this._host.promoActor[1] = this._host.v;
                        this._host.promoActor[2] = cyc;
                     }
                  }
               }
            }
            if (this._host.pRole[cyc] == 2 && this._host.pClient[cyc] > 0 && this._host.pEliminated[this._host.pClient[cyc]] == 0)
            {
               if (this._host.randy == 0)
               {
                  this._host.TriggerPromo(305);
                  this._host.promoActor[1] = this._host.pClient[cyc];
                  this._host.promoActor[2] = cyc;
               }
               if (this._host.randy == 1)
               {
                  this._host.TriggerPromo(306);
                  this._host.promoActor[1] = this._host.pClient[cyc];
                  this._host.promoActor[2] = cyc;
               }
            }
            if (this._host.pRole[cyc] == 1 && this._host.matchTeams > 0 && this._host.pEliminated[cyc] == 0)
            {
               partner = 0;
               if (this._host.matchTeams == 1 && this._host.teamSize[this._host.pTeam[cyc]] > 1)
               {
                  while ((partner = this._host.Rnd(1, this._host.no_wrestlers)) == cyc || this._host.pTeam[partner] != this._host.pTeam[cyc])
                  {
                  }
               }
               if (this._host.matchTeams == 2 && cyc != this._host.teamLegal[this._host.pTeam[cyc]])
               {
                  partner = int(this._host.teamLegal[this._host.pTeam[cyc]]);
               }
               if (partner > 0 && this._host.pEliminated[partner] == 0)
               {
                  if (this._host.randy == 0)
                  {
                     this._host.TriggerPromo(305);
                     this._host.promoActor[1] = partner;
                     this._host.promoActor[2] = cyc;
                  }
                  if (this._host.randy == 1)
                  {
                     this._host.TriggerPromo(306);
                     this._host.promoActor[1] = partner;
                     this._host.promoActor[2] = cyc;
                  }
               }
            }
            if (this._host.pRole[cyc] == 3)
            {
               if (this._host.randy >= 2 && this._host.randy <= 3 && this._host.no_managers > 0)
               {
                  this._host.TriggerPromo(307);
                  this._host.promoActor[1] = cyc;
                  this._host.promoActor[2] = 0;
               }
               if (this._host.randy == 4)
               {
                  this._host.TriggerPromo(308);
                  this._host.promoActor[1] = cyc;
               }
            }
         }
      }

      public function FocViable(cyc:int):int
      {
         var viable:int = 0;
         var anim:int = 0;
         viable = 1;
         anim = int(this._host.pAnim[cyc]);
         if (this._host.pGrappling[cyc] > 0 || this._host.pGrappler[cyc] > 0)
         {
            viable = 0;
         }
         if (this._host.pPinning[cyc] > 0 || this._host.pPinner[cyc] > 0)
         {
            viable = 0;
         }
         if (anim >= 109 && anim <= 115)
         {
            viable = 0;
         }
         if (anim == 208)
         {
            viable = 0;
         }
         if (anim == 505 || anim == 506)
         {
            viable = 0;
         }
         if (this._host.pControl[cyc] == 0 && this._host.pAnger[cyc] > 0)
         {
            viable = 0;
         }
         if (this._host.matchPromo > 0)
         {
            viable = 0;
         }
         return viable;
      }

      public function NearestOpponent(cyc:int):int
      {
         var checkX:Number = NaN;
         var checkZ:Number = NaN;
         var nearest:int = 0;
         var v:int = 0;
         checkX = Number(this._host.pX[cyc]);
         checkZ = Number(this._host.pZ[cyc]);
         nearest = 0;
         this._host.distance = 0;
         this._host.hi = 999999;
         for (v = 1; v <= this._host.no_plays; v++)
         {
            if (cyc != v && this._host.pTeam[v] != this._host.pTeam[cyc] && this._host.pActive[v] > 0)
            {
               this._host.distance = this._host.GetDistance(checkX, checkZ, this._host.pX[v], this._host.pZ[v]);
               if (this._host.AttackViable(v) >= 3)
               {
                  this._host.distance *= 2;
               }
               if (this._host.pGround[cyc] != this._host.pGround[v])
               {
                  this._host.distance *= 2;
               }
               if (this._host.pPlatform[cyc] > 0 && this._host.pPlatform[v] == this._host.pPlatform[cyc])
               {
                  this._host.distance /= 10;
               }
               if (this._host.LegalMan(v) == 0 && this._host.pChaosTim[v] <= 0)
               {
                  this._host.distance *= 10;
               }
               if (this._host.pRole[cyc] == 1 && this._host.pRole[v] == 3)
               {
                  this._host.distance *= 1000;
               }
               if (this._host.pRole[cyc] == 3)
               {
                  this._host.viable = this._host.RefViable(v);
                  if (this._host.viable == 5)
                  {
                     if (this._host.matchCounter == 0 || this._host.matchCounter == cyc)
                     {
                        this._host.distance /= 100;
                     }
                  }
                  else if (this._host.viable > 0 && this._host.pChecked[v] == 0)
                  {
                     this._host.distance /= 100;
                  }
               }
               if (this._host.distance < this._host.hi)
               {
                  this._host.hi = this._host.distance;
                  nearest = v;
               }
            }
         }
         return nearest;
      }

      public function AttackSensible(cyc:int, v:int):int
      {
         var sensible:int = 0;
         sensible = 1;
         if (this._host.Rnd(0, 1000) == 0)
         {
            if (this._host.charRelationship[this._host.pChar[cyc]][4] == this._host.pChar[v] || this._host.charRelationship[this._host.pChar[v]][4] == this._host.pChar[cyc])
            {
               this._host.pAnger[cyc] = 10;
            }
            if (this._host.charRelationship[this._host.pChar[cyc]][6] == this._host.pChar[v] || this._host.charRelationship[this._host.pChar[v]][6] == this._host.pChar[cyc])
            {
               this._host.pAnger[cyc] = 10;
            }
         }
         if (this._host.pAnger[cyc] <= 0)
         {
            if (this._host.pRole[cyc] < 3)
            {
               if (this._host.pTeam[v] == this._host.pTeam[cyc])
               {
                  sensible = 0;
               }
               if (this._host.pGrappler[v] > 0 && this._host.pTeam[this._host.pGrappler[v]] == this._host.pTeam[cyc])
               {
                  sensible = 0;
               }
               if (this._host.pPinner[v] > 0 && this._host.pTeam[this._host.pPinner[v]] == this._host.pTeam[cyc])
               {
                  sensible = 0;
               }
               if (this._host.matchType == 5)
               {
                  if (this._host.pGrappling[v] > 0 && this._host.pTeam[this._host.pGrappling[v]] != this._host.pTeam[cyc])
                  {
                     sensible = 0;
                  }
                  if (this._host.pGrappler[v] > 0 && this._host.pTeam[v] != this._host.pTeam[cyc])
                  {
                     sensible = 0;
                  }
                  if (this._host.pPinning[v] > 0 && this._host.pTeam[this._host.pPinning[v]] != this._host.pTeam[cyc])
                  {
                     sensible = 0;
                  }
                  if (this._host.pPinner[v] > 0 && this._host.pTeam[v] != this._host.pTeam[cyc])
                  {
                     sensible = 0;
                  }
                  if (this._host.matchKOs == 2 && this._host.pTeam[v] != this._host.pTeam[cyc])
                  {
                     this._host.viable = this._host.RefViable(v);
                     if (this._host.viable == 3)
                     {
                        sensible = 0;
                     }
                  }
               }
               if (this._host.pGrappler[v] > 0 && this._host.pTeam[v] != this._host.pTeam[cyc])
               {
                  if (this._host.pAnim[this._host.pGrappler[v]] == 201 || this._host.pAnim[this._host.pGrappler[v]] == 301)
                  {
                     if (this._host.Rnd(0, 100) == 0)
                     {
                        sensible = 1;
                     }
                  }
               }
            }
            if (this._host.pRole[cyc] == 3)
            {
               if (this._host.pRole[v] == 1 && this._host.pEliminated[v] == 0)
               {
                  sensible = 0;
               }
               if (this._host.pRole[v] <= 2 && this._host.pGround[v] != this._host.ringGround)
               {
                  sensible = 0;
               }
               if (this._host.AttackViable(v) >= 3)
               {
                  sensible = 0;
               }
            }
            if (this._host.pRole[v] == 3)
            {
               if (this._host.matchState >= 0 || this._host.pRole[cyc] == 1)
               {
                  sensible = 0;
               }
               if (this._host.matchState < 0 && (this._host.pTeam[this._host.matchWinner] == this._host.pTeam[cyc] || this._host.matchWinner == 0))
               {
                  sensible = 0;
               }
               if (this._host.pRefAward[v] > 0 && this._host.pTeam[this._host.pRefAward[v]] == this._host.pTeam[cyc])
               {
                  sensible = 0;
               }
               if (this._host.matchType == 5 && this._host.pRefVictim[v] > 0 && this._host.pTeam[this._host.pRefVictim[v]] != this._host.pTeam[cyc])
               {
                  sensible = 0;
               }
            }
         }
         if (v == this._host.matchPlayer && this._host.gamTutorial > 0)
         {
            sensible = 0;
         }
         if (this._host.pGrappling[v] == 0 && this._host.pPinning[v] == 0)
         {
            if (this._host.AttackViable(v) >= 3)
            {
               if (this._host.RisingImmunity(v) > 0)
               {
                  sensible = 0;
               }
            }
         }
         if (this._host.gamMode == 1 && this._host.gamPromo[this._host.gamDate] == 239 && this._host.gamPromoVariable[this._host.gamDate] > 0 && this._host.matchState > 0)
         {
            if (this._host.pChar[cyc] == this._host.gamOpponent[this._host.gamDate] && v == this._host.matchPlayer)
            {
               sensible = 0;
            }
         }
         return sensible;
      }

      public function AvoidDQ(cyc:int):void
      {
         if (this._host.matchState > 0 && this._host.matchRules >= 2 && this._host.pGround[cyc] == this._host.ringGround)
         {
            if (this._host.LegalMan(cyc))
            {
               if (this._host.pHolding[cyc] > 0 && this._host.weapWear[this._host.pHolding[cyc]] == 0)
               {
                  this._host.DropWeapon(cyc, -1);
               }
            }
         }
      }
   }
}
