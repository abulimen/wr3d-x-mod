package wr3d.narrative
{
   /**
    * Concrete backstage meeting, booking meeting, recruitment, and contract verdict subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving exact gameplay behavior.
    */
   public class MeetingService implements IMeetingService
   {
      private var _host:Object;

      public function MeetingService(host:Object)
      {
         this._host = host;
      }

      public function FindMeetings():void
      {
         trace("Finding meetings (gamMeetings=" + this._host.gamMeetings + ")");
         if (this._host.gamMode == 2)
         {
            if (this._host.gamMeetings == 1)
            {
               this._host.FindContractMeetings();
            }
            if (this._host.gamMeetings == 2)
            {
               this._host.FindBoardMeetings();
            }
            if (this._host.gamMeetings == 3)
            {
               this._host.FindStaffMeetings();
            }
         }
         else
         {
            if (this._host.gamMeetings == 1)
            {
               this._host.FindContractOffers();
            }
            if (this._host.gamMeetings == 2)
            {
               this._host.FindOfficeMeetings();
            }
            if (this._host.gamMeetings == 3)
            {
               this._host.FindWrestlerMeetings();
            }
         }
      }

      public function FindOfficeMeetings():void
      {
         this._host.fed = this._host.charFed[this._host.gamChar];
         this._host.negChar = this._host.fedBooker[this._host.fed];
         this._host.negTopic = 0;
         this._host.negSetting = 1;
         this._host.randy = this._host.Rnd(0, 15);
         if (this._host.gamPaid[1] == 0)
         {
            if (this._host.optDevice >= 2 && this._host.optPurchases > 0 && this._host.gamOnline > 0)
            {
               if (this._host.randy == 0 && this._host.gamBooker == 0)
               {
                  this._host.negTopic = -3;
               }
               if (this._host.randy == 1)
               {
                  this._host.negTopic = -1;
               }
               if (this._host.randy == 2 && this._host.optAds > 0)
               {
                  this._host.negTopic = -2;
               }
            }
            if (this._host.randy == 3 && this._host.gamOnline == 0 && this._host.optDevice >= 2 && this._host.optDevice <= 4)
            {
               this._host.negTopic = -5;
            }
            if (this._host.Rnd(0, 3) == 0 && this._host.charContract[this._host.gamChar] == 1)
            {
               this._host.negTopic = -4;
            }
         }
         if (this._host.charFed[this._host.gamChar] != 7)
         {
            this._host.randy = this._host.Rnd(0, (110 - this._host.charStat[this._host.gamChar][1]) * 2);
            if (this._host.randy <= 1)
            {
               this._host.negTopic = this._host.Rnd(37, 38);
            }
         }
         this._host.randy = this._host.Rnd(0, 30);
         if (this._host.randy == 0 && this._host.charRelationship[this._host.gamChar][1] == 0)
         {
            this._host.negTopic = 106;
         }
         if (this._host.randy == 1 && this._host.fed <= 7 && this._host.charRelationship[this._host.gamChar][2] == 0)
         {
            this._host.negTopic = 116;
         }
         if (this._host.randy == 2 && this._host.TitleHolder(this._host.gamChar) == 0 && this._host.charStat[this._host.gamChar][1] < this._host.fedPop[this._host.fed])
         {
            this._host.negTopic = 24;
         }
         if (this._host.randy == 3)
         {
            this._host.negTopic = 28 + this._host.charHeel[this._host.gamChar];
         }
         if (this._host.gamSchedule[this._host.gamDate] > 0 && this._host.gamSchedule[this._host.gamDate] < 10)
         {
            this._host.randy = this._host.Rnd(0, 50);
            if (this._host.randy == 1)
            {
               this._host.negTopic = this._host.Rnd(48, 49);
            }
            if (this._host.randy == 2 && this._host.Rnd(0, 1) == 0)
            {
               this._host.negTopic = 51;
            }
         }
         if (this._host.charContract[this._host.gamChar] >= 4 && this._host.charSalary[this._host.gamChar] > 0 && this._host.TitleHolder(this._host.gamChar) == 0)
         {
            this._host.chance = this._host.charStat[this._host.gamChar][1];
            if (this._host.gamDate > 1 && this._host.gamResult[this._host.gamDate - 1] <= 0)
            {
               this._host.chance /= 3;
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy == 0)
            {
               this._host.negTopic = 35;
            }
            if (this._host.randy == 1)
            {
               this._host.negTopic = 36;
            }
         }
         this._host.chance = 30;
         if (this._host.fed == 7)
         {
            this._host.chance *= 2;
         }
         this._host.randy = this._host.Rnd(-1, this._host.chance);
         if (this._host.fed != 7 && this._host.charArrived[this._host.gamChar] == 0)
         {
            this._host.randy = this._host.Rnd(-1, 7);
         }
         if (this._host.randy <= 0)
         {
            this._host.negTopic = 5;
         }
         if (this._host.randy == 1)
         {
            this._host.negTopic = 6;
         }
         if (this._host.randy == 2)
         {
            this._host.negTopic = 7;
         }
         if (this._host.randy == 3)
         {
            this._host.negTopic = 9;
         }
         if (this._host.randy == 4)
         {
            this._host.negTopic = 10;
         }
         if (this._host.randy == 5)
         {
            this._host.negTopic = 11;
         }
         if (this._host.randy == 6)
         {
            this._host.negTopic = 12;
         }
         if (this._host.randy == 7)
         {
            this._host.negTopic = 39;
         }
         if (this._host.charHealth[this._host.gamChar] < 75 && this._host.charInjured[this._host.gamChar] == 0 && this._host.gamSchedule[this._host.gamDate] > 0)
         {
            this._host.chance = this._host.charHealth[this._host.gamChar];
            if (this._host.chance < 10)
            {
               this._host.chance = 10;
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy <= 1)
            {
               this._host.negTopic = 23;
            }
            if (this._host.randy == 2 && this._host.TitleHolder(this._host.gamChar) == 0 && this._host.charStat[this._host.gamChar][1] < this._host.fedPop[this._host.fed])
            {
               this._host.negTopic = 24;
            }
         }
         if (this._host.charInjured[this._host.gamChar] > 0)
         {
            this._host.randy = this._host.Rnd(0, 10);
            if (this._host.randy <= 1)
            {
               this._host.negTopic = this._host.Rnd(16, 17);
            }
            if (this._host.gamBank > 0 || this._host.charClause[this._host.gamChar][3] > 0)
            {
               if (this._host.randy == 2 && this._host.charInjuryTime[this._host.gamChar] > 1)
               {
                  this._host.negTopic = 18;
               }
               if (this._host.randy == 3 && this._host.PhysicalAverage(this._host.gamChar) < 80)
               {
                  this._host.negTopic = 19;
               }
            }
         }
         if (this._host.gamPromo[this._host.gamDate - 1] == 211)
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.negTopic = 22;
            }
         }
         if (this._host.gamMission == 0 && this._host.gamDate <= 40 && this._host.charInjured[this._host.gamChar] == 0 && this._host.fed != 8)
         {
            this._host.randy = this._host.Rnd(0, 100);
            if (this._host.randy == 1 && this._host.charStat[this._host.gamChar][1] < this._host.fedPop[this._host.fed] - 5)
            {
               this._host.negTopic = 201;
            }
            if (this._host.charPeaked[this._host.gamChar] == 0)
            {
               if (this._host.randy >= 2 && this._host.randy <= 6 && this._host.charStat[this._host.gamChar][this._host.randy] < 80)
               {
                  this._host.negTopic = 200 + this._host.randy;
               }
            }
            if (this._host.randy >= 7 && this._host.randy <= 8 && this._host.charStat[this._host.gamChar][this._host.randy] < 75)
            {
               this._host.negTopic = 200 + this._host.randy;
            }
            if (this._host.randy == 9 && this._host.gamBank < 100000 && this._host.fed != 7 || this._host.gamBank < 0)
            {
               this._host.negTopic = 209;
            }
            if (this._host.randy == 11 && this._host.TitleHolder(this._host.gamChar) == 0 && this._host.charStat[this._host.gamChar][1] >= this._host.fedPop[this._host.fed] && this._host.fed != 7)
            {
               this._host.negTopic = 211;
            }
            if (this._host.randy == 12 && this._host.gamDate > 4)
            {
               if (this._host.MatchRecord(1) < 75)
               {
                  this._host.negTopic = 212;
               }
            }
            if (this._host.randy >= 15 && this._host.randy <= 20 && this._host.fed == 7)
            {
               this._host.negTopic = 210;
            }
         }
         if (this._host.gamMeetings == 2)
         {
            if (this._host.gamMission > 0 && this._host.gamDate >= this._host.gamDeadline)
            {
               this._host.negTopic = 251;
            }
            if (this._host.gamMission >= 1 && this._host.gamMission <= 8)
            {
               if (this._host.charStat[this._host.gamChar][this._host.gamMission] >= this._host.gamTarget)
               {
                  this._host.negTopic = 250;
               }
            }
            if (this._host.gamMission == 9 && this._host.gamBank >= this._host.gamTarget)
            {
               this._host.negTopic = 250;
            }
            if (this._host.gamMission == 10 && this._host.fed != 7)
            {
               this._host.gamMission = 0;
            }
            if (this._host.gamMission == 11)
            {
               if (this._host.TitleHolder(this._host.gamChar) > 0)
               {
                  this._host.negTopic = 250;
               }
            }
            if (this._host.gamMission == 12)
            {
               if (this._host.MatchRecord(1) >= this._host.gamTarget)
               {
                  this._host.negTopic = 250;
               }
            }
            if (this._host.gamMission == 15 && this._host.gamPaid[1] > 0)
            {
               this._host.negTopic = 250;
            }
         }
         if (this._host.negTopic == 0)
         {
            this._host.chance = 110 - this._host.charStat[this._host.gamChar][1];
            if (this._host.charFed[this._host.gamChar] == 7)
            {
               this._host.chance *= 2;
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy == 0)
            {
               this._host.negChar = this._host.fedBooker[8];
               this._host.negTopic = 34;
            }
            if (this._host.randy == 1)
            {
               this._host.negChar = this._host.fedBooker[8];
               this._host.negTopic = 50;
            }
         }
         if (this._host.gamMeetings == 2)
         {
            if (this._host.negChar > 0 && this._host.negChar != this._host.gamChar && this._host.negTopic != 0)
            {
               this._host.screen = 70;
            }
            else
            {
               this._host.gamMeetings += 1;
               this._host.FindMeetings();
            }
         }
      }

      public function FindWrestlerMeetings():void
      {
         var loseAnger:int = 0;
         this._host.fed = this._host.charFed[this._host.gamChar];
         this._host.negChar = 0;
         this._host.negTopic = 0;
         this._host.negSetting = 0;
         do
         {
            this._host.negChar = this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])];
         }
         while (this._host.charRole[this._host.negChar] == 3 || this._host.negChar == this._host.fedBooker[this._host.fed] || this._host.negChar == this._host.gamChar);

         this._host.randy = this._host.Rnd(0, 30);
         if (this._host.randy == 0 && this._host.gamSchedule[this._host.gamDate] > 0 && this._host.gamSchedule[this._host.gamDate] < 10)
         {
            this._host.negTopic = 40;
         }
         if (this._host.randy == 1)
         {
            this._host.negTopic = 41;
         }
         if (this._host.randy == 2)
         {
            this._host.negTopic = 46;
         }
         this._host.randy = this._host.Rnd(0, 50);
         if (this._host.randy == 0 && this._host.charFlesh[this._host.gamChar][1][1] != 1 && this._host.gamBank > 0)
         {
            this._host.negTopic = this._host.Rnd(42, 43);
         }
         this._host.randy = this._host.Rnd(0, 30);
         if (this._host.randy == 0 || this._host.negChar == this._host.charRelationship[this._host.gamChar][3] || this._host.gamChar == this._host.charRelationship[this._host.negChar][3])
         {
            if (this._host.charHeel[this._host.negChar] != this._host.charHeel[this._host.gamChar])
            {
               this._host.negTopic = 31 - this._host.charHeel[this._host.negChar];
            }
         }
         this._host.randy = this._host.Rnd(0, 30);
         if (this._host.randy == 0 || this._host.randy <= 1 && this._host.charHeel[this._host.negChar] == this._host.charHeel[this._host.gamChar])
         {
            if (this._host.charRelationship[this._host.gamChar][1] == 0)
            {
               this._host.negTopic = 105;
            }
         }
         if (this._host.randy == 2 && this._host.charRelationship[this._host.gamChar][1] == 0 && this._host.charRole[this._host.negChar] == 1)
         {
            this._host.negTopic = 107;
         }
         this._host.randy = this._host.Rnd(0, 30);
         if (this._host.fed <= 7 && this._host.charRelationship[this._host.gamChar][2] == 0 && this._host.charRelationship[this._host.negChar][2] == 0 && this._host.TitleHolder(this._host.gamChar) == 0 && this._host.charRole[this._host.negChar] == 1)
         {
            if (this._host.randy == 0 || this._host.randy <= 1 && this._host.charHeel[this._host.negChar] == this._host.charHeel[this._host.gamChar] || this._host.randy <= 2 && this._host.gamChar == this._host.charRelationship[this._host.negChar][3])
            {
               this._host.negTopic = 115;
            }
         }
         if (this._host.gamBank > 0)
         {
            this._host.randy = this._host.Rnd(0, 30);
            if (this._host.randy <= 1 && this._host.gamMeetings == 3 && this._host.charHealth[this._host.gamChar] < 75)
            {
               this._host.negTopic = 21;
            }
            if (this._host.randy == 0 && this._host.gamMeetings > 3 && this._host.charHealth[this._host.gamChar] < 50)
            {
               this._host.negTopic = 21;
            }
            if (this._host.randy == 2 && this._host.PhysicalAverage(this._host.gamChar) < 80)
            {
               this._host.negTopic = 20;
            }
            if (this._host.gamSchedule[this._host.gamDate] > 0 && this._host.gamSchedule[this._host.gamDate] < 10)
            {
               if (this._host.randy == 3)
               {
                  this._host.negTopic = 1;
               }
               if (this._host.randy == 4)
               {
                  this._host.negTopic = 25;
               }
            }
         }
         if (this._host.charFed[this._host.gamChar] == this._host.charFed[this._host.negChar] && this._host.TitleHolder(this._host.gamChar) == 0 && this._host.TitleHolder(this._host.negChar) == 0)
         {
            this._host.randy = this._host.Rnd(0, 5);
            if (this._host.randy == 0 || this._host.randy <= 1 && this._host.charHeel[this._host.negChar] == this._host.charHeel[this._host.gamChar])
            {
               if (this._host.charRelationship[this._host.negChar][1] > 0 || this._host.charRelationship[this._host.negChar][2] > 0)
               {
                  if (this._host.charRelationship[this._host.negChar][2] != this._host.gamChar && this._host.charRelationship[this._host.negChar][1] != this._host.charRelationship[this._host.gamChar][1] && this._host.charRelationship[this._host.gamChar][1] != this._host.negChar && this._host.charRelationship[this._host.negChar][4] != this._host.gamChar)
                  {
                     if (this._host.charRelationship[this._host.gamChar][1] == 0 || this._host.charRelationship[this._host.gamChar][2] == 0)
                     {
                        if (this._host.charRelationship[this._host.gamChar][1] > 0 || this._host.charRelationship[this._host.gamChar][2] > 0)
                        {
                           this._host.negTopic = 118;
                        }
                        else
                        {
                           this._host.negTopic = 119;
                        }
                     }
                  }
               }
            }
         }
         if (this._host.gamDate <= 45 && this._host.gamSchedule[this._host.gamDate + 3] >= 1 && this._host.gamSchedule[this._host.gamDate + 3] <= 2 && this._host.gamOpponent[this._host.gamDate + 3] == 0)
         {
            this._host.chance = 30;
            if (this._host.gamSchedule[this._host.gamDate + 3] == 2)
            {
               this._host.chance /= 2;
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy <= 1)
            {
               this._host.negTopic = 13;
            }
            if (this._host.gamChar == this._host.charRelationship[this._host.negChar][4] || this._host.negChar == this._host.charRelationship[this._host.gamChar][4])
            {
               if (this._host.randy == 2 && this._host.charLimb[this._host.gamChar][1][14] > 0)
               {
                  this._host.negTopic = 14;
               }
               if (this._host.randy == 3)
               {
                  this._host.negTopic = 15;
               }
            }
         }
         if (this._host.gamChar == this._host.charRelationship[this._host.negChar][4] || this._host.negChar == this._host.charRelationship[this._host.gamChar][4])
         {
            this._host.randy = this._host.Rnd(0, 20);
            if (this._host.randy == 0 || this._host.randy == 1 && this._host.charHeel[this._host.v] > 0)
            {
               this._host.negTopic = 26;
            }
            if (this._host.randy == 2 || this._host.randy == 1 && this._host.charHeel[this._host.v] == 0)
            {
               this._host.negTopic = 27;
            }
            if (this._host.randy == 3 || this._host.randy == 4 && this._host.charHeel[this._host.v] == this._host.charHeel[this._host.gamChar])
            {
               this._host.negTopic = 120;
            }
         }
         if (this._host.negChar == this._host.charRelationship[this._host.gamChar][3] || this._host.gamChar == this._host.charRelationship[this._host.negChar][3])
         {
            this._host.randy = this._host.Rnd(0, 10);
            if (this._host.randy == 0 && this._host.gamBank > 0)
            {
               this._host.negTopic = 44;
            }
            if (this._host.randy == 1 && this._host.gamBank < 20000 || this._host.gamBank < 0)
            {
               this._host.negTopic = 45;
            }
         }
         this._host.randy = this._host.Rnd(0, 2);
         if (this._host.randy <= this._host.charHeel[this._host.negChar] && Boolean(this._host.FindFriendship(this._host.gamChar, this._host.charRelationship[this._host.negChar][4], 0)))
         {
            this._host.negTopic = 47;
            this._host.negVariable = this._host.charRelationship[this._host.negChar][4];
         }
         loseAnger = 0;
         if (this._host.gamMeetings == 3 && this._host.gamResult[this._host.gamDate - 1] < 0)
         {
            loseAnger = 2;
         }
         if (this._host.gamMeetings > 3 && this._host.gamResult[this._host.gamDate] < 0)
         {
            loseAnger = 2;
         }
         if (this._host.charInjured[this._host.gamChar] > 0)
         {
            loseAnger = 2;
         }
         this._host.v = this._host.charRelationship[this._host.gamChar][1];
         if (this._host.v > 0 && this._host.v != this._host.gamOpponent[this._host.gamDate])
         {
            this._host.chance = (this._host.charStat[this._host.v][7] + this._host.charStat[this._host.v][8]) / 4;
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy <= 1 + loseAnger)
            {
               this._host.negChar = this._host.v;
               this._host.negTopic = this._host.Rnd(103, 104);
            }
         }
         this._host.v = this._host.charRelationship[this._host.gamChar][2];
         if (this._host.v > 0 && this._host.v != this._host.gamOpponent[this._host.gamDate])
         {
            this._host.chance = (this._host.charStat[this._host.v][7] + this._host.charStat[this._host.v][8]) / 4;
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy <= 2 && this._host.charLimb[this._host.gamChar][1][1] != this._host.charLimb[this._host.v][1][1])
            {
               this._host.negChar = this._host.v;
               this._host.negTopic = 117;
            }
            if (this._host.randy >= 3 && this._host.randy <= 4 + loseAnger && this._host.TitleHolder(this._host.gamChar) == 0)
            {
               this._host.negChar = this._host.v;
               this._host.negTopic = this._host.Rnd(113, 114);
            }
         }
         if (this._host.negChar == this._host.gamChar)
         {
            this._host.negChar = 0;
         }
         if (this._host.gamMeetings == 3)
         {
            if (this._host.negChar > 0 && this._host.negChar != this._host.gamChar && this._host.negTopic != 0 && this._host.charVacant[this._host.negChar] == 0)
            {
               this._host.screen = 70;
            }
            else
            {
               this._host.gamMeetings += 1;
               this._host.screen = 20;
            }
         }
         else if (this._host.negTopic == 1 || this._host.negTopic == 25 || this._host.negTopic == 26 || this._host.negTopic == 40 || this._host.negTopic == 41)
         {
            this._host.negTopic = 0;
         }
      }

      public function FindMatchMeetings():void
      {
         this._host.fed = this._host.charFed[this._host.gamChar];
         this._host.negChar = 0;
         this._host.negTopic = 0;
         this._host.negSetting = 0;
         if (this._host.matchDamages > 0 && this._host.matchSmashes == 0 && this._host.no_items > 0)
         {
            this._host.randy = this._host.Rnd(1, this._host.no_items * 10);
            if (this._host.randy <= this._host.matchDamages)
            {
               this._host.negChar = this._host.fedBooker[this._host.fed];
               this._host.negTopic = 33;
               this._host.negSetting = 1;
            }
         }
         this._host.chance = 30;
         if (this._host.fed == 7 && this._host.gamSchedule[this._host.gamDate] == 1)
         {
            this._host.chance *= 2;
         }
         this._host.randy = this._host.Rnd(0, this._host.chance);
         if (this._host.randy == 0)
         {
            this._host.negChar = this._host.fedBooker[this._host.fed];
            this._host.negTopic = 2;
            this._host.negSetting = 1;
         }
         if (this._host.randy == 1)
         {
            this._host.negChar = this._host.fedBooker[this._host.fed];
            this._host.negTopic = 4;
            this._host.negSetting = 1;
         }
         if (this._host.randy == 2)
         {
            this._host.its = 0;
            do
            {
               this._host.negChar = this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])];
               this._host.satisfied = 1;
               this._host.its += 1;
               if (this._host.charRelationship[this._host.negChar][1] > 0 || this._host.charRelationship[this._host.negChar][2] > 0)
               {
                  this._host.satisfied = 0;
               }
               if (this._host.negChar == this._host.gamChar || this._host.negChar == this._host.gamOpponent[this._host.gamDate] || this._host.charVacant[this._host.negChar] > 0)
               {
                  this._host.satisfied = 0;
               }
            }
            while (this._host.satisfied == 0 && this._host.its < 100);

            this._host.negTopic = 3;
         }
         if (this._host.matchBannedMove == this._host.matchPlayer)
         {
            this._host.negChar = this._host.fedBooker[this._host.fed];
            this._host.negTopic = 32;
            this._host.negSetting = 1;
         }
         if (this._host.negChar == this._host.gamChar)
         {
            this._host.negChar = 0;
         }
         if ((this._host.negTopic == 0 || this._host.negChar == 0) && this._host.Rnd(0, 1) == 0)
         {
            this._host.FindWrestlerMeetings();
         }
      }

      public function PrepareTopic():void
      {
         trace("Preparing topic " + this._host.negTopic);
         this._host.negInfo = this._host.negChar;
         if (this._host.negTopic == 5)
         {
            this._host.CopyCharacter(this._host.gamChar, 0);
            this._host.GenerateCostume(this._host.gamChar, 1);
         }
         if (this._host.negTopic == 6)
         {
            this._host.CopyCharacter(this._host.gamChar, 0);
            this._host.GenerateHairStyle(this._host.gamChar);
            if (this._host.Rnd(0, 2) == 0)
            {
               this._host.GenerateHairColour(this._host.gamChar);
            }
            if (this._host.Rnd(0, 2) == 0)
            {
               this._host.GenerateBeard(this._host.gamChar);
            }
         }
         if (this._host.negTopic == 42)
         {
            this._host.CopyCharacter(this._host.gamChar, 0);
            this._host.StripCostume(this._host.gamChar, 1);
            this._host.StripCostume(this._host.gamChar, 2);
         }
         if (this._host.negTopic == 43)
         {
            this._host.StripCostume(this._host.negChar, 1);
            this._host.StripCostume(this._host.negChar, 2);
         }
         if (this._host.negTopic == 107)
         {
            this._host.CopyCharacter(this._host.gamChar, 0);
            this._host.CopyCostumes(this._host.negChar, this._host.gamChar);
         }
         if (this._host.negTopic == 117)
         {
            this._host.CopyCharacter(this._host.gamChar, 0);
            this._host.CopyCostumes(this._host.negChar, this._host.gamChar);
         }
         if (this._host.negTopic == 13)
         {
            this._host.gamOpponent[this._host.gamDate + 3] = this._host.negChar;
            this._host.BookDate(this._host.gamDate + 3);
         }
         if (this._host.negTopic == 1 || this._host.negTopic == 25)
         {
            if (this._host.gamOpponent[this._host.gamDate] <= 0)
            {
               this._host.gamOpponent[this._host.gamDate] = this._host.AssignOpponent(this._host.gamChar, this._host.gamDate, 0);
            }
         }
         if (this._host.negTopic == 106)
         {
            do
            {
               this._host.newbie = this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])];
            }
            while (this._host.newbie == this._host.gamChar || this._host.newbie == this._host.fedBooker[this._host.fed] || this._host.newbie == this._host.charRelationship[this._host.gamChar][2]);

            this._host.charRelationship[this._host.gamChar][1] = this._host.newbie;
            this._host.gamManagerCut = 0;
            this._host.negInfo = this._host.newbie;
         }
         if (this._host.negTopic == 116)
         {
            this._host.FormTeam(this._host.gamChar, this._host.AssignPartner(this._host.gamChar, -1));
            this._host.negInfo = this._host.charRelationship[this._host.gamChar][2];
         }
         if (this._host.negTopic == 34)
         {
            this._host.charProp[this._host.gamChar] = this._host.Rnd(4, this._host.no_weaptypes);
         }
         if (this._host.negTopic == 37 || this._host.negTopic == 39)
         {
            do
            {
               this._host.negVariable = this._host.Rnd(1, this._host.no_chars);
            }
            while (this._host.charFed[this._host.negVariable] == 0 || this._host.charFed[this._host.negVariable] == this._host.fed);

            if (this._host.negTopic == 39)
            {
               this._host.CopyCharacter(this._host.gamChar, 0);
               this._host.CopyCostumes(this._host.negVariable, this._host.gamChar);
            }
            this._host.negInfo = this._host.negVariable;
         }
         if (this._host.negTopic == 38 || this._host.negTopic == 41)
         {
            do
            {
               this._host.negVariable = this._host.Rnd(1, this._host.no_chars);
            }
            while (this._host.charFed[this._host.negVariable] != this._host.fed || this._host.negVariable == this._host.gamChar || this._host.negVariable == this._host.negChar);

            if (this._host.negTopic == 41 && this._host.charRelationship[this._host.negChar][4] > 0 && this._host.charRelationship[this._host.negChar][4] != this._host.gamChar)
            {
               this._host.negVariable = this._host.charRelationship[this._host.negChar][4];
            }
            this._host.negInfo = this._host.negVariable;
         }
         if (this._host.negTopic == 50)
         {
            this._host.negVariable = this._host.Rnd(1, this._host.no_rights);
            if (this._host.negVariable == 2 && this._host.charFed[13] != this._host.charFed[this._host.gamChar])
            {
               this._host.negChar = 13;
            }
         }
      }

      public function PrepareMeeting():void
      {
         trace("Preparing meeting " + this._host.negTopic + " (screen=" + this._host.screen + ")");
         this._host.matchPromo = 0;
         this._host.screenLoaded = 0;
         this._host.gLoading = new MatchLoader();
         this._host.addChild(this._host.gLoading);
         this._host.gLoading.scaleX = this._host.resX;
         this._host.gLoading.scaleY = this._host.resY;
         this._host.UpdateLoadingDescription();
         this._host.arenaShape = 0;
         this._host.ringShape = 0;
         if (this._host.fed == 7)
         {
            this._host.chance = 1;
         }
         else
         {
            this._host.chance = 3;
         }
         if (this._host.negSetting == 0 && this._host.Rnd(0, this._host.chance) == 0)
         {
            this._host.negSetting = 2;
         }
         if (this._host.negSetting > 0)
         {
            this._host.arenaShape = -this._host.negSetting;
         }
         this._host.LoadCamera();
         this._host.LoadArena();
         this._host.no_plays = 2;
         this._host.matchPlayer = 1;
         this._host.negVisitor = 2;
         if (this._host.gamMode == 2 && this._host.gamChar == this._host.fedBooker[this._host.fed] || this._host.screen == 72)
         {
            if (this._host.negChar != this._host.fedOwner[this._host.fed] || this._host.screen == 71 || this._host.screen == 72 || this._host.screen == 70 && this._host.negTopic == 50)
            {
               this._host.matchPlayer = 2;
               this._host.negVisitor = 1;
            }
         }
         this._host.pChar[this._host.matchPlayer] = this._host.gamChar;
         this._host.pChar[this._host.negVisitor] = this._host.negChar;
         if (this._host.gamMode == 2 && this._host.negChar == this._host.fedOwner[this._host.charFed[this._host.gamChar]])
         {
            this._host.fed = this._host.charFed[this._host.gamChar];
         }
         else
         {
            this._host.fed = this._host.charFed[this._host.pChar[2]];
         }
         for (this._host.cyc = 3; this._host.cyc <= 4; ++this._host.cyc)
         {
            this._host.v = this._host.pChar[this._host.cyc - 2];
            this._host.pChar[this._host.cyc] = this._host.v;
            if (this._host.charRelationship[this._host.v][2] > 0)
            {
               this._host.pChar[this._host.cyc] = this._host.charRelationship[this._host.v][2];
            }
            if (this._host.negSetting == 1 && this._host.charFed[this._host.pChar[1]] != this._host.charFed[this._host.pChar[2]] && this._host.fedBooker[this._host.charFed[this._host.v]] > 0 && this._host.v != this._host.fedOwner[this._host.charFed[this._host.gamChar]])
            {
               this._host.pChar[this._host.cyc] = this._host.fedBooker[this._host.charFed[this._host.v]];
            }
            if (this._host.gamMode == 1 && this._host.negTopic != 116 || this._host.gamMode == 2 && this._host.negTopic != 13 && this._host.negTopic != 14 && this._host.negTopic != 117)
            {
               if (this._host.charRelationship[this._host.v][1] > 0)
               {
                  this._host.pChar[this._host.cyc] = this._host.charRelationship[this._host.v][1];
               }
            }
         }
         if (this._host.gamMode == 1 && this._host.screen == 70)
         {
            if (this._host.negTopic == 37 || this._host.negTopic == 38)
            {
               this._host.pChar[this._host.negVisitor + 2] = this._host.negVariable;
            }
         }
         if (this._host.gamMode == 2 && this._host.screen == 70 && this._host.negTopic == 22)
         {
            this._host.pChar[this._host.negVisitor + 2] = this._host.negVariable;
         }
         if (this._host.gamMode == 2 && this._host.screen == 70 && this._host.negTopic == 1000)
         {
            this._host.pChar[this._host.matchPlayer + 2] = this._host.negVariable;
         }
         if (this._host.gamMode == 1 && this._host.screen == 71 && this._host.fed != this._host.charFed[this._host.gamChar])
         {
            trace("Finding friend in roster " + this._host.fed);
            for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; ++this._host.count)
            {
               if (this._host.fedRoster[this._host.fed][this._host.count] != this._host.fedBooker[this._host.fed] && Boolean(this._host.FindFriendship(this._host.gamChar, this._host.fedRoster[this._host.fed][this._host.count], 1)))
               {
                  this._host.negTopic = 9;
                  this._host.pChar[this._host.negVisitor + 2] = this._host.fedRoster[this._host.fed][this._host.count];
               }
            }
         }
         if (this._host.gamMode == 1 && this._host.screen == 71 && this._host.negTopic == 8)
         {
            this._host.pChar[this._host.negVisitor + 2] = this._host.gamOpponent[this._host.gamDate - 1];
         }
         if (this._host.gamMode == 2 && this._host.screen == 71 && this._host.fed != this._host.charFed[this._host.negChar] && this._host.negTopic >= 4 && this._host.negTopic <= 5)
         {
            for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; ++this._host.count)
            {
               if (this._host.charRelationship[this._host.fedRoster[this._host.fed][this._host.count]][5] == this._host.negChar || this._host.fedRoster[this._host.fed][this._host.count] == this._host.charRelationship[this._host.negChar][5])
               {
                  this._host.negTopic = 5;
                  this._host.pChar[this._host.negVisitor + 2] = this._host.fedRoster[this._host.fed][this._host.count];
               }
            }
         }
         if (this._host.pChar[3] != this._host.pChar[1] || this._host.pChar[4] != this._host.pChar[2])
         {
            this._host.no_plays = 4;
         }
         for (this._host.cyc = 0; this._host.cyc <= this._host.no_builds; this._host.pMould[this._host.cyc] = 0, ++this._host.cyc)
         {
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
         {
            this._host.promoActor[this._host.cyc] = this._host.cyc;
            this._host.LoadPlayer(this._host.cyc);
            this._host.pAnim[this._host.cyc] = 0;
            this._host.pY[this._host.cyc] = this._host.arenaGround;
            if (this._host.cyc <= 2)
            {
               if (this._host.negSetting == 1)
               {
                  if (this._host.cyc == 1)
                  {
                     this._host.pX[this._host.cyc] = 0;
                     this._host.pZ[this._host.cyc] = -5;
                     this._host.pA[this._host.cyc] = 0;
                     this._host.pAnim[this._host.cyc] = 4;
                  }
                  if (this._host.cyc == 2)
                  {
                     this._host.pX[this._host.cyc] = 0;
                     this._host.pZ[this._host.cyc] = 68;
                     this._host.pA[this._host.cyc] = 180;
                     this._host.pAnim[this._host.cyc] = 4;
                  }
                  if (this._host.pAnim[this._host.cyc] == 0)
                  {
                     this._host.pZ[this._host.cyc] += this._host.AdvanceZ(this._host.pA[this._host.cyc], 5);
                  }
               }
               else
               {
                  if (this._host.cyc == 1 && this._host.arenaShape <= -2)
                  {
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        this._host.pX[this._host.cyc] = this._host.Rnd(50, 150);
                        this._host.pZ[this._host.cyc] = this._host.Rnd(50, 100);
                     }
                     else
                     {
                        this._host.pX[this._host.cyc] = this._host.Rnd(100, 150);
                        this._host.pZ[this._host.cyc] = this._host.Rnd(0, 100);
                     }
                  }
                  if (this._host.cyc == 1 && this._host.arenaShape == -1)
                  {
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        this._host.pX[this._host.cyc] = -80;
                     }
                     else
                     {
                        this._host.pX[this._host.cyc] = 80;
                     }
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        this._host.pZ[this._host.cyc] = -80;
                     }
                     else
                     {
                        this._host.pZ[this._host.cyc] = 80;
                     }
                  }
                  if (this._host.cyc == 1 && this._host.arenaShape == 0)
                  {
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        this._host.pX[this._host.cyc] = -130;
                     }
                     else
                     {
                        this._host.pX[this._host.cyc] = 130;
                     }
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        this._host.pZ[this._host.cyc] = -90;
                     }
                     else
                     {
                        this._host.pZ[this._host.cyc] = 90;
                     }
                  }
                  if (this._host.cyc == 2)
                  {
                     this._host.angle = this._host.LookAngle(this._host.pX[1], this._host.pZ[1], 0, 0) + this._host.Rnd(-45, 45);
                     this._host.range = this._host.Rnd(30, 50);
                     if (this._host.arenaShape == -2)
                     {
                        this._host.angle = this._host.LookAngle(this._host.pX[1], this._host.pZ[1], 100, 75) + this._host.Rnd(-45, 45);
                     }
                     this._host.pX[this._host.cyc] = this._host.pX[1] + this._host.AdvanceX(this._host.angle, this._host.range);
                     this._host.pZ[this._host.cyc] = this._host.pZ[1] + this._host.AdvanceZ(this._host.angle, this._host.range);
                  }
               }
            }
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
         {
            if (this._host.cyc > 2)
            {
               this._host.v = this._host.cyc - 2;
               this._host.angle = this._host.pA[this._host.v] + this._host.Rnd(100, 260);
               this._host.pX[this._host.cyc] = this._host.pX[this._host.v] + this._host.AdvanceX(this._host.angle, 25);
               this._host.pZ[this._host.cyc] = this._host.pZ[this._host.v] + this._host.AdvanceZ(this._host.angle, 25);
               if (this._host.pChar[this._host.cyc] == this._host.pChar[1] || this._host.pChar[this._host.cyc] == this._host.pChar[2] || this._host.cyc == 4 && this._host.pChar[this._host.cyc] == this._host.pChar[3])
               {
                  this._host.pY[this._host.cyc] = -1000;
               }
            }
            if (this._host.cyc == 1 || this._host.cyc == 3)
            {
               this._host.v = 2;
            }
            else
            {
               this._host.v = 1;
            }
            if (this._host.pAnim[this._host.cyc] == 0)
            {
               this._host.pA[this._host.cyc] = this._host.LookAngle(this._host.pX[this._host.cyc], this._host.pZ[this._host.cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
            }
            this._host.pTA[this._host.cyc] = this._host.pA[this._host.cyc];
         }
         this._host.camFoc = this._host.negVisitor;
         this._host.camX = this._host.Rnd(-this._host.arenaWidth, this._host.arenaWidth);
         this._host.camY = this._host.Rnd(this._host.arenaGround, this._host.arenaCeiling);
         this._host.camZ = this._host.Rnd(-this._host.arenaDepth, this._host.arenaDepth);
         if (this._host.negSetting == 1)
         {
            if (this._host.camX > -50 && this._host.camX < 50 && this._host.camZ > 0 && this._host.camZ < 75)
            {
               if (this._host.camY < 20)
               {
                  this._host.camY = 20;
               }
            }
         }
         this._host.camFocX = (this._host.pX[1] + this._host.pX[2]) / 2;
         this._host.camFocZ = (this._host.pZ[1] + this._host.pZ[2]) / 2;
         this._host.camFocY = 20;
         this._host.LoadTextFields(10);
         this._host.foc = 0;
         this._host.oldFoc = this._host.foc;
         this._host.LoadSpeechBubble();
         this._host.setChildIndex(this._host.gLoading, this._host.numChildren - 1);
      }

      public function MeetingScripts():void
      {
         if (this._host.matchPromo == -5)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", what do you hope to achieve";
               this._host.promoLineB = "by disconnecting yourself from the outside world?!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "You may not have a pro license, but you could at least";
               this._host.promoLineB = "go online and get some sponsors to fund your career?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, I\'ll go online to get sponsored.";
            this._host.optionB = "No, I don\'t want any sponsors.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good for you! Get out of here and come back when you have";
               this._host.promoLineB = "internet access. You\'ll achieve a lot more that way...";
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Well if you insist on being disconnected, don\'t be";
               this._host.promoLineB = "surprised if this business disconnects itself from YOU!";
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == -4)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", your contract is coming up";
               this._host.promoLineB = "and I\'m sure you\'d like to negotiate a better one?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Why don\'t you get your professional license";
               this._host.promoLineB = "so that we can give you the deal you deserve?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to invest in a Pro license!";
            this._host.optionB = "No, I\'m only interested in what I can get for free.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good for you! Go and get your professional license and";
               this._host.promoLineB = "then we can have a serious discussion about your future...";
               if (this._host.promoTim > 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.optPurchases > 0)
                  {
                     this._host.BuyProduct(this._host.productUpgrade);
                  }
                  else
                  {
                     this._host.VisitStore();
                  }
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Well don\'t be surprised if we don\'t offer you a";
               this._host.promoLineB = "deal at all! Amateurs like you are disposable...";
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == -3)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", how would you like to run";
               this._host.promoLineB = this._host.fedName[this._host.fed] + " instead of being a mere employee?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to start a booking career!";
            this._host.optionB = "No, I don\'t want that responsibility.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good for you! Go and get your Pro license and";
               this._host.promoLineB = "you can take control of any promotion you want.";
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Well, I suppose I do make it look easy! Some";
               this._host.promoLineB = "people just aren\'t cut out to be the boss.";
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == -2)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", the advertisements from";
               this._host.promoLineB = "your sponsors make it hard to enjoy the show!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Why don\'t you stand on your own two feet";
               this._host.promoLineB = "and invest in a professional license?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to invest in a Pro license!";
            this._host.optionB = "No, I need the support of those sponsors.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good for you! Go and get your professional license.";
               this._host.promoLineB = "Your matches will be even better with a clear view.";
               if (this._host.promoTim > 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.optPurchases > 0)
                  {
                     this._host.BuyProduct(this._host.productUpgrade);
                  }
                  else
                  {
                     this._host.VisitStore();
                  }
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Well, if other people are paying your way then";
               this._host.promoLineB = "THEY will continue to control your life...";
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == -1)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = this._host.charName[this._host.gamChar] + ", I\'m sure you\'ve noticed that a lot";
               this._host.promoLineB = "of opportunities are passing you by as an amateur?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "If you\'re serious enough about this to still be here,";
               this._host.promoLineB = "why don\'t you turn Pro and see how far you could go?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to invest in a Pro license!";
            this._host.optionB = "No, I\'m only interested in what I can get for free.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good for you! Go and get your professional license.";
               this._host.promoLineB = "A fulfilling career is always worth investing in...";
               if (this._host.promoTim > 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.optPurchases > 0)
                  {
                     this._host.BuyProduct(this._host.productUpgrade);
                  }
                  else
                  {
                     this._host.VisitStore();
                  }
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "You\'re not even willing to invest in yourself, but";
               this._host.promoLineB = "you expect everybody else to?! Good luck with that...";
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 1)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", I just wanted to";
               this._host.promoLineB = "wish you luck in your match tonight...";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -5);
               this._host.promoLineA = "After all, dangerous things happen back here - and it";
               this._host.promoLineB = "would be a shame if you ended up CRAWLING to the ring!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "But neither of us want that to happen, right?";
               this._host.promoLineB = "So hand over $" + this._host.DisplayFigure(this._host.negPayOff) + " and I\'ll let you live!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, here\'s $" + this._host.DisplayFigure(this._host.negPayOff) + ".";
            this._host.optionB = "No, do your worst!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "That\'s right - pay tribute to your new master, bitch! Although";
               this._host.promoLineB = "part of me is disappointed that I didn\'t get to kick your ass.";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.charStat[this._host.gamChar][7] -= this._host.Rnd(0, 1);
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "You think I\'m bluffing?! When I\'m finished with you,";
               this._host.promoLineB = "the only place you\'ll be going to is intensive care!";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 2;
            }
         }
         if (this._host.matchPromo == 2)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", I\'m struggling to put together";
               this._host.promoLineB = "a full card of matches for tonight\'s show.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "How would you feel about working another match?";
               this._host.promoLineB = "There\'s $" + this._host.DisplayFigure(this._host.negPayOff) + " in it for you if you do!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, I\'ll wrestle again for $" + this._host.DisplayFigure(this._host.negPayOff) + "!";
            this._host.optionB = "No, I\'m done for the night.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Excellent, I knew I could rely on you!";
               this._host.promoLineB = "Just think of it as another chance to shine.";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.sCash.play();
                  this._host.gamBank += this._host.negPayOff;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 3;
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, I\'ll just have to give the spot to somebody else.";
               this._host.promoLineB = "You obviously don\'t care about anything but yourself.";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 3)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", I\'ve got a match coming up against";
               this._host.promoLineB = "an opponent I\'m not sure I can beat on my own!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Would you consider assisting me at ringside?";
               this._host.promoLineB = "There\'s $" + this._host.DisplayFigure(this._host.negPayOff) + " in it for you if you do!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, I\'ll help you win the match!";
            this._host.optionB = "Sorry, you\'ll have to fight your own battles.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Great, thanks for doing this!";
               this._host.promoLineB = "I can\'t lose with you by my side...";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 4;
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Fine, you wouldn\'t have been much use anyway!";
               this._host.promoLineB = "Don\'t come crying to me when you need help...";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.ResetRelationship(this._host.gamChar, this._host.negChar);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 4)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I don\'t have enough referees";
               this._host.promoLineB = "to take care of each match on tonight\'s show.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Would you consider working as a guest referee?";
               this._host.promoLineB = "There\'s $" + this._host.DisplayFigure(this._host.negPayOff) + " in it for you if you do!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, I\'ll referee a match!";
            this._host.optionB = "No, I\'m done for the night.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I knew I could trust you with the responsibility! It\'ll be";
               this._host.promoLineB = "good for you to see things from a different perspective.";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.sCash.play();
                  this._host.gamBank += this._host.negPayOff;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 5;
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, perhaps there\'s somebody else I can trust with";
               this._host.promoLineB = "this responsibility. You\'re obviously too immature.";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 5)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", what do you think of the new";
               this._host.promoLineB = "outfit that our wardrobe department created for you?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to wear this in the ring!";
            this._host.optionB = "No, I wouldn\'t be seen dead wearing this.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I knew you\'d like it! A change of appearance";
               this._host.promoLineB = "could be just what you need to stand out.";
               if (this._host.promoReact == 0)
               {
                  this._host.charEditBlock[this._host.gamChar] = 1;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.date = this._host.NextFreeDate(this._host.gamDate);
                     this._host.gamPromo[this._host.date] = 248;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.promoLineA = "Well, I can\'t force you to wear it if you don\'t want to.";
                  this._host.promoLineB = "I just thought you needed to mix things up a little.";
                  if (this._host.promoReact == 0)
                  {
                     this._host.CopyCostumes(0, this._host.gamChar);
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "Sorry, did I make it sound as though you had a";
                  this._host.promoLineB = "choice? You\'ll wear whatever I tell you to wear!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charEditBlock[this._host.gamChar] = 1;
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 6)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", what do you think of the new";
               this._host.promoLineB = "hairstyle that our stylists suggested for you?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to keep my hair like this!";
            this._host.optionB = "No, I don\'t think this hairstyle suits me.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I knew you\'d like it! A change of appearance";
               this._host.promoLineB = "could be just what you need to stand out.";
               if (this._host.promoReact == 0)
               {
                  this._host.charEditBlock[this._host.gamChar] = 1;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.promoLineA = "Well, it\'s your hair and you can do what you want with";
                  this._host.promoLineB = "it. I just thought you needed to mix things up a little.";
                  if (this._host.promoReact == 0)
                  {
                     this._host.CopyCharacter(0, this._host.gamChar);
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "Well it\'s too late now! You should have";
                  this._host.promoLineB = "said something while I was cutting your hair.";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charEditBlock[this._host.gamChar] = 1;
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 7)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, I\'m not sure the name \'" + this._host.charName[this._host.gamChar] + "\'";
               this._host.promoLineB = "captures the essence of your character...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.charName[0] = this._host.GenerateName(this._host.gamChar);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "How would you feel about being";
               this._host.promoLineB = "called something like \'" + this._host.charName[0] + "\'?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, \'" + this._host.charName[0] + "\' is the perfect name for me!";
            this._host.optionB = "No, I don\'t want to be called \'" + this._host.charName[0] + "\'.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I knew you\'d like it! A new identity";
               this._host.promoLineB = "could be just what you need to get over.";
               if (this._host.promoReact == 0)
               {
                  this._host.charName[this._host.gamChar] = this._host.charName[0];
                  this._host.charEditBlock[this._host.gamChar] = 2;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  if (this._host.FirstWord(this._host.charTeamName[this._host.gamChar]) == "Team")
                  {
                     this._host.charTeamName[this._host.gamChar] = "Team " + this._host.ShortName(this._host.charName[this._host.gamChar], 1);
                  }
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.date = this._host.NextFreeDate(this._host.gamDate);
                     this._host.gamPromo[this._host.date] = 249;
                  }
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.promoLineA = "They\'ll all be chanting that name one day!";
                  this._host.promoLineB = "Perhaps I\'ll give it to somebody more deserving...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "Sorry, did I make it sound like you had a choice?";
                  this._host.promoLineB = "Your name is \'" + this._host.charName[0] + "\' so get used to it!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charName[this._host.gamChar] = this._host.charName[0];
                     this._host.charEditBlock[this._host.gamChar] = 2;
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 9)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", what do you think of this new";
               this._host.promoLineB = "theme song that our musicians came up with for you?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.PlayTheme(this._host.Rnd(1, this._host.sTheme.length - 1), 0, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, that would be the perfect song for me!";
            this._host.optionB = "No, I don\'t like that track.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I knew you\'d like it! A new theme song";
               this._host.promoLineB = "could be just what you need to stand out.";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.promoLineA = "Hey, this song will top the charts one day!";
                  this._host.promoLineB = "I\'ll give it to somebody who appreciates music...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "Sorry, did I make it sound like you had a choice?";
                  this._host.promoLineB = "This is your new theme song so get used to it!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.gamChar][1] == 0)
               {
                  this._host.charTheme[this._host.gamChar] = this._host.chThemePlaying;
                  this._host.charEditBlock[this._host.gamChar] = 6;
                  this._host.charDeviceTheme[this._host.gamChar] = "";
                  this._host.charThemeName[this._host.gamChar] = "None";
                  this._host.charLight[this._host.gamChar] = this._host.Rnd(0, this._host.no_lights);
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 10)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", have you ever considered";
               this._host.promoLineB = "changing the way your carry yourself in the ring?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "The WAY you do something can be more important than WHAT";
               this._host.promoLineB = "you do! A few new gestures could help you express yourself.";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to change the way I act!";
            this._host.optionB = "No, I\'m comfortable with the way I act now.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good, that\'s very open-minded of you!";
               this._host.promoLineB = "I look forward to seeing the new you...";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.promoLineA = "Well you don\'t look very comfortable right now!";
                  this._host.promoLineB = "Body language is important for any performer...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "Sorry, did I make it sound like you had a";
                  this._host.promoLineB = "choice? You\'ll act however I tell you to act!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.gamChar][1] == 0)
               {
                  this._host.charTheme[0] = this._host.charTheme[this._host.gamChar];
                  this._host.charProp[0] = this._host.charProp[this._host.gamChar];
                  this._host.GenerateGimmick(this._host.gamChar, 0);
                  this._host.charEditBlock[this._host.gamChar] = 5;
                  this._host.charTheme[this._host.gamChar] = this._host.charTheme[0];
                  this._host.charProp[this._host.gamChar] = this._host.charProp[0];
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 11)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", have you ever considered";
               this._host.promoLineB = "adding some new attacks to your repertoire?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, I\'ll try out some new attacks!";
            this._host.optionB = "No, I\'m happy with the way I fight.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good, it\'s important for a fighter to adapt!";
               this._host.promoLineB = "I look forward to seeing what you\'ve got...";
               if (this._host.promoReact == 0)
               {
                  this._host.GenerateAttacks(this._host.gamChar, 0);
                  this._host.charEditBlock[this._host.gamChar] = 7;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.promoLineA = "Alright, it\'s not for me to tell you how to fight.";
                  this._host.promoLineB = "All I know is that it\'s important to adapt...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "Sorry, did I make it sound as though you had a";
                  this._host.promoLineB = "choice? You\'ll fight however I tell you to fight!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.GenerateAttacks(this._host.gamChar, 0);
                     this._host.charEditBlock[this._host.gamChar] = 7;
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 12)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", have you ever considered";
               this._host.promoLineB = "adding some new moves to your repertoire?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, I\'ll try out some new moves!";
            this._host.optionB = "No, the moves I have now are just fine.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good, it\'s important for a wrestler to evolve!";
               this._host.promoLineB = "I look forward to seeing your new finisher...";
               if (this._host.promoReact == 0)
               {
                  this._host.GenerateMoves(this._host.gamChar, 0);
                  this._host.charEditBlock[this._host.gamChar] = 8;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.date = this._host.NextFreeDate(this._host.gamDate);
                     this._host.gamPromo[this._host.date] = 250;
                  }
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.promoLineA = "Alright, it\'s not for me to tell you how to wrestle.";
                  this._host.promoLineB = "All I know is that it\'s important to adapt...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "Sorry, did I make it sound as though you had a";
                  this._host.promoLineB = "choice? You\'ll use the moves I tell you to use!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.GenerateMoves(this._host.gamChar, 0);
                     this._host.charEditBlock[this._host.gamChar] = 8;
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 13)
         {
            this._host.date = this._host.gamDate + 3;
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charHeel[this._host.negChar] > 0 || this._host.gamChar == this._host.charRelationship[this._host.negChar][4] || this._host.negChar == this._host.charRelationship[this._host.gamChar][4])
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
                  this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", I\'m here to challenge you to a";
                  this._host.promoLineB = this._host.textMatch[this._host.gamMatch[this._host.date]] + " match on the " + this._host.DescribeDate(this._host.date, -1) + "!";
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
                  this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", how would you like to take me on in a";
                  this._host.promoLineB = this._host.textMatch[this._host.gamMatch[this._host.date]] + " match on the " + this._host.DescribeDate(this._host.date, -1) + "?";
               }
               if (this._host.gamGimmick[this._host.date] > 0 && this._host.gamGimmick[this._host.date] < 100)
               {
                  this._host.promoLineB = "\'" + this._host.textGimmick[this._host.gamGimmick[this._host.date]] + "\' " + this._host.promoLineB;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, it\'s a date!";
            this._host.optionB = "Sorry, not interested.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charHeel[this._host.negChar] > 0 || this._host.gamChar == this._host.charRelationship[this._host.negChar][4] || this._host.negChar == this._host.charRelationship[this._host.gamChar][4])
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -5);
                  this._host.promoLineA = "Good, make sure you\'re prepared for it.";
                  this._host.promoLineB = "I don\'t want any excuses after I destroy you!";
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = "Alright, thanks for agreeing to the match!";
                  this._host.promoLineB = "I\'ll see you on the " + this._host.DescribeDate(this._host.date, -1) + ".";
               }
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "I should have known you\'d be too scared!";
               this._host.promoLineB = "You can\'t hide forever! I\'ll get you one day...";
               if (this._host.promoReact == 0)
               {
                  this._host.ResetDate(this._host.date);
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 14)
         {
            this._host.date = this._host.gamDate + 3;
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", my hatred for you has gone";
               this._host.promoLineB = "way beyond wanting to beat you in the ring!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 92);
               this._host.promoLineA = "I want to tear every hair out of your head,";
               this._host.promoLineB = "so I challenge you to a \'Hair Vs Hair\' match!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, it\'s a date!";
            this._host.optionB = "Sorry, not interested.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 186);
               this._host.promoLineA = "You\'ve got until the " + this._host.DescribeDate(this._host.date, -1) + ".";
               this._host.promoLineB = "Enjoy your hair while you still have it!";
               if (this._host.promoReact == 0)
               {
                  this._host.gamOpponent[this._host.date] = this._host.negChar;
                  this._host.gamMatch[this._host.date] = this._host.Rnd(1, 11);
                  this._host.gamGimmick[this._host.date] = 6;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "I should have known you\'d be too scared! You";
               this._host.promoLineB = "can\'t hide forever! I\'ll scalp you one day...";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 15)
         {
            this._host.date = this._host.gamDate + 3;
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "It\'s clear that " + this._host.fedName[this._host.fed] + " isn\'t big";
               this._host.promoLineB = "enough for the both of us, " + this._host.charName[this._host.gamChar] + "!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "So why don\'t you take me on in a \'Loser Leaves\'";
               this._host.promoLineB = "match to settle the score once and for all?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, it\'s a date!";
            this._host.optionB = "Sorry, not interested.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 186);
               this._host.promoLineA = "You\'ve got until the " + this._host.DescribeDate(this._host.date, -1) + ".";
               this._host.promoLineB = "Enjoy the final days of your career!";
               if (this._host.promoReact == 0)
               {
                  this._host.gamOpponent[this._host.date] = this._host.negChar;
                  this._host.gamMatch[this._host.date] = this._host.Rnd(1, 11);
                  this._host.gamGimmick[this._host.date] = 7;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "I should have known you\'d be too scared!";
               this._host.promoLineB = "I\'ll find a way to end your career one day...";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 16)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I know you\'ve hurt your";
               this._host.promoLineB = this._host.textInjury[this._host.charInjured[this._host.gamChar]].toLowerCase() + " but do you think you could still wrestle?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, I\'ll try to work through it.";
            this._host.optionB = "No, of course I can\'t wrestle!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks, you\'d be really helping us out.";
               this._host.promoLineB = "I\'m the fans will be surprised to see you too!";
               if (this._host.promoReact == 0)
               {
                  this._host.gamSchedule[this._host.gamDate] = 1;
                  if (this._host.gamDate <= 44)
                  {
                     if (this._host.gamSchedule[this._host.gamDate + 4] == 2)
                     {
                        this._host.gamSchedule[this._host.gamDate] = 2;
                     }
                  }
                  if (this._host.gamDate > 4)
                  {
                     if (this._host.gamSchedule[this._host.gamDate - 4] == 2)
                     {
                        this._host.gamSchedule[this._host.gamDate] = 2;
                     }
                  }
                  this._host.GenerateArena();
                  this._host.charStat[this._host.gamChar][1] += 1;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "I should have known you\'d be too soft!";
               this._host.promoLineB = "In my day, we\'d work through a broken back.";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 17)
         {
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 186);
               this._host.promoLineA = this._host.charName[this._host.gamChar] + ", I\'ve heard you crying about your";
               this._host.promoLineB = "sore " + this._host.textInjury[this._host.charInjured[this._host.gamChar]].toLowerCase() + " - but I don\'t buy it for a second!";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "You\'re just trying to get a few days off work!";
               this._host.promoLineB = "Well you\'re working today whether you like it or not...";
               if (this._host.promoReact == 0)
               {
                  this._host.gamSchedule[this._host.gamDate] = 1;
                  if (this._host.gamDate <= 44)
                  {
                     if (this._host.gamSchedule[this._host.gamDate + 4] == 2)
                     {
                        this._host.gamSchedule[this._host.gamDate] = 2;
                     }
                  }
                  if (this._host.gamDate > 4)
                  {
                     if (this._host.gamSchedule[this._host.gamDate - 4] == 2)
                     {
                        this._host.gamSchedule[this._host.gamDate] = 2;
                     }
                  }
                  this._host.GenerateArena();
                  this._host.charStat[this._host.gamChar][8] -= this._host.Rnd(1, 5);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 18)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", I\'ve noticed that you\'re";
               this._host.promoLineB = "still struggling with your injured " + this._host.textInjury[this._host.charInjured[this._host.gamChar]].toLowerCase() + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "How would you like to have surgery on it so that";
               this._host.promoLineB = "you can be back in the ring sooner than " + this._host.charInjuryTime[this._host.gamChar] + " weeks?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               if (this._host.charClause[this._host.gamChar][3] > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = "Since you have health cover, it";
                  this._host.promoLineB = "wouldn\'t even cost you anything!";
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
                  this._host.promoLineA = "Since you don\'t have health cover, you\'ll have";
                  this._host.promoLineB = "to pay $" + this._host.DisplayFigure(this._host.negPayOff) + " - but it should be worth it.";
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to take surgery!";
            this._host.optionB = "No, it will heal naturally.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               if (this._host.promoReact == 0)
               {
                  if (this._host.charClause[this._host.gamChar][3] == 0)
                  {
                     this._host.sCash.play();
                     this._host.gamBank -= this._host.negPayOff;
                  }
                  this._host.charInjuryTime[this._host.gamChar] = int(this._host.charInjuryTime[this._host.gamChar] / 2);
                  this._host.AdjustSchedule();
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.gamChar][8] += 1;
                  this._host.promoReact = 1;
               }
               this._host.promoLineA = "A wise decision. After taking surgery, you";
               if (this._host.charInjuryTime[this._host.gamChar] <= 1)
               {
                  this._host.promoLineB = "could be back as soon as next week!";
               }
               if (this._host.charInjuryTime[this._host.gamChar] > 1)
               {
                  this._host.promoLineB = "could be back in just " + this._host.charInjuryTime[this._host.gamChar] + " weeks!";
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "You\'re enjoying your time off, are you?";
               this._host.promoLineB = "I\'m not sure I even believe you\'re injured!";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 19)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", it seems that your";
               this._host.promoLineB = "injured " + this._host.textInjury[this._host.charInjured[this._host.gamChar]].toLowerCase() + " did a lot of damage?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "How would you like to have surgery on it to";
               this._host.promoLineB = "improve mobility and get you back to your old self?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               if (this._host.charClause[this._host.gamChar][3] > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = "Since you have health cover, it";
                  this._host.promoLineB = "wouldn\'t even cost you anything!";
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
                  this._host.promoLineA = "Since you don\'t have health cover, you\'ll have";
                  this._host.promoLineB = "to pay $" + this._host.DisplayFigure(this._host.negPayOff) + " - but it should be worth it.";
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to take surgery!";
            this._host.optionB = "No, it will heal naturally.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "A wise decision. With the right surgery,";
               this._host.promoLineB = "you\'ll be back better than ever before!";
               if (this._host.promoReact == 0)
               {
                  if (this._host.charClause[this._host.gamChar][3] == 0)
                  {
                     this._host.sCash.play();
                     this._host.gamBank -= this._host.negPayOff;
                  }
                  for (this._host.count = 2; this._host.count <= 6; this._host.charStat[this._host.gamChar][this._host.count] += this._host.PursueStat(this._host.charStat[this._host.gamChar][this._host.count], 99, 0), ++this._host.count)
                  {
                  }
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.gamChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, but you better get yourself back into";
               this._host.promoLineB = "shape because I\'m not running a charity for cripples!";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 20)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", aren\'t you tired of busting";
               this._host.promoLineB = "your ass in the gym to make slow progress?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 3);
               this._host.promoLineA = "For just $" + this._host.DisplayFigure(this._host.negPayOff) + ", I can hook you up with some";
               this._host.promoLineB = "steroids that will give you BIG results fast!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, give me some steroids!";
            this._host.optionB = "No, I prefer to make natural gains.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good for you. I\'m sure you\'ll feel the results";
               this._host.promoLineB = "in no time - and so will your opponents!";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  for (this._host.count = 2; this._host.count <= 6; this._host.charStat[this._host.gamChar][this._host.count] += this._host.Rnd(1, 5), ++this._host.count)
                  {
                  }
                  this._host.ChangeWeight(this._host.gamChar, 1);
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 0);
                  if (this._host.Rnd(0, 2) == 0)
                  {
                     this._host.gamPromo[this._host.gamDate] = 211;
                  }
                  this._host.charStat[this._host.gamChar][7] -= this._host.Rnd(1, 5);
                  this._host.charStat[this._host.gamChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, it\'s your choice - but how do you intend";
               this._host.promoLineB = "to compete with wrestlers who ARE using this stuff?!";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 21)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", you look like crap!";
               this._host.promoLineB = "Is the daily grind wearing you down?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 3);
               this._host.promoLineA = "For just $" + this._host.DisplayFigure(this._host.negPayOff) + ", I can hook you up with some";
               this._host.promoLineB = "painkillers that will make you feel invincible!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, give me some painkillers!";
            this._host.optionB = "No, I don\'t need any drugs.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good for you. Just pop a few of these pills and";
               this._host.promoLineB = "you\'ll have enough energy to wrestle all night!";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.charHealth[this._host.gamChar] = 100;
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 0);
                  if (this._host.Rnd(0, 2) == 0)
                  {
                     this._host.gamPromo[this._host.gamDate] = 211;
                  }
                  this._host.charStat[this._host.gamChar][7] -= this._host.Rnd(1, 5);
                  this._host.charStat[this._host.gamChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, it\'s your choice - but how do you intend";
               this._host.promoLineB = "to compete with wrestlers who ARE using this stuff?!";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 22)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I\'ve heard rumours that";
               this._host.promoLineB = "you\'re using performance enhancing drugs?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "I admire your desire to get ahead, but you can\'t";
               this._host.promoLineB = "jeopardize the reputation of " + this._host.fedName[this._host.fed] + "!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Before the press get hold of this, I figure we";
               this._host.promoLineB = "can put it behind us with a $" + this._host.DisplayFigure(this._host.negPayOff) + " fine?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, I\'ll pay a fine of $" + this._host.DisplayFigure(this._host.negPayOff) + ".";
            this._host.optionB = "No, I didn\'t do anything wrong!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "That\'s the mature response, " + this._host.charName[this._host.gamChar] + ".";
               this._host.promoLineB = "At least you\'re taking responsibility for your actions.";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] -= this._host.Rnd(1, 5);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "In that case, you leave me no choice but to";
               this._host.promoLineB = "take you off the show until this blows over!";
               if (this._host.promoReact == 0)
               {
                  this._host.gamSchedule[this._host.gamDate] = 0;
                  this._host.gamSchedule[this._host.gamDate + 1] = 0;
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.gamChar][8] -= this._host.Rnd(1, 5);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 23)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", you look like crap!";
               this._host.promoLineB = "Can\'t you cope with the schedule here?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Why don\'t you take the day off? You\'re";
               this._host.promoLineB = "no good to us in this condition anyway.";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Thank you, I think I need a break!";
            this._host.optionB = "No thanks, I don\'t need a break.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "Alright, we\'ll survive without you for today -";
               this._host.promoLineB = "but you better make up for it when you come back!";
               if (this._host.promoReact == 0)
               {
                  this._host.gamSchedule[this._host.gamDate] = 0;
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.gamChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Well, I admire your work ethic! Just make";
               this._host.promoLineB = "sure you don\'t burn yourself out.";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 24)
         {
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for showing up, " + this._host.charName[this._host.gamChar] + ", but I\'m afraid";
               this._host.promoLineB = "we couldn\'t find a spot for you on the card!";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Perhaps you should just take the day off and";
               this._host.promoLineB = "figure out how you can become a key player...";
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 10)
            {
               this._host.gamSchedule[this._host.gamDate] = 0;
               this._host.charStat[this._host.gamChar][1] = this._host.charStat[this._host.gamChar][1] - 1;
               this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
               this._host.charStat[this._host.gamChar][8] -= this._host.Rnd(1, 5);
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 25)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", I heard that you\'ve";
               this._host.promoLineB = "got a match against " + this._host.charName[this._host.gamOpponent[this._host.gamDate]] + " tonight?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -5);
               this._host.g = this._host.charGender[this._host.gamOpponent[this._host.gamDate]];
               this._host.promoLineA = "How would you like me to take " + this._host.Him[this._host.g].toLowerCase() + " out for you? Just";
               this._host.promoLineB = "give me $" + this._host.DisplayFigure(this._host.negPayOff) + " and I\'ll make sure " + this._host.He[this._host.g].toLowerCase() + " hobbles to the ring!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, weaken " + this._host.charName[this._host.gamOpponent[this._host.gamDate]] + " for me!";
            this._host.optionB = "No, that won\'t be necessary.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -5);
               this._host.g = this._host.charGender[this._host.gamOpponent[this._host.gamDate]];
               this._host.promoLineA = "No problem - consider the match won already! Once";
               this._host.promoLineB = "I\'m finished with " + this._host.Him[this._host.g].toLowerCase() + ", there won\'t be much left...";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.promoReact = 1;
                  this._host.v = this._host.gamOpponent[this._host.gamDate];
                  this._host.charHealth[this._host.v] = 0;
                  this._host.charInjured[this._host.v] = this._host.Rnd(1, 10);
                  this._host.charInjuryTime[this._host.v] = this._host.Rnd(1, 4);
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 1);
                  this._host.BecomeEnemies(this._host.gamChar, this._host.gamOpponent[this._host.gamDate], 1);
                  this._host.charStat[this._host.gamChar][7] -= this._host.Rnd(1, 5);
                  this._host.charStat[this._host.gamChar][8] += 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "In that case, perhaps I should take YOU out for";
               this._host.promoLineB = this._host.charName[this._host.gamOpponent[this._host.gamDate]] + "! I\'m getting paid no matter what...";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.BecomeFriends(this._host.negChar, this._host.gamOpponent[this._host.gamDate], 1);
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 2;
            }
         }
         if (this._host.matchPromo == 26)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", my beef with you";
               this._host.promoLineB = "has gone way beyond \'sports entertainment\'.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -5);
               this._host.promoLineA = "I\'m not interested in \'wrestling\' you anymore -";
               this._host.promoLineB = "I just want to kick your ass for real right here!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Alright, I\'ll take you on right now!";
            this._host.optionB = "No, I do all of my fighting in the ring.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -5);
               this._host.promoLineA = "Alright, let\'s settle this once and for all! The";
               this._host.promoLineB = "beating I\'m gonna give you is too extreme for TV...";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] -= this._host.Rnd(1, 5);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 2;
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -5);
               this._host.promoLineA = "Haha - I don\'t remember asking for your opinion, you coward!";
               this._host.promoLineB = "You\'re getting your ass kicked whether you like it or not...";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 2;
            }
         }
         if (this._host.matchPromo == 27)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", we\'ve taken each other";
               this._host.promoLineB = "to hell and back - and I for one am tired of it!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "How would you feel about burying the hatchet so that";
               this._host.promoLineB = "we can both get back to concentrating on our careers?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Alright, let\'s make peace.";
            this._host.optionB = "No, I\'m not through with you yet!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Great, I don\'t know about you but that\'s such a weight off";
               this._host.promoLineB = "my mind! Who knows? Perhaps we\'ll end up being friends...";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "You just reminded me why I hated you so much in the first";
               this._host.promoLineB = "place! I can\'t believe I thought I could reason with you...";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] -= this._host.Rnd(1, 5);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 28)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I want to talk to you";
               this._host.promoLineB = "about taking your career in a new direction...";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "How would you like to turn against the fans?";
               this._host.promoLineB = "It could give your career a whole new perspective!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to turn Heel!";
            this._host.optionB = "No, I\'d prefer to remain a Face.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Alright, I can\'t wait to see your dark side!";
               this._host.promoLineB = "The fans will go nuts if you wind them up properly.";
               if (this._host.promoReact == 0)
               {
                  this._host.SwitchAllegiance(this._host.gamChar, 1);
                  this._host.charEditBlock[this._host.gamChar] = 4;
                  this._host.gamPromo[this._host.NextFreeDate(this._host.gamDate)] = 230;
                  this._host.charStat[this._host.gamChar][1] = this._host.charStat[this._host.gamChar][1] - 1;
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.promoLineA = "OK, it was only a suggestion! You need to mix things";
                  this._host.promoLineB = "up somehow. Even heroes get boring after a while...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "Sorry, did I make it sound like you had a choice?";
                  this._host.promoLineB = "We need you to be a Heel now - so get used to it!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.SwitchAllegiance(this._host.gamChar, 1);
                     this._host.charEditBlock[this._host.gamChar] = 4;
                     this._host.gamPromo[this._host.NextFreeDate(this._host.gamDate)] = 230;
                     this._host.charStat[this._host.gamChar][1] = this._host.charStat[this._host.gamChar][1] - 1;
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 29)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I want to talk to you";
               this._host.promoLineB = "about taking your career in a new direction...";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "How would you like to become a fan favourite?";
               this._host.promoLineB = "It could make you more popular than ever!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to turn Face!";
            this._host.optionB = "No, I\'d prefer to remain a Heel.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "OK, we\'ll start portraying you in a positive light!";
               this._host.promoLineB = "The fans will appreciate a chance to get behind you.";
               if (this._host.promoReact == 0)
               {
                  this._host.SwitchAllegiance(this._host.gamChar, 0);
                  this._host.charEditBlock[this._host.gamChar] = 4;
                  this._host.gamPromo[this._host.NextFreeDate(this._host.gamDate)] = 229;
                  this._host.charStat[this._host.gamChar][1] += 1;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.promoLineA = "OK, it was only a suggestion! You need to mix";
                  this._host.promoLineB = "things up to prevent your act becoming stale...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "Sorry, did I make it sound like you had a choice?";
                  this._host.promoLineB = "We need you to be a Face now - so get used to it!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.SwitchAllegiance(this._host.gamChar, 0);
                     this._host.charEditBlock[this._host.gamChar] = 4;
                     this._host.gamPromo[this._host.NextFreeDate(this._host.gamDate)] = 229;
                     this._host.charStat[this._host.gamChar][1] += 1;
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 30)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", don\'t you ever get tired";
               this._host.promoLineB = "of jumping through hoops for the fans?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -16);
               this._host.promoLineA = "Why don\'t you join me on the wild side and";
               this._host.promoLineB = "forget about being a role model to those ingrates?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, it\'s about time I turned Heel!";
            this._host.optionB = "No, I\'m happy as a Face.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Good for you! Don\'t let anybody hold you down.";
               this._host.promoLineB = "Nice guys finish last in a business like this...";
               if (this._host.promoReact == 0)
               {
                  this._host.SwitchAllegiance(this._host.gamChar, 1);
                  this._host.charEditBlock[this._host.gamChar] = 4;
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 1);
                  this._host.gamPromo[this._host.NextFreeDate(this._host.gamDate)] = 230;
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Haha, I should have known that would be your response!";
               this._host.promoLineB = "Puppets like you don\'t have the balls to be different.";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 31)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", why do you go through";
               this._host.promoLineB = "your career with a chip on your shoulder?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I\'m sure the fans would embrace the chance to";
               this._host.promoLineB = "get behind you if you lightened up a little?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, it\'s about time I turned Face!";
            this._host.optionB = "No, I\'m more comfortable as a Heel.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good for you! Your life is about to change for the";
               this._host.promoLineB = "better! Your attitude determines your latitude...";
               if (this._host.promoReact == 0)
               {
                  this._host.SwitchAllegiance(this._host.gamChar, 0);
                  this._host.charEditBlock[this._host.gamChar] = 4;
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 1);
                  this._host.gamPromo[this._host.NextFreeDate(this._host.gamDate)] = 229;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "That\'s a shame. I thought you had potential, but I";
               this._host.promoLineB = "guess you\'ll waste your life like all the others...";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 32)
         {
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "You obviously didn\'t get the memo, " + this._host.charName[this._host.gamChar] + ", but the";
               this._host.promoLineB = "\'" + this._host.textMove[this._host.fedBannedMove[this._host.fed] - 200] + "\' move is banned in " + this._host.fedName[this._host.fed] + "!";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Since you can\'t play by the rules, I\'ll have to pull";
               this._host.promoLineB = "you off next week\'s show and fine you $" + this._host.DisplayFigure(this._host.negPayOff) + ".";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.gamSchedule[this._host.gamDate + 1] = 0;
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 33)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "We all like to see a spectacle, " + this._host.charName[this._host.gamChar] + ",";
               this._host.promoLineB = "but you made a hell of a mess out there tonight!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Before the venue sues us for damages, I figure";
               this._host.promoLineB = "we can placate them with a fine of $" + this._host.DisplayFigure(this._host.negPayOff) + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Alright, I\'ll pay for the damage.";
            this._host.optionB = "No, that\'s not my responsibility!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Thanks, this should help to clear things up.";
               this._host.promoLineB = "Try to tone down the carnage in future!";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Well if you can\'t behave responsibly then";
               this._host.promoLineB = "I\'ll just have to pull you off next week\'s show!";
               if (this._host.promoReact == 0)
               {
                  this._host.gamSchedule[this._host.gamDate + 1] = 0;
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 34)
         {
            this._host.namer = this._host.weapName[this._host.charProp[this._host.gamChar]].toLowerCase();
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 186);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", we\'re going to market a";
               this._host.promoLineB = this._host.namer + " and we\'d like YOU to promote it!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "If you could just plug it on a " + this._host.fedName[this._host.charFed[this._host.gamChar]];
               this._host.promoLineB = "show, we\'d be willing to pay you $" + this._host.DisplayFigure(this._host.negPayOff) + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d love to endorse a " + this._host.namer + "!";
            this._host.optionB = "No, I\'m only interested in promoting myself.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Great, we\'ll give you a free " + this._host.namer + " to keep!";
               this._host.promoLineB = "Just be sure to mention it whenever you can...";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank += this._host.negPayOff;
                  this._host.gamPromo[this._host.NextFreeDate(this._host.gamDate)] = 238;
                  this._host.charEditBlock[this._host.gamChar] = 10;
                  this._host.charStat[this._host.gamChar][7] -= this._host.Rnd(1, 5);
                  this._host.charStat[this._host.gamChar][8] += this._host.Rnd(1, 5);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, we\'ll just find somebody else to promote it!";
               this._host.promoLineB = "You obviously don\'t have enough business sense anyway...";
               if (this._host.promoReact == 0)
               {
                  this._host.charProp[this._host.gamChar] = 0;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 35)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", a lot has changed since";
               this._host.promoLineB = "we first signed you to a $" + this._host.DisplayFigure(this._host.charSalary[this._host.gamChar]) + " per week contract...";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 481);
               this._host.promoLineA = "How would you feel about taking a pay cut? If you";
               this._host.promoLineB = "want to stay here, you\'ll have to make sacrifices.";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Alright, I\'ll accept a pay cut.";
            this._host.optionB = "No, pay me what you agreed!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for being a team player, " + this._host.charName[this._host.gamChar] + "!";
               this._host.promoLineB = "I\'ll never forget what you did for this company...";
               if (this._host.promoReact == 0)
               {
                  this._host.charSalary[this._host.gamChar] = int(this._host.charSalary[this._host.gamChar] / 2);
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] += this._host.Rnd(1, 5);
                  this._host.charStat[this._host.gamChar][8] -= this._host.Rnd(1, 5);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 186);
               this._host.promoLineA = "Well if you insist on being a financial drain on";
               this._host.promoLineB = "this company then I\'ll just have to cut you off!";
               if (this._host.promoReact == 0)
               {
                  this._host.MoveChar(this._host.gamChar, 7);
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.gamChar][8] -= this._host.Rnd(1, 5);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 36)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I\'m sure you agree that";
               this._host.promoLineB = "things aren\'t working out too well for you here?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "How would you feel about terminating our agreement so";
               this._host.promoLineB = "that we can go our separate ways without wasting time?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, let\'s terminate the contract.";
            this._host.optionB = "No, I want to see the contract out!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "I\'m glad you agree. It\'s a shame to end things like this,";
               this._host.promoLineB = "but it would be even worse if we dragged out the inevitable!";
               if (this._host.promoReact == 0)
               {
                  this._host.MoveChar(this._host.gamChar, 7);
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Alright, I have to admire your enthusiasm!";
               this._host.promoLineB = "Let\'s see if we can turn things around...";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 37)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 480);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", have you ever heard";
               this._host.promoLineB = "of a wrestler called \'" + this._host.charName[this._host.negVariable] + "\'?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "We\'re thinking of bringing " + this._host.Him[this._host.g].toLowerCase() + " to " + this._host.fedName[this._host.fed] + ",";
               this._host.promoLineB = "so I\'d be interested to know what you think about that?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, you should hire " + this._host.Him[this._host.g].toLowerCase() + "!";
            this._host.optionB = "No, " + this._host.He[this._host.g].toLowerCase() + " doesn\'t belong here.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Alright, we\'ll pull out all the stops to make it happen!";
               this._host.promoLineB = "It seems " + this._host.He[this._host.g].toLowerCase() + " has a friend waiting for " + this._host.Him[this._host.g].toLowerCase() + " here in you...";
               if (this._host.promoReact == 0)
               {
                  this._host.MoveChar(this._host.negVariable, this._host.fed);
                  this._host.BecomeFriends(this._host.gamChar, this._host.negVariable, 1);
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Alright, I suppose it\'s not worth pursuing " + this._host.Him[this._host.g].toLowerCase() + ".";
               this._host.promoLineB = "Thank you for giving us your honest opinion.";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negVariable, 1);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 38)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 480);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", what\'s your opinion of " + this._host.charName[this._host.negVariable] + "?";
               this._host.promoLineB = "You must have come across " + this._host.Him[this._host.g].toLowerCase() + " at " + this._host.fedName[this._host.fed] + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = this._host.His[this._host.g] + " contract is coming up soon and we\'re";
               this._host.promoLineB = "not sure whether to renew it or not?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, you should keep " + this._host.Him[this._host.g].toLowerCase() + "!";
            this._host.optionB = "No, " + this._host.He[this._host.g].toLowerCase() + " doesn\'t belong here.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Alright, we\'ll do our best to keep " + this._host.Him[this._host.g].toLowerCase() + " here!";
               this._host.promoLineB = "I\'m sure " + this._host.He[this._host.g].toLowerCase() + " will appreciate your support...";
               if (this._host.promoReact == 0)
               {
                  this._host.GenerateContract(this._host.negVariable);
                  this._host.BecomeFriends(this._host.gamChar, this._host.negVariable, 1);
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Alright, I suppose it\'s time " + this._host.He[this._host.g].toLowerCase() + " moved on.";
               this._host.promoLineB = "Thank you for giving us your honest opinion.";
               if (this._host.promoReact == 0)
               {
                  this._host.MoveChar(this._host.negVariable, 7);
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negVariable, 1);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 39)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, have you ever heard of a wrestler called";
               this._host.promoLineB = "\'" + this._host.charName[this._host.negVariable] + "\' from " + this._host.fedName[this._host.charFed[this._host.negVariable]] + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I\'m sure we could do the gimmick better, so how";
               this._host.promoLineB = "would you like to become our own version of " + this._host.Him[this._host.g].toLowerCase() + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s imitate " + this._host.charName[this._host.negVariable] + "!";
            this._host.optionB = "No, I already have my own identity.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Great, let\'s show them how it\'s done! Anything";
               this._host.promoLineB = this._host.fedName[this._host.charFed[this._host.negVariable]] + " can do, we can do better.";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.gamChar, 1, -1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.promoLineA = "I understand your reservations, but it\'s not about";
                  this._host.promoLineB = "who has the idea FIRST - it\'s who has it BEST!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.CopyCostumes(0, this._host.gamChar);
                     this._host.ChangeAttitude(this._host.gamChar, -1, 0);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "Well, " + this._host.fedName[this._host.fed] + " needs you to be more";
                  this._host.promoLineB = "like " + this._host.charName[this._host.negVariable] + " so you better get used to it!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.gamChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.gamChar][1] == 0)
               {
                  this._host.GenerateGimmick(this._host.gamChar, this._host.negVariable);
                  this._host.GenerateAttacks(this._host.gamChar, this._host.negVariable);
                  this._host.GenerateMoves(this._host.gamChar, this._host.negVariable);
                  if (this._host.charStat[this._host.gamChar][1] < this._host.charStat[this._host.negVariable][1])
                  {
                     this._host.charStat[this._host.gamChar][1] += 1;
                  }
                  if (this._host.charStat[this._host.gamChar][1] > this._host.charStat[this._host.negVariable][1])
                  {
                     this._host.charStat[this._host.gamChar][1] = this._host.charStat[this._host.gamChar][1] - 1;
                  }
                  this._host.charEditBlock[this._host.gamChar] = 1;
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 40)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", don\'t you ever get tired";
               this._host.promoLineB = "of saying what they want you to say?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, -8);
               this._host.promoLineA = "Once the mic is in your hand, YOU have all the";
               this._host.promoLineB = "power - so why don\'t you say what you really think?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'ll go off script!";
            this._host.optionB = "No, I like the angles I\'m given.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Haha, good for you! I can\'t wait";
               this._host.promoLineB = "to hear what you have to say...";
               if (this._host.promoReact == 0)
               {
                  this._host.gamPromo[this._host.gamDate] = 243;
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, just carry on spewing the meaningless";
               this._host.promoLineB = "lines that they give you like the robot you are!";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 41)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.negVariable] + " thinks " + this._host.He[this._host.g].toLowerCase() + " owns this place";
               this._host.promoLineB = "and has been giving a lot of people a hard time!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, -5);
               this._host.promoLineA = "Would you consider taking " + this._host.Him[this._host.g].toLowerCase() + " out for us?";
               this._host.promoLineB = "There\'s $" + this._host.DisplayFigure(this._host.negPayOff) + " in it for you if you do!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, I\'ll teach " + this._host.charName[this._host.negVariable] + " a lesson!";
            this._host.optionB = "No, I don\'t have a problem with " + this._host.charName[this._host.negVariable] + ".";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.g = this._host.charGender[this._host.gamOpponent[this._host.gamDate]];
               this._host.promoLineA = "Thanks for doing this! It\'ll be worth it";
               this._host.promoLineB = "to see that bully get what " + this._host.He[this._host.g].toLowerCase() + " deserves...";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank += this._host.negPayOff;
                  this._host.promoReact = 1;
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 1);
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negVariable, 1);
                  this._host.BecomeEnemies(this._host.negChar, this._host.negVariable, 1);
                  this._host.charStat[this._host.gamChar][7] -= this._host.Rnd(1, 5);
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 2;
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "Well anybody willing to defend " + this._host.charName[this._host.negVariable];
               this._host.promoLineB = "is an enemy of MINE! You better watch your back...";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.BecomeFriends(this._host.negChar, this._host.negVariable, 1);
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 42)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 1, 0);
               this._host.promoLineA = "Hey, do you know who stole my clothes?";
               this._host.promoLineB = "I can\'t go out there looking like this!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 0, 0);
               this._host.promoLineA = "Haha, it\'s an improvement if you ask me! But I suppose";
               this._host.promoLineB = "I could sell your stuff back to you for $" + this._host.DisplayFigure(this._host.negPayOff) + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, just give me back my clothes!";
            this._host.optionB = "No, I don\'t care about it that much.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Haha, I suppose this is more than I would have";
               this._host.promoLineB = "got for selling them so thanks for that!";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.promoReact = 1;
                  this._host.CopyCostumes(0, this._host.gamChar);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.gamChar][8] += 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "In that case you won\'t mind if I sell them!";
               this._host.promoLineB = "Enjoy wrestling in your underwear, you vagrant...";
               if (this._host.promoReact == 0)
               {
                  this._host.charEditBlock[this._host.gamChar] = 1;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] -= this._host.Rnd(1, 5);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 43)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, do you know who stole my clothes?";
               this._host.promoLineB = "I can\'t go out there looking like this!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Would you be willing to sell me your gear";
               this._host.promoLineB = "if I paid $" + this._host.DisplayFigure(this._host.negPayOff) + " for your trouble?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, you can have my clothes for $" + this._host.DisplayFigure(this._host.negPayOff) + ".";
            this._host.optionB = "No, find clothes from somewhere else!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for this - you just saved my life!";
               this._host.promoLineB = "I hope I can do the same for you some time...";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank += this._host.negPayOff;
                  this._host.promoReact = 1;
                  this._host.CopyCostumes(this._host.gamChar, this._host.negChar);
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 1);
                  this._host.StripCostume(this._host.gamChar, 1);
                  this._host.StripCostume(this._host.gamChar, 2);
                  this._host.charEditBlock[this._host.gamChar] = 1;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Thanks for nothing! If you want me to";
               this._host.promoLineB = "show my ass, I ought to kick yours!";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 44)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 0, -6);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I\'ve gotten into a mess with";
               this._host.promoLineB = "my finances and desperately need some money!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Since we\'re such good friends and all, I was";
               this._host.promoLineB = "hoping you\'d be able to lend me $" + this._host.DisplayFigure(this._host.negPayOff) + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Alright, here\'s $" + this._host.DisplayFigure(this._host.negPayOff) + ".";
            this._host.optionB = "No, I don\'t have $" + this._host.DisplayFigure(this._host.negPayOff) + " to spare!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for this - you just saved my life!";
               this._host.promoLineB = "I hope I can do the same for you some time...";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.promoReact = 1;
                  this._host.charStat[this._host.gamChar][7] += this._host.Rnd(1, 5);
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "You find out who your real friends are at times";
               this._host.promoLineB = "like these - and it seems you aren\'t one of mine!";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] -= this._host.Rnd(1, 5);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 45)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", how are you doing?";
               this._host.promoLineB = "I heard you were having money trouble?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Since we\'re such good friends, I\'d be happy";
               this._host.promoLineB = "to give you $" + this._host.DisplayFigure(this._host.negPayOff) + " to get back on your feet?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Thanks, I could really use $" + this._host.DisplayFigure(this._host.negPayOff) + "!";
            this._host.optionB = "No, I don\'t need any money.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "No problem - I like to look after my friends!";
               this._host.promoLineB = "I know that you would do the same for me...";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank += this._host.negPayOff;
                  this._host.promoReact = 1;
                  this._host.charStat[this._host.negChar][7] += this._host.Rnd(1, 5);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.gamChar][8] += this._host.Rnd(1, 5);
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Alright, I just thought I would offer.";
               this._host.promoLineB = "I know how tough this business can be!";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 46)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 0, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", there\'s more to this";
               this._host.promoLineB = "business than what goes on in the ring!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Why don\'t you join me and some of the";
               this._host.promoLineB = "other guys for a drink to unwind?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Alright, one drink wouldn\'t hurt!";
            this._host.optionB = "No, I\'m not here to make friends.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Cool, let\'s trade some war stories! It";
               this._host.promoLineB = "would be great to get to know the real you...";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 1);
                  this._host.charHealth[this._host.gamChar] = 0;
                  this._host.charHealth[this._host.negChar] = 0;
                  this._host.charStat[this._host.gamChar][7] -= this._host.Rnd(1, 5);
                  this._host.charStat[this._host.gamChar][8] += this._host.Rnd(1, 5);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "So you think you\'re better than everybody else?";
               this._host.promoLineB = "We\'ll see how that theory holds up in the ring!";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 47)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "You better watch the company you keep, " + this._host.charName[this._host.gamChar] + "!";
               this._host.promoLineB = this._host.charName[this._host.negVariable] + " is a friend of yours but an enemy of mine.";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.negChar, this._host.negVariable, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -5);
               this._host.promoLineA = "I\'m inclined to believe that you\'re just as bad,";
               this._host.promoLineB = "but if you give " + this._host.Him[this._host.g].toLowerCase() + " up I\'ll leave you alone?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yeah, I never really liked " + this._host.charName[this._host.negVariable] + "!";
            this._host.optionB = "No, I\'ll never take your side over " + this._host.His[this._host.g].toLowerCase() + ".";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Haha, that asshole doesn\'t have a friend in the";
               this._host.promoLineB = "world now! I guess you\'re cooler than I thought.";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 1);
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negVariable, 1);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10 && this._host.negVerdict > 0)
            {
               this._host.go = 1;
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -5);
               this._host.promoLineA = "You\'re willing to take a bullet for " + this._host.charName[this._host.negVariable] + "?";
               this._host.promoLineB = "Haha, that coward would never do the same for you!";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10 && this._host.negVerdict < 0)
            {
               this._host.go = 2;
            }
         }
         if (this._host.matchPromo == 48)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", you may think it\'s hypocritical for";
               this._host.promoLineB = this._host.fedName[this._host.fed] + " to pontificate about \'bullying\'?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -5);
               this._host.promoLineA = "After all, what we do here is organized bullying!";
               this._host.promoLineB = "I certainly enjoy pushing people like you around.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "But it would be good for the reputation of the sport if";
               this._host.promoLineB = "we pretended we don\'t like bullying and spoke out against it?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s do an anti-bullying campaign!";
            this._host.optionB = "No, that would be laughably hypocritical.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Great, perhaps we could also get a foul-mouthed and";
               this._host.promoLineB = "misogynistic rapper onboard to help convey the message!";
               if (this._host.promoReact == 0)
               {
                  this._host.gamPromo[this._host.gamDate] = 268;
                  this._host.fedPop[this._host.fed] += 1;
                  this._host.charStat[this._host.gamChar][1] += 1;
                  this._host.ChangeAttitude(this._host.gamChar, 1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "It\'s more \'hypocritical\' when you claim you want to get";
               this._host.promoLineB = "over and then waste opportunities like this to go mainstream!";
               if (this._host.promoReact == 0)
               {
                  this._host.fedPop[this._host.fed] = this._host.fedPop[this._host.fed] - 1;
                  this._host.charStat[this._host.gamChar][1] = this._host.charStat[this._host.gamChar][1] - 1;
                  this._host.ChangeAttitude(this._host.gamChar, -1, -1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 49)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", kids all over the country";
               this._host.promoLineB = "are breaking their necks trying to imitate you!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Do you think you could speak out against it before";
               this._host.promoLineB = "it damages the reputation of " + this._host.fedName[this._host.fed] + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, I\'ll tell them not to try this at home.";
            this._host.optionB = "No, I used to imitate wrestlers when I was a kid!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good, I know you got where you are today by wrestling";
               this._host.promoLineB = "in backyards but it\'s best not to encourage others.";
               if (this._host.promoReact == 0)
               {
                  this._host.gamPromo[this._host.gamDate] = 269;
                  this._host.fedPop[this._host.fed] += 1;
                  this._host.charStat[this._host.gamChar][1] += 1;
                  this._host.ChangeAttitude(this._host.gamChar, 1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -12);
               this._host.promoLineA = "Well if you won\'t toe the company line then";
               this._host.promoLineB = "the kids can imitate you sitting at home!";
               if (this._host.promoReact == 0)
               {
                  this._host.gamSchedule[this._host.gamDate] = 0;
                  this._host.fedPop[this._host.fed] = this._host.fedPop[this._host.fed] - 1;
                  this._host.charStat[this._host.gamChar][1] = this._host.charStat[this._host.gamChar][1] - 1;
                  this._host.ChangeAttitude(this._host.gamChar, -1, -1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 50)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               if (this._host.negVariable == 1)
               {
                  this._host.promoLineA = "Listen, we\'d like to film a \'" + this._host.charName[this._host.gamChar] + "\' movie";
               }
               if (this._host.negVariable == 2)
               {
                  this._host.promoLineA = "Listen, we\'d like to develop a \'" + this._host.charName[this._host.gamChar] + "\' videogame";
               }
               if (this._host.negVariable == 3)
               {
                  this._host.promoLineA = "Listen, we\'d like to publish a \'" + this._host.charName[this._host.gamChar] + "\' book";
               }
               if (this._host.negVariable == 4)
               {
                  this._host.promoLineA = "Listen, we\'d like to release the \'" + this._host.charName[this._host.gamChar] + "\' theme song";
               }
               if (this._host.negVariable == 5)
               {
                  this._host.promoLineA = "Listen, we\'d like to make a \'" + this._host.charName[this._host.gamChar] + "\' action figure";
               }
               if (this._host.negVariable == 6)
               {
                  this._host.promoLineA = "Listen, we\'d like to release a \'" + this._host.charName[this._host.gamChar] + "\' clothing line";
               }
               if (this._host.negVariable == 7)
               {
                  this._host.promoLineA = "Listen, we\'d like to concoct a \'" + this._host.charName[this._host.gamChar] + "\' fragrance";
               }
               this._host.promoLineB = "and we\'re willing to pay $" + this._host.DisplayFigure(this._host.negPayOff) + " for the rights?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, accept $" + this._host.DisplayFigure(this._host.negPayOff) + " for " + this._host.textRights[this._host.negVariable] + " rights.";
            this._host.optionB = "No, you can\'t have my " + this._host.textRights[this._host.negVariable] + " rights.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charClause[this._host.gamChar][1] > 0 && this._host.gamRights[this._host.negVariable] == 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = "Great, thanks for your co-operation. This " + this._host.textRights[this._host.negVariable] + " will";
                  this._host.promoLineB = "make the \'" + this._host.charName[this._host.gamChar] + "\' brand more popular than ever!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.sCash.play();
                     this._host.gamBank += this._host.negPayOff;
                     this._host.charStat[this._host.gamChar][1] += 1;
                     this._host.ChangeAttitude(this._host.gamChar, -1, 1);
                     this._host.promoReact = 1;
                  }
               }
               if (this._host.charClause[this._host.gamChar][1] == 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "Oh, your contract states that you don\'t actually";
                  this._host.promoLineB = "own the " + this._host.textRights[this._host.negVariable] + " rights anyway? Never mind...";
               }
               if (this._host.gamRights[this._host.negVariable] > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "Oh, I see that you already sold the";
                  this._host.promoLineB = this._host.textRights[this._host.negVariable] + " rights for $" + this._host.DisplayFigure(this._host.gamRights[this._host.negVariable]) + "? Never mind...";
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Fine, your " + this._host.textRights[this._host.negVariable] + " rights weren\'t worth $" + this._host.DisplayFigure(this._host.negPayOff) + " anyway!";
               this._host.promoLineB = "It\'s impossible to do business with you morons...";
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 && this._host.gamRights[this._host.negVariable] == 0 && this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.gamRights[this._host.negVariable] = this._host.negPayOff;
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 51)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", have you ever";
               this._host.promoLineB = "considered coming out as a homosexual?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I hear it\'s very fashionable these days, so we";
               this._host.promoLineB = "need more homosexuality at " + this._host.fedName[this._host.fed] + "!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, it\'s about time I came out!";
            this._host.optionB = "No, I\'m not homosexual.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Fantastic! When I was looking for homosexuals,";
               this._host.promoLineB = "you were the first person that came to mind...";
               if (this._host.promoReact == 0)
               {
                  this._host.gamPromo[this._host.gamDate] = 291;
                  this._host.ChangeAttitude(this._host.gamChar, 1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "Well if you\'ve got a problem with homosexuals then";
                  this._host.promoLineB = "you should probably stay away from this business!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.gamSchedule[this._host.gamDate] = 0;
                     this._host.ChangeAttitude(this._host.gamChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "Sorry, did I make it sound like you have a choice?";
                  this._host.promoLineB = "We need you to be gay so stop being so homophobic!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.gamPromo[this._host.gamDate] = 291;
                     this._host.ChangeAttitude(this._host.gamChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 52)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", it seems the venue for tonight\'s";
               this._host.promoLineB = "show has suffered a power cut so there\'s no light!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Do you think it\'s still worth fumbling around in";
               this._host.promoLineB = "the dark or would you prefer to cancel your match?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, nothing can stop me competing!";
            this._host.optionB = "No, I don\'t want to wrestle in the dark.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good for you! These things happen sometimes,";
               this._host.promoLineB = "but you have to turn them to your advantage.";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.gamChar, 1, 0);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.promoLineA = "Alright, I suppose there\'s no point if nobody can see";
                  this._host.promoLineB = "anything! Missing a show will ruin your momentum though...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.gamSchedule[this._host.gamDate] = 0;
                     this._host.charStat[this._host.gamChar][1] = this._host.charStat[this._host.gamChar][1] - 1;
                     this._host.ChangeAttitude(this._host.gamChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I don\'t care if you\'re afraid of the dark, we";
                  this._host.promoLineB = "need you to go out there and compete no matter what!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.gamChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.gamBlackOut = 1;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo > 100 && this._host.matchPromo < 200)
         {
            this._host.RecruitmentMeetings();
         }
         if (this._host.matchPromo > 200 && this._host.matchPromo < 300)
         {
            this._host.CareerMissions();
         }
      }

      public function NextStage(newStage:int):void
      {
         if (this._host.screen == 71 || this._host.screen == 72)
         {
            if (newStage >= 3 && newStage <= 4)
            {
               if (this._host.negStage == 0)
               {
                  this._host.negChanged = 1;
               }
               else
               {
                  this._host.negChanged = 0;
               }
            }
         }
         this._host.negStage = newStage;
         this._host.negSignTim = 0;
         this._host.promoPage = 1;
         this._host.promoTim = -10;
         this._host.promoReact = 0;
         if (newStage == 1)
         {
            this._host.foc = 1;
         }
      }

      public function ChangeAttitude(char:int, attitude:int, happiness:int):void
      {
         this._host.charStat[char][7] += attitude;
         this._host.charStat[char][8] += happiness;
         if (this._host.charStat[char][7] > 99)
         {
            this._host.charStat[char][7] = 99;
         }
         if (this._host.charStat[char][8] > 99)
         {
            this._host.charStat[char][8] = 99;
         }
      }

      public function FindBoardMeetings():void
      {
         this._host.fed = this._host.charFed[this._host.gamChar];
         this._host.negChar = this._host.fedOwner[this._host.fed];
         this._host.negTopic = 0;
         this._host.negSetting = 1;
         this._host.negView = 0;
         if (this._host.gamPaid[1] == 0)
         {
            this._host.randy = this._host.Rnd(0, 15);
            if (this._host.optPurchases > 0 && this._host.gamOnline > 0 && this._host.optDevice >= 2)
            {
               if (this._host.randy == 0 || this._host.randy == 2 && this._host.optDevice == 5)
               {
                  this._host.negTopic = -1;
               }
               if (this._host.randy == 1 && this._host.optAds > 0)
               {
                  this._host.negTopic = -2;
               }
            }
            if (this._host.randy == 2 && this._host.gamOnline == 0 && this._host.optDevice >= 2 && this._host.optDevice <= 4)
            {
               this._host.negTopic = -3;
            }
         }
         this._host.randy = this._host.Rnd(0, 20);
         if (this._host.randy == 0 && this._host.gamDate <= 44 && this._host.gamSchedule[this._host.gamDate + 4] <= 2)
         {
            this._host.negTopic = 26;
         }
         if (this._host.randy == 1 && this._host.gamDate <= 43 && this._host.gamSchedule[this._host.gamDate + 3] <= 2 && this._host.gamSchedule[this._host.gamDate + 4] <= 2 && this._host.gamSchedule[this._host.gamDate + 5] <= 2)
         {
            this._host.negTopic = 27;
         }
         if (this._host.eFatality > 0)
         {
            this._host.negTopic = 25;
         }
         if (this._host.gamMission == 0 && this._host.gamDate <= 40)
         {
            this._host.char = this._host.fedChamp[this._host.fed][1];
            if (this._host.char > 0)
            {
               this._host.randy = this._host.Rnd(0, 50);
               if (this._host.randy >= 9 && this._host.randy <= 15 && this._host.charStat[this._host.char][1] < this._host.fedPop[this._host.fed] && this._host.charStat[this._host.char][1] < 90)
               {
                  this._host.negTopic = 201;
               }
               if (this._host.randy >= 2 && this._host.randy <= 8)
               {
                  if (this._host.charStat[this._host.char][this._host.randy] <= 75)
                  {
                     this._host.negTopic = 200 + this._host.randy;
                  }
               }
            }
            this._host.randy = this._host.Rnd(0, 20);
            if (this._host.randy == 0 && this._host.gamBank < 1000000 || this._host.gamBank < 0)
            {
               this._host.negTopic = 209;
            }
            if (this._host.randy == 1 && this._host.fedPop[this._host.fed] < 90 && this._host.fed != this._host.fedLeader)
            {
               this._host.negTopic = 210;
            }
            if (this._host.randy == 2)
            {
               this._host.negTopic = 211;
            }
            if (this._host.randy == 3 && this._host.fedSize[this._host.fed] < 36 || this._host.randy >= 6 && this._host.randy <= 10 && this._host.fedSize[this._host.fed] < 24)
            {
               this._host.negTopic = 213;
            }
            if (this._host.randy == 4 && this._host.fedSize[this._host.fed] > 24 || this._host.randy >= 6 && this._host.randy <= 10 && this._host.fedSize[this._host.fed] > 36)
            {
               this._host.negTopic = 214;
            }
            if (this._host.CountGender(this._host.fed, 1) == 0 && this._host.negTopic == 0 && this._host.Rnd(0, 2) == 0)
            {
               this._host.negTopic = 212;
            }
         }
         if (this._host.gamMeetings == 2)
         {
            if (this._host.gamMission > 0 && this._host.gamDate >= this._host.gamDeadline)
            {
               this._host.negTopic = 251;
            }
            if (this._host.gamMission >= 1 && this._host.gamMission <= 8 && this._host.fedChamp[this._host.fed][1] > 0)
            {
               if (this._host.charStat[this._host.fedChamp[this._host.fed][1]][this._host.gamMission] >= this._host.gamTarget)
               {
                  this._host.negTopic = 250;
               }
            }
            if (this._host.gamMission == 9 && this._host.gamBank >= this._host.gamTarget)
            {
               this._host.negTopic = 250;
            }
            if (this._host.gamMission == 10 && this._host.fedPop[this._host.fed] >= this._host.gamTarget)
            {
               this._host.negTopic = 250;
            }
            if (this._host.gamMission == 11)
            {
               if (this._host.charFed[this._host.gamTarget] == this._host.fed)
               {
                  this._host.negTopic = 250;
               }
            }
            if (this._host.gamMission == 12)
            {
               if (this._host.CountGender(this._host.fed, 1) > 0)
               {
                  this._host.negTopic = 250;
               }
            }
            if (this._host.gamMission == 13 && this._host.fedSize[this._host.fed] >= this._host.gamTarget)
            {
               this._host.negTopic = 250;
            }
            if (this._host.gamMission == 14 && this._host.fedSize[this._host.fed] <= this._host.gamTarget)
            {
               this._host.negTopic = 250;
            }
            if (this._host.gamMission == 15 && this._host.gamPaid[1] > 0)
            {
               this._host.negTopic = 250;
            }
         }
         if (this._host.negTopic == 0 && this._host.gamDate <= 44 && this._host.gamSchedule[this._host.gamDate + 4] <= 2)
         {
            this._host.randy = this._host.Rnd(0, this._host.no_feds * 10);
            if (this._host.keySpace > 0)
            {
               this._host.randy = this._host.Rnd(1, this._host.no_feds);
            }
            if (this._host.randy >= 1 && this._host.randy <= this._host.no_feds && this._host.randy != this._host.fed && this._host.randy != 8)
            {
               this._host.negChar = this._host.fedBooker[this._host.randy];
               this._host.negTopic = 28;
            }
         }
         if (this._host.negTopic == 0)
         {
            this._host.chance = 200;
            if (this._host.fed == 7)
            {
               this._host.chance /= 2;
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.keyP > 0)
            {
               this._host.randy = this._host.Rnd(1, this._host.no_feds);
            }
            if (this._host.randy >= 1 && this._host.randy <= this._host.no_feds && this._host.randy != this._host.fed && this._host.randy != 8)
            {
               this._host.fed = this._host.randy;
               this._host.negChar = this._host.fedBooker[this._host.fed];
               this._host.negTopic = 2;
            }
         }
         if (this._host.negTopic == 0)
         {
            this._host.randy = this._host.Rnd(0, 110 - this._host.fedPop[this._host.fed]);
            if (this._host.randy == 0)
            {
               this._host.negChar = this._host.fedBooker[8];
               this._host.negTopic = 50;
            }
         }
         if (this._host.gamMeetings == 2)
         {
            if (this._host.negChar > 0 && this._host.negChar != this._host.gamChar && this._host.negTopic != 0)
            {
               this._host.screen = 70;
            }
            else
            {
               this._host.gamMeetings += 1;
               this._host.FindMeetings();
            }
         }
      }

      public function FindStaffMeetings():void
      {
         this._host.fed = this._host.charFed[this._host.gamChar];
         this._host.negChar = this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])];
         this._host.negTopic = 0;
         this._host.negSetting = this._host.Rnd(0, 1);
         trace("Finding staff meetings for " + this._host.charName[this._host.negChar]);
         if (this._host.negChar != this._host.gamChar && this._host.charVacant[this._host.negChar] == 0)
         {
            this._host.randy = this._host.Rnd(0, 30);
            if (this._host.randy == 0)
            {
               this._host.negTopic = 5;
            }
            if (this._host.randy == 1)
            {
               this._host.negTopic = 6;
            }
            if (this._host.randy == 2)
            {
               this._host.negTopic = 7;
            }
            if (this._host.randy == 4)
            {
               this._host.negTopic = 9;
            }
            if (this._host.randy == 5)
            {
               this._host.negTopic = 10;
            }
            if (this._host.randy == 6)
            {
               this._host.negTopic = 11;
            }
            if (this._host.randy == 7)
            {
               this._host.negTopic = 12;
            }
            if (this._host.randy == 8)
            {
               this._host.negTopic = this._host.Rnd(22, 23);
            }
            if (this._host.randy == 9 && this._host.TitleHolder(this._host.negChar) == 0)
            {
               this._host.negTopic = 32;
            }
            this._host.chance = 100 - this._host.StatAverage(this._host.negChar, 0);
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy == 0)
            {
               this._host.negTopic = 42;
            }
            this._host.randy = this._host.Rnd(0, 100);
            if (this._host.randy <= this._host.charGender[this._host.char] * 10 && this._host.gamBank > 0)
            {
               this._host.negTopic = 43;
            }
            this._host.v = this._host.charRelationship[this._host.negChar][2];
            this._host.randy = this._host.Rnd(0, 30);
            if (this._host.randy <= 1 && this._host.v > 0)
            {
               if (this._host.TitleHolder(this._host.char) == 0)
               {
                  this._host.negTopic = 14;
               }
            }
            if (this._host.randy == 2 && this._host.v == 0 && this._host.charRole[this._host.negChar] == 1)
            {
               this._host.negTopic = 13;
            }
            if (this._host.randy >= 3 && this._host.randy <= 7 && this._host.v > 0)
            {
               if (this._host.charLimb[this._host.negChar][1][1] != this._host.charLimb[this._host.v][1][1])
               {
                  this._host.negTopic = 117;
               }
            }
            this._host.v = this._host.charRelationship[this._host.negChar][1];
            this._host.randy = this._host.Rnd(0, 30);
            if (this._host.randy == 0 && this._host.v > 0)
            {
               this._host.negTopic = 16;
            }
            if (this._host.randy == 1 && this._host.v > 0)
            {
               this._host.negTopic = 33;
            }
            if (this._host.randy == 2 && this._host.v == 0 && this._host.charRole[this._host.negChar] == 1)
            {
               this._host.negTopic = 15;
            }
            this._host.chance = (this._host.charStat[this._host.negChar][7] - 30) / 3;
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.charHealth[this._host.negChar] < 50 && this._host.charInjured[this._host.negChar] == 0)
            {
               if (this._host.randy == 0)
               {
                  this._host.negTopic = 17;
               }
               if (this._host.randy == 1)
               {
                  this._host.negTopic = 21;
               }
            }
            if (this._host.randy == 2 || this._host.randy == 3 && this._host.charTraining[this._host.negChar] > 0)
            {
               if (this._host.PhysicalAverage(this._host.negChar) < 80)
               {
                  this._host.negTopic = 20;
               }
            }
            if (this._host.charInjured[this._host.negChar] > 0)
            {
               this._host.randy = this._host.Rnd(0, 5);
               if (this._host.randy == 0 && this._host.charInjuryTime[this._host.negChar] > 1)
               {
                  this._host.negTopic = 18;
               }
               if (this._host.randy == 1 && this._host.PhysicalAverage(this._host.negChar) < 80)
               {
                  this._host.negTopic = 19;
               }
            }
            this._host.chance = this._host.charStat[this._host.negChar][7] - 30;
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.gamSchedule[this._host.gamDate] > 0 && this._host.gamBank > 0)
            {
               if (this._host.randy == 0 || this._host.randy <= 1 && this._host.TitleHolder(this._host.negChar) > 0)
               {
                  this._host.negTopic = 36;
               }
            }
            if (this._host.randy == 2 && this._host.gamBank > 0)
            {
               this._host.negTopic = 44;
            }
            if (this._host.randy == 3 && this._host.gamSchedule[this._host.gamDate] > 0 && this._host.gamBank > 0 && this._host.charFlesh[this._host.negChar][1][1] != 1)
            {
               this._host.negTopic = 35;
            }
            this._host.chance = this._host.charStat[this._host.negChar][8] - 30;
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy == 0 && this._host.charContract[this._host.negChar] > 1 && this._host.TitleHolder(this._host.negChar) == 0)
            {
               this._host.negTopic = 46;
            }
            this._host.negVariable = this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])];
            if (this._host.negVariable != this._host.gamChar && this._host.negVariable != this._host.negChar)
            {
               this._host.chance = (this._host.charStat[this._host.negChar][7] - 30) / 2;
               this._host.randy = this._host.Rnd(-1, this._host.chance);
               if (Boolean(this._host.FindRivalry(this._host.negChar, this._host.negVariable, 1)) && this._host.negTopic == 0)
               {
                  this._host.negTopic = 41;
               }
               if (this._host.randy <= 0 && this._host.charSalary[this._host.negVariable] > this._host.charSalary[this._host.negChar])
               {
                  this._host.negTopic = 37;
               }
               if (this._host.randy >= 1 && this._host.randy <= 3)
               {
                  if (this._host.charClause[this._host.negVariable][this._host.randy] > this._host.charClause[this._host.negChar][this._host.randy])
                  {
                     this._host.negTopic = 37 + this._host.randy;
                  }
               }
            }
            this._host.chance = this._host.charContract[this._host.negChar];
            if (this._host.fed == 7)
            {
               this._host.chance = 100 - this._host.StatAverage(this._host.negChar, 1);
            }
            if (this._host.gamMission == 14)
            {
               this._host.chance /= 2;
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy == 0 && (this._host.charContract[this._host.negChar] >= 4 || this._host.fed == 7) && this._host.negTopic == 0)
            {
               this._host.negTopic = 1000;
               this._host.negSetting = 1;
               this._host.negVariable = this._host.negChar;
               do
               {
                  this._host.negChar = this._host.fedBooker[this._host.Rnd(1, this._host.no_feds)];
               }
               while (this._host.negChar == this._host.fedBooker[this._host.fed] || this._host.negChar == this._host.fedBooker[7]);

            }
         }
         if (this._host.negChar == this._host.gamChar)
         {
            this._host.negChar = 0;
         }
         trace("negChar=" + this._host.negChar + " negTopic=" + this._host.negTopic);
         if (this._host.gamMeetings == 3)
         {
            if (this._host.negTopic != 0 && this._host.negChar > 0 && this._host.negChar != this._host.gamChar)
            {
               this._host.screen = 70;
            }
            else
            {
               this._host.gamMeetings += 1;
               this._host.screen = 20;
            }
         }
      }

      public function FindBookedMatchMeetings():void
      {
         trace("Finding post-match meetings");
         this._host.fed = this._host.charFed[this._host.gamChar];
         this._host.negChar = 0;
         this._host.negTopic = 0;
         this._host.negSetting = this._host.Rnd(0, 1);
         if (this._host.matchDamages > 0 && this._host.matchSmashes == 0 && this._host.no_items > 0 && this._host.gamBank > 0)
         {
            this._host.randy = this._host.Rnd(1, this._host.no_items * 100);
            if (this._host.randy <= this._host.matchDamages)
            {
               this._host.negChar = this._host.fedOwner[this._host.fed];
               this._host.negTopic = 34;
               this._host.negSetting = 1;
            }
         }
         if (this._host.negChar == this._host.gamChar)
         {
            this._host.negChar = 0;
         }
         if ((this._host.negTopic == 0 || this._host.negChar == 0) && this._host.Rnd(0, 1) == 0)
         {
            this._host.FindStaffMeetings();
         }
      }

      public function PrepareBookingTopic():void
      {
         trace("Preparing topic " + this._host.negTopic);
         this._host.negInfo = this._host.negChar;
         if (this._host.negTopic == 5)
         {
            this._host.CopyCharacter(this._host.negChar, 0);
            this._host.GenerateCostume(this._host.negChar, 1);
         }
         if (this._host.negTopic == 6)
         {
            this._host.CopyCharacter(this._host.negChar, 0);
            this._host.GenerateHairStyle(this._host.negChar);
            if (this._host.Rnd(0, 2) == 0)
            {
               this._host.GenerateHairColour(this._host.negChar);
            }
            if (this._host.Rnd(0, 2) == 0)
            {
               this._host.GenerateBeard(this._host.negChar);
            }
         }
         if (this._host.negTopic == 35)
         {
            this._host.CopyCharacter(this._host.negChar, 0);
            this._host.StripCostume(this._host.negChar, 1);
            this._host.StripCostume(this._host.negChar, 2);
         }
         if (this._host.negTopic == 117)
         {
            this._host.CopyCharacter(this._host.negChar, 0);
            this._host.CopyCostumes(this._host.charRelationship[this._host.negChar][2], this._host.negChar);
         }
         if (this._host.negTopic == 13 || this._host.negTopic == 15 || this._host.negTopic == 22)
         {
            trace("Finding ideal partner/manager");
            do
            {
               this._host.newbie = this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])];
               this._host.satisfied = 1;
               this._host.randy = this._host.Rnd(0, 3);
               if (this._host.randy == 1 && this._host.charRelationship[this._host.negChar][3] > 0 && this._host.charFed[this._host.charRelationship[this._host.negChar][3]] == this._host.fed)
               {
                  this._host.newbie = this._host.charRelationship[this._host.negChar][3];
               }
               if (this._host.randy == 2 && this._host.charRelationship[this._host.negChar][5] > 0 && this._host.charFed[this._host.charRelationship[this._host.negChar][5]] == this._host.fed)
               {
                  this._host.newbie = this._host.charRelationship[this._host.negChar][5];
               }
               if (this._host.charHeel[this._host.newbie] != this._host.charHeel[this._host.negChar] && this._host.Rnd(0, 1) == 0)
               {
                  this._host.satisfied = 0;
               }
               if ((this._host.negTopic == 13 || this._host.negTopic == 22) && this._host.charRole[this._host.newbie] != 1)
               {
                  this._host.satisfied = 0;
               }
               if (this._host.negTopic == 15 && this._host.charRole[this._host.newbie] != 2 && this._host.Rnd(0, 1) == 0)
               {
                  this._host.satisfied = 0;
               }
               if (this._host.negTopic == 13 && this._host.charRelationship[this._host.newbie][2] > 0)
               {
                  this._host.satisfied = 0;
               }
               if (this._host.negTopic == 22 && this._host.charRelationship[this._host.newbie][1] > 0)
               {
                  this._host.satisfied = 0;
               }
               if (this._host.newbie == this._host.charRelationship[this._host.negChar][4] || this._host.newbie == this._host.charRelationship[this._host.negChar][6])
               {
                  this._host.satisfied = 0;
               }
               if (this._host.negChar == this._host.charRelationship[this._host.newbie][4] || this._host.negChar == this._host.charRelationship[this._host.newbie][6])
               {
                  this._host.satisfied = 0;
               }
               if (this._host.newbie == this._host.gamChar || this._host.newbie == this._host.negChar)
               {
                  this._host.satisfied = 0;
               }
            }
            while (this._host.satisfied == 0);

            if (this._host.negTopic == 13)
            {
               this._host.charRelationship[this._host.negChar][2] = this._host.newbie;
            }
            if (this._host.negTopic == 15)
            {
               this._host.charRelationship[this._host.negChar][1] = this._host.newbie;
            }
            this._host.negInfo = this._host.negVariable;
            if (this._host.negTopic == 22)
            {
               this._host.negVariable = this._host.negChar;
               this._host.negChar = this._host.newbie;
               this._host.negInfo = this._host.negChar;
               this._host.CopyCharacter(this._host.negChar, 0);
               this._host.CopyCostumes(this._host.negVariable, this._host.negChar);
            }
         }
         if (this._host.negTopic == 19)
         {
            do
            {
               this._host.negVariable = this._host.Rnd(2, 6);
            }
            while (this._host.charStat[this._host.negChar][this._host.negVariable] >= 80);

         }
         if (this._host.negTopic == 23 || this._host.negTopic == 211)
         {
            do
            {
               this._host.negVariable = this._host.Rnd(1, this._host.no_chars);
            }
            while (this._host.charFed[this._host.negVariable] == 0 || this._host.charFed[this._host.negVariable] == this._host.fed || this._host.negVariable == this._host.fedOwner[this._host.fed]);

            if (this._host.negTopic == 23)
            {
               this._host.CopyCharacter(this._host.negChar, 0);
               this._host.CopyCostumes(this._host.negVariable, this._host.negChar);
            }
            this._host.negInfo = this._host.negVariable;
         }
         if (this._host.negTopic == 32)
         {
            do
            {
               this._host.negVariable = this._host.Rnd(1, 3);
            }
            while (this._host.negVariable == this._host.charRole[this._host.negChar]);

         }
         if (this._host.negTopic == 50)
         {
            this._host.negVariable = this._host.Rnd(1, this._host.no_rights);
            if (this._host.negVariable == 7)
            {
               this._host.negVariable = 2;
            }
            if (this._host.negVariable == 2 && this._host.charFed[13] != this._host.charFed[this._host.gamChar])
            {
               this._host.negChar = 13;
            }
         }
      }

      public function BookingMeetingScripts():void
      {
         if (this._host.matchPromo == -3)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", what do you hope to achieve";
               this._host.promoLineB = "by disconnecting yourself from the outside world?!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "You may not have a pro license, but you could at least";
               this._host.promoLineB = "go online and get some sponsors to fund your career?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, I\'ll go online to get sponsored.";
            this._host.optionB = "No, I don\'t want any sponsors.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good for you! Get out of here and come back when you have";
               this._host.promoLineB = "internet access. You\'ll achieve a lot more that way...";
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Well if you insist on being disconnected, don\'t be";
               this._host.promoLineB = "surprised if this business disconnects itself from YOU!";
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == -2)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", the advertisements from";
               this._host.promoLineB = "your sponsors make it hard to enjoy the show!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Why don\'t you stand on your own two feet";
               this._host.promoLineB = "and invest in a professional license?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to invest in a Pro license!";
            this._host.optionB = "No, I need the support of those sponsors.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good for you! Go and get your professional license.";
               this._host.promoLineB = "The show will be even better with a clear view.";
               if (this._host.promoTim > 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.optPurchases > 0)
                  {
                     this._host.BuyProduct(this._host.productUpgrade);
                  }
                  else
                  {
                     this._host.VisitStore();
                  }
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "If other people are paying your way then THEY";
               this._host.promoLineB = "are the ones that are really running the show...";
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == -1)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", don\'t you think it\'s";
               this._host.promoLineB = "about time you got a professional license?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "I\'m sure you don\'t enjoy all the limitations that are";
               this._host.promoLineB = "being placed on you, so why not fulfill your potential?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to invest in a Pro license!";
            this._host.optionB = "No, I\'m only interested in what I can get for free.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good for you! Go and get your professional license. If";
               this._host.promoLineB = "you\'re serious about this then you should do it properly.";
               if (this._host.promoTim > 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.optPurchases > 0)
                  {
                     this._host.BuyProduct(this._host.productUpgrade);
                  }
                  else
                  {
                     this._host.VisitStore();
                  }
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "You\'re not even willing to invest in your own career,";
               this._host.promoLineB = "but you expect everybody else to? Good luck with that!";
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 1 && this._host.fed == 7)
         {
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Welcome to our training facility, " + this._host.charName[this._host.gamChar] + "!";
               this._host.promoLineB = "I understand you\'ll be replacing me as head coach?";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, -8);
               this._host.promoLineA = "We have around " + this._host.fedSize[this._host.fed] + " students here - ranging from";
               this._host.promoLineB = "wounded old veterans to young kids just starting.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Wherever they came from, it\'s your job to";
               this._host.promoLineB = "make sure they end up somewhere better!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Make them look good in that ring and one of the";
               this._host.promoLineB = "big companies might come calling with an offer.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Although with some of these ingrates, you may not even";
               this._host.promoLineB = "know what they\'re up to until you see it in the news!";
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "While I\'m stepping down from the day-to-day";
               this._host.promoLineB = "running of things, I\'m staying on as a supervisor.";
            }
            if (this._host.promoPage == 7 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "I\'ll be checking in from time to time to";
               this._host.promoLineB = "make sure you\'re not screwing things up!";
            }
            if (this._host.promoPage == 8 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "But ultimately we\'re on the same side and we";
               this._host.promoLineB = "both want what\'s best for these kids, right?";
            }
            if (this._host.promoPage == 9 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I wish you the best of luck and I hope you";
               this._host.promoLineB = "enjoy running the show as much as I did.";
            }
            if (this._host.promoPage == 10)
            {
               this._host.promoFoc = this._host.matchPlayer;
            }
            if (this._host.promoPage >= 10 && this._host.promoTim > 30)
            {
               this._host.MoveChar(this._host.negChar, 8);
               this._host.fedOwner[this._host.fed] = this._host.negChar;
               this._host.MoveChar(this._host.gamChar, this._host.fed);
               this._host.fedBooker[this._host.fed] = this._host.gamChar;
               if (this._host.charStat[this._host.gamChar][1] < this._host.fedPop[this._host.fed] - 10)
               {
                  this._host.charStat[this._host.gamChar][1] = this._host.fedPop[this._host.fed] - 10;
               }
               this._host.gamSaved = 0;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 1 && this._host.fed != 7 && this._host.gamPaid[1] > 0)
         {
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Welcome to " + this._host.fedName[this._host.fed] + ", " + this._host.charName[this._host.gamChar] + "!";
               this._host.promoLineB = "I understand you\'ll be replacing me as booker?";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = this._host.fedName[this._host.fed] + " is currently behind";
               this._host.promoLineB = this._host.fedName[this._host.fedLeader] + " with ratings of " + this._host.fedPop[this._host.fed] + "%.";
               if (this._host.fed == this._host.fedLeader)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = this._host.fedName[this._host.fed] + " is currently the world\'s leading";
                  this._host.promoLineB = "brand of wrestling with ratings of " + this._host.fedPop[this._host.fed] + "%.";
               }
               if (this._host.fed == this._host.fedLoser)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = this._host.fedName[this._host.fed] + " is currently the world\'s worst";
                  this._host.promoLineB = "brand of wrestling with ratings of " + this._host.fedPop[this._host.fed] + "%.";
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, -8);
               this._host.promoLineA = "You\'ve been brought in to improve on that";
               this._host.promoLineB = "and help " + this._host.fedName[this._host.fed] + " gain ground!";
               if (this._host.fed == this._host.fedLeader)
               {
                  this._host.promoLineA = "It\'s now your responsibility to ensure that";
                  this._host.promoLineB = "things stay that way for a long time to come!";
               }
               if (this._host.fed == this._host.fedLoser)
               {
                  this._host.promoLineA = "You\'ve been brought in to turn that around";
                  this._host.promoLineB = "and make " + this._host.fedName[this._host.fed] + " a viable brand!";
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "There\'s $" + this._host.DisplayFigure(this._host.gamBank) + " available to invest in";
               this._host.promoLineB = "the talent you need to get the job done.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Although I\'m stepping down from the day-to-day";
               this._host.promoLineB = "running of things, I\'m staying on as the owner.";
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "I\'ll be checking in from time to time to";
               this._host.promoLineB = "make sure you\'re not screwing things up!";
            }
            if (this._host.promoPage == 7 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "But ultimately we\'re on the same side and we";
               this._host.promoLineB = "both want this company to succeed, right?";
            }
            if (this._host.promoPage == 8 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I wish you the best of luck and I hope you";
               this._host.promoLineB = "enjoy running the show as much as I did.";
            }
            if (this._host.promoPage == 9)
            {
               this._host.promoFoc = this._host.matchPlayer;
            }
            if (this._host.promoPage >= 9 && this._host.promoTim > 30)
            {
               this._host.MoveChar(this._host.negChar, 8);
               this._host.fedOwner[this._host.fed] = this._host.negChar;
               this._host.MoveChar(this._host.gamChar, this._host.fed);
               this._host.fedBooker[this._host.fed] = this._host.gamChar;
               this._host.gamSaved = 0;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 1 && this._host.fed != 7 && this._host.gamPaid[1] == 0)
         {
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "I\'m sure you\'re not happy about being forced to";
               this._host.promoLineB = "take over a lowly show like " + this._host.fedName[this._host.fed] + "?";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "To be honest, I\'m not thrilled to be";
               this._host.promoLineB = "handing over the reins to you either!";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "The fact that you don\'t even have a professional";
               this._host.promoLineB = "license doesn\'t exactly fill me with confidence.";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "And I\'m sure you\'ll find that nobody else will be";
               this._host.promoLineB = "enthusiastic about doing business with you either.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "But it\'s a start I suppose, and perhaps";
               this._host.promoLineB = "you\'ll grow into the role eventually.";
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Although I\'m stepping down from the day-to-day";
               this._host.promoLineB = "running of things, I\'m staying on as the owner.";
            }
            if (this._host.promoPage == 7 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "I\'ll be checking in from time to time to";
               this._host.promoLineB = "make sure you\'re not screwing things up!";
            }
            if (this._host.promoPage == 8 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "But ultimately we\'re on the same side and we";
               this._host.promoLineB = "both want this company to succeed, right?";
            }
            if (this._host.promoPage == 9 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I wish you the best of luck and I hope you";
               this._host.promoLineB = "enjoy running the show as much as I did.";
            }
            if (this._host.promoPage == 10)
            {
               this._host.promoFoc = this._host.matchPlayer;
            }
            if (this._host.promoPage >= 10 && this._host.promoTim > 30)
            {
               this._host.MoveChar(this._host.negChar, 8);
               this._host.fedOwner[this._host.fed] = this._host.negChar;
               this._host.MoveChar(this._host.gamChar, this._host.fed);
               this._host.fedBooker[this._host.fed] = this._host.gamChar;
               if (this._host.charStat[this._host.gamChar][1] < this._host.fedPop[this._host.fed] - 10)
               {
                  this._host.charStat[this._host.gamChar][1] = this._host.fedPop[this._host.fed] - 10;
               }
               this._host.gamSaved = 0;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 2)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I\'m thinking of stepping down";
               this._host.promoLineB = "from the day-to-day running of " + this._host.fedName[this._host.fed] + "...";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               if (this._host.fed == 7 || this._host.fedPop[this._host.charFed[this._host.gamChar]] > this._host.fedPop[this._host.fed])
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = "We\'re impressed with what with you\'ve achieved at";
                  this._host.promoLineB = this._host.fedName[this._host.charFed[this._host.gamChar]] + " and we need your input here!";
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "You\'re wasted at " + this._host.fedName[this._host.charFed[this._host.gamChar]] + ", but we";
                  this._host.promoLineB = "believe you could thrive at a company like ours!";
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = this._host.fedName[this._host.fed] + " is currently behind";
               this._host.promoLineB = this._host.fedName[this._host.fedLeader] + " with ratings of " + this._host.fedPop[this._host.fed] + "%.";
               if (this._host.fed == this._host.fedLeader)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = this._host.fedName[this._host.fed] + " is currently the world\'s leading";
                  this._host.promoLineB = "brand of wrestling with ratings of " + this._host.fedPop[this._host.fed] + "%.";
               }
               if (this._host.fed == this._host.fedLoser)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = this._host.fedName[this._host.fed] + " is currently the world\'s worst";
                  this._host.promoLineB = "brand of wrestling with ratings of " + this._host.fedPop[this._host.fed] + "%.";
               }
               if (this._host.fed == 7)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
                  this._host.promoLineA = "This is where we train new kids hoping to get signed,";
                  this._host.promoLineB = "as well as rehabilitating veterans who lost their way.";
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "It would be your job to improve on that";
               this._host.promoLineB = "and help " + this._host.fedName[this._host.fed] + " gain ground!";
               if (this._host.fed == this._host.fedLeader)
               {
                  this._host.promoLineA = "It would be your responsibility to ensure that";
                  this._host.promoLineB = "things stay that way for a long time to come!";
               }
               if (this._host.fed == this._host.fedLoser)
               {
                  this._host.promoLineA = "We\'d need you to turn that around and";
                  this._host.promoLineB = "make " + this._host.fedName[this._host.fed] + " a viable brand!";
               }
               if (this._host.fed == 7)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = "Wherever they came from, it would be YOUR job to";
                  this._host.promoLineB = "make sure their next destination is a better one.";
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "And we can invest $" + this._host.DisplayFigure(this._host.negPayOff) + " to make it happen.";
               this._host.promoLineB = "So what do you say - are you up to the task?";
               if (this._host.fed == 7)
               {
                  this._host.promoLineA = "You might even make a little profit when they get signed!";
                  this._host.promoLineB = "So do you think you\'re ready to inspire a new generation?";
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'d like to take control of " + this._host.fedName[this._host.fed] + "!";
            this._host.optionB = "No, I\'m happy at " + this._host.fedName[this._host.charFed[this._host.gamChar]] + ".";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Great, then I guess this desk is now yours! I\'m";
               this._host.promoLineB = "staying on as the owner so I\'ll see you around...";
               if (this._host.fed == 7)
               {
                  this._host.promoLineB = "staying on as a supervisor so I\'ll see you around...";
               }
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.sSignature.play();
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Then " + this._host.fedName[this._host.charFed[this._host.gamChar]] + " is where you\'ll always be! You";
               this._host.promoLineB = "lack the ambition to be part of " + this._host.fedName[this._host.fed] + "...";
               if (this._host.fed == 7)
               {
                  this._host.promoLineA = "Well, the kids will be disappointed to hear that.";
                  this._host.promoLineB = "It seems you\'ve forgotten where you came from?";
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.fedOwner[this._host.charFed[this._host.gamChar]], 1);
                  this._host.MoveChar(this._host.negChar, 8);
                  this._host.fedOwner[this._host.fed] = this._host.negChar;
                  this._host.MoveChar(this._host.gamChar, this._host.fed);
                  this._host.fedBooker[this._host.fed] = this._host.gamChar;
                  if (this._host.charStat[this._host.gamChar][1] < this._host.fedPop[this._host.fed])
                  {
                     this._host.charStat[this._host.gamChar][1] += 1;
                  }
                  if (this._host.charStat[this._host.gamChar][1] > this._host.fedPop[this._host.fed])
                  {
                     this._host.charStat[this._host.gamChar][1] = this._host.charStat[this._host.gamChar][1] - 1;
                  }
                  if (this._host.fed != 7)
                  {
                     this._host.sCash.play();
                     this._host.gamBank = this._host.negPayOff;
                  }
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 3)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", don\'t you think it\'s about";
               this._host.promoLineB = "time I turned against the fans and became a bad guy?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, you should turn Heel!";
            this._host.optionB = "No, we need you as a Face.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks, a change of perspective is just what I need!";
               this._host.promoLineB = "It\'ll be great to indulge my dark side for once...";
               if (this._host.promoReact == 0)
               {
                  this._host.SwitchAllegiance(this._host.negChar, 1);
                  this._host.charEditBlock[this._host.negChar] = 4;
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.promoLineA = "Alright, it was only a suggestion!";
                  this._host.promoLineB = "Even heroes get boring after a while...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have creative control, so if I want to be";
                  this._host.promoLineB = "a villain then that\'s exactly what I\'ll be!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.SwitchAllegiance(this._host.negChar, 1);
                     this._host.charEditBlock[this._host.negChar] = 4;
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 4)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", don\'t you think it\'s about";
               this._host.promoLineB = "time I embraced the fans and became a good guy?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, you should turn Face!";
            this._host.optionB = "No, we need you as a Heel.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks, a change of perspective is just what I need!";
               this._host.promoLineB = "It\'ll be great to have the support of the fans for once.";
               if (this._host.promoReact == 0)
               {
                  this._host.SwitchAllegiance(this._host.negChar, 0);
                  this._host.charEditBlock[this._host.negChar] = 4;
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.promoLineA = "Alright, it was only a suggestion! I just";
                  this._host.promoLineB = "thought we needed to mix things up a little...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have creative control, so if I want to be";
                  this._host.promoLineB = "a hero then that\'s exactly what I\'ll be!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.SwitchAllegiance(this._host.negChar, 0);
                     this._host.charEditBlock[this._host.negChar] = 4;
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 5)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", what do you think of the new";
               this._host.promoLineB = "costume I put together? Shall I wear it in the ring?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, that costume is perfect for you!";
            this._host.optionB = "No, that costume doesn\'t suit you.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I knew you\'d like it! A change of appearance";
               this._host.promoLineB = "could be just what I need to stand out.";
               if (this._host.promoReact == 0)
               {
                  this._host.charEditBlock[this._host.negChar] = 1;
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.promoLineA = "Alright, it was only a suggestion! You have to";
                  this._host.promoLineB = "reinvent yourself to stay relevant in this business.";
                  if (this._host.promoReact == 0)
                  {
                     for (this._host.coz = 1; this._host.coz <= 3; this._host.CopyCostume(0, this._host.coz, this._host.negChar, this._host.coz, 1), ++this._host.coz)
                     {
                     }
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have creative control, so I think you\'ll";
                  this._host.promoLineB = "find that I can wear whatever I want!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charEditBlock[this._host.negChar] = 1;
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 6)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", what do you think of my new";
               this._host.promoLineB = "hairstyle? Shall I wear it like this in the ring?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, keep your hair like that!";
            this._host.optionB = "No, that hairstyle doesn\'t suit you.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I knew you\'d like it! A change of appearance";
               this._host.promoLineB = "could be just what I need to stand out.";
               if (this._host.promoReact == 0)
               {
                  this._host.charEditBlock[this._host.negChar] = 1;
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.promoLineA = "Alright, it was only a suggestion!";
                  this._host.promoLineB = "I just felt like I needed a change...";
                  if (this._host.promoReact == 0)
                  {
                     for (this._host.coz = 1; this._host.coz <= 3; this._host.CopyCostume(0, this._host.coz, this._host.negChar, this._host.coz, 1), ++this._host.coz)
                     {
                     }
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "Well it\'s too late now! You should have";
                  this._host.promoLineB = "said something before I cut my hair...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charEditBlock[this._host.negChar] = 1;
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 7)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, I\'m not sure the name \'" + this._host.charName[this._host.negChar] + "\'";
               this._host.promoLineB = "captures the essence of my character...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.charName[0] = this._host.GenerateName(this._host.negChar);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Wouldn\'t it be better if I was";
               this._host.promoLineB = "called something like \'" + this._host.charName[0] + "\'?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, \'" + this._host.charName[0] + "\' is the perfect name for you!";
            this._host.optionB = "No, \'" + this._host.charName[this._host.negChar] + "\' is a good name.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I knew you\'d like it! I can\'t wait to";
               this._host.promoLineB = "hear the fans chanting my new name...";
               if (this._host.promoReact == 0)
               {
                  this._host.charName[this._host.negChar] = this._host.charName[0];
                  this._host.charEditBlock[this._host.negChar] = 2;
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
                  if (this._host.FirstWord(this._host.charTeamName[this._host.negChar]) == "Team")
                  {
                     this._host.charTeamName[this._host.negChar] = "Team " + this._host.ShortName(this._host.charName[this._host.negChar], 1);
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.promoLineA = "Alright, it was only a suggestion! I don\'t";
                  this._host.promoLineB = "want to be called \'" + this._host.charName[this._host.negChar] + "\' forever...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have creative control, so I suggest";
                  this._host.promoLineB = "you get used to calling me \'" + this._host.charName[0] + "\'!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charName[this._host.negChar] = this._host.charName[0];
                     this._host.charEditBlock[this._host.negChar] = 2;
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 8)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", what do you think of the";
               this._host.promoLineB = "facial hair I\'ve grown to celebrate \'Movember\'?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, you should sport a moustache!";
            this._host.optionB = "Shave it off - it doesn\'t suit you.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for letting me do this to raise awareness!";
               this._host.promoLineB = "I\'m sure the fans will get a kick out of it too...";
               if (this._host.promoReact == 0)
               {
                  this._host.charEditBlock[this._host.negChar] = 1;
                  this._host.fedPop[this._host.fed] += this._host.Rnd(0, 1);
                  this._host.charStat[this._host.negChar][1] += this._host.Rnd(0, 1);
                  this._host.ChangeAttitude(this._host.negChar, 1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.promoLineA = "But this could have raised awareness of prostate cancer!";
                  this._host.promoLineB = "Some things are more important than wrestling...";
                  if (this._host.promoReact == 0)
                  {
                     for (this._host.coz = 1; this._host.coz <= 3; this._host.CopyCostume(0, this._host.coz, this._host.negChar, this._host.coz, 1), ++this._host.coz)
                     {
                     }
                     this._host.fedPop[this._host.fed] -= this._host.Rnd(0, 1);
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have creative control, so I can do";
                  this._host.promoLineB = "whatever I want with my own facial hair!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charEditBlock[this._host.negChar] = 1;
                     this._host.ChangeAttitude(this._host.negChar, -1, 1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 9)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", what do you think of this new";
               this._host.promoLineB = "song I found? Shall I use it for my entrance?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.PlayTheme(this._host.Rnd(1, this._host.sTheme.length - 1), 0, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, that\'s the perfect track for you!";
            this._host.optionB = "No, that music isn\'t suitable.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I knew you\'d like it! A new theme song";
               this._host.promoLineB = "could be just what I need to stand out.";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.promoLineA = "Are you really that out of touch?";
                  this._host.promoLineB = "This song will top the charts one day!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have creative control, so I think you\'ll";
                  this._host.promoLineB = "find I can use whatever music I want!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.negChar][1] > 0)
               {
                  this._host.charTheme[this._host.negChar] = this._host.chThemePlaying;
                  this._host.charEditBlock[this._host.negChar] = 6;
                  this._host.charDeviceTheme[this._host.negChar] = "";
                  this._host.charThemeName[this._host.negChar] = "None";
                  this._host.charLight[this._host.negChar] = this._host.Rnd(0, this._host.no_lights);
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 10)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", I was thinking of changing the way";
               this._host.promoLineB = "I conduct myself in the ring with a few new gestures?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, whatever makes you feel comfortable!";
            this._host.optionB = "No, you already have an established identity.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for letting me express myself! Sometimes HOW";
               this._host.promoLineB = "you do something is more important than WHAT you do...";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.promoLineA = "OK, I was only trying to express myself! HOW you";
                  this._host.promoLineB = "do something is more important than WHAT you do...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have creative control, so I think you\'ll";
                  this._host.promoLineB = "find I can act however I want to act!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.negChar][1] > 0)
               {
                  this._host.charTheme[0] = this._host.charTheme[this._host.negChar];
                  this._host.charProp[0] = this._host.charProp[this._host.negChar];
                  this._host.GenerateGimmick(this._host.negChar, 0);
                  this._host.charEditBlock[this._host.negChar] = 5;
                  this._host.charTheme[this._host.negChar] = this._host.charTheme[0];
                  this._host.charProp[this._host.negChar] = this._host.charProp[0];
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 11)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", don\'t you think it\'s about";
               this._host.promoLineB = "time I added some new attacks to my repertoire?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, try out some new attacks!";
            this._host.optionB = "No, stick to what you know.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good, it\'s important for a fighter to adapt!";
               this._host.promoLineB = "I can\'t wait to show you my new techniques...";
               if (this._host.promoReact == 0)
               {
                  this._host.GenerateAttacks(this._host.negChar, 0);
                  this._host.charEditBlock[this._host.negChar] = 7;
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.promoLineA = "Alright, it was only a suggestion! I know I\'m";
                  this._host.promoLineB = "capable of doing more than the same old routine...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have creative control, so I think you\'ll";
                  this._host.promoLineB = "find I can do whatever I want in the ring!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.GenerateAttacks(this._host.negChar, 0);
                     this._host.charEditBlock[this._host.negChar] = 7;
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 12)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", don\'t you think it\'s about";
               this._host.promoLineB = "time I added some new moves to my repertoire?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, try out some new moves!";
            this._host.optionB = "No, stick to what you know.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good, it\'s important for a wrestler to evolve!";
               this._host.promoLineB = "I can\'t wait to show you my new finisher...";
               if (this._host.promoReact == 0)
               {
                  this._host.GenerateMoves(this._host.negChar, 0);
                  this._host.charEditBlock[this._host.negChar] = 8;
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.promoLineA = "Alright, it was only a suggestion! I know I\'m";
                  this._host.promoLineB = "capable of doing more than the same old routine...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have creative control, so I think you\'ll";
                  this._host.promoLineB = "find I can do whatever I want in the ring!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.GenerateMoves(this._host.negChar, 0);
                     this._host.charEditBlock[this._host.negChar] = 8;
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 13)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 480);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.charRelationship[this._host.negChar][2]] + " and I were thinking";
               this._host.promoLineB = "that we would make a pretty good team?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, you should form a team with " + this._host.charName[this._host.charRelationship[this._host.negChar][2]] + "!";
            this._host.optionB = "No, I don\'t see you as a team.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for this opportunity, " + this._host.charName[this._host.gamChar] + "!";
               this._host.promoLineB = "I\'m sure we can make it work for both of us.";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.negChar, 1, 1);
                  this._host.ChangeAttitude(this._host.charRelationship[this._host.negChar][2], 1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "Hey, we could have injected new life into the division!";
                  if (this._host.fedChamp[this._host.fed][3] > 0 && this._host.fedChamp[this._host.fed][4] > 0)
                  {
                     this._host.promoLineB = "Good luck with " + this._host.charName[this._host.fedChamp[this._host.fed][3]] + " and " + this._host.charName[this._host.fedChamp[this._host.fed][4]] + " as champions...";
                  }
                  else
                  {
                     this._host.promoLineB = this._host.fedName[this._host.fed] + " doesn\'t even have Tag Champions at the moment...";
                  }
                  if (this._host.promoReact == 0)
                  {
                     this._host.charRelationship[this._host.negChar][2] = 0;
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.ChangeAttitude(this._host.charRelationship[this._host.negChar][2], this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "I have creative control, so I think you\'ll";
                  this._host.promoLineB = "find I can team up with whoever I want!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, -1, 1);
                     this._host.ChangeAttitude(this._host.charRelationship[this._host.negChar][2], -1, 1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.negChar][1] > 0)
               {
                  this._host.BecomeFriends(this._host.negChar, this._host.charRelationship[this._host.negChar][2], 1);
                  this._host.FormTeam(this._host.negChar, this._host.charRelationship[this._host.negChar][2]);
                  this._host.charEditBlock[this._host.negChar] = 9;
                  this._host.charEditBlock[this._host.charRelationship[this._host.negChar][2]] = 9;
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 14)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, no offence to " + this._host.charName[this._host.charRelationship[this._host.negChar][2]] + ", but I";
               this._host.promoLineB = "don\'t think I need to be in a team anymore!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, let\'s break up the team.";
            this._host.optionB = "No, you should stay as a team!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor + 2, this._host.negVisitor, 1, -8);
               this._host.promoLineA = "Be careful what you wish for, " + this._host.charName[this._host.negChar] + "!";
               this._host.promoLineB = "Everybody knows you\'re nothing without me...";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.negChar, -1, 1);
                  this._host.ChangeAttitude(this._host.charRelationship[this._host.negChar][2], -1, -1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 3, 0);
                  this._host.g = this._host.charGender[this._host.negChar];
                  this._host.promoLineA = "Thanks for talking some sense into " + this._host.Him[this._host.g].toLowerCase() + ", " + this._host.charName[this._host.gamChar] + "!";
                  this._host.promoLineB = "I don\'t know what " + this._host.charName[this._host.negChar] + " was thinking...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.ChangeAttitude(this._host.charRelationship[this._host.negChar][2], 1, 1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -12);
                  this._host.promoLineA = "I have creative control, so if I want to get rid of";
                  this._host.promoLineB = "this deadweight then that\'s exactly what I\'ll do!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, -1, 1);
                     this._host.ChangeAttitude(this._host.charRelationship[this._host.negChar][2], 1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.negChar][1] > 0)
               {
                  this._host.BecomeEnemies(this._host.negChar, this._host.charRelationship[this._host.negChar][2], 1);
                  this._host.BecomeEnemies(this._host.negChar, this._host.charRelationship[this._host.negChar][2], 0);
                  this._host.charEditBlock[this._host.negChar] = 9;
                  this._host.charEditBlock[this._host.charRelationship[this._host.negChar][2]] = 9;
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 15)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 480);
               this._host.promoLineA = "Listen, I\'ve been thinking that it would be cool";
               this._host.promoLineB = "to have " + this._host.charName[this._host.charRelationship[this._host.negChar][1]] + " as my manager at ringside?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "An extra pair of hands would give me some breathing";
               this._host.promoLineB = "space and my opponents someone else to spark off!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, " + this._host.charName[this._host.charRelationship[this._host.negChar][1]] + " can be your manager!";
            this._host.optionB = "No, you don\'t need a manager.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor + 2, this._host.negVisitor, 3, 0);
               this._host.promoLineA = "Thanks for arranging this, " + this._host.charName[this._host.negChar] + "!";
               this._host.promoLineB = "I\'m sure we can make it work for both of us.";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.negChar, 1, 1);
                  this._host.ChangeAttitude(this._host.charRelationship[this._host.negChar][1], 1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor + 2, this._host.negVisitor, 1, -8);
                  this._host.g = this._host.charGender[this._host.gamChar];
                  this._host.promoLineA = "I told you " + this._host.He[this._host.g].toLowerCase() + " wouldn\'t go for it, " + this._host.charName[this._host.negChar] + "!";
                  this._host.promoLineB = "That angle could have been the making of us both...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charRelationship[this._host.negChar][1] = 0;
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.ChangeAttitude(this._host.charRelationship[this._host.negChar][1], -1, -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "I have creative control, so I think you\'ll";
                  this._host.promoLineB = "find I can have whoever I want as my manager!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, -1, 1);
                     this._host.ChangeAttitude(this._host.charRelationship[this._host.negChar][1], -1, 1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.negChar][1] > 0)
               {
                  this._host.BecomeFriends(this._host.negChar, this._host.charRelationship[this._host.negChar][1], 1);
                  this._host.charEditBlock[this._host.negChar] = 9;
                  this._host.charEditBlock[this._host.charRelationship[this._host.negChar][1]] = 9;
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 16)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, no offence to " + this._host.charName[this._host.charRelationship[this._host.negChar][1]] + ", but I";
               this._host.promoLineB = "don\'t think I need a manager at ringside anymore!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, get rid of " + this._host.charName[this._host.charRelationship[this._host.negChar][1]] + ".";
            this._host.optionB = "No, you need " + this._host.charName[this._host.charRelationship[this._host.negChar][1]] + "!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor + 2, this._host.negVisitor, 1, -8);
               this._host.promoLineA = "Be careful what you wish for, " + this._host.charName[this._host.negChar] + "!";
               this._host.promoLineB = "Everybody knows you\'re nothing without me...";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.negChar, -1, 1);
                  this._host.ChangeAttitude(this._host.charRelationship[this._host.negChar][1], -1, -1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 3, 0);
                  this._host.g = this._host.charGender[this._host.negChar];
                  this._host.promoLineA = "Thanks for talking some sense into " + this._host.Him[this._host.g].toLowerCase() + ", " + this._host.charName[this._host.gamChar] + "!";
                  this._host.promoLineB = "I don\'t know what " + this._host.charName[this._host.negChar] + " was thinking...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.ChangeAttitude(this._host.charRelationship[this._host.negChar][1], 1, 1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -12);
                  this._host.promoLineA = "I have creative control, so if I want to get rid of";
                  this._host.promoLineB = "this deadweight then that\'s exactly what I\'ll do!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, -1, 1);
                     this._host.ChangeAttitude(this._host.charRelationship[this._host.negChar][2], 1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.negChar][1] > 0)
               {
                  this._host.BecomeEnemies(this._host.negChar, this._host.charRelationship[this._host.negChar][1], 1);
                  this._host.BecomeEnemies(this._host.negChar, this._host.charRelationship[this._host.negChar][1], 0);
                  this._host.charEditBlock[this._host.negChar] = 9;
                  this._host.charEditBlock[this._host.charRelationship[this._host.negChar][1]] = 9;
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 117)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.charRelationship[this._host.negChar][2]] + " and I are supposed to be a team";
               this._host.promoLineB = "but nobody would know it to look at us!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Why don\'t we start wearing the same costume?";
               this._host.promoLineB = "We\'d present more of a united front that way!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, you should both wear that costume!";
            this._host.optionB = "No, stick to your own costumes.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I\'m glad you agree! A change of appearance is";
               this._host.promoLineB = "exactly what we need to be taken seriously.";
               if (this._host.promoReact == 0)
               {
                  this._host.charEditBlock[this._host.negChar] = 1;
                  this._host.charEditBlock[this._host.charRelationship[this._host.negChar][2]] = 1;
                  this._host.ChangeAttitude(this._host.negChar, 1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "In that case, I\'ll wear " + this._host.charName[this._host.negChar] + "\'s costume!";
               this._host.promoLineB = "If you don\'t promote our team then WE will...";
               if (this._host.promoReact == 0)
               {
                  this._host.CopyCostumes(0, this._host.negChar);
                  this._host.CopyCostumes(this._host.negChar, this._host.charRelationship[this._host.negChar][2]);
                  this._host.charEditBlock[this._host.negChar] = 1;
                  this._host.charEditBlock[this._host.charRelationship[this._host.negChar][2]] = 1;
                  this._host.ChangeAttitude(this._host.negChar, 1, 1);
                  this._host.ChangeAttitude(this._host.charRelationship[this._host.negChar][2], 1, -1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 17)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I\'m exhausted from";
               this._host.promoLineB = "the schedule you have me working here!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Do you mind if I take some time off to recuperate?";
               this._host.promoLineB = "I\'m no use to anybody in this condition anyway.";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, take a break.";
            this._host.optionB = "No, get back to work!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for cutting me some slack! Rest";
               this._host.promoLineB = "assured that I will return better than ever...";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][3] == 0)
               {
                  this._host.promoLineA = "Fine, I\'ll keep running myself into the ground!";
                  this._host.promoLineB = "But don\'t blame me if my performances suffer.";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have health cover in my contract, so I think";
                  this._host.promoLineB = "you\'ll find that my well-being is the priority!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.negChar][3] > 0)
               {
                  if (this._host.gamMeetings == 3)
                  {
                     this._host.charVacant[this._host.negChar] = 1;
                  }
                  else
                  {
                     this._host.charVacant[this._host.negChar] = 2;
                  }
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 18)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I could be struggling with";
               this._host.promoLineB = "my injured " + this._host.textInjury[this._host.charInjured[this._host.negChar]].toLowerCase() + " for another " + this._host.charInjuryTime[this._host.negChar] + " weeks!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "But my doctor says that I could be back a lot";
               this._host.promoLineB = "sooner if we paid $" + this._host.DisplayFigure(this._host.negPayOff) + " for surgery?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, you need that surgery!";
            this._host.optionB = "No, let it heal naturally.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for letting me go under the knife!";
               this._host.promoLineB = "I could be back in just " + int(this._host.charInjuryTime[this._host.negChar] / 2) + " weeks now.";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][3] == 0)
               {
                  this._host.promoLineA = "You\'re leaving me to suffer for another " + this._host.charInjuryTime[this._host.negChar] + " weeks?";
                  this._host.promoLineB = "It\'s bad for my career to be out that long!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have health cover, so I think you\'ll find";
                  this._host.promoLineB = "that you\'re liable for any surgery I need!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.sCash.play();
                     this._host.gamBank -= this._host.negPayOff;
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.negChar][3] > 0)
               {
                  this._host.charInjuryTime[this._host.negChar] = int(this._host.charInjuryTime[this._host.negChar] / 2);
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 19)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", when I got injured it";
               this._host.promoLineB = "took a hell of a toll on my " + this._host.textStat[this._host.negVariable].toLowerCase() + "!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "But my doctor is confident that I could regain";
               this._host.promoLineB = "my " + this._host.textStat[this._host.negVariable].toLowerCase() + " if we pay $" + this._host.DisplayFigure(this._host.negPayOff) + " for surgery on it?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, you need that surgery!";
            this._host.optionB = "No, let it heal naturally.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for letting me go under the knife.";
               this._host.promoLineB = "This way I can return better than before!";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][3] == 0)
               {
                  this._host.promoLineA = "Alright, we\'ll just have to waste valuable";
                  this._host.promoLineB = "time trying to build my " + this._host.textStat[this._host.negVariable].toLowerCase() + " back up.";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have health cover, so I think you\'ll find";
                  this._host.promoLineB = "that you\'re liable for any surgery I need!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.sCash.play();
                     this._host.gamBank -= this._host.negPayOff;
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.negChar][3] > 0)
               {
                  this._host.charStat[this._host.negChar][this._host.negVariable] += this._host.PursueStat(this._host.charStat[this._host.negChar][this._host.negVariable], 99, 0);
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 20)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I\'m tired of busting";
               this._host.promoLineB = "my ass in the gym and getting nowhere!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 3);
               this._host.promoLineA = "Some of the other guys said that I could get BIG";
               this._host.promoLineB = "results fast if we pay $" + this._host.DisplayFigure(this._host.negPayOff) + " for some steroids?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, you should use steroids!";
            this._host.optionB = "No, natural gains are better.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 3);
               this._host.promoLineA = "Thanks for hooking me up. I can feel the effects";
               this._host.promoLineB = "already - and soon my opponents will too!";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][3] == 0)
               {
                  this._host.promoLineA = "Alright, I suppose I\'ll just have to keep";
                  this._host.promoLineB = "wasting time and energy doing it the hard way.";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have health cover in my contract, so";
                  this._host.promoLineB = "you have to prescribe any drugs I need!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.sCash.play();
                     this._host.gamBank -= this._host.negPayOff;
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.negChar][3] > 0)
               {
                  for (this._host.count = 2; this._host.count <= 6; this._host.charStat[this._host.negChar][this._host.count] += this._host.Rnd(1, 5), ++this._host.count)
                  {
                  }
                  this._host.ChangeWeight(this._host.negChar, 1);
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 21)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", my body is battered and";
               this._host.promoLineB = "bruised from all the bumps I\'ve had to take!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Could you spare $" + this._host.DisplayFigure(this._host.negPayOff) + " to prescribe some pain";
               this._host.promoLineB = "killers so that I can get back to full health?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, take some painkillers.";
            this._host.optionB = "No, suck it up!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for easing the pain.";
               this._host.promoLineB = "I feel better already!";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.charHealth[this._host.negChar] = 100;
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][3] == 0)
               {
                  this._host.promoLineA = "Fine, I\'ll keep running on empty! But";
                  this._host.promoLineB = "don\'t blame me if my performances suffer.";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have health cover in my contract, so";
                  this._host.promoLineB = "you have to prescribe any drugs I need!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.sCash.play();
                     this._host.gamBank -= this._host.negPayOff;
                     this._host.charHealth[this._host.negChar] = 100;
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 22)
         {
            this._host.g = this._host.charGender[this._host.negChar];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 3, 481);
               this._host.promoLineA = "Listen, I\'ve been thinking of passing my";
               this._host.promoLineB = "legacy on to someone like " + this._host.charName[this._host.negChar] + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "As my protege, " + this._host.He[this._host.g].toLowerCase() + " could dress like me and act like me -";
               this._host.promoLineB = "and I\'d even accompany " + this._host.Him[this._host.g].toLowerCase() + " to the ring to put " + this._host.Him[this._host.g].toLowerCase() + " over!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, " + this._host.charName[this._host.negChar] + " should be your protege!";
            this._host.optionB = "No, " + this._host.charName[this._host.negChar] + " has " + this._host.His[this._host.g].toLowerCase() + " own identity.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.negVisitor + 2, 3, 485);
               this._host.promoLineA = "Thanks for arranging this, " + this._host.charName[this._host.negVariable] + "!";
               this._host.promoLineB = "It\'d be an honour to follow in your footsteps.";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.negChar, 1, 1);
                  this._host.ChangeAttitude(this._host.negVariable, 1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charClause[this._host.negVariable][1] == 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.negVisitor + 2, 1, 485);
                  this._host.g = this._host.charGender[this._host.gamChar];
                  this._host.promoLineA = "I told you " + this._host.He[this._host.g].toLowerCase() + " wouldn\'t go for it, " + this._host.charName[this._host.negVariable] + "!";
                  this._host.promoLineB = "That angle could have been the making of us both...";
                  if (this._host.promoReact == 0)
                  {
                     for (this._host.coz = 1; this._host.coz <= 3; this._host.CopyCostume(0, this._host.coz, this._host.negChar, this._host.coz, 1), ++this._host.coz)
                     {
                     }
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.ChangeAttitude(this._host.negVariable, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "I have creative control, so I think you\'ll";
                  this._host.promoLineB = "find I can pass the torch to whoever I want!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, -1, 1);
                     this._host.ChangeAttitude(this._host.negVariable, -1, 1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.negVariable][1] > 0)
               {
                  this._host.BecomeFriends(this._host.negChar, this._host.negVariable, 0);
                  this._host.charRelationship[this._host.negChar][1] = this._host.negVariable;
                  this._host.charRelationship[this._host.negVariable][1] = this._host.negChar;
                  this._host.GenerateGimmick(this._host.negChar, this._host.negVariable);
                  this._host.GenerateAttacks(this._host.negChar, this._host.negVariable);
                  this._host.GenerateMoves(this._host.negChar, this._host.negVariable);
                  if (this._host.charStat[this._host.negChar][1] < this._host.charStat[this._host.negVariable][1])
                  {
                     this._host.charStat[this._host.negChar][1] += 1;
                  }
                  if (this._host.charStat[this._host.negChar][1] > this._host.charStat[this._host.negVariable][1])
                  {
                     this._host.charStat[this._host.negChar][1] = this._host.charStat[this._host.negChar][1] - 1;
                  }
                  this._host.charEditBlock[this._host.negChar] = 1;
                  this._host.charEditBlock[this._host.negVariable] = 9;
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 23)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, have you ever heard of a wrestler called";
               this._host.promoLineB = "\'" + this._host.charName[this._host.negVariable] + "\' from " + this._host.fedName[this._host.charFed[this._host.negVariable]] + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I\'m sure I could do the gimmick better, so";
               this._host.promoLineB = "why don\'t we make our own version of " + this._host.Him[this._host.g].toLowerCase() + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, imitate " + this._host.charName[this._host.negVariable] + "!";
            this._host.optionB = "No, just be yourself.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Great, let\'s show them how it\'s done! Anything";
               this._host.promoLineB = this._host.fedName[this._host.charFed[this._host.negVariable]] + " can do, we can do better.";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.promoLineA = "I understand your reservations, but it\'s not about";
                  this._host.promoLineB = "who has the idea FIRST - it\'s who has it BEST!";
                  if (this._host.promoReact == 0)
                  {
                     for (this._host.coz = 1; this._host.coz <= 3; this._host.CopyCostume(0, this._host.coz, this._host.negChar, this._host.coz, 1), ++this._host.coz)
                     {
                     }
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have creative control, so I think you\'ll find";
                  this._host.promoLineB = "that I can take inspiration from anywhere I want!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, -1, 1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.negChar][1] > 0)
               {
                  this._host.GenerateGimmick(this._host.negChar, this._host.negVariable);
                  this._host.GenerateAttacks(this._host.negChar, this._host.negVariable);
                  this._host.GenerateMoves(this._host.negChar, this._host.negVariable);
                  if (this._host.charStat[this._host.negChar][1] < this._host.charStat[this._host.negVariable][1])
                  {
                     this._host.charStat[this._host.negChar][1] += 1;
                  }
                  if (this._host.charStat[this._host.negChar][1] > this._host.charStat[this._host.negVariable][1])
                  {
                     this._host.charStat[this._host.negChar][1] = this._host.charStat[this._host.negChar][1] - 1;
                  }
                  this._host.charEditBlock[this._host.negChar] = 1;
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 24)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "The unfortunate death of " + this._host.charName[this._host.eFatality] + " has";
               this._host.promoLineB = "obviously shocked the wrestlers and the fans!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Do you think it\'s worth pressing on";
               this._host.promoLineB = "or should we cancel the show?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, cancel the show.";
            this._host.optionB = "No, the show must go on!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Alright, I suppose that\'s the right thing to do.";
               this._host.promoLineB = "Issuing refunds to everybody will prove costly though!";
               if (this._host.promoReact == 0)
               {
                  this._host.gamSchedule[this._host.gamDate] = 0;
                  this._host.fedPop[this._host.fed] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "I suppose that\'s what " + this._host.charName[this._host.eFatality] + " would have wanted,";
               this._host.promoLineB = "but it\'s going to make us look like we don\'t care!";
               if (this._host.promoReact == 0)
               {
                  for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] = this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] - 1, ++this._host.count)
                  {
                  }
                  this._host.fedPop[this._host.fed] = this._host.fedPop[this._host.fed] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 25)
         {
            this._host.g = this._host.charGender[this._host.eFatality];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I\'m sure you\'re aware";
               this._host.promoLineB = "that " + this._host.charName[this._host.eFatality] + " has passed away?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "How would you like to dedicate";
               this._host.promoLineB = "tonight\'s show to " + this._host.His[this._host.g].toLowerCase() + " memory?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s pay our respects.";
            this._host.optionB = "No, it should be business as usual.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "That\'s very gracious of you. I\'m sure";
               this._host.promoLineB = this._host.His[this._host.g].toLowerCase() + " family will appreciate the gesture.";
               if (this._host.promoReact == 0)
               {
                  this._host.gamSchedule[this._host.gamDate] = 6;
                  this._host.GenerateArena();
                  this._host.promoCategory = 1;
                  this._host.promoScript = 13;
                  this._host.fedPop[this._host.fed] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Everybody else in the industry is grieving " + this._host.His[this._host.g].toLowerCase() + " death!";
               this._host.promoLineB = "I have a suspicion that they won\'t be grieving yours...";
               if (this._host.promoReact == 0)
               {
                  for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] = this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] - 1, ++this._host.count)
                  {
                  }
                  this._host.fedPop[this._host.fed] = this._host.fedPop[this._host.fed] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.eFatality = 0;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 26)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", how would you like to";
               this._host.promoLineB = "stage a special charity event next month?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "All of the proceeds would be donated, of course,";
               this._host.promoLineB = "but it\'d be nice to give back to the community!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s stage a charity event!";
            this._host.optionB = "No, we need the money ourselves.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good, I\'m glad you\'re as enthusiastic about this as I am!";
               this._host.promoLineB = "Some things are more important than making money...";
               if (this._host.promoReact == 0)
               {
                  this._host.count = 1;
                  while (this._host.count <= this._host.fedSize[this._host.fed])
                  {
                     this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][7] += 1;
                     this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] += 1;
                     ++this._host.count;
                  }
                  this._host.gamSchedule[this._host.gamDate + 4] = 5;
                  this._host.fedPop[this._host.fed] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Everybody else in the industry is getting involved!";
               this._host.promoLineB = "You\'re going to make us look like heartless thugs...";
               if (this._host.promoReact == 0)
               {
                  this._host.count = 1;
                  while (this._host.count <= this._host.fedSize[this._host.fed])
                  {
                     this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][7] = this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][7] - 1;
                     this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] = this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] - 1;
                     ++this._host.count;
                  }
                  this._host.fedPop[this._host.fed] = this._host.fedPop[this._host.fed] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 27)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", how would you like to";
               this._host.promoLineB = "take " + this._host.fedName[this._host.fed] + " on tour next month?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Staging a whole series of spectacular shows will be";
               this._host.promoLineB = "hard work, but it could also bring in a lot of money!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s go on tour!";
            this._host.optionB = "No, we can\'t pull that off.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good, I\'m glad you\'re as enthusiastic about this as I am!";
               this._host.promoLineB = "Just make sure you\'re ready to give the fans your best...";
               if (this._host.promoReact == 0)
               {
                  this._host.gamSchedule[this._host.gamDate + 3] = 2;
                  this._host.gamSchedule[this._host.gamDate + 4] = 2;
                  this._host.gamSchedule[this._host.gamDate + 5] = 2;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, I suppose it is a little ambitious. But";
               this._host.promoLineB = "going the extra mile is what it takes to succeed!";
               if (this._host.promoReact == 0)
               {
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 28)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "We at " + this._host.fedName[this._host.charFed[this._host.negChar]] + " challenge you to";
               this._host.promoLineB = "an inter-promotional showdown next month!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -16);
               this._host.promoLineA = "If you\'ve got any guts, YOUR best will take";
               this._host.promoLineB = "on OUR best to prove which brand is better?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Alright, we accept your challenge!";
            this._host.optionB = "Sorry, we\'re not interested.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "You\'ve got until next month to get your act together.";
               this._host.promoLineB = "We don\'t want any excuses after we obliterate you!";
               if (this._host.promoReact == 0)
               {
                  this._host.gamSchedule[this._host.gamDate + 4] = 4;
                  this._host.gamOpponent[this._host.gamDate + 4] = -this._host.charFed[this._host.negChar];
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Haha, we\'ve won already without even stepping in the ring!";
               this._host.promoLineB = "You\'re right to be scared of " + this._host.fedName[this._host.charFed[this._host.negChar]] + "...";
               if (this._host.promoReact == 0)
               {
                  for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] = this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] - 1, ++this._host.count)
                  {
                  }
                  this._host.fedPop[this._host.charFed[this._host.negChar]] += 1;
                  this._host.fedPop[this._host.fed] = this._host.fedPop[this._host.fed] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 29)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Sorry, but it seems there was a mix up at the";
               this._host.promoLineB = this._host.fedCity[this._host.fed][this._host.gamCity[this._host.gamDate]] + " ticket office and nobody has turned up!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Do you think it\'s still worth filming the event";
               this._host.promoLineB = "for TV or should we cancel it altogether?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s carry on with no crowd!";
            this._host.optionB = "No, we have to cancel the show.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "That\'s the spirit! These things happen sometimes,";
               this._host.promoLineB = "but you just have to turn them to your advantage.";
               if (this._host.promoReact == 0)
               {
                  this._host.gamAttendance = 0;
                  this._host.arenaCrowd = 0;
                  this._host.gamArena[2] = 0;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, I suppose an empty arena would look bad.";
               this._host.promoLineB = "Missing a show will kill us in the ratings though!";
               if (this._host.promoReact == 0)
               {
                  for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] = this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] - 1, ++this._host.count)
                  {
                  }
                  this._host.gamSchedule[this._host.gamDate] = 0;
                  this._host.fedPop[this._host.fed] = this._host.fedPop[this._host.fed] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 30)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Sorry, " + this._host.charName[this._host.gamChar] + ", but it seems the ring";
               this._host.promoLineB = "hasn\'t arrived in " + this._host.fedCity[this._host.fed][this._host.arenaBackground] + " on time!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Do you think it\'s still worth going ahead with";
               this._host.promoLineB = "the show or should we cancel it altogether?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s carry on with no ring!";
            this._host.optionB = "No, we have to cancel the show.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "That\'s the spirit! These things happen sometimes,";
               this._host.promoLineB = "but you just have to turn them to your advantage.";
               if (this._host.promoReact == 0)
               {
                  this._host.arenaRing = 0;
                  this._host.gamArena[4] = 0;
                  this._host.arenaSetup = 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, I suppose it wouldn\'t work without a ring.";
               this._host.promoLineB = "Missing a show will kill us in the ratings though!";
               if (this._host.promoReact == 0)
               {
                  for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] = this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] - 1, ++this._host.count)
                  {
                  }
                  this._host.gamSchedule[this._host.gamDate] = 0;
                  this._host.fedPop[this._host.fed] = this._host.fedPop[this._host.fed] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 31)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Sorry, " + this._host.charName[this._host.gamChar] + ", but it seems the ring crew";
               this._host.promoLineB = "haven\'t managed to set up the ropes in time!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Do you think it\'s still worth going ahead with";
               this._host.promoLineB = "the show or should we cancel it altogether?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s carry on with no ropes!";
            this._host.optionB = "No, we have to cancel the show.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "That\'s the spirit! These things happen sometimes,";
               this._host.promoLineB = "but you just have to turn them to your advantage.";
               if (this._host.promoReact == 0)
               {
                  this._host.arenaRopes = 0;
                  this._host.gamArena[5] = 0;
                  this._host.arenaSetup = 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, I suppose it wouldn\'t be safe without ropes.";
               this._host.promoLineB = "Missing a show will kill us in the ratings though!";
               if (this._host.promoReact == 0)
               {
                  for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] = this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] - 1, ++this._host.count)
                  {
                  }
                  this._host.gamSchedule[this._host.gamDate] = 0;
                  this._host.fedPop[this._host.fed] = this._host.fedPop[this._host.fed] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 32)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I don\'t really";
               this._host.promoLineB = "see myself as a " + this._host.textRole[this._host.charRole[this._host.negChar]].toLowerCase() + " anymore.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Wouldn\'t I be more use to the show";
               this._host.promoLineB = "if I reinvented myself as a " + this._host.textRole[this._host.negVariable].toLowerCase() + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, you should become a " + this._host.textRole[this._host.negVariable].toLowerCase() + "!";
            this._host.optionB = "No, stick to being a " + this._host.textRole[this._host.charRole[this._host.negChar]].toLowerCase() + ".";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks, I enjoyed working as a " + this._host.textRole[this._host.charRole[this._host.negChar]].toLowerCase() + " but";
               this._host.promoLineB = "I can\'t wait to experience life as a " + this._host.textRole[this._host.negVariable].toLowerCase() + "!";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charClause[this._host.negChar][1] == 0)
               {
                  this._host.promoLineA = "Hey, I would have been a great " + this._host.textRole[this._host.negVariable].toLowerCase() + "!";
                  this._host.promoLineB = "Anything is better than being a " + this._host.textRole[this._host.charRole[this._host.negChar]].toLowerCase() + "...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, this._host.Rnd(-1, 1), -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.promoLineA = "I have creative control, so if I want to be";
                  this._host.promoLineB = "a " + this._host.textRole[this._host.negVariable].toLowerCase() + " then that\'s exactly what I\'ll be!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.negChar][1] > 0)
               {
                  this._host.charRole[this._host.negChar] = this._host.negVariable;
                  this._host.charEditBlock[this._host.negChar] = 3;
                  this._host.charRelationship[this._host.negChar][1] = 0;
                  this._host.charRelationship[this._host.negChar][2] = 0;
                  for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; ++this._host.count)
                  {
                     this._host.char = this._host.fedRoster[this._host.fed][this._host.count];
                     if (this._host.charRelationship[this._host.char][1] == this._host.negChar)
                     {
                        this._host.charRelationship[this._host.char][1] = 0;
                     }
                     if (this._host.charRelationship[this._host.char][2] == this._host.negChar)
                     {
                        this._host.charRelationship[this._host.char][2] = 0;
                     }
                  }
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 33)
         {
            this._host.g = this._host.charGender[this._host.negChar];
            this._host.char = this._host.pChar[this._host.negVisitor + 2];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, I don\'t think I should be " + this._host.charName[this._host.negChar] + "\'s manager anymore!";
               this._host.promoLineB = "Isn\'t it about time " + this._host.He[this._host.g].toLowerCase() + " stood on " + this._host.His[this._host.g].toLowerCase() + " own two feet?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, stop managing " + this._host.charName[this._host.negChar] + ".";
            this._host.optionB = "No, " + this._host.charName[this._host.negChar] + " needs you!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.negVisitor + 2, 1, 0);
               this._host.promoLineA = "Be careful what you wish for, " + this._host.charName[this._host.char] + "!";
               this._host.promoLineB = "Everybody knows you\'re nothing without me...";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.negChar, 1, -1);
                  this._host.ChangeAttitude(this._host.char, -1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charClause[this._host.char][1] == 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.g = this._host.charGender[this._host.char];
                  this._host.promoLineA = "Thanks for talking some sense into " + this._host.Him[this._host.g].toLowerCase() + ", " + this._host.charName[this._host.gamChar] + "!";
                  this._host.promoLineB = "I don\'t know what " + this._host.charName[this._host.char] + " was thinking...";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, 1, 1);
                     this._host.ChangeAttitude(this._host.char, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "I have creative control, so if I want to distance";
                  this._host.promoLineB = "myself from " + this._host.Him[this._host.g].toLowerCase() + " then that\'s exactly what I\'ll do!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.ChangeAttitude(this._host.negChar, 1, -1);
                     this._host.ChangeAttitude(this._host.char, -1, -1);
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 || this._host.charClause[this._host.char][1] > 0)
               {
                  this._host.charRelationship[this._host.negChar][1] = 0;
                  this._host.BecomeEnemies(this._host.negChar, this._host.char, 1);
                  this._host.BecomeEnemies(this._host.negChar, this._host.char, 0);
                  this._host.charEditBlock[this._host.negChar] = 9;
                  this._host.charEditBlock[this._host.char] = 9;
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 34)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "We all like to see a spectacle, " + this._host.charName[this._host.gamChar] + ",";
               this._host.promoLineB = "but you made a hell of a mess out there tonight!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "If you ever went to set foot in this venue again,";
               this._host.promoLineB = "I figure we have to cough up $" + this._host.DisplayFigure(this._host.negPayOff) + " in damages?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Alright, we\'ll pay for the damage.";
            this._host.optionB = "No, that\'s not my responsibility!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Thanks, this should help to clear things up.";
               this._host.promoLineB = "Try to tone down the carnage in future!";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Well if you can\'t behave responsibly then I\'ll";
               this._host.promoLineB = "just have to keep you out of places like this!";
               if (this._host.promoReact == 0)
               {
                  if (this._host.gamSegments < this._host.no_segments)
                  {
                     this._host.gamSchedule[this._host.gamDate] = 0;
                  }
                  this._host.gamSchedule[this._host.gamDate + 1] = 0;
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 35)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Look, " + this._host.charName[this._host.gamChar] + ", somebody stole my clothes";
               this._host.promoLineB = "as some sort of stupid locker room joke!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Could you give me $" + this._host.DisplayFigure(this._host.negPayOff) + " to replace my gear?";
               this._host.promoLineB = "Otherwise I won\'t be able to go out there!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, here\'s $" + this._host.DisplayFigure(this._host.negPayOff) + " for some new clothes.";
            this._host.optionB = "No, wrestlers are supposed to be half-naked!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for this - you just saved my life!";
               this._host.promoLineB = "I\'ll never let this happen to me again...";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.promoReact = 1;
                  this._host.CopyCostumes(0, this._host.negChar);
                  this._host.charEditBlock[this._host.negChar] = 1;
                  this._host.ChangeAttitude(this._host.negChar, 0, 1);
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "So you\'re in on it too?! Well laugh it";
               this._host.promoLineB = "up while I go home to get changed...";
               if (this._host.promoReact == 0)
               {
                  if (this._host.gamMeetings == 3)
                  {
                     this._host.charVacant[this._host.negChar] = 1;
                  }
                  else
                  {
                     this._host.charVacant[this._host.negChar] = 2;
                  }
                  this._host.charEditBlock[this._host.negChar] = 1;
                  this._host.ChangeAttitude(this._host.negChar, 0, -this._host.Rnd(1, 5));
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 36)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -16);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I\'m not sure you appreciate";
               this._host.promoLineB = "how valuable I am to " + this._host.fedName[this._host.fed] + "!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "I suggest you give me an extra $" + this._host.DisplayFigure(this._host.negPayOff);
               this._host.promoLineB = "right now or I\'ll take my expertise elsewhere.";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, here\'s an extra $" + this._host.DisplayFigure(this._host.negPayOff) + ".";
            this._host.optionB = "No, honour your contract!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "That\'s right - it\'s about time I got the respect";
               this._host.promoLineB = "I deserve! This show would be nothing without me.";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.ChangeAttitude(this._host.negChar, -1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Since I\'m obviously not important to this show,";
               this._host.promoLineB = "I\'m sure you\'ll get on just fine without me!";
               if (this._host.promoReact == 0)
               {
                  this._host.charVacant[this._host.negChar] = 2;
                  this._host.ChangeAttitude(this._host.negChar, -1, -1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 37)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, how come " + this._host.charName[this._host.negVariable] + " earns $" + this._host.DisplayFigure(this._host.charSalary[this._host.negVariable]);
               this._host.promoLineB = "whereas I\'m only paid $" + this._host.DisplayFigure(this._host.charSalary[this._host.negChar]) + " per week?!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "I suggest you even things up by paying me that much";
               this._host.promoLineB = "too - otherwise I\'ll take my expertise elsewhere!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, you can have a pay rise.";
            this._host.optionB = "No, honour your own contract!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for this! I\'m glad you appreciate that";
               this._host.promoLineB = "I\'m just as valuable as " + this._host.charName[this._host.negVariable] + ".";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.charSalary[this._host.negChar] = this._host.charSalary[this._host.negVariable];
                  this._host.ChangeAttitude(this._host.negChar, -1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Fine, if " + this._host.charName[this._host.negVariable] + " is so special then";
               this._host.promoLineB = this._host.He[this._host.g].toLowerCase() + " can wrestle all of MY matches too!";
               if (this._host.promoReact == 0)
               {
                  this._host.charVacant[this._host.negChar] = 2;
                  this._host.ChangeAttitude(this._host.negChar, -1, -1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo >= 38 && this._host.matchPromo <= 40)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.matchPromo == 38)
            {
               this._host.namer = "creative control";
            }
            if (this._host.matchPromo == 39)
            {
               this._host.namer = "unconditional pay";
            }
            if (this._host.matchPromo == 40)
            {
               this._host.namer = "health cover";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, how come " + this._host.charName[this._host.negVariable] + " has";
               this._host.promoLineB = this._host.namer + " whereas I don\'t?!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "I suggest you even things up by giving me that";
               this._host.promoLineB = "too - otherwise I\'ll take my expertise elsewhere!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, you can have " + this._host.namer + ".";
            this._host.optionB = "No, honour your own contract!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for this! I\'m glad you appreciate that";
               this._host.promoLineB = "I\'m just as valuable as " + this._host.charName[this._host.negVariable] + ".";
               if (this._host.promoReact == 0)
               {
                  this._host.sSignature.play();
                  this._host.charClause[this._host.negChar][this._host.negTopic - 37] = this._host.charClause[this._host.negVariable][this._host.negTopic - 37];
                  this._host.ChangeAttitude(this._host.negChar, -1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Fine, if " + this._host.charName[this._host.negVariable] + " is so special then";
               this._host.promoLineB = this._host.He[this._host.g].toLowerCase() + " can wrestle all of MY matches too!";
               if (this._host.promoReact == 0)
               {
                  this._host.charVacant[this._host.negChar] = 2;
                  this._host.ChangeAttitude(this._host.negChar, -1, -1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 41)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -12);
               this._host.promoLineA = "Sorry, but I can\'t stay in the same buidling as";
               this._host.promoLineB = "that asshole, " + this._host.charName[this._host.negVariable] + ", for a moment longer!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -12);
               this._host.promoLineA = this._host.fedName[this._host.fed] + " isn\'t big enough for";
               this._host.promoLineB = "both of us - so either " + this._host.He[this._host.g].toLowerCase() + " goes or I do!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Alright, we\'ll send " + this._host.charName[this._host.negVariable] + " home.";
            this._host.optionB = "No, you\'ll have to learn to co-exist.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for taking my side, " + this._host.charName[this._host.gamChar] + "!";
               this._host.promoLineB = "The show will be a lot better without " + this._host.Him[this._host.g].toLowerCase() + ".";
               if (this._host.promoReact == 0)
               {
                  this._host.charVacant[this._host.negVariable] = 2;
                  this._host.ChangeAttitude(this._host.negChar, -1, 1);
                  this._host.ChangeAttitude(this._host.negVariable, 1, -1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "In that case, I\'ll make the decision for you!";
               this._host.promoLineB = "So long as " + this._host.charName[this._host.negVariable] + " is here, I won\'t be...";
               if (this._host.promoReact == 0)
               {
                  this._host.charVacant[this._host.negChar] = 2;
                  this._host.ChangeAttitude(this._host.negChar, -1, -1);
                  this._host.ChangeAttitude(this._host.negVariable, 1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 42)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", don\'t you wish more people were";
               this._host.promoLineB = "like me? I think I\'d make a great locker room leader!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I\'ve got a lot of skills and experience to pass on,";
               this._host.promoLineB = "so why don\'t you let me whip the roster into shape?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, you should lead the locker room!";
            this._host.optionB = "No, let them develop their own skills.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for giving me a chance to pass the torch!";
               this._host.promoLineB = "I can\'t wait to rebuild the roster in my own image.";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.negChar, 1, 1);
                  for (this._host.cyc = 1; this._host.cyc <= this._host.fedSize[this._host.fed]; ++this._host.cyc)
                  {
                     this._host.char = this._host.fedRoster[this._host.fed][this._host.cyc];
                     for (this._host.count = 2; this._host.count <= 8; ++this._host.count)
                     {
                        if (this._host.charStat[this._host.char][this._host.count] < this._host.charStat[this._host.negChar][this._host.count])
                        {
                           this._host.charStat[this._host.char][this._host.count] += this._host.Rnd(0, 1);
                        }
                        if (this._host.charStat[this._host.char][this._host.count] > this._host.charStat[this._host.negChar][this._host.count] && this._host.Rnd(0, 1) == 0)
                        {
                           this._host.charStat[this._host.char][this._host.count] -= this._host.Rnd(0, 1);
                        }
                     }
                  }
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Fine, let the lunatics run the asylum!";
               this._host.promoLineB = "Every company needs a standard to aspire to.";
               if (this._host.promoReact == 0)
               {
                  this._host.ChangeAttitude(this._host.negChar, -1, -1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 43)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", I\'m sick of being sexually";
               this._host.promoLineB = "abused in the " + this._host.fedName[this._host.fed] + " locker room!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -8);
               this._host.promoLineA = "If you don\'t go cough up $" + this._host.DisplayFigure(this._host.negPayOff) + " in";
               this._host.promoLineB = "damages, I\'ll take my story to the press!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Alright, here\'s $" + this._host.DisplayFigure(this._host.negPayOff) + " to keep quiet.";
            this._host.optionB = "No, you\'re making the whole thing up!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for at least attempting to ease the pain.";
               this._host.promoLineB = "I just hope this never happens to anyone else...";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.ChangeAttitude(this._host.negChar, -1, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Fine, we\'ll let this play out in the media! But";
               this._host.promoLineB = "I\'m not staying in an unsafe working environment...";
               if (this._host.promoReact == 0)
               {
                  this._host.fedPop[this._host.fed] = this._host.fedPop[this._host.fed] - 1;
                  this._host.charStat[this._host.negChar][1] += 1;
                  this._host.charVacant[this._host.negChar] = 2;
                  this._host.ChangeAttitude(this._host.negChar, -this._host.Rnd(1, 5), -this._host.Rnd(1, 5));
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 44)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "As you may have heard, " + this._host.charName[this._host.gamChar] + ", I recently";
               this._host.promoLineB = "got arrested on some trumped up charges!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "If I don\'t come up with $" + this._host.DisplayFigure(this._host.negPayOff) + " in bail,";
               this._host.promoLineB = "I could be going away for a very long time!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Alright, here\'s $" + this._host.DisplayFigure(this._host.negPayOff) + " to make bail.";
            this._host.optionB = "Sorry, you\'ll have to serve your time.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for doing this - you just saved my life!";
               this._host.promoLineB = "I promise this will never happen again...";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.ChangeAttitude(this._host.negChar, 0, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "You\'re leaving me to rot in jail?!";
               this._host.promoLineB = "I\'ll come out worse than when I went in!";
               if (this._host.promoReact == 0)
               {
                  this._host.charVacant[this._host.negChar] = this._host.Rnd(4, 8);
                  this._host.charStat[this._host.negChar][6] += this._host.Rnd(1, 5);
                  this._host.charStat[this._host.negChar][8] -= this._host.Rnd(1, 5);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.charStat[this._host.negChar][7] -= this._host.Rnd(1, 5);
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 45)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", it seems the venue for tonight\'s";
               this._host.promoLineB = "show has suffered a power cut so there\'s no light!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Do you think it\'s still worth fumbling around";
               this._host.promoLineB = "in the dark or should we cancel the show?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s carry on with no light!";
            this._host.optionB = "No, we have to cancel the show.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "A bold move! These things happen sometimes,";
               this._host.promoLineB = "but you have to turn them to your advantage.";
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, I suppose there\'s no point if nobody can see";
               this._host.promoLineB = "anything! Missing a show will hurt the ratings though...";
               if (this._host.promoReact == 0)
               {
                  for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] = this._host.charStat[this._host.fedRoster[this._host.fed][this._host.count]][8] - 1, ++this._host.count)
                  {
                  }
                  this._host.gamSchedule[this._host.gamDate] = 0;
                  this._host.fedPop[this._host.fed] = this._host.fedPop[this._host.fed] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.gamBlackOut = 1;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 46)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I\'m sure you agree that";
               this._host.promoLineB = "things aren\'t working out too well for me here?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "How would you feel about terminating our agreement so";
               this._host.promoLineB = "that we can go our separate ways without wasting time?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, let\'s terminate the contract.";
            this._host.optionB = "No, you should see the contract out!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "I\'m glad you agree. It\'s a shame to end things like this,";
               this._host.promoLineB = "but it would be even worse if we dragged out the inevitable!";
               if (this._host.promoReact == 0)
               {
                  this._host.MoveChar(this._host.negChar, 7);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Alright, thanks for the vote of confidence!";
               this._host.promoLineB = "Let\'s see how the next " + this._host.charContract[this._host.negChar] + " weeks pan out...";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.negChar][7] += 1;
                  this._host.charStat[this._host.negChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 50)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               if (this._host.negVariable == 1)
               {
                  this._host.promoLineA = "Listen, we\'d like to film a \'" + this._host.fedName[this._host.charFed[this._host.gamChar]] + "\' movie";
               }
               if (this._host.negVariable == 2)
               {
                  this._host.promoLineA = "Listen, we\'d like to develop a \'" + this._host.fedName[this._host.charFed[this._host.gamChar]] + "\' videogame";
               }
               if (this._host.negVariable == 3)
               {
                  this._host.promoLineA = "Listen, we\'d like to publish a \'" + this._host.fedName[this._host.charFed[this._host.gamChar]] + "\' book";
               }
               if (this._host.negVariable == 4)
               {
                  this._host.promoLineA = "Listen, we\'d like to release a \'" + this._host.fedName[this._host.charFed[this._host.gamChar]] + "\' music album";
               }
               if (this._host.negVariable == 5)
               {
                  this._host.promoLineA = "Listen, we\'d like to make some \'" + this._host.fedName[this._host.charFed[this._host.gamChar]] + "\' action figures";
               }
               if (this._host.negVariable == 6)
               {
                  this._host.promoLineA = "Listen, we\'d like to release a \'" + this._host.fedName[this._host.charFed[this._host.gamChar]] + "\' clothing line";
               }
               if (this._host.negVariable == 7)
               {
                  this._host.promoLineA = "Listen, we\'d like to concoct a \'" + this._host.fedName[this._host.charFed[this._host.gamChar]] + "\' fragrance";
               }
               this._host.promoLineB = "and we\'re willing to pay $" + this._host.DisplayFigure(this._host.negPayOff) + " for the rights?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, accept $" + this._host.DisplayFigure(this._host.negPayOff) + " for " + this._host.textRights[this._host.negVariable] + " rights.";
            this._host.optionB = "No, you can\'t have the " + this._host.textRights[this._host.negVariable] + " rights.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.gamRights[this._host.negVariable] == 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = "Great, thanks for your co-operation. This partnership will";
                  this._host.promoLineB = "make the \'" + this._host.fedName[this._host.charFed[this._host.gamChar]] + "\' brand more popular than ever!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.sCash.play();
                     this._host.gamBank += this._host.negPayOff;
                     this._host.fedPop[this._host.charFed[this._host.gamChar]] += 1;
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "Oh, I see that you already sold the";
                  this._host.promoLineB = this._host.textRights[this._host.negVariable] + " rights for $" + this._host.DisplayFigure(this._host.gamRights[this._host.negVariable]) + "? Never mind...";
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Fine, the " + this._host.textRights[this._host.negVariable] + " rights weren\'t worth $" + this._host.DisplayFigure(this._host.negPayOff) + " anyway!";
               this._host.promoLineB = "It\'s impossible to do business with you morons...";
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict > 0 && this._host.gamRights[this._host.negVariable] == 0)
               {
                  this._host.gamRights[this._host.negVariable] = this._host.negPayOff;
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo > 200 && this._host.matchPromo < 300)
         {
            this._host.BookingMissions();
         }
         if (this._host.matchPromo >= 1000)
         {
            this._host.SaleMeeting();
         }
      }

      public function RecruitmentMeetings():void
      {
         if (this._host.matchPromo == 101)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.negChar] + ", how would you feel about becoming";
               this._host.promoLineB = "my manager? I could use somebody like you by my side!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.GetManagerVerdict();
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               if (this._host.negVerdict == 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = "Sure, I suppose I could fit you into my busy schedule.";
                  this._host.promoColourA = 43520;
                  this._host.promoLineB = "All I would ask for is " + this._host.gamManagerCut + "% of your earnings in return?";
                  this._host.promoColourB = 43520;
               }
               if (this._host.negVerdict > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoColourA = 15597568;
                  this._host.promoColourB = 15597568;
               }
               if (this._host.negVerdict == 1)
               {
                  this._host.promoLineA = "We\'ve already talked about this enough for one day!";
                  this._host.promoLineB = "Come back when you\'ve given it some more thought.";
               }
               if (this._host.negVerdict == 2)
               {
                  this._host.promoLineA = "You already have a manager! I think you should";
                  this._host.promoLineB = "talk about this with " + this._host.charName[this._host.charRelationship[this._host.gamChar][1]] + " first.";
               }
               if (this._host.negVerdict == 3)
               {
                  this._host.promoLineA = "Sorry, but I can\'t represent a wrestler";
                  this._host.promoLineB = "who doesn\'t even have a professional license!";
               }
               if (this._host.negVerdict == 4)
               {
                  this._host.promoLineA = "In case you hadn\'t noticed, I\'m too busy running";
                  this._host.promoLineB = this._host.fedName[this._host.charFed[this._host.negChar]] + " to manage individual wrestlers!";
               }
               if (this._host.negVerdict == 5)
               {
                  this._host.promoLineA = "Everybody knows that YOU can\'t afford to pay";
                  this._host.promoLineB = "a manager! I\'m not chasing you up for money.";
               }
               if (this._host.negVerdict == 6)
               {
                  this._host.promoLineA = "As tempting as it would be to sabotage your";
                  this._host.promoLineB = "career, I can\'t hide the fact that I dislike you!";
               }
               if (this._host.negVerdict == 7)
               {
                  this._host.promoLineA = "I\'m already your tag team partner!";
                  this._host.promoLineB = "What do you need a manager for?";
               }
               if (this._host.negVerdict == 10)
               {
                  this._host.promoLineA = "In case you hadn\'t noticed, we don\'t work for the";
                  this._host.promoLineB = "same company! Don\'t make promises you can\'t keep.";
               }
               if (this._host.negVerdict == 11)
               {
                  this._host.promoLineA = "Sorry, but I don\'t consider myself to be a manager!";
                  this._host.promoLineB = "I suggest you find somebody more suitable.";
               }
               if (this._host.negVerdict == 12)
               {
                  this._host.promoLineA = "Who do you think you\'re talking to?";
                  this._host.promoLineB = "YOU should be asking to carry MY bags!";
               }
               if (this._host.negVerdict == 13)
               {
                  this._host.promoLineA = "You have a reputation for being difficult to work";
                  this._host.promoLineB = "with! I can\'t do business with people like that.";
               }
               if (this._host.negVerdict == 14)
               {
                  this._host.promoLineA = "Sorry, but that doesn\'t sound like something I\'d";
                  this._host.promoLineB = "be interested in. I\'ve got better things to do.";
               }
               if (this._host.negVerdict == 15)
               {
                  this._host.promoLineA = "I\'m an established " + this._host.textAllegiance[this._host.charHeel[this._host.negChar]] + " whereas you\'re";
                  this._host.promoLineB = "a " + this._host.textAllegiance[this._host.charHeel[this._host.gamChar]] + ". The chemistry wouldn\'t be right.";
               }
               if (this._host.negVerdict == 16)
               {
                  this._host.g = this._host.charGender[this._host.charRelationship[this._host.negChar][5]];
                  this._host.promoLineA = this._host.charName[this._host.charRelationship[this._host.negChar][5]] + " is a friend of mine! I don\'t think";
                  this._host.promoLineB = this._host.He[this._host.g].toLowerCase() + " would appreciate me fraternizing with you.";
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0 && this._host.negVerdict == 0)
            {
               this._host.NextStage(1);
               this._host.negVerdict = 0;
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 10 && this._host.negVerdict > 0)
            {
               this._host.go = 1;
            }
            this._host.optionA = "Yes, I\'d be happy to pay you " + this._host.gamManagerCut + "%.";
            this._host.optionB = "No, your help isn\'t worth that much.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good, I\'m glad we could come to an arrangement!";
               this._host.promoLineB = "I look forward to proving my worth to you.";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.ResetRelationship(this._host.gamChar, this._host.negChar);
                  this._host.charRelationship[this._host.gamChar][1] = this._host.negChar;
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.date = this._host.NextFreeDate(this._host.gamDate);
                     this._host.gamPromo[this._host.date] = 217;
                  }
                  this._host.BookStable();
                  this._host.charStat[this._host.negChar][8] += 1;
                  this._host.charStat[this._host.gamChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Then why did you bother asking me?";
               this._host.promoLineB = "I should charge you for wasting my time!";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 102)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 3, 0);
               this._host.promoLineA = "Thanks for your service, " + this._host.charName[this._host.negChar] + ", but I\'m";
               this._host.promoLineB = "not sure I need a manager at ringside anymore.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, but are you sure about this?";
               this._host.promoLineB = "Because once I\'m gone I\'m never coming back!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "I\'m sure I don\'t need your help anymore.";
            this._host.optionB = "Perhaps I made a mistake - please don\'t go!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "In that case, there\'s nothing else to say. Perhaps you\'ll";
               this._host.promoLineB = "appreciate how valuable I was when I\'m no longer there...";
               if (this._host.promoReact == 0)
               {
                  this._host.ResetRelationship(this._host.gamChar, this._host.negChar);
                  if (this._host.charRelationship[this._host.gamChar][1] == 0 && this._host.charRelationship[this._host.gamChar][2] == 0)
                  {
                     this._host.date = this._host.NextFreeDate(this._host.gamDate);
                     this._host.gamPromo[this._host.date] = 223;
                     this._host.gamPromoVariable[this._host.date] = this._host.negChar;
                  }
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I\'m glad you saw sense in the end!";
               this._host.promoLineB = "Now please don\'t bring this up again.";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.gamNegotiated[this._host.negChar] = 1;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 103)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I think it\'s about";
               this._host.promoLineB = "time you stood on your own two feet.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "I\'ve already taught you everything I know,";
               this._host.promoLineB = "so maybe we should go our separate ways?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I no longer need a manager.";
            this._host.optionB = "No, please don\'t go!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for making this easy! I wasn\'t sure";
               this._host.promoLineB = "how to tell you that it\'s time to move on.";
               if (this._host.promoReact == 0)
               {
                  this._host.charRelationship[this._host.gamChar][1] = 0;
                  if (this._host.charRelationship[this._host.gamChar][1] == 0 && this._host.charRelationship[this._host.gamChar][2] == 0)
                  {
                     this._host.date = this._host.NextFreeDate(this._host.gamDate);
                     this._host.gamPromo[this._host.date] = 223;
                     this._host.gamPromoVariable[this._host.date] = this._host.negChar;
                  }
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, I suppose I could hang around - just so long";
               this._host.promoLineB = "as you appreciate the sacrifices I\'m making for you!";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.negChar][8] = this._host.charStat[this._host.negChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.gamNegotiated[this._host.negChar] = 1;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 104)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", you\'re the one getting";
               this._host.promoLineB = "rich while I scrape by on " + this._host.gamManagerCut + "%!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Give me $" + this._host.DisplayFigure(this._host.negPayOff) + " right now or";
               this._host.promoLineB = "I\'ll show you how much I\'m worth!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Alright, here\'s an extra $" + this._host.DisplayFigure(this._host.negPayOff) + ".";
            this._host.optionB = "No, you\'re not getting any more money!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.promoReact = 1;
                  if (this._host.gamManagerCut < 90)
                  {
                     this._host.gamManagerCut += 10;
                  }
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.charStat[this._host.negChar][7] = this._host.charStat[this._host.negChar][7] - 1;
                  this._host.charStat[this._host.negChar][8] += 1;
               }
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "That\'s more like it! And for future reference,";
               this._host.promoLineB = "I think my cut should be " + this._host.gamManagerCut + "% from now on...";
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Fine, let\'s see how you get on when I\'m";
               this._host.promoLineB = "working AGAINST you instead of FOR you!";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.gamNegotiated[this._host.negChar] = 1;
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 105)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", don\'t you ever wish that there";
               this._host.promoLineB = "was someone in your corner to guide you to victory?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.gamManagerCut = this._host.GetManagerCut(this._host.negChar);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "For just " + this._host.gamManagerCut + "% of your earnings, I\'ll make";
               this._host.promoLineB = "sure you never lose another match!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, I\'ll pay you " + this._host.gamManagerCut + "% to manage me!";
            this._host.optionB = "No, I don\'t need any help.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good, I\'m glad we could come to an arrangement!";
               this._host.promoLineB = "I look forward to proving my worth to you.";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.promoReact = 1;
                  this._host.ResetRelationship(this._host.gamChar, this._host.negChar);
                  this._host.charRelationship[this._host.gamChar][1] = this._host.negChar;
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.date = this._host.NextFreeDate(this._host.gamDate);
                     this._host.gamPromo[this._host.date] = 217;
                  }
                  this._host.BookStable();
                  this._host.charStat[this._host.negChar][8] += 1;
                  this._host.charStat[this._host.gamChar][8] += 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, I can either be your best friend or your worst enemy!";
               this._host.promoLineB = "Instead of helping you win, I\'ll make sure you LOSE...";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.gamNegotiated[this._host.negChar] = 1;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 106)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", how would you feel about having";
               this._host.promoLineB = this._host.charName[this._host.charRelationship[this._host.gamChar][1]] + " accompany you to the ring?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I think it could bring out the best in you - and";
               this._host.promoLineB = "since it was my idea, you wouldn\'t even have to pay!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, " + this._host.charName[this._host.charRelationship[this._host.gamChar][1]] + " can be my manager!";
            this._host.optionB = "No, I don\'t want " + this._host.charName[this._host.charRelationship[this._host.gamChar][1]] + " to be my manager.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.matchPlayer + 2, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for this opportunity, " + this._host.charName[this._host.gamChar] + "!";
               this._host.promoLineB = "I\'m sure we can make this work for both of us.";
               if (this._host.promoReact == 0)
               {
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.date = this._host.NextFreeDate(this._host.gamDate);
                     this._host.gamPromo[this._host.date] = 217;
                  }
                  this._host.BookStable();
                  this._host.charEditBlock[this._host.gamChar] = 9;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.MakeSpeech(this._host.matchPlayer + 2, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "Hey, I\'m not thrilled about working with you either! I\'d";
                  this._host.promoLineB = "rather kick your ass in the ring than kiss it backstage.";
                  if (this._host.promoReact == 0)
                  {
                     this._host.gamNegotiated[this._host.charRelationship[this._host.gamChar][1]] = 1;
                     this._host.BecomeEnemies(this._host.gamChar, this._host.charRelationship[this._host.gamChar][1], 1);
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "Sorry, did I make it sound as though you had a choice?";
                  this._host.promoLineB = this._host.charName[this._host.charRelationship[this._host.gamChar][1]] + " is your manager whether you like it or not!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charEditBlock[this._host.gamChar] = 9;
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 107)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", I\'ve been looking for";
               this._host.promoLineB = "the right person to pass my legacy onto...";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "How would YOU like to be my protege?";
               this._host.promoLineB = "I can teach you to act like me in the ring!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "And as your mentor, I\'d be happy to accompany";
               this._host.promoLineB = "you to the ring and help you get over.";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, I\'d be honoured to be your protege!";
            this._host.optionB = "No, I already have my own identity.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I\'m glad you\'re as enthusiastic about this as I am!";
               this._host.promoLineB = "There\'s nobody else I\'d rather pass the torch to.";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 1);
                  this._host.charRelationship[this._host.gamChar][1] = this._host.negChar;
                  this._host.gamManagerCut = 0;
                  this._host.GenerateGimmick(this._host.gamChar, this._host.negChar);
                  this._host.GenerateAttacks(this._host.gamChar, this._host.negChar);
                  this._host.GenerateMoves(this._host.gamChar, this._host.negChar);
                  this._host.charEditBlock[this._host.gamChar] = 1;
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.date = this._host.NextFreeDate(this._host.gamDate);
                     this._host.gamPromo[this._host.date] = 217;
                  }
                  if (this._host.charStat[this._host.negChar][1] > this._host.charStat[this._host.gamChar][1])
                  {
                     this._host.charStat[this._host.gamChar][1] += 1;
                  }
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.negChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "You\'re not worthy to lace up my boots anyway!";
               this._host.promoLineB = "I was only trying to give you a reason to exist.";
               if (this._host.promoReact == 0)
               {
                  this._host.CopyCharacter(0, this._host.gamChar);
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.negChar][8] = this._host.charStat[this._host.negChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 111)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.negChar] + ", how would you feel about";
               this._host.promoLineB = "teaming up with me on a regular basis?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.GetPartnerVerdict();
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               if (this._host.negVerdict == 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = "Sure, I think we\'d make a great team!";
                  this._host.promoColourA = 43520;
                  this._host.promoLineB = "Are you sure you want to go down that road?";
                  this._host.promoColourB = 43520;
               }
               if (this._host.negVerdict > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoColourA = 15597568;
                  this._host.promoColourB = 15597568;
               }
               if (this._host.negVerdict == 1)
               {
                  this._host.promoLineA = "We\'ve already talked about this enough for one day!";
                  this._host.promoLineB = "Come back when you\'ve given it some more thought.";
               }
               if (this._host.negVerdict == 2)
               {
                  this._host.promoLineA = "You already have a partner! I think you should";
                  this._host.promoLineB = "talk about this with " + this._host.charName[this._host.charRelationship[this._host.gamChar][2]] + " first.";
               }
               if (this._host.negVerdict == 3)
               {
                  this._host.promoLineA = "Sorry, but I can\'t team up with somebody";
                  this._host.promoLineB = "who doesn\'t even have a professional license!";
               }
               if (this._host.negVerdict == 4)
               {
                  this._host.promoLineA = "In case you hadn\'t noticed, I\'m too busy running";
                  this._host.promoLineB = this._host.fedName[this._host.charFed[this._host.negChar]] + " to be anybody\'s tag partner!";
               }
               if (this._host.negVerdict == 5)
               {
                  this._host.promoLineA = "In case you hadn\'t noticed, we don\'t work for the";
                  this._host.promoLineB = "same company! Don\'t make promises you can\'t keep.";
               }
               if (this._host.negVerdict == 6)
               {
                  this._host.promoLineA = "As tempting as it would be to sabotage your";
                  this._host.promoLineB = "career, I can\'t hide the fact that I dislike you!";
               }
               if (this._host.negVerdict == 7)
               {
                  this._host.promoLineA = "I\'m already your manager! You only want me to";
                  this._host.promoLineB = "be your partner so that you don\'t have to pay me.";
               }
               if (this._host.negVerdict == 8)
               {
                  if (this._host.TitleHolder(this._host.negChar) == 3)
                  {
                     this._host.promoLineA = "In case you hadn\'t noticed, I\'m already a Tag";
                     this._host.promoLineB = "Champion! You don\'t become the other one by asking.";
                  }
                  else
                  {
                     this._host.promoLineA = "In case you hadn\'t noticed, I\'m the " + this._host.fedBeltName[this._host.charFed[this._host.negChar]][this._host.TitleHolder(this._host.negChar)];
                     this._host.promoLineB = "Champion! My only goal is to defend my title.";
                  }
               }
               if (this._host.negVerdict == 9)
               {
                  this._host.promoLineA = "In case you hadn\'t noticed, I\'m";
                  this._host.promoLineB = "already in a team with " + this._host.charName[this._host.charRelationship[this._host.negChar][2]] + "!";
               }
               if (this._host.negVerdict == 10)
               {
                  this._host.promoLineA = "You have a singles title to defend! Don\'t try";
                  this._host.promoLineB = "to get out of it by hiding behind a team.";
               }
               if (this._host.negVerdict == 11)
               {
                  this._host.promoLineA = "Sorry, but I don\'t consider myself to be a wrestler!";
                  this._host.promoLineB = "I suggest you find somebody more suitable.";
               }
               if (this._host.negVerdict == 12)
               {
                  this._host.promoLineA = "Who do you think you\'re talking to? Partners are";
                  this._host.promoLineB = "supposed to be equals - but you\'re not on my level!";
               }
               if (this._host.negVerdict == 13)
               {
                  this._host.promoLineA = "You have a reputation for being difficult to work";
                  this._host.promoLineB = "with! I can\'t risk putting my career in your hands.";
               }
               if (this._host.negVerdict == 14)
               {
                  this._host.promoLineA = "Sorry, but that doesn\'t sound like something I\'d";
                  this._host.promoLineB = "be interested in. I\'m doing just fine on my own.";
               }
               if (this._host.negVerdict == 15)
               {
                  this._host.promoLineA = "I\'m an established " + this._host.textAllegiance[this._host.charHeel[this._host.negChar]] + " whereas you\'re";
                  this._host.promoLineB = "a " + this._host.textAllegiance[this._host.charHeel[this._host.gamChar]] + "! The chemistry wouldn\'t be right.";
               }
               if (this._host.negVerdict == 16)
               {
                  this._host.g = this._host.charGender[this._host.charRelationship[this._host.negChar][5]];
                  this._host.promoLineA = this._host.charName[this._host.charRelationship[this._host.negChar][5]] + " is a friend of mine! I don\'t think";
                  this._host.promoLineB = this._host.He[this._host.g].toLowerCase() + " would appreciate me fraternizing with you.";
               }
               if (this._host.negVerdict == 17)
               {
                  this._host.promoLineA = "You\'ve come to the wrong place if you want to hide";
                  this._host.promoLineB = "behind somebody else! It\'s every man for himself here.";
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0 && this._host.negVerdict == 0)
            {
               this._host.NextStage(1);
               this._host.negVerdict = 0;
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 10 && this._host.negVerdict > 0)
            {
               this._host.go = 1;
            }
            this._host.optionA = "Yes, let\'s form a team!";
            this._host.optionB = "No, I\'d prefer to go it alone.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Excellent, I\'m glad we\'re on the same page!";
               this._host.promoLineB = "Now we can set about winning those titles.";
               if (this._host.promoReact == 0)
               {
                  this._host.ResetRelationship(this._host.gamChar, this._host.negChar);
                  this._host.charRelationship[this._host.gamChar][2] = this._host.negChar;
                  this._host.date = this._host.NextFreeDate(this._host.gamDate);
                  this._host.gamMatch[this._host.date] = 14;
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.gamPromo[this._host.date] = 218;
                  }
                  this._host.BookStable();
                  this._host.charStat[this._host.negChar][8] += 1;
                  this._host.charStat[this._host.gamChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Then why did you bother asking me? I\'d rather";
               this._host.promoLineB = "not team with somebody so indecisive anyway!";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.ResetRelationship(this._host.gamChar, this._host.negChar);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 112)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 3, 0);
               this._host.promoLineA = "Thanks for teaming with me, " + this._host.charName[this._host.negChar] + ",";
               this._host.promoLineB = "but I think I\'d like to compete on my own now.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, but are you sure about this?";
               this._host.promoLineB = "You\'d be nothing without me!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "I\'m sure I want to break up the team.";
            this._host.optionB = "Perhaps I made a mistake - let\'s stay together!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Be careful what you wish for, " + this._host.charName[this._host.gamChar] + "!";
               this._host.promoLineB = "It\'s better to be with me than against me...";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
                  if (this._host.fedChamp[this._host.fed][3] == this._host.gamChar)
                  {
                     this._host.fedChamp[this._host.fed][3] = 0;
                  }
                  if (this._host.fedChamp[this._host.fed][4] == this._host.gamChar)
                  {
                     this._host.fedChamp[this._host.fed][4] = 0;
                  }
                  if (this._host.charRelationship[this._host.gamChar][1] == 0 && this._host.charRelationship[this._host.gamChar][2] == 0)
                  {
                     this._host.date = this._host.NextFreeDate(this._host.gamDate);
                     this._host.gamPromo[this._host.date] = 223;
                     this._host.gamPromoVariable[this._host.date] = this._host.negChar;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I\'m glad you saw sense in the end!";
               this._host.promoLineB = "Now please don\'t bring this up again.";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.gamNegotiated[this._host.negChar] = 1;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 113)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Thanks for teaming with me, " + this._host.charName[this._host.gamChar] + ", but";
               this._host.promoLineB = "don\'t you think it\'s time we went our separate ways?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "There\'s a whole other world out there for us, and I";
               this._host.promoLineB = "for one would like to be the " + this._host.fedBeltName[this._host.fed][1] + " Champion one day!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s break up the team.";
            this._host.optionB = "No, let\'s stay together!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for making this easy, " + this._host.charName[this._host.gamChar] + "!";
               this._host.promoLineB = "I guess I\'ll look for you on the battlefield...";
               if (this._host.promoReact == 0)
               {
                  this._host.charRelationship[this._host.gamChar][2] = 0;
                  this._host.charRelationship[this._host.negChar][2] = 0;
                  if (this._host.charRelationship[this._host.gamChar][1] == 0 && this._host.charRelationship[this._host.gamChar][2] == 0)
                  {
                     this._host.date = this._host.NextFreeDate(this._host.gamDate);
                     this._host.gamPromo[this._host.date] = 223;
                     this._host.gamPromoVariable[this._host.date] = this._host.negChar;
                  }
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, I suppose I could hang around - just so long";
               this._host.promoLineB = "as you appreciate the sacrifices I\'m making for you!";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.negChar][8] = this._host.charStat[this._host.negChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.gamNegotiated[this._host.negChar] = 1;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 114)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", the only reason you\'re still";
               this._host.promoLineB = "in a job is because I carry your ass each week!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "I suggest you give me $" + this._host.DisplayFigure(this._host.negPayOff) + " right now";
               this._host.promoLineB = "to make up for the injustice of it all!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Alright, here\'s $" + this._host.DisplayFigure(this._host.negPayOff) + ".";
            this._host.optionB = "No, I earned that money too!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.promoReact = 1;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.charStat[this._host.negChar][7] = this._host.charStat[this._host.negChar][7] - 1;
                  this._host.charStat[this._host.negChar][8] += 1;
               }
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "That\'s more like it! It\'s about time I got";
               this._host.promoLineB = "the respect I deserve for leading our team.";
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Fine, let\'s see how you get on when I\'m";
               this._host.promoLineB = "working AGAINST you instead of WITH you!";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.gamNegotiated[this._host.negChar] = 1;
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 115)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", how would you feel about";
               this._host.promoLineB = "teaming up with me on a regular basis?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "It\'s easy to get lost in the shuffle on your own,";
               this._host.promoLineB = "but we could make a significant impact as a team!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s form a team!";
            this._host.optionB = "No, I prefer competing on my own.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Excellent, I\'m glad we\'re on the same page!";
               this._host.promoLineB = "Now we can set about winning those titles.";
               if (this._host.promoReact == 0)
               {
                  this._host.FormTeam(this._host.gamChar, this._host.negChar);
                  this._host.promoReact = 1;
                  this._host.date = this._host.NextFreeDate(this._host.gamDate);
                  this._host.gamMatch[this._host.date] = 14;
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.gamPromo[this._host.date] = 218;
                  }
                  this._host.BookStable();
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.negChar][8] += 1;
                  this._host.charStat[this._host.gamChar][8] += 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Be careful what you wish for, " + this._host.charName[this._host.gamChar] + "!";
               this._host.promoLineB = "It\'s better to be with me than against me...";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.gamNegotiated[this._host.negChar] = 1;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 116)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", how would you feel about";
               this._host.promoLineB = "teaming up with " + this._host.charName[this._host.charRelationship[this._host.gamChar][2]] + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.g = this._host.charGender[this._host.charRelationship[this._host.gamChar][1]];
               this._host.promoLineA = "I think you\'d bring out the best in each other";
               this._host.promoLineB = "and could inject new life into the tag division!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Sure, " + this._host.charName[this._host.charRelationship[this._host.gamChar][2]] + " can be my partner!";
            this._host.optionB = "No, I don\'t want " + this._host.charName[this._host.charRelationship[this._host.gamChar][2]] + " to be my partner.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.matchPlayer + 2, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for this opportunity, " + this._host.charName[this._host.gamChar] + "!";
               this._host.promoLineB = "I\'m sure we can make this work for both of us.";
               if (this._host.promoReact == 0)
               {
                  this._host.charEditBlock[this._host.gamChar] = 9;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.MakeSpeech(this._host.matchPlayer + 2, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "Hey, I\'m not thrilled about working with you either!";
                  this._host.promoLineB = "I\'d rather be wrestling against you than with you.";
                  if (this._host.promoReact == 0)
                  {
                     this._host.gamNegotiated[this._host.charRelationship[this._host.gamChar][2]] = 1;
                     this._host.BecomeEnemies(this._host.gamChar, this._host.charRelationship[this._host.gamChar][2], 1);
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.promoReact = 1;
                  }
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "Sorry, did I make it sound as though you had a choice?";
                  this._host.promoLineB = this._host.charName[this._host.charRelationship[this._host.gamChar][2]] + " is your partner whether you like it or not!";
                  if (this._host.promoReact == 0)
                  {
                     this._host.charEditBlock[this._host.gamChar] = 9;
                     this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                     this._host.promoReact = 1;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.charRelationship[this._host.gamChar][2] > 0)
               {
                  this._host.date = this._host.NextFreeDate(this._host.gamDate);
                  this._host.gamMatch[this._host.date] = 14;
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.gamPromo[this._host.date] = 218;
                  }
                  this._host.BookStable();
               }
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 117)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", we\'re supposed to be a team";
               this._host.promoLineB = "but nobody would know it to look at us!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Why don\'t you wear the same costume as me?";
               this._host.promoLineB = "We\'d present more of a united front that way!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s both wear this costume!";
            this._host.optionB = "No, I prefer my own costume.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I\'m glad you agree! A change of appearance is";
               this._host.promoLineB = "exactly what we need to be taken seriously.";
               if (this._host.promoReact == 0)
               {
                  this._host.charEditBlock[this._host.gamChar] = 1;
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.negChar][8] += 1;
                  this._host.promoReact = 1;
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.date = this._host.NextFreeDate(this._host.gamDate);
                     this._host.gamPromo[this._host.date] = 248;
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Alright, I suppose I could wear your costume.";
               this._host.promoLineB = "At least one of us should be a team player...";
               if (this._host.promoReact == 0)
               {
                  this._host.CopyCostumes(0, this._host.gamChar);
                  this._host.CopyCostumes(this._host.gamChar, this._host.negChar);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.negChar][8] = this._host.charStat[this._host.negChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 118)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 481);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", how would you and " + this._host.charName[this._host.pChar[this._host.matchPlayer + 2]];
               this._host.promoLineB = "like to form a stable with me and " + this._host.charName[this._host.pChar[this._host.negVisitor + 2]] + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -5);
               this._host.promoLineA = "We may be insignificant as individuals, but";
               this._host.promoLineB = "together we could rule " + this._host.fedName[this._host.fed] + "!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s join forces!";
            this._host.optionB = "No, we don\'t need your help.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Welcome aboard! So long as we stick together,";
               this._host.promoLineB = "nobody in " + this._host.fedName[this._host.fed] + " can stop us...";
               if (this._host.promoReact == 0)
               {
                  if (this._host.charRelationship[this._host.gamChar][1] == 0)
                  {
                     this._host.gamManagerCut = 0;
                  }
                  if (this._host.charRelationship[this._host.gamChar][2] > 0)
                  {
                     this._host.charRelationship[this._host.gamChar][1] = this._host.negChar;
                  }
                  else
                  {
                     this._host.charRelationship[this._host.gamChar][2] = this._host.negChar;
                  }
                  this._host.BecomeFriends(this._host.gamChar, this._host.pChar[this._host.negVisitor + 2], 0);
                  this._host.BookStable();
                  this._host.charStat[this._host.gamChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "We can either be your best friends or your worst enemies!";
               this._host.promoLineB = "We\'ll be stronger without weak links like you anyway.";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 0);
                  this._host.BecomeEnemies(this._host.pChar[this._host.matchPlayer + 2], this._host.pChar[this._host.negVisitor + 2], 0);
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.charStat[this._host.gamChar][7] += this._host.Rnd(-1, 1);
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 119)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 481);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", I\'ve noticed you\'re all alone?";
               this._host.promoLineB = "Why don\'t you join me and " + this._host.charName[this._host.pChar[this._host.negVisitor + 2]] + "?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, -5);
               this._host.promoLineA = "We may be insignificant as individuals, but";
               this._host.promoLineB = "together we could rule " + this._host.fedName[this._host.fed] + "!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Yes, let\'s form our own stable!";
            this._host.optionB = "No, I don\'t need your help.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Welcome aboard! So long as we stick together,";
               this._host.promoLineB = "nobody in " + this._host.fedName[this._host.fed] + " can stop us...";
               if (this._host.promoReact == 0)
               {
                  if (this._host.charRelationship[this._host.gamChar][1] == 0)
                  {
                     this._host.gamManagerCut = 0;
                  }
                  this._host.charRelationship[this._host.gamChar][2] = this._host.negChar;
                  this._host.charRelationship[this._host.gamChar][1] = this._host.pChar[this._host.negVisitor + 2];
                  if (this._host.charRelationship[this._host.gamChar][3] == 0)
                  {
                     this._host.BecomeFriends(this._host.gamChar, this._host.pChar[this._host.negVisitor + 2], 0);
                     this._host.BecomeFriends(this._host.gamChar, this._host.negChar, 0);
                  }
                  this._host.BookStable();
                  this._host.charStat[this._host.gamChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "We can either be your best friends or your worst enemies!";
               this._host.promoLineB = "You would have been the weakest link in our group anyway.";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.pChar[this._host.negVisitor + 2], 0);
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 0);
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.charStat[this._host.gamChar][7] += this._host.Rnd(-1, 1);
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 120)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I think we\'ve kicked the";
               this._host.promoLineB = "crap out of each other enough for one lifetime!";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, -5);
               this._host.promoLineA = "Why don\'t we join forces and kick the";
               this._host.promoLineB = "crap out of everybody else for a change?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, let\'s form a team!";
            this._host.optionB = "No, we can\'t co-exist.";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Two warriors always have something in common!";
               this._host.promoLineB = "I\'d rather fight alongside you than against you.";
               if (this._host.promoReact == 0)
               {
                  this._host.FormTeam(this._host.gamChar, this._host.negChar);
                  this._host.promoReact = 1;
                  this._host.date = this._host.NextFreeDate(this._host.gamDate);
                  this._host.gamMatch[this._host.date] = 14;
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.gamPromo[this._host.date] = 218;
                  }
                  this._host.BookStable();
                  this._host.charStat[this._host.gamChar][7] += 1;
                  this._host.charStat[this._host.negChar][8] += 1;
                  this._host.charStat[this._host.gamChar][8] += 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Hey, I just gave you a way out of this mess!";
               this._host.promoLineB = "Now I\'ll never stop waging war against you...";
               if (this._host.promoReact == 0)
               {
                  this._host.BecomeEnemies(this._host.gamChar, this._host.negChar, 1);
                  this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
                  this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.gamNegotiated[this._host.negChar] = 1;
               this._host.go = 1;
            }
         }
      }

      public function GetManagerVerdict():void
      {
         var friend:int = 0;
         this._host.negVerdict = 0;
         if (this._host.charRelationship[this._host.gamChar][1] == 0)
         {
            this._host.gamManagerCut = this._host.GetManagerCut(this._host.negChar);
         }
         friend = 0;
         if (this._host.negChar == this._host.charRelationship[this._host.gamChar][3] || this._host.gamChar == this._host.charRelationship[this._host.negChar][3])
         {
            friend = 1;
         }
         if (this._host.Rnd(0, 1 + friend) == 0)
         {
            this._host.negVerdict = 14;
         }
         if (this._host.Rnd(0, 1 + friend) == 0 && this._host.charHeel[this._host.gamChar] != this._host.charHeel[this._host.negChar])
         {
            this._host.negVerdict = 15;
         }
         if (this._host.Rnd(0, 1 + friend) == 0 && this._host.charStat[this._host.gamChar][7] < 75 && this._host.charStat[this._host.negChar][7] > this._host.charStat[this._host.gamChar][7])
         {
            this._host.negVerdict = 13;
         }
         if (this._host.charStat[this._host.negChar][1] > this._host.charStat[this._host.gamChar][1] || this._host.charFed[this._host.gamChar] == 7 && this._host.charFed[this._host.negChar] != 7 || this._host.TitleHolder(this._host.negChar) > 0)
         {
            if (this._host.Rnd(0, 1 + friend) == 0)
            {
               this._host.negVerdict = 12;
            }
         }
         if (this._host.Rnd(0, 1 + friend) == 0 && this._host.charRole[this._host.negChar] != 2 || this._host.charRole[this._host.negChar] == 3)
         {
            this._host.negVerdict = 11;
         }
         if (this._host.charFed[this._host.negChar] != this._host.charFed[this._host.gamChar])
         {
            this._host.negVerdict = 10;
         }
         if (this._host.charRelationship[this._host.negChar][5] > 0)
         {
            if (this._host.charRelationship[this._host.gamChar][6] == this._host.charRelationship[this._host.negChar][5] || this._host.charRelationship[this._host.charRelationship[this._host.negChar][5]][6] == this._host.gamChar)
            {
               this._host.negVerdict = 16;
            }
         }
         if (this._host.negChar == this._host.charRelationship[this._host.gamChar][4] || this._host.negChar == this._host.charRelationship[this._host.gamChar][6] || this._host.negChar == this._host.gamOpponent[this._host.gamDate])
         {
            this._host.negVerdict = 6;
         }
         if (this._host.gamBank < this._host.gamManagerCut * 10)
         {
            this._host.negVerdict = 5;
         }
         if (this._host.negChar == this._host.fedBooker[this._host.charFed[this._host.negChar]])
         {
            this._host.negVerdict = 4;
         }
         if (this._host.negVerdict == 0 && this._host.gamPaid[1] == 0 && this._host.Rnd(0, 1) == 0)
         {
            this._host.negVerdict = 3;
         }
         if (this._host.charRelationship[this._host.gamChar][1] > 0)
         {
            this._host.negVerdict = 2;
         }
         if (this._host.negChar == this._host.charRelationship[this._host.gamChar][2])
         {
            this._host.negVerdict = 7;
         }
         if (this._host.gamNegotiated[this._host.negChar] > 0)
         {
            this._host.negVerdict = 1;
         }
         this._host.gamNegotiated[this._host.negChar] = 1;
      }

      public function GetPartnerVerdict():void
      {
         var friend:int = 0;
         this._host.negVerdict = 0;
         friend = 0;
         if (this._host.negChar == this._host.charRelationship[this._host.gamChar][3] || this._host.gamChar == this._host.charRelationship[this._host.negChar][3])
         {
            friend = 1;
         }
         if (this._host.Rnd(0, 1 + friend) == 0)
         {
            this._host.negVerdict = 14;
         }
         if (this._host.Rnd(0, 1 + friend) == 0 && this._host.charHeel[this._host.gamChar] != this._host.charHeel[this._host.negChar])
         {
            this._host.negVerdict = 15;
         }
         if (this._host.Rnd(0, 1 + friend) == 0 && this._host.charStat[this._host.gamChar][7] < 75 && this._host.charStat[this._host.negChar][7] > this._host.charStat[this._host.gamChar][7])
         {
            this._host.negVerdict = 13;
         }
         if (this._host.charStat[this._host.negChar][1] > this._host.charStat[this._host.gamChar][1] || this._host.charFed[this._host.gamChar] == 7 && this._host.charFed[this._host.negChar] != 7 || this._host.TitleHolder(this._host.negChar) > 0)
         {
            if (this._host.Rnd(0, 1 + friend) == 0)
            {
               this._host.negVerdict = 12;
            }
         }
         if (this._host.charRole[this._host.negChar] != 1)
         {
            this._host.negVerdict = 11;
         }
         if (this._host.TitleHolder(this._host.gamChar) > 0)
         {
            this._host.negVerdict = 10;
         }
         if (this._host.charRelationship[this._host.negChar][5] > 0)
         {
            if (this._host.charRelationship[this._host.gamChar][6] == this._host.charRelationship[this._host.negChar][5] || this._host.charRelationship[this._host.charRelationship[this._host.negChar][5]][6] == this._host.gamChar)
            {
               this._host.negVerdict = 16;
            }
         }
         if (this._host.negChar == this._host.charRelationship[this._host.gamChar][4] || this._host.negChar == this._host.charRelationship[this._host.gamChar][6] || this._host.negChar == this._host.gamOpponent[this._host.gamDate])
         {
            this._host.negVerdict = 6;
         }
         if (this._host.charFed[this._host.gamChar] == 8 || this._host.charFed[this._host.gamChar] == 10)
         {
            this._host.negVerdict = 17;
         }
         if (this._host.charFed[this._host.negChar] != this._host.charFed[this._host.gamChar])
         {
            this._host.negVerdict = 5;
         }
         if (this._host.negChar == this._host.fedBooker[this._host.charFed[this._host.negChar]])
         {
            this._host.negVerdict = 4;
         }
         if (this._host.charRelationship[this._host.negChar][2] > 0)
         {
            this._host.negVerdict = 9;
         }
         if (this._host.TitleHolder(this._host.negChar) > 0)
         {
            this._host.negVerdict = 8;
         }
         if (this._host.negVerdict == 0 && this._host.gamPaid[1] == 0 && this._host.Rnd(0, 1) == 0)
         {
            this._host.negVerdict = 3;
         }
         if (this._host.charRelationship[this._host.gamChar][2] > 0)
         {
            this._host.negVerdict = 2;
         }
         if (this._host.negChar == this._host.charRelationship[this._host.gamChar][1])
         {
            this._host.negVerdict = 7;
         }
         if (this._host.gamNegotiated[this._host.negChar] > 0)
         {
            this._host.negVerdict = 1;
         }
         this._host.gamNegotiated[this._host.negChar] = 1;
      }

      public function GetManagerCut(char:int):int
      {
         var cut:int = 0;
         cut = this._host.charStat[char][1] - 50;
         cut = this._host.Rnd(cut * 0.75, cut * 1.25);
         cut = this._host.RoundOff(cut, 5);
         if (cut < 5)
         {
            cut = 5;
         }
         return cut;
      }

      public function BookStable():void
      {
         if (this._host.charRelationship[this._host.gamChar][1] > 0 && this._host.charRelationship[this._host.gamChar][2] > 0 && this._host.charRelationship[this._host.gamChar][3] > 0)
         {
            this._host.date = this._host.NextFreeDate(this._host.gamDate);
            this._host.randy = this._host.Rnd(0, 2);
            if (this._host.randy == 0)
            {
               this._host.gamMatch[this._host.date] = 1;
               this._host.gamMatchSize[this._host.date] = 0;
               this._host.gamGimmick[this._host.date] = 17;
            }
            if (this._host.randy > 0)
            {
               this._host.gamMatch[this._host.date] = this._host.Rnd(14, 17);
               this._host.gamMatchSize[this._host.date] = 0;
               this._host.gamGimmick[this._host.date] = 0;
            }
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.gamPromo[this._host.date] = 219;
            }
         }
      }

      public function ArrangeMatchScripts():void
      {
         if (this._host.negStage == 0)
         {
            if (this._host.negTopic == 1)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  if (this._host.negChar == this._host.charRelationship[this._host.gamChar][4] || this._host.gamChar == this._host.charRelationship[this._host.negChar][4])
                  {
                     this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 1, 0);
                     this._host.promoLineA = "I don\'t like you and you don\'t like me,";
                     this._host.promoLineB = "so why don\'t we settle in a grudge match?";
                  }
                  else
                  {
                     this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 2, 0);
                     this._host.promoLineA = "Listen, " + this._host.charName[this._host.negChar] + ", how would you feel about";
                     this._host.promoLineB = "wrestling me on the " + this._host.DescribeDate(this._host.negDate, -1) + "?";
                  }
                  if (this._host.TitleHolder(this._host.negChar) > 0 && this._host.charFed[this._host.negChar] == this._host.charFed[this._host.gamChar])
                  {
                     this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 3, 0);
                     this._host.promoLineA = "Hey, " + this._host.charName[this._host.negChar] + ", how would you feel about";
                     this._host.promoLineB = "giving me a shot at that " + this._host.fedBeltName[this._host.charFed[this._host.negChar]][this._host.TitleHolder(this._host.negChar)] + " title?";
                  }
               }
               if (this._host.promoPage > 1 && this._host.promoTim > 0)
               {
                  if (this._host.gamNegotiated[this._host.negChar] > 0)
                  {
                     this._host.NextStage(2);
                     this._host.negVerdict = 1;
                  }
                  else
                  {
                     this._host.NextStage(3);
                  }
               }
            }
         }
         if (this._host.negStage == 2)
         {
            if (this._host.negVerdict == 0)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  if (this._host.negChar == this._host.charRelationship[this._host.gamChar][4] || this._host.gamChar == this._host.charRelationship[this._host.negChar][4])
                  {
                     this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                     this._host.promoLineA = "Alright, I can\'t wait to teach you a lesson!";
                     this._host.promoColourA = 43520;
                     this._host.promoLineB = "Just sign on the line and your ass is mine.";
                     this._host.promoColourB = 43520;
                  }
                  else
                  {
                     this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                     this._host.promoLineA = "OK, I suppose I can make time for that match.";
                     this._host.promoColourA = 43520;
                     this._host.promoLineB = "Just sign on the line and it\'s a done deal.";
                     this._host.promoColourB = 43520;
                  }
               }
               if (this._host.promoPage > 1 && this._host.promoTim > 0)
               {
                  this._host.NextStage(4);
               }
            }
            if (this._host.negVerdict == -1)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "Alright, if you want to get your ass kicked";
                  this._host.promoColourA = 43520;
                  this._host.promoLineB = "that badly we can do it however you want!";
                  this._host.promoColourB = 43520;
               }
               if (this._host.promoPage > 1 && this._host.promoTim > 0)
               {
                  this._host.NextStage(4);
               }
            }
            if (this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoColourA = 15597568;
               this._host.promoColourB = 15597568;
            }
            if (this._host.negVerdict == 1 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "I\'m tired of talking about this!";
               this._host.promoLineB = "Come back when you mean business.";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 2 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "In case you haven\'t noticed, I\'m";
               this._host.promoLineB = "busy running " + this._host.fedName[this._host.charFed[this._host.negChar]] + "!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 3 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, the beating I intend to give";
               this._host.promoLineB = "you would be too extreme for TV!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 4 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "We\'re supposed to be friends, " + this._host.ShortName(this._host.charName[this._host.gamChar], 0) + ",";
               this._host.promoLineB = "and I wouldn\'t want to jeopardize that!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 5 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You want to fight your own manager? That\'s";
               this._host.promoLineB = "what they call a \'conflict of interests\'!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 6 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "We\'re both managed by " + this._host.charName[this._host.charRelationship[this._host.negChar][1]];
               this._host.promoLineB = "and I don\'t want to start a civil war!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 7 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, I\'m not interested in fighting someone";
               this._host.promoLineB = "who doesn\'t even have a professional license!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 8 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, I\'m no longer an active wrestler - and I";
               this._host.promoLineB = "don\'t want to come out of retirement for YOU!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 10 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You\'re already fighting " + this._host.charName[this._host.gamOpponent[this._host.negDate]] + " on the";
               this._host.promoLineB = this._host.DescribeDate(this._host.negDate, -1) + "! Pick another date.";
            }
            if (this._host.negVerdict == 11 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, I\'m busy on the " + this._host.DescribeDate(this._host.negDate, -1) + ".";
               this._host.promoLineB = "It would have to happen on another date.";
            }
            if (this._host.negVerdict == 12 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "I\'m already scheduled to fight you!";
               this._host.promoLineB = "Trust me, once will be enough...";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 13 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "We already fought recently! Wasn\'t";
               this._host.promoLineB = "that beating enough for you?";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 14 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "It\'s a bit early to be talking about " + this._host.textMonth[this._host.GetMonth(this._host.negDate)] + "!";
               this._host.promoLineB = "Perhaps you should focus on the near future.";
            }
            if (this._host.negVerdict == 15 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You\'ll still be injured by then!";
               this._host.promoLineB = "Just concentrate on getting better.";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 16 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "I\'ll still be injured by then!";
               this._host.promoLineB = "Give me a chance to get fit.";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 17 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You want to fight THIS WEEK?!";
               this._host.promoLineB = "That\'s too short notice for me.";
            }
            if (this._host.negVerdict == 18 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You want to fight NEXT WEEK?!";
               this._host.promoLineB = "I\'d barely have time to get ready.";
            }
            if (this._host.negVerdict == 22 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "No, I\'m not interested in \'" + this._host.textMatch[this._host.negMatch] + "\' rules!";
               this._host.promoLineB = "Can\'t we just have a normal contest?";
            }
            if (this._host.negVerdict == 23 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "No, I don\'t want that \'" + this._host.textGimmick[this._host.negGimmick] + "\' stipulation!";
               this._host.promoLineB = "Can\'t we just have a normal contest?";
            }
            if (this._host.negVerdict == 31 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "No, you\'re not a big enough name to be";
               this._host.promoLineB = "mentioned in the same breath as MINE!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 32 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "No, I\'m not scraping by on $" + this._host.DisplayFigure(this._host.charSalary[this._host.negChar]);
               this._host.promoLineB = "while you pocket as much as $" + this._host.DisplayFigure(this._host.charSalary[this._host.gamChar]) + "!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 33 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Everybody wants a shot at my " + this._host.fedBeltName[this._host.charFed[this._host.negChar]][this._host.TitleHolder(this._host.negChar)];
               this._host.promoLineB = "title, so you better get in line!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 34 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "No, I\'m not fighting someone from an";
               this._host.promoLineB = "inferior brand like " + this._host.fedName[this._host.charFed[this._host.gamChar]] + "!";
               if (this._host.charFed[this._host.gamChar] == 5)
               {
                  this._host.promoLineA = "I can\'t slum it with you on the independent";
                  this._host.promoLineB = "circuit! Those days are behind me now.";
               }
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 35 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charGender[this._host.negChar] == 1)
               {
                  this._host.promoLineA = "As a woman, I don\'t think it would";
                  this._host.promoLineB = "be fair if I had to fight a MAN?!";
               }
               else
               {
                  this._host.promoLineA = "Sorry, I can\'t fight a woman!";
                  this._host.promoLineB = "I\'m only interested in men.";
               }
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 36 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "We\'re both " + this._host.textAllegiance[this._host.charHeel[this._host.negChar]] + "s, so I\'m not sure";
               this._host.promoLineB = "there\'d be any chemistry between us?!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 1 || this._host.negVerdict == 3)
            {
               if (this._host.promoPage > 1 && this._host.promoTim > 10)
               {
                  this._host.go = -1;
               }
            }
            else if (this._host.negVerdict > 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.PushLuck(1);
            }
         }
         if (this._host.negStage == 5 && this._host.negVerdict <= 0)
         {
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Then it\'s a date! You better be ready by the";
               this._host.promoLineB = this._host.DescribeDate(this._host.negDate, -1) + " - because I certainly will.";
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.negStage == 5 && this._host.negVerdict > 0)
         {
            if (this._host.promoTim > 0)
            {
               this._host.go = -1;
            }
         }
      }

      public function GetMatchVerdict():void
      {
         this._host.negVerdict = 0;
         if (this._host.gamPaid[1] == 0 && this._host.Rnd(0, 2) == 0)
         {
            this._host.negVerdict = 7;
         }
         if (this._host.negMatch != 2 && this._host.Rnd(0, 2) == 0)
         {
            this._host.negVerdict = 22;
         }
         if (this._host.negGimmick > 0 && this._host.Rnd(0, 2) == 0)
         {
            this._host.negVerdict = 23;
         }
         if (this._host.negDate == this._host.gamDate && this._host.Rnd(0, 1) == 0)
         {
            this._host.negVerdict = 17;
         }
         if (this._host.negDate == this._host.gamDate + 1 && this._host.Rnd(0, 2) == 0)
         {
            this._host.negVerdict = 18;
         }
         if (this._host.negDate > this._host.gamDate + 4 && this._host.Rnd(0, 1) == 0)
         {
            this._host.negVerdict = 14;
         }
         if (this._host.gamOpponent[this._host.negDate] > 0)
         {
            this._host.negVerdict = 10;
         }
         if (this._host.Rnd(0, 2) == 0)
         {
            this._host.negVerdict = 11;
         }
         for (this._host.count = 1; this._host.count <= 48; ++this._host.count)
         {
            if (this._host.gamOpponent[this._host.count] == this._host.negChar)
            {
               if (this._host.count < this._host.gamDate && this._host.count >= this._host.gamDate - 4 && this._host.Rnd(0, 2) == 0)
               {
                  this._host.negVerdict = 13;
               }
               if (this._host.count >= this._host.gamDate && this._host.count <= this._host.gamDate + 4 && this._host.Rnd(0, 2) == 0)
               {
                  this._host.negVerdict = 12;
               }
            }
         }
         if (this._host.charInjuryTime[this._host.gamChar] > 0 && this._host.negDate <= this._host.gamDate + this._host.charInjuryTime[this._host.gamChar])
         {
            this._host.negVerdict = 15;
         }
         if (this._host.charInjuryTime[this._host.negChar] > 0 && this._host.negDate <= this._host.gamDate + this._host.charInjuryTime[this._host.negChar])
         {
            this._host.negVerdict = 16;
         }
         if (this._host.charHeel[this._host.negChar] == this._host.charHeel[this._host.gamChar] && this._host.Rnd(0, 2) == 0)
         {
            this._host.negVerdict = 36;
         }
         if (this._host.TitleHolder(this._host.gamChar) == 0)
         {
            if (this._host.charSalary[this._host.gamChar] > this._host.charSalary[this._host.negChar] && this._host.Rnd(0, 2) == 0)
            {
               this._host.negVerdict = 32;
            }
            if (this._host.charStat[this._host.negChar][1] > this._host.charStat[this._host.gamChar][1] && this._host.Rnd(0, 2) == 0)
            {
               this._host.negVerdict = 31;
            }
            if (this._host.TitleHolder(this._host.negChar) > 0 && this._host.Rnd(0, 1) == 0)
            {
               this._host.negVerdict = 33;
            }
         }
         if (this._host.charFed[this._host.gamChar] != this._host.charFed[this._host.negChar] && this._host.charFed[this._host.negChar] != 7)
         {
            if (this._host.Rnd(0, 2) == 0 || this._host.charFed[this._host.gamChar] == 7)
            {
               this._host.negVerdict = 34;
            }
            if (this._host.fedPop[this._host.charFed[this._host.gamChar]] < this._host.fedPop[this._host.charFed[this._host.negChar]] && this._host.Rnd(0, 2) == 0)
            {
               this._host.negVerdict = 34;
            }
         }
         if (this._host.charRole[this._host.negChar] != 1 && this._host.Rnd(0, 1) == 0)
         {
            this._host.negVerdict = 8;
         }
         if (this._host.negChar == this._host.charRelationship[this._host.gamChar][3] || this._host.gamChar == this._host.charRelationship[this._host.negChar][3])
         {
            if (this._host.Rnd(0, 2) == 0)
            {
               this._host.negVerdict = 4;
            }
         }
         if (this._host.negChar == this._host.charRelationship[this._host.gamChar][4] || this._host.gamChar == this._host.charRelationship[this._host.negChar][4])
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.negVerdict = 3;
            }
         }
         if (this._host.negChar == this._host.charRelationship[this._host.gamChar][1] && this._host.Rnd(0, 1) == 0)
         {
            this._host.negVerdict = 5;
         }
         if (this._host.charRelationship[this._host.negChar] > 0 && this._host.charRelationship[this._host.negChar] == this._host.charRelationship[this._host.gamChar][1] && this._host.Rnd(0, 1) == 0)
         {
            this._host.negVerdict = 6;
         }
         if (this._host.negChar == this._host.fedBooker[this._host.charFed[this._host.negChar]] && this._host.Rnd(0, 1) == 0)
         {
            this._host.negVerdict = 2;
         }
         if (this._host.negChances <= 1 && this._host.negVerdict > 0 && this._host.negVerdict != 10 && this._host.negVerdict != 15)
         {
            if (this._host.Rnd(0, 2) == 0)
            {
               this._host.negVerdict = -1;
            }
         }
      }
   }
}
