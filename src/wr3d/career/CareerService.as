package wr3d.career
{
   import flash.display.MovieClip;
   import flash.text.TextFormat;

   /**
    * Concrete career, booking, contracts, news, calendar, TV charts, and finances subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving exact gameplay behavior.
    */
   public class CareerService implements ICareerService
   {
      private var _host:Object;

      public function CareerService(host:Object)
      {
         this._host = host;
      }

      public function GenerateCareer():void
      {
         trace("Generating career " + this._host.gamMode);
         this._host.gamActive = 1;
         this._host.gamChar = this._host.editChar;
         if (this._host.gamMode == 2)
         {
            this._host.gamBooker = this._host.gamChar;
            this._host.charRole[this._host.gamChar] = 2;
         }
         else
         {
            this._host.gamWrestler = this._host.gamChar;
            this._host.charRole[this._host.gamChar] = 1;
         }
         this._host.charArrived[this._host.gamChar] = 2;
         if (this._host.gamPaid[1] == 0)
         {
            if (this._host.gamMode == 2)
            {
               this._host.charStat[this._host.gamChar][1] = 60;
            }
            else
            {
               this._host.charStat[this._host.gamChar][1] = 55;
            }
            for (this._host.count = 2; this._host.count <= 6; this._host.charStat[this._host.gamChar][this._host.count] = 60, ++this._host.count)
            {
            }
            this._host.charStat[this._host.gamChar][7] = 75;
            this._host.charStat[this._host.gamChar][8] = 75;
         }
         this._host.charProp[this._host.gamChar] = 0;
         this._host.charEditBlock[this._host.gamChar] = 0;
         this._host.charPeaked[this._host.gamChar] = 0;
         for (this._host.count = 1; this._host.count <= 6; this._host.charRelationship[this._host.gamChar][this._host.count] = 0, ++this._host.count)
         {
         }
         this._host.charHealth[this._host.gamChar] = 100;
         this._host.charInjured[this._host.gamChar] = 0;
         this._host.charInjuryTime[this._host.gamChar] = 0;
         this._host.charVacant[this._host.gamChar] = 0;
         this._host.charTraining[this._host.gamChar] = 0;
         this._host.charWorth[this._host.gamChar] = this._host.CalculateWorth(this._host.gamChar);
         if (this._host.gamPaid[1] == 0)
         {
            this._host.charContract[this._host.gamChar] = 0;
            this._host.charSalary[this._host.gamChar] = 0;
            this._host.charClause[this._host.gamChar][1] = 1;
            this._host.charClause[this._host.gamChar][2] = 0;
            this._host.charClause[this._host.gamChar][3] = 0;
         }
         if (this._host.gamMode == 2)
         {
            this._host.gamBank = 250000;
         }
         else
         {
            this._host.gamBank = 10000;
         }
         if (this._host.gamMode == 1 && this._host.charSalary[this._host.gamChar] > 1000)
         {
            this._host.gamBank = this._host.charSalary[this._host.gamChar] * 10;
         }
         this._host.gamBankMilestone = 0;
         this._host.gamCostumeChanges = 0;
         for (this._host.count = 1; this._host.count <= this._host.no_rights; this._host.gamRights[this._host.count] = 0, ++this._host.count)
         {
         }
         this._host.gamDate = this._host.GetDate(this._host.GetRealMonth(), this._host.GetRealWeek());
         this._host.gamYear = this._host.GetRealYear();
         this._host.gamStartYear = this._host.gamYear;
         this._host.ResetSchedule(1);
         if (this._host.gamMode == 1)
         {
            if (this._host.fed == 7 && this._host.optReferees > 0)
            {
               this._host.gamSchedule[this._host.gamDate] = 1;
               this._host.gamMatch[this._host.gamDate] = 2;
               this._host.gamPromo[this._host.gamDate] = this._host.Rnd(289, 290);
            }
         }
         this._host.gamMission = 0;
         this._host.gamTarget = 0;
         this._host.gamDeadline = 0;
         this._host.fed = this._host.charFed[this._host.gamChar];
         this._host.GenerateArena(this._host.fed);
         for (this._host.count = 0; this._host.count <= this._host.arenaParts; this._host.gamOldArena[this._host.count] = this._host.gamArena[this._host.count], ++this._host.count)
         {
         }
         this._host.gamProduction = 0;
         if (this._host.gamMode == 2 || this._host.gamChar == this._host.gamWrestler + this._host.gamBooker)
         {
            this._host.gamTicket = 13;
         }
         this._host.gamBlackOut = 0;
         if (this._host.gamChar == this._host.gamWrestler + this._host.gamBooker)
         {
            this._host.fedLeader = this._host.FindTopFed();
            this._host.fedLoser = this._host.FindWorstFed();
            for (this._host.fed = 1; this._host.fed <= this._host.no_feds; ++this._host.fed)
            {
               this._host.fedPolicy[this._host.fed] = 0;
               this._host.fedBannedMove[this._host.fed] = 0;
               if (this._host.fedBooker[this._host.fed] == this._host.gamChar && this._host.fedOwner[this._host.fed] != this._host.fedBooker[this._host.fed])
               {
                  this._host.MoveChar(this._host.fedOwner[this._host.fed], this._host.fed);
                  this._host.fedBooker[this._host.fed] = this._host.fedOwner[this._host.fed];
               }
               this._host.fedOldPop[this._host.fed] = this._host.fedPop[this._host.fed];
            }
         }
         if (this._host.gamChar == this._host.gamWrestler + this._host.gamBooker)
         {
            trace("Resetting other characters");
            for (this._host.char = 1; this._host.char <= this._host.no_chars; ++this._host.char)
            {
               this._host.charHealth[this._host.char] = 100;
               this._host.charInjured[this._host.char] = 0;
               this._host.charInjuryTime[this._host.char] = 0;
               this._host.charWorked[this._host.char] = 0;
               this._host.charTraining[this._host.char] = 0;
               this._host.charArrived[this._host.char] = 2;
               this._host.charOldFed[this._host.char] = this._host.charFed[this._host.char];
               this._host.charVacant[this._host.char] = 0;
               this._host.gamNegotiated[this._host.char] = 0;
               if (this._host.char != this._host.gamChar)
               {
                  this._host.charHealth[this._host.char] = this._host.Rnd(0, 200);
                  if (this._host.charHealth[this._host.char] > 100)
                  {
                     this._host.charHealth[this._host.char] = 100;
                  }
                  this._host.randy = this._host.Rnd(0, 50);
                  if (this._host.randy == 0)
                  {
                     this._host.charInjured[this._host.char] = this._host.Rnd(1, 4);
                     this._host.charInjuryTime[this._host.char] = this._host.Rnd(1, 4);
                     this._host.charHealth[this._host.char] = 0;
                  }
                  if (this._host.randy == 1)
                  {
                     this._host.charVacant[this._host.char] = this._host.Rnd(1, 4);
                  }
                  this._host.GenerateContract(this._host.char);
                  if (this._host.charContract[this._host.char] > 0)
                  {
                     this._host.charContract[this._host.char] = this._host.Rnd(0, 48);
                  }
               }
               if (this._host.gamPaid[1] == 0)
               {
                  for (this._host.count = 1; this._host.count <= 6; ++this._host.count)
                  {
                     if (this._host.charRelationship[this._host.char][this._host.count] == this._host.gamChar)
                     {
                        this._host.charRelationship[this._host.char][this._host.count] = 0;
                     }
                  }
               }
               this._host.ResetOldStats(this._host.char);
            }
         }
         else
         {
            trace("Preserving other characters because 2 careers!");
         }
         if (this._host.gamMode == 2)
         {
            this._host.ResetCard();
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_shows; this._host.showPop[this._host.cyc] = this._host.Rnd(70, 90), ++this._host.cyc)
            {
            }
            this._host.UpdateTVListings();
            this._host.RankTVShows();
         }
         this._host.SaveSystem();
         this._host.gamSaved = 0;
      }

      public function StartBookingCareer(fed:int):void
      {
         this._host.screen = 70;
         this._host.negTopic = 1;
         this._host.negSetting = 1;
         this._host.its = 0;
         while (this._host.its < 100 && (this._host.fedBooker[fed] == this._host.gamChar || this._host.fedBooker[fed] == 0))
         {
            this._host.fedBooker[fed] = this._host.fedRoster[fed][this._host.Rnd(1, this._host.fedSize[fed])];
            this._host.its += 1;
         }
         this._host.negChar = this._host.fedBooker[fed];
         this._host.MoveChar(this._host.gamChar, fed);
         this._host.gamBank = this._host.CountWages(fed) * 2;
         this._host.gamBank = this._host.RoundOff(this._host.gamBank, 1000);
         this._host.GenerateArena(fed);
         this._host.GenerateExhibition(fed);
         this._host.gamSaved = 0;
      }

      public function GetRealHour():int
      {
         var realDate:Date = null;
         realDate = new Date();
         return realDate.getHours();
      }

      public function GetWeekDay():int
      {
         var realDate:Date = null;
         var day:int = 0;
         realDate = new Date();
         day = int(realDate.getDay());
         if (day == 0)
         {
            day = 7;
         }
         return day;
      }

      public function GetRealDay():int
      {
         var realDate:Date = null;
         realDate = new Date();
         return realDate.getDate();
      }

      public function GetRealWeek():int
      {
         var realDate:Date = null;
         var day:int = 0;
         var week:int = 0;
         realDate = new Date();
         day = int(realDate.getDate());
         week = 1;
         if (day <= 7)
         {
            week = 1;
         }
         if (day >= 8 && day <= 15)
         {
            week = 2;
         }
         if (day >= 16 && day >= 23)
         {
            week = 3;
         }
         if (day >= 24)
         {
            week = 4;
         }
         return week;
      }

      public function GetRealMonth():int
      {
         var realDate:Date = null;
         realDate = new Date();
         return realDate.getMonth() + 1;
      }

      public function GetRealYear():int
      {
         var realDate:Date = null;
         realDate = new Date();
         return realDate.getFullYear();
      }

      public function CareerAge(char:int):int
      {
         if (this._host.gamMode > 0)
         {
            return this._host.charAge[char] + (this._host.gamYear - this._host.gamStartYear);
         }
         return this._host.charAge[char];
      }

      public function GetDate(month:int, week:int):int
      {
         return (month - 1) * 4 + week;
      }

      public function GetMonth(date:int):int
      {
         var months:int = 0;
         months = 1;
         while (date > 0)
         {
            date -= 4;
            if (date > 0)
            {
               months += 1;
            }
         }
         return months;
      }

      public function GetWeek(date:int):int
      {
         return date - (this._host.GetMonth(date) - 1) * 4;
      }

      public function DescribeDate(date:int, detail:int):String
      {
         var dateline:* = null;
         dateline = "";
         if (detail <= 0)
         {
            dateline = this._host.DescribeNumber(this._host.GetWeek(date)) + " week of ";
         }
         dateline += this._host.textMonth[this._host.GetMonth(date)];
         if (detail >= 0)
         {
            dateline += " " + this._host.gamYear;
         }
         return dateline;
      }

      public function ResetSchedule(startDate:int):void
      {
         var rotor:int = 0;
         rotor = this._host.Rnd(1, 6);
         if (rotor >= 5)
         {
            rotor -= 2;
         }
         for (this._host.date = startDate; this._host.date <= 48; ++this._host.date)
         {
            this._host.ResetDate(this._host.date);
            this._host.gamSchedule[this._host.date] = 1;
            if (rotor >= 4)
            {
               this._host.gamSchedule[this._host.date] = 2;
               rotor = 0;
            }
            rotor += 1;
            if (this._host.Rnd(0, 4) == 0 || this._host.date < this._host.gamDate)
            {
               this._host.gamSchedule[this._host.date] = 0;
            }
         }
         this._host.AdjustSchedule();
      }

      public function ResetDate(date:int):*
      {
         this._host.gamMatch[date] = -1;
         this._host.gamMatchSize[date] = 0;
         this._host.gamGimmick[date] = 0;
         this._host.gamPromo[date] = 0;
         this._host.gamPromoPerspective[date] = 0;
         this._host.gamPromoVariable[date] = 0;
         this._host.gamOpponent[date] = 0;
         this._host.gamResult[date] = 0;
         this._host.gamCity[date] = this._host.Rnd(1, 15);
         if (this._host.gamMode == 2)
         {
            this._host.gamDraw[date] = 0;
            this._host.gamBestMatchScore[date] = 0;
            this._host.gamBestMatchChar[date] = 0;
            this._host.gamBestMatchDescribe[date] = "";
         }
      }

      public function AdjustSchedule():void
      {
         if (this._host.gamMode == 1)
         {
            for (this._host.date = this._host.gamDate; this._host.date <= 48; ++this._host.date)
            {
               if (this._host.gamOpponent[this._host.date] > 0 && this._host.charFed[this._host.gamOpponent[this._host.date]] != this._host.charFed[this._host.gamChar])
               {
                  if (this._host.gamSchedule[this._host.date] >= 1 && this._host.gamSchedule[this._host.date] <= 2)
                  {
                     this._host.gamSchedule[this._host.date] = 4;
                  }
               }
               if (this._host.charInjured[this._host.gamChar] > 0)
               {
                  if (this._host.date <= this._host.gamDate + (this._host.charInjuryTime[this._host.gamChar] - 1))
                  {
                     this._host.gamSchedule[this._host.date] = 10;
                  }
                  else if (this._host.gamSchedule[this._host.date] == 10)
                  {
                     if (this._host.gamSchedule[this._host.date + 4] == 2)
                     {
                        this._host.gamSchedule[this._host.date] = 2;
                     }
                     else
                     {
                        this._host.gamSchedule[this._host.date] = 1;
                     }
                     if (this._host.Rnd(0, 3) == 0)
                     {
                        this._host.gamSchedule[this._host.date] = 0;
                     }
                  }
               }
            }
         }
      }

      public function BookDate(date:int):void
      {
         if (this._host.gamSchedule[date] > 0 && this._host.gamSchedule[date] < 10)
         {
            if (this._host.gamOpponent[date] <= 0)
            {
               this._host.gamOpponent[date] = this._host.AssignOpponent(this._host.gamChar, date, 0);
            }
            if (this._host.gamMatch[date] < 0)
            {
               this._host.gamMatch[date] = this._host.AssignMatch(date);
               this._host.gamMatchSize[date] = this._host.GenerateMatchSize(this._host.charFed[this._host.gamChar], this._host.gamMatch[date]);
               this._host.gamGimmick[date] = this._host.AssignGimmick(date, this._host.gamMatch[date]);
            }
         }
      }

      public function AssignMatch(date:int):int
      {
         var match:int = 0;
         match = 2;
         this._host.chance = 14;
         if (this._host.fed == 7)
         {
            this._host.chance *= 2;
         }
         if (date > 0)
         {
            if (this._host.gamSchedule[date] >= 2 || this._host.gamMode == 1 && this._host.gamOpponent[date] == this._host.charRelationship[this._host.gamChar][4] || this._host.screen == 21)
            {
               this._host.chance /= 2;
            }
         }
         this._host.randy = this._host.Rnd(0, this._host.chance);
         if (this._host.randy <= 3)
         {
            match = this._host.Rnd(1, this._host.no_matches);
         }
         if (this._host.randy == 4)
         {
            match = 14;
         }
         if (this._host.gamSchedule[date] == 4)
         {
            if (this._host.randy == 4 && this._host.TitleHolder(this._host.gamChar) == 0)
            {
               match = this._host.Rnd(14, 17);
            }
            if (this._host.randy == 5)
            {
               match = this._host.Rnd(3, 5);
            }
         }
         if (this._host.fed == 8)
         {
            if (this._host.randy == 4)
            {
               match = this._host.Rnd(7, 10);
            }
            if (this._host.randy == 5)
            {
               match = 23;
            }
         }
         if (this._host.fed == 10 || this._host.gamMode == 1 && this._host.charFed[this._host.gamOpponent[date]] == 10)
         {
            if (this._host.randy == 4)
            {
               match = this._host.Rnd(6, 4);
            }
            if (this._host.Rnd(0, 1) == 0)
            {
               match = 25;
            }
         }
         if (this._host.gamMode == 1 && this._host.gamSchedule[date] == 2 && (this._host.gamSchedule[date + 4] == 2 || date > 44))
         {
            if (this._host.fed == 2)
            {
               if (this._host.GetMonth(date) == 1)
               {
                  match = 20;
               }
               if (this._host.GetMonth(date) == 11)
               {
                  match = 15;
               }
            }
         }
         if (match == 22 && this._host.fed == 7)
         {
            match = 19;
         }
         if (this._host.gamMode == 1 && (Boolean(this._host.TitleHolder(this._host.gamChar)) || Boolean(this._host.TitleHolder(this._host.gamOpponent[date]))))
         {
            if (match >= 19 && match <= 21)
            {
               match = 2;
            }
         }
         if (date > 0 && this._host.gamMode == 1 && this._host.charRelationship[this._host.gamChar][2] > 0 && this._host.gamOpponent[date] != this._host.charRelationship[this._host.gamChar][2])
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               trace("Ensuring team match through AssignMatch()");
               if (match == 2)
               {
                  match = 14;
               }
               if (match == 18)
               {
                  match = 16;
               }
            }
         }
         trace("Assigned match " + match);
         return match;
      }

      public function AssignGimmick(date:int, match:int):int
      {
         var gimmick:int = 0;
         gimmick = 0;
         this._host.chance = 24;
         if (this._host.fed == 7)
         {
            this._host.chance *= 2;
         }
         if (date > 0)
         {
            if (this._host.gamSchedule[date] >= 2 || this._host.gamMode == 1 && this._host.gamOpponent[date] == this._host.charRelationship[this._host.gamChar][4] || this._host.screen == 21)
            {
               this._host.chance /= 2;
            }
         }
         this._host.randy = this._host.Rnd(0, this._host.chance);
         if (this._host.randy <= 1)
         {
            gimmick = this._host.Rnd(1, this._host.no_gimmicks);
         }
         if (this._host.randy == 2)
         {
            gimmick = 1;
         }
         if (this._host.randy == 3)
         {
            gimmick = 3;
            if (this._host.fed == 3 && this._host.Rnd(0, 1) == 0)
            {
               gimmick = 27;
            }
            if (this._host.fed == 4 && this._host.Rnd(0, 1) == 0)
            {
               gimmick = this._host.Rnd(27, 29);
            }
         }
         if (this._host.randy == 4 && this._host.Rnd(0, 1) == 0)
         {
            gimmick = this._host.Rnd(101, 103);
         }
         if (this._host.randy == 5)
         {
            gimmick = this._host.Rnd(16, 17);
         }
         if (this._host.gamSchedule[date] == 4 && this._host.TitleHolder(this._host.gamChar) == 0)
         {
            if (this._host.randy >= 5 && this._host.randy <= 7)
            {
               gimmick = this._host.Rnd(16, 17);
            }
         }
         if (this._host.fed == 8)
         {
            if (this._host.randy == 6)
            {
               gimmick = 4;
            }
            if (this._host.randy == 7)
            {
               gimmick = 13;
            }
            if (this._host.randy == 8)
            {
               gimmick = 14;
            }
         }
         if (this._host.fed == 10 || this._host.gamMode == 1 && this._host.charFed[this._host.gamOpponent[date]] == 10 || match == 11)
         {
            if (this._host.randy == 5)
            {
               gimmick = 22;
            }
            if (this._host.Rnd(0, 2) == 0 && match != 25)
            {
               gimmick = 1;
            }
            if (this._host.Rnd(0, 2) == 0)
            {
               if (this._host.Rnd(0, 1) == 0)
               {
                  gimmick = 61;
               }
               else
               {
                  gimmick = this._host.Rnd(4, 7) * 10 + this._host.Rnd(2, 3);
               }
            }
         }
         if (match == 21 && this._host.Rnd(0, 2) == 0)
         {
            gimmick = 62;
         }
         if (match >= 15 && match <= 21)
         {
            if (gimmick == 0)
            {
               if (this._host.fed == 10)
               {
                  this._host.randy = this._host.Rnd(-2, this._host.chance);
               }
               else
               {
                  this._host.randy = this._host.Rnd(0, this._host.chance);
               }
               if (this._host.randy <= 1)
               {
                  gimmick = this._host.Rnd(18, 21);
               }
               if (this._host.randy == 2)
               {
                  gimmick = 2;
               }
            }
         }
         else if (gimmick >= 18 && gimmick <= 21)
         {
            gimmick = 0;
         }
         this._host.randy = this._host.Rnd(0, this._host.chance * 4);
         if (this._host.randy == 1)
         {
            gimmick = this._host.Rnd(42, 44);
         }
         if (this._host.randy == 2)
         {
            gimmick = this._host.Rnd(52, 54);
         }
         if (this._host.randy == 3)
         {
            gimmick = this._host.Rnd(62, 64);
         }
         if (this._host.randy == 4)
         {
            gimmick = this._host.Rnd(72, 74);
         }
         if (match == 23 && gimmick == 0 && this._host.Rnd(0, 1) == 0)
         {
            gimmick = 101;
         }
         if (date > 0 && this._host.gamMode == 1 && this._host.charRelationship[this._host.gamChar][2] > 0 && this._host.gamOpponent[date] != this._host.charRelationship[this._host.gamChar][2])
         {
            if (match < 13 || match > 17)
            {
               if (gimmick == 0 && this._host.Rnd(0, 1) == 0)
               {
                  gimmick = this._host.Rnd(16, 17);
                  trace("Ensuring team match through AssignGimmick()");
               }
            }
         }
         if (gimmick == 10 || gimmick == 11 || gimmick == 23 || gimmick == 24)
         {
            gimmick = 0;
         }
         if ((match == 19 || match == 20) && (gimmick == 3 || gimmick == 5 || gimmick == 26))
         {
            gimmick = 0;
         }
         if (match == 22)
         {
            gimmick = 3;
         }
         if (match == 24)
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               gimmick = this._host.Rnd(51, 54);
            }
            else
            {
               gimmick = 25;
            }
         }
         if (this._host.gamMode == 1 && this._host.gamOpponent[date] > 0)
         {
            if (this._host.gamOpponent[date] != this._host.charRelationship[this._host.gamChar][4] && this._host.gamChar != this._host.charRelationship[this._host.gamOpponent[date]][4])
            {
               if (gimmick == 7)
               {
                  gimmick = 0;
               }
            }
            if (this._host.charLimb[this._host.gamChar][1][14] == 0 || this._host.charLimb[this._host.gamOpponent[date]][1][14] == 0)
            {
               if (gimmick == 6)
               {
                  gimmick = 0;
               }
            }
         }
         if (gimmick >= 31 && gimmick <= 32 && this._host.optLighting == 0)
         {
            gimmick = 0;
         }
         if (this._host.fed == 7)
         {
            if (gimmick == 3 || gimmick == 5 || gimmick == 22 || gimmick == 26 || gimmick == 27)
            {
               gimmick = 0;
            }
            if (gimmick == 7)
            {
               gimmick = 0;
            }
         }
         if (match == 0 || match == 2 || match >= 13 && match <= 18 || match == 20 || match == 21)
         {
            if (gimmick >= 16 && gimmick <= 17)
            {
               gimmick = 0;
            }
         }
         if (gimmick >= 27 && gimmick <= 32)
         {
            gimmick = 0;
         }
         if (this._host.gamMode == 1 && this._host.gamSchedule[date] == 1 && this._host.gamOpponent[date] > 0 && gimmick == 0)
         {
            if (this._host.TitleHolder(this._host.gamChar) > 0 || this._host.TitleHolder(this._host.gamOpponent[date]) > 0)
            {
               if (this._host.Rnd(0, 2) == 0)
               {
                  gimmick = 23;
               }
            }
         }
         trace("Assigned gimmick " + gimmick);
         return gimmick;
      }

      public function AssignOpponent(char:int, date:int, task:int):int
      {
         var f:int = 0;
         var v:int = 0;
         v = 0;
         this._host.its = 0;
         do
         {
            this._host.satisfied = 1;
            this._host.its += 1;
            v = int(this._host.fedRoster[this._host.charFed[char]][this._host.Rnd(1, this._host.fedSize[this._host.charFed[char]])]);
            this._host.randy = this._host.Rnd(1, this._host.fedSize[this._host.charFed[char]]);
            if (this._host.charRelationship[this._host.fedRoster[this._host.charFed[char]][this._host.randy]][4] == char)
            {
               v = int(this._host.fedRoster[this._host.charFed[char]][this._host.randy]);
            }
            if (this._host.Rnd(0, 10) <= 1 && this._host.charRelationship[char][4] > 0 && this._host.charFed[this._host.charRelationship[char][4]] == this._host.charFed[char])
            {
               v = int(this._host.charRelationship[char][4]);
            }
            if (this._host.gamMode == 0 && this._host.fed == 0 || this._host.gamMode == 1 && this._host.gamSchedule[date] >= 4 && this._host.gamSchedule[date] <= 6 || this._host.gamMode == 2 && this._host.gamSchedule[date] == 4)
            {
               if (task == 0 || task == 1 && this._host.matchTeams > 0 || task == 1 && this._host.matchTeams <= 0 && this._host.Rnd(0, 1) == 0)
               {
                  v = this._host.Rnd(1, this._host.no_chars);
                  if (this._host.gamMode > 0 && this._host.gamSchedule[date] == 4 && this._host.gamOpponent[date] < 0)
                  {
                     f = Math.abs(this._host.gamOpponent[date]);
                     v = int(this._host.fedRoster[f][this._host.Rnd(1, this._host.fedSize[f])]);
                  }
               }
            }
            if (task == 0 && (this._host.no_wrestlers == 2 || this._host.matchTeams > 0))
            {
               if (this._host.Rnd(0, 2) <= 1 && this._host.charHeel[v] == this._host.charHeel[char] && char != this._host.charRelationship[v][4] && v != this._host.charRelationship[char][4])
               {
                  this._host.satisfied = 0;
               }
            }
            if (this._host.gamMode > 0 && task == 0)
            {
               if (this._host.Rnd(0, 2) <= 1 && this._host.charHealth[v] < 50 || this._host.charInjured[v] > 0 || this._host.charVacant[v] > 0)
               {
                  this._host.satisfied = 0;
               }
            }
            if (this._host.Rnd(0, 1) == 0 && this._host.charRole[v] > 1 || this._host.charRole[v] == 3)
            {
               this._host.satisfied = 0;
            }
            if (this._host.gamMode > 0 && task == 0)
            {
               if (this._host.Rnd(0, 2) <= 1 && this._host.charHealth[v] < 50 || this._host.charInjured[v] > 0 || this._host.charVacant[v] > 0)
               {
                  this._host.satisfied = 0;
               }
            }
            if (this._host.gamMode == 2 && this._host.charFed[v] == this._host.charFed[this._host.gamChar])
            {
               if (this._host.charInjured[v] > 0)
               {
                  this._host.satisfied = 0;
               }
               if (this._host.charHealth[v] < 50 && this._host.Rnd(0, 1) == 0)
               {
                  this._host.satisfied = 0;
               }
               if (this._host.charWorked[v] > 0 && this._host.its < 50)
               {
                  this._host.satisfied = 0;
               }
            }
            if (this._host.gamMode > 0 && this._host.TitleHolder(v) > 0 && this._host.charFed[char] == this._host.charFed[v])
            {
               if (task == 1)
               {
                  this._host.satisfied = 0;
               }
               if (char != this._host.charRelationship[v][4] && v != this._host.charRelationship[char][4])
               {
                  if (this._host.Rnd(0, 1) == 0 && this._host.TitleHolder(v) == 1 && this._host.charStat[char][1] < this._host.charStat[v][1] && this._host.charStat[char][1] < this._host.fedPop[this._host.charFed[char]])
                  {
                     this._host.satisfied = 0;
                  }
                  if (this._host.gamMode == 1 && this._host.Rnd(0, 1) == 0 && char == this._host.gamChar && this._host.LastResult() < 1)
                  {
                     this._host.satisfied = 0;
                  }
               }
               if (this._host.gamMode == 1 && char == this._host.gamChar)
               {
                  if (this._host.TitleHolder(char) > 0 && this._host.Rnd(0, 1) == 0)
                  {
                     this._host.satisfied = 0;
                  }
               }
            }
            if (this._host.its == 1 && this._host.gamMode > 0 && this._host.gamSchedule[date] == 4 && this._host.gamOpponent[date] < 0)
            {
               f = Math.abs(this._host.gamOpponent[date]);
               if (this._host.gamMode == 2)
               {
                  if (this._host.gamSegment == 1 && this._host.fedBooker[f] > 0)
                  {
                     v = int(this._host.fedBooker[f]);
                     this._host.satisfied = 1;
                  }
                  if (this._host.gamSegment == 2 && this._host.fedChamp[f][1] > 0)
                  {
                     v = int(this._host.fedChamp[f][1]);
                     this._host.satisfied = 1;
                  }
                  if (this._host.gamSegment == 3 && this._host.fedChamp[f][2] > 0)
                  {
                     v = int(this._host.fedChamp[f][2]);
                     this._host.satisfied = 1;
                  }
                  if (this._host.gamSegment == 4 && this._host.fedChamp[f][3] > 0)
                  {
                     v = int(this._host.fedChamp[f][3]);
                     this._host.satisfied = 1;
                  }
               }
               else
               {
                  if (this._host.TitleHolder(char) == 3 && this._host.fedChamp[f][3] > 0)
                  {
                     v = int(this._host.fedChamp[f][3]);
                     this._host.satisfied = 1;
                  }
                  if (this._host.TitleHolder(char) == 2 && this._host.fedChamp[f][2] > 0)
                  {
                     v = int(this._host.fedChamp[f][2]);
                     this._host.satisfied = 1;
                  }
                  if (this._host.TitleHolder(char) == 1 && this._host.fedChamp[f][1] > 0)
                  {
                     v = int(this._host.fedChamp[f][1]);
                     this._host.satisfied = 1;
                  }
               }
            }
            if (this._host.gamMode == 1 && this._host.charRelationship[char][2] > 0 && v == this._host.charRelationship[char][2])
            {
               this._host.satisfied = 0;
            }
            if (char == v || this._host.gamMode == 1 && v == this._host.gamChar || this._host.charFed[v] == 0)
            {
               this._host.satisfied = 0;
            }
            if (task == 1 && this._host.satisfied > 0)
            {
               if (this._host.FindInCast(v))
               {
                  this._host.satisfied = 0;
               }
            }
         }
         while (this._host.satisfied == 0 && this._host.its < 100);

         trace(this._host.its + " iterations to find opponent " + v);
         return v;
      }

      public function AssignPartner(char:int, task:int):int
      {
         var v:int = 0;
         v = 0;
         this._host.its = 0;
         do
         {
            this._host.satisfied = 1;
            this._host.its += 1;
            v = int(this._host.fedRoster[this._host.charFed[char]][this._host.Rnd(1, this._host.fedSize[this._host.charFed[char]])]);
            if (this._host.charHeel[v] != this._host.charHeel[char])
            {
               if (this._host.Rnd(0, 4) <= 3)
               {
                  this._host.satisfied = 0;
               }
            }
            if (this._host.Rnd(0, 1) == 0 && this._host.charRole[v] > 1 || this._host.charRole[v] == 3)
            {
               this._host.satisfied = 0;
            }
            if (task == 0 && this._host.no_wrestlers == 4 && this._host.charRelationship[v][2] > 0 && this._host.charRelationship[v][2] != char && this._host.charRelationship[char][2] != v)
            {
               if (this._host.Rnd(0, 2) <= 1)
               {
                  this._host.satisfied = 0;
               }
            }
            if (this._host.its >= 2 && this._host.its <= 5)
            {
               if (this._host.Rnd(0, 2) == 0 && this._host.charRelationship[char][1] > 0)
               {
                  v = int(this._host.charRelationship[char][1]);
                  this._host.satisfied = 1;
               }
               if (this._host.Rnd(0, 1) == 0 && this._host.charRelationship[char][3] > 0 && this._host.charFed[this._host.charRelationship[char][3]] == this._host.charFed[char])
               {
                  v = int(this._host.charRelationship[char][3]);
                  this._host.satisfied = 1;
               }
            }
            if (this._host.its == 1)
            {
               if (this._host.charRelationship[char][2] > 0)
               {
                  v = int(this._host.charRelationship[char][2]);
                  this._host.satisfied = 1;
               }
               if (char == this._host.fedChamp[this._host.charFed[char]][3] && this._host.fedChamp[this._host.charFed[char]][4] > 0)
               {
                  v = int(this._host.fedChamp[this._host.charFed[char]][4]);
                  this._host.satisfied = 1;
               }
               if (char == this._host.fedChamp[this._host.charFed[char]][4] && this._host.fedChamp[this._host.charFed[char]][3] > 0)
               {
                  v = int(this._host.fedChamp[this._host.charFed[char]][3]);
                  this._host.satisfied = 1;
               }
            }
            if (v == this._host.fedChamp[this._host.charFed[v]][3] || v == this._host.fedChamp[this._host.charFed[v]][4])
            {
               if (char != this._host.fedChamp[this._host.charFed[char]][3] && char != this._host.fedChamp[this._host.charFed[char]][4])
               {
                  this._host.satisfied = 0;
               }
            }
            if (this._host.gamMode > 0 && this._host.charVacant[v] > 0)
            {
               this._host.satisfied = 0;
            }
            if (this._host.gamMode == 2 && this._host.charFed[v] == this._host.charFed[this._host.gamChar])
            {
               if (this._host.charInjured[v] > 0)
               {
                  this._host.satisfied = 0;
               }
               if (this._host.charWorked[v] > 0 && this._host.its < 50)
               {
                  this._host.satisfied = 0;
               }
            }
            if (this._host.gamMode == 1 && v == this._host.charRelationship[this._host.gamChar][2] && char != this._host.gamChar)
            {
               this._host.satisfied = 0;
            }
            if (this._host.charFed[v] != this._host.charFed[char] || this._host.charFed[v] == 0)
            {
               this._host.satisfied = 0;
            }
            if (char == v || this._host.gamMode == 1 && v == this._host.gamChar)
            {
               this._host.satisfied = 0;
            }
            if (task >= 0 && this._host.satisfied > 0)
            {
               if (this._host.FindInCast(v))
               {
                  this._host.satisfied = 0;
               }
            }
         }
         while (this._host.satisfied == 0 && this._host.its < 100);

         trace(this._host.its + " iterations to find partner");
         return v;
      }

      public function AssignReferee():int
      {
         var v:int = 0;
         v = 0;
         this._host.its = 0;
         do
         {
            this._host.satisfied = 1;
            this._host.its += 1;
            if (this._host.gamMode == 1 && this._host.gamSchedule[this._host.gamDate] >= 4 && this._host.gamSchedule[this._host.gamDate] <= 6 || this._host.gamMode == 2 && this._host.gamSchedule[this._host.gamDate] == 4)
            {
               v = this._host.Rnd(1, this._host.no_chars);
            }
            else
            {
               v = int(this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])]);
               if (this._host.gamMode == 1 && this._host.matchLegit == 0)
               {
                  v = int(this._host.fedRoster[7][this._host.Rnd(1, this._host.fedSize[7])]);
               }
               this._host.randy = Math.round(Math.random() * this._host.fedSize[this._host.fed]);
               if (this._host.randy > 0 && this._host.charRole[v] != 3 && v != this._host.fedBooker[this._host.fed])
               {
                  this._host.satisfied = 0;
               }
               if (Math.round(Math.random()) == 0)
               {
                  for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; ++this._host.count)
                  {
                     if (this._host.charRole[this._host.fedRoster[this._host.fed][this._host.count]] == 3 || this._host.fedRoster[this._host.fed][this._host.count] == this._host.fedBooker[7])
                     {
                        v = int(this._host.fedRoster[this._host.fed][this._host.count]);
                        this._host.satisfied = 1;
                     }
                  }
               }
            }
            if (this._host.its == 1 && this._host.gamMode == 1 && this._host.TitleHolder(this._host.gamChar) == 0 && this._host.gamSchedule[this._host.gamDate] >= 1 && this._host.gamSchedule[this._host.gamDate] <= 2 && this._host.fed != 7 && this._host.fed != 8)
            {
               this._host.randy = this._host.Rnd(1, 60);
               if (this._host.randy >= 1 && this._host.randy <= 2 && this._host.fedChamp[this._host.fed][this._host.randy] > 0 && this._host.matchTeams <= 0)
               {
                  v = int(this._host.fedChamp[this._host.fed][this._host.randy]);
                  this._host.satisfied = 1;
               }
               if (this._host.randy >= 3 && this._host.randy <= 4 && this._host.fedChamp[this._host.fed][this._host.randy] > 0 && this._host.matchTeams > 0 && this._host.fed != 9)
               {
                  v = int(this._host.fedChamp[this._host.fed][this._host.randy]);
                  this._host.satisfied = 1;
               }
            }
            if (this._host.its == 1 && this._host.gamMode == 1)
            {
               this._host.randy = this._host.Rnd(0, 60);
               if (this._host.randy <= 1 && this._host.charRelationship[this._host.gamChar][4] > 0 && this._host.charFed[this._host.charRelationship[this._host.gamChar][4]] == this._host.charFed[this._host.gamChar])
               {
                  v = int(this._host.charRelationship[this._host.gamChar][4]);
                  this._host.satisfied = 1;
               }
               if (this._host.randy == 2 && this._host.charRelationship[this._host.gamChar][3] > 0 && this._host.charFed[this._host.charRelationship[this._host.gamChar][3]] == this._host.charFed[this._host.gamChar])
               {
                  v = int(this._host.charRelationship[this._host.gamChar][3]);
                  this._host.satisfied = 1;
               }
            }
            if (this._host.gamMode > 0 && this._host.charVacant[v] > 0)
            {
               this._host.satisfied = 0;
            }
            if (this._host.gamMode == 2 && this._host.charInjured[v] > 0)
            {
               this._host.satisfied = 0;
            }
            if (this._host.gamMode == 1 && v == this._host.gamChar)
            {
               this._host.satisfied = 0;
            }
            if (this._host.charFed[v] == 0)
            {
               this._host.satisfied = 0;
            }
            if (this._host.satisfied > 0)
            {
               if (this._host.FindInCast(v))
               {
                  this._host.satisfied = 0;
               }
            }
         }
         while (this._host.satisfied == 0 && this._host.its < 1000);

         trace(this._host.its + " iterations to find referee");
         return v;
      }

      public function CastMatch(star:int, opponent:int):void
      {
         this._host.ResetCast();
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; this._host.matchCast[this._host.cyc] = 0, ++this._host.cyc)
         {
         }
         if (this._host.matchTeams <= 0)
         {
            this._host.matchPlayer = this._host.Rnd(1, this._host.no_wrestlers);
            if (this._host.matchTeams < 0)
            {
               this._host.matchPlayer = this._host.Rnd(1, 2);
            }
            if (this._host.gamTutorial > 0)
            {
               this._host.matchPlayer = 1;
            }
            this._host.matchCast[this._host.matchPlayer] = star;
            do
            {
               this._host.v = this._host.Rnd(1, this._host.no_wrestlers);
               if (this._host.matchTeams < 0)
               {
                  this._host.v = this._host.Rnd(1, 2);
               }
            }
            while (this._host.matchCast[this._host.v] > 0);

            this._host.matchCast[this._host.v] = opponent;
            for (this._host.v = 1; this._host.v <= this._host.no_wrestlers; ++this._host.v)
            {
               if (this._host.matchCast[this._host.v] == 0)
               {
                  this._host.matchCast[this._host.v] = this._host.AssignOpponent(star, this._host.gamDate, 1);
               }
            }
         }
         if (this._host.matchTeams > 0)
         {
            for (this._host.v = 1; this._host.v <= this._host.no_wrestlers; ++this._host.v)
            {
               if (this._host.v <= int(this._host.no_wrestlers / 2))
               {
                  this._host.pTeam[this._host.v] = 1;
               }
               else
               {
                  this._host.pTeam[this._host.v] = 2;
               }
            }
            this._host.matchPlayer = this._host.Rnd(1, this._host.no_wrestlers);
            this._host.matchCast[this._host.matchPlayer] = star;
            do
            {
               this._host.v = this._host.Rnd(1, this._host.no_wrestlers);
            }
            while (this._host.matchCast[this._host.v] > 0 || this._host.pTeam[this._host.v] == this._host.pTeam[this._host.matchPlayer]);

            this._host.matchCast[this._host.v] = opponent;
            for (this._host.v = 1; this._host.v <= this._host.no_wrestlers; ++this._host.v)
            {
               if (this._host.matchCast[this._host.v] == 0)
               {
                  if (this._host.pTeam[this._host.v] == this._host.pTeam[this._host.matchPlayer])
                  {
                     this._host.matchCast[this._host.v] = this._host.AssignPartner(star, 0);
                  }
                  else
                  {
                     this._host.matchCast[this._host.v] = this._host.AssignPartner(opponent, 0);
                  }
               }
            }
         }
         if (this._host.no_refs > 0)
         {
            for (this._host.v = 1; this._host.v <= this._host.no_refs; ++this._host.v)
            {
               if (this._host.matchCast[this._host.no_wrestlers + this._host.v] == 0)
               {
                  this._host.matchCast[this._host.no_wrestlers + this._host.v] = this._host.AssignReferee();
               }
            }
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; this._host.pChar[this._host.cyc] = this._host.matchCast[this._host.cyc], ++this._host.cyc)
         {
         }
      }

      public function TitleHolder(char:int):int
      {
         var champ:int = 0;
         champ = 0;
         if (this._host.charFed[char] > 0)
         {
            if (char == this._host.fedChamp[this._host.charFed[char]][3] || char == this._host.fedChamp[this._host.charFed[char]][4])
            {
               champ = 3;
            }
            if (char == this._host.fedChamp[this._host.charFed[char]][2])
            {
               champ = 2;
            }
            if (char == this._host.fedChamp[this._host.charFed[char]][1])
            {
               champ = 1;
            }
         }
         return champ;
      }

      public function DescribeTitle(char:int):String
      {
         var f:int = 0;
         var belt:* = null;
         belt = "";
         f = this._host.charFed[char];
         if (f > 0)
         {
            if (char == this._host.fedChamp[f][3] || char == this._host.fedChamp[f][4])
            {
               belt = "Tag ";
            }
            if (char == this._host.fedChamp[f][2])
            {
               belt = this._host.fedBeltName[f][2] + " ";
            }
            if (char == this._host.fedChamp[f][1])
            {
               belt = this._host.fedBeltName[f][1] + " ";
            }
         }
         return belt;
      }

      public function TitleMatch(char:int, opponent:int):int
      {
         var champ:int = 0;
         champ = 0;
         if (opponent > 0 && this._host.charFed[char] == this._host.charFed[opponent])
         {
            if (this._host.matchTeams <= 0)
            {
               if (char == this._host.fedChamp[this._host.charFed[char]][2] || opponent == this._host.fedChamp[this._host.charFed[opponent]][2])
               {
                  champ = 2;
               }
               if (char == this._host.fedChamp[this._host.charFed[char]][1] || opponent == this._host.fedChamp[this._host.charFed[opponent]][1])
               {
                  champ = 1;
               }
            }
            if (this._host.matchTeams > 0 && this._host.no_wrestlers == 4)
            {
               if (char == this._host.fedChamp[this._host.charFed[char]][3] || opponent == this._host.fedChamp[this._host.charFed[opponent]][3])
               {
                  champ = 3;
               }
               if (char == this._host.fedChamp[this._host.charFed[char]][4] || opponent == this._host.fedChamp[this._host.charFed[opponent]][4])
               {
                  champ = 3;
               }
            }
         }
         return champ;
      }

      public function NextFreeDate(date:int):int
      {
         var freeDate:int = 0;
         freeDate = 0;
         if (this._host.screen == 70 && this._host.gamMeetings >= 4 && date == this._host.gamDate)
         {
            if (this._host.negTopic != 101 && this._host.negTopic != 111)
            {
               date += 1;
            }
         }
         do
         {
            if (this._host.gamSchedule[date] >= 1 && this._host.gamSchedule[date] <= 2)
            {
               if (this._host.gamOpponent[date] == 0 && this._host.gamMatch[date] < 0)
               {
                  freeDate = date;
               }
            }
            date += 1;
         }
         while (date <= 48 && freeDate == 0);

         return freeDate;
      }

      public function LastResult():int
      {
         var lastResult:int = 0;
         var date:int = 0;
         lastResult = 0;
         date = this._host.gamDate;
         do
         {
            if (this._host.gamResult[date] != 0)
            {
               lastResult = int(this._host.gamResult[date]);
            }
            date--;
         }
         while (date > 0 && lastResult == 0);

         return lastResult;
      }

      public function MatchRecord(task:int):int
      {
         var matches:int = 0;
         var wins:int = 0;
         matches = 0;
         wins = 0;
         for (this._host.date = 1; this._host.date <= 48; ++this._host.date)
         {
            if (this._host.date < this._host.gamDate && this._host.gamSchedule[this._host.date] > 0 && this._host.gamSchedule[this._host.date] < 10)
            {
               matches += 1;
               if (this._host.gamResult[this._host.date] > 0)
               {
                  wins += 1;
               }
            }
         }
         if (task == 0)
         {
            return matches;
         }
         if (task == 1)
         {
            return int(wins / matches * 100);
         }
         return 0;
      }

      public function OpponentHistory(char:int):int
      {
         var lastResult:int = 0;
         lastResult = 0;
         for (this._host.date = 1; this._host.date <= 48; ++this._host.date)
         {
            if (this._host.date < this._host.gamDate && this._host.gamOpponent[this._host.date] == char)
            {
               lastResult = int(this._host.gamResult[this._host.date]);
            }
         }
         return lastResult;
      }

      public function LastOpponent():int
      {
         var lastOpponent:int = 0;
         var date:int = 0;
         lastOpponent = 0;
         date = this._host.gamDate;
         do
         {
            if (this._host.gamResult[date] != 0)
            {
               lastOpponent = this._host.gamOpponent[date] * this._host.gamResult[date];
            }
            date--;
         }
         while (date > 0 && lastOpponent == 0);

         return lastOpponent;
      }

      public function RemoveOpponent(char:int):void
      {
         var date:int = 0;
         for (date = this._host.gamDate; date <= 48; date++)
         {
            if (this._host.gamMeetings <= 3 || date > this._host.gamDate)
            {
               if (this._host.gamOpponent[date] == char)
               {
                  this._host.ResetDate(date);
                  trace("Removed " + this._host.charName[char] + " from date " + date);
               }
            }
         }
      }

      public function FindStreak():int
      {
         var streak:int = 0;
         var wins:int = 0;
         var ended:int = 0;
         var date:int = 0;
         var firstWin:int = 0;
         var lastWin:int = 0;
         streak = 0;
         wins = 0;
         ended = 0;
         date = this._host.gamDate;
         firstWin = 0;
         lastWin = 0;
         do
         {
            date--;
            if (this._host.gamResult[date] > 0)
            {
               wins += 1;
               if (firstWin == 0)
               {
                  firstWin = date;
               }
               if (ended == 0)
               {
                  lastWin = date;
               }
            }
            if (this._host.gamResult[date] < 0 && ended == 0)
            {
               ended = date;
            }
         }
         while (date > 1);

         if (firstWin > 0 && lastWin > 0)
         {
            streak = firstWin - lastWin + 1;
         }
         trace("Streak of " + streak + " weeks.");
         if (wins <= 1)
         {
            streak = 0;
            trace("No wins found.");
         }
         return streak;
      }

      public function BookInterpromotional():void
      {
         var startChar:int = 0;
         var opponent:int = 0;
         startChar = int(this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])]);
         opponent = 0;
         if (this._host.gamSegment == 1)
         {
            this._host.GetMatchRules(17);
            this._host.AddGimmick(0);
            this._host.no_wrestlers = 8;
            this._host.CheckCast();
            if (this._host.no_wrestlers > 4)
            {
               this._host.AddGimmick(this._host.RndOr(44, 64));
            }
         }
         if (this._host.gamSegment == 2 || this._host.gamSegment == 3)
         {
            if (this._host.fed == 10)
            {
               this._host.GetMatchRules(11);
               this._host.AddGimmick(73);
            }
            else
            {
               this._host.GetMatchRules(2);
               this._host.AddGimmick(0);
            }
            this._host.matchReward = -1;
         }
         if (this._host.gamSegment == 4)
         {
            this._host.GetMatchRules(14);
            this._host.AddGimmick(0);
            this._host.matchReward = -1;
         }
         this._host.matchLegit = 1;
         if (this._host.gamSegment == 1)
         {
            startChar = int(this._host.fedBooker[this._host.fed]);
         }
         if (this._host.gamSegment == 2 && this._host.fedChamp[this._host.fed][1] > 0)
         {
            startChar = int(this._host.fedChamp[this._host.fed][1]);
         }
         if (this._host.gamSegment == 3 && this._host.fedChamp[this._host.fed][2] > 0)
         {
            startChar = int(this._host.fedChamp[this._host.fed][2]);
         }
         if (this._host.gamSegment == 4 && this._host.fedChamp[this._host.fed][3] > 0)
         {
            startChar = int(this._host.fedChamp[this._host.fed][3]);
         }
         opponent = this._host.AssignOpponent(startChar, this._host.gamDate, 0);
         this._host.CastMatch(startChar, opponent);
         this._host.matchStartPromo = 207;
         if (this._host.gamMode == 2 && this._host.optControl > 0)
         {
            this._host.matchPlayer = 0;
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_wrestlers; ++this._host.cyc)
            {
               if (this._host.charFed[this._host.pChar[this._host.cyc]] == this._host.charFed[this._host.gamChar] && this._host.matchPlayer == 0)
               {
                  this._host.matchPlayer = this._host.cyc;
               }
            }
         }
         if (this._host.optLevel < 2)
         {
            this._host.optLevel = 2;
         }
         this._host.screen = 50;
         this._host.screenAgenda = 0;
      }

      public function RiskMatch(char:int, opponent:int, date:int, risk:int):void
      {
         if (this._host.gamMode == 1 && this._host.charFed[opponent] == this._host.charFed[char] && date > 0)
         {
            if (this._host.Rnd(0, risk) == 0)
            {
               if (char == this._host.gamChar)
               {
                  this._host.gamOpponent[date] = opponent;
                  this._host.BookDate(date);
               }
               if (opponent == this._host.gamChar)
               {
                  this._host.gamOpponent[date] = char;
                  this._host.BookDate(date);
               }
            }
         }
      }

      public function UpdateTVListings():void
      {
         var cyc:int = 0;
         for (cyc = 1; cyc <= this._host.no_shows; cyc++)
         {
            if (cyc <= this._host.no_feds)
            {
               this._host.showName[cyc] = this._host.fedName[cyc];
               this._host.showPop[cyc] = this._host.fedPop[cyc];
               if (cyc == 8)
               {
                  this._host.showPop[cyc] /= 2;
               }
            }
            else
            {
               this._host.showPop[cyc] += this._host.Rnd(-1, 1);
               if (this._host.showPop[cyc] < 65)
               {
                  this._host.showPop[cyc] = 65;
               }
               if (this._host.showPop[cyc] > 99)
               {
                  this._host.showPop[cyc] = 99;
               }
            }
         }
      }

      public function RankTVShows():void
      {
         var leader:int = 0;
         var cyc:int = 0;
         var v:int = 0;
         cyc = 0;
         v = 0;
         for (cyc = 1; cyc <= this._host.no_shows; cyc++)
         {
            this._host.showOldRank[cyc] = this._host.showRanked[cyc];
            this._host.showRanked[cyc] = 0;
         }
         for (cyc = 1; cyc <= this._host.no_shows; cyc++)
         {
            this._host.hi = 0;
            leader = 0;
            for (v = 1; v <= this._host.no_shows; v++)
            {
               if (this._host.showPop[v] > this._host.hi && this._host.showRanked[v] == 0)
               {
                  this._host.hi = this._host.showPop[v];
                  leader = v;
               }
            }
            this._host.chartShow[cyc] = leader;
            this._host.showRanked[leader] = cyc;
         }
      }

      public function FindBestChar(promotion:int, category:int):int
      {
         var leader:int = 0;
         var hi:int = 0;
         var char:int = 0;
         leader = 0;
         hi = -1;
         for (char = 1; char <= this._host.no_chars; char++)
         {
            if (promotion > 0 && this._host.charFed[char] == promotion || promotion == 0 && this._host.charFed[char] > 0 && this._host.charFed[char] != 7 && this._host.charFed[char] != 8)
            {
               if (this._host.charRole[char] == 1)
               {
                  if (category == 0)
                  {
                     if (this._host.StatAverage(char, 0) > hi)
                     {
                        leader = char;
                        hi = this._host.StatAverage(char, 0);
                     }
                  }
                  if (category >= 1 && category <= 8)
                  {
                     if (this._host.charStat[char][category] > hi)
                     {
                        leader = char;
                        hi = int(this._host.charStat[char][category]);
                     }
                  }
                  if (category == 9 && this._host.charSalary[char] > hi)
                  {
                     leader = char;
                     hi = int(this._host.charSalary[char]);
                  }
               }
            }
         }
         return leader;
      }

      public function ChangeWeight(char:int, changer:int):void
      {
         if (this._host.charGender[char] == 1)
         {
            if (changer < 0 && this._host.charBuild[char] > 1)
            {
               this._host.charBuild[char] = this._host.charBuild[char] - 1;
            }
            if (changer > 0 && this._host.charBuild[char] < 2)
            {
               this._host.charBuild[char] += 1;
            }
         }
         else
         {
            if (changer < 0 && this._host.charBuild[char] > 3)
            {
               this._host.charBuild[char] = this._host.charBuild[char] - 1;
            }
            if (changer > 0 && this._host.charBuild[char] < this._host.no_builds)
            {
               this._host.charBuild[char] += 1;
            }
         }
      }

      public function GenerateRosters():void
      {
         for (this._host.char = 1; this._host.char <= this._host.no_chars; this._host.GenerateCharacter(this._host.char), ++this._host.char)
         {
         }
         for (this._host.fed = 1; this._host.fed <= this._host.no_feds; ++this._host.fed)
         {
            this._host.fedOwner[this._host.fed] = this._host.fedRoster[8][this._host.fed];
            this._host.fedBooker[this._host.fed] = this._host.fedRoster[this._host.fed][1];
            this._host.charRole[this._host.fedRoster[this._host.fed][1]] = 2;
            if (this._host.fed != 7 && this._host.fed != 8)
            {
               this._host.fedChamp[this._host.fed][1] = this._host.fedRoster[this._host.fed][2];
               this._host.fedChamp[this._host.fed][2] = this._host.fedRoster[this._host.fed][3];
               if (this._host.fed != 10)
               {
                  this._host.fedChamp[this._host.fed][3] = this._host.fedRoster[this._host.fed][4];
                  this._host.fedChamp[this._host.fed][4] = this._host.fedRoster[this._host.fed][5];
               }
            }
         }
      }

      public function MoveChar(char:int, newFed:int):void
      {
         var oldFed:int = 0;
         var oldSpot:int = 0;
         var v:int = 0;
         oldFed = int(this._host.charFed[char]);
         oldSpot = 0;
         v = 0;
         if (newFed != oldFed && oldFed >= 0 && (this._host.fedSize[oldFed] > 1 || oldFed == 0))
         {
            this._host.charOldFed[char] = this._host.charFed[char];
            for (this._host.count = 1; this._host.count <= this._host.fedSize[oldFed]; ++this._host.count)
            {
               if (this._host.fedRoster[oldFed][this._host.count] == char)
               {
                  oldSpot = this._host.count;
               }
            }
            for (this._host.count = oldSpot; this._host.count <= this._host.fedSize[oldFed] - 1; this._host.fedRoster[oldFed][this._host.count] = this._host.fedRoster[oldFed][this._host.count + 1], ++this._host.count)
            {
            }
            --this._host.fedSize[oldFed];
            this._host.fedSize[newFed] = int(this._host.fedSize[newFed]) + 1;
            this._host.fedRoster[newFed][this._host.fedSize[newFed]] = char;
            this._host.charFed[char] = newFed;
            if (newFed > 0)
            {
               this._host.GenerateContract(char);
            }
            for (this._host.count = 1; this._host.count <= 4; ++this._host.count)
            {
               if (char == this._host.fedChamp[oldFed][this._host.count])
               {
                  this._host.fedChamp[oldFed][this._host.count] = 0;
               }
            }
            this._host.charRelationship[char][1] = 0;
            this._host.charRelationship[char][2] = 0;
            for (v = 1; v <= this._host.no_chars; v++)
            {
               for (this._host.count = 1; this._host.count <= 2; ++this._host.count)
               {
                  if (char == this._host.charRelationship[v][this._host.count])
                  {
                     this._host.charRelationship[v][this._host.count] = 0;
                  }
               }
            }
            if (char == this._host.gamChar)
            {
               if (this._host.screen == 21)
               {
                  this._host.ResetSchedule(this._host.gamDate + 1);
               }
               else
               {
                  this._host.ResetSchedule(this._host.gamDate);
               }
               this._host.GenerateArena(this._host.charFed[this._host.gamChar]);
               this._host.gamMission = 0;
            }
            if (this._host.gamMode == 1)
            {
               if (oldFed == this._host.charFed[this._host.gamChar] && newFed != this._host.charFed[this._host.gamChar])
               {
                  this._host.RemoveOpponent(char);
               }
            }
         }
      }

      public function FindTopFed():int
      {
         var leader:int = 0;
         var hi:int = 0;
         var cyc:int = 0;
         leader = 0;
         hi = 0;
         for (cyc = 1; cyc <= this._host.no_feds; cyc++)
         {
            if (cyc != 7 && cyc != 8)
            {
               if (this._host.fedPop[cyc] > hi)
               {
                  leader = cyc;
                  hi = int(this._host.fedPop[cyc]);
               }
            }
         }
         return leader;
      }

      public function FindWorstFed():int
      {
         var leader:int = 0;
         var hi:int = 0;
         var cyc:int = 0;
         leader = 0;
         hi = 100;
         for (cyc = 1; cyc <= this._host.no_feds; cyc++)
         {
            if (cyc != 7 && cyc != 8)
            {
               if (this._host.fedPop[cyc] < hi)
               {
                  leader = cyc;
                  hi = int(this._host.fedPop[cyc]);
               }
            }
         }
         return leader;
      }

      public function UpdateFedProfile(cyc:int):void
      {
         var statClip:MovieClip = null;
         var average:int = 0;
         if (this._host.screen != 11)
         {
            if (cyc > 0)
            {
               this._host.gFed[0].gotoAndStop(cyc);
            }
            else
            {
               this._host.gFed[0].gotoAndStop(this._host.no_feds + 1);
            }
         }
         this._host.gProfile.Name.text = this._host.fedName[cyc];
         this._host.gProfile.NameOutline.text = this._host.fedName[cyc];
         statClip = this._host.gProfile.Stat01;
         statClip.Name.text = "Popularity:";
         statClip.NameOutline.text = statClip.Name.text;
         statClip.Meter.scaleX = this._host.fedPop[cyc] / 100;
         statClip.Meter.gotoAndStop(1);
         statClip.Stat.text = this._host.fedPop[cyc] + "%";
         statClip.StatOutline.text = statClip.Stat.text;
         statClip.Stat.textColor = 16777215;
         if (this._host.fedPop[cyc] > this._host.fedOldPop[cyc])
         {
            statClip.Stat.textColor = 60928;
         }
         if (this._host.fedPop[cyc] < this._host.fedOldPop[cyc])
         {
            statClip.Stat.textColor = 16711680;
         }
         statClip = this._host.gProfile.Stat02;
         statClip.Name.text = "Talent:";
         statClip.NameOutline.text = statClip.Name.text;
         average = this._host.FedAverage(cyc, 1);
         statClip.Meter.scaleX = average / 100;
         statClip.Meter.gotoAndStop(1);
         statClip.Stat.text = average + "%";
         statClip.StatOutline.text = statClip.Stat.text;
         statClip = this._host.gProfile.Stat03;
         statClip.Name.text = "Size:";
         statClip.NameOutline.text = statClip.Name.text;
         statClip.Stat.text = this._host.fedSize[cyc] + " employees";
         statClip.StatOutline.text = statClip.Stat.text;
         statClip = this._host.gProfile.Stat04;
         statClip.Name.text = "Ratio:";
         statClip.NameOutline.text = statClip.Name.text;
         statClip.Stat.text = this._host.CountRatio(cyc, 0) + " Faces vs " + this._host.CountRatio(cyc, 1) + " Heels";
         statClip.StatOutline.text = statClip.Stat.text;
         statClip = this._host.gProfile.Stat05;
         statClip.Name.text = "Wages:";
         statClip.NameOutline.text = statClip.Name.text;
         statClip.Stat.text = "$" + this._host.DisplayFigure(this._host.CountWages(cyc)) + " per week";
         statClip.StatOutline.text = statClip.Stat.text;
         statClip = this._host.gProfile.Stat06;
         statClip.Name.text = "Owner:";
         statClip.NameOutline.text = statClip.Name.text;
         if (this._host.fedOwner[cyc] > 0)
         {
            statClip.Stat.text = this._host.charName[this._host.fedOwner[cyc]];
         }
         else
         {
            statClip.Stat.text = "Vacant";
         }
         statClip.StatOutline.text = statClip.Stat.text;
         statClip = this._host.gProfile.Stat07;
         statClip.Name.text = "Champion:";
         statClip.NameOutline.text = statClip.Name.text;
         if (this._host.fedChamp[cyc][1] > 0)
         {
            statClip.Stat.text = this._host.charName[this._host.fedChamp[cyc][1]];
         }
         else
         {
            statClip.Stat.text = "Vacant";
         }
         statClip.StatOutline.text = statClip.Stat.text;
         this._host.gProfile.Bank.text = "$" + this._host.DisplayFigure(this._host.gamBank);
         this._host.gProfile.BankOutline.text = this._host.gProfile.Bank.text;
         if (this._host.gamBank <= 0)
         {
            this._host.gProfile.Bank.textColor = 16711680;
         }
      }

      public function FedAverage(cyc:int, stat:int):int
      {
         var average:int = 0;
         average = 0;
         for (this._host.count = 1; this._host.count <= this._host.fedSize[cyc]; ++this._host.count)
         {
            this._host.char = this._host.fedRoster[cyc][this._host.count];
            average += this._host.charStat[this._host.char][stat];
         }
         return int(average / this._host.fedSize[cyc]);
      }

      public function CountRatio(cyc:int, allegiance:int):int
      {
         var ratio:int = 0;
         ratio = 0;
         for (this._host.count = 1; this._host.count <= this._host.fedSize[cyc]; ++this._host.count)
         {
            this._host.char = this._host.fedRoster[cyc][this._host.count];
            if (this._host.charHeel[this._host.char] == allegiance && this._host.charRole[this._host.char] != 3)
            {
               ratio += 1;
            }
         }
         return ratio;
      }

      public function CountGender(cyc:int, gender:int):int
      {
         var amount:int = 0;
         amount = 0;
         for (this._host.count = 1; this._host.count <= this._host.fedSize[cyc]; ++this._host.count)
         {
            this._host.char = this._host.fedRoster[cyc][this._host.count];
            if (this._host.charGender[this._host.char] == gender)
            {
               amount += 1;
            }
         }
         return amount;
      }

      public function CountWages(cyc:int):int
      {
         var wages:int = 0;
         wages = 0;
         for (this._host.count = 1; this._host.count <= this._host.fedSize[cyc]; ++this._host.count)
         {
            this._host.char = this._host.fedRoster[cyc][this._host.count];
            wages += this._host.charSalary[this._host.char];
         }
         return wages;
      }

      public function ResetRelationship(char:int, v:int):void
      {
         if (this._host.gamMode > 0)
         {
            for (this._host.count = 1; this._host.count <= 6; ++this._host.count)
            {
               if (this._host.charRelationship[char][this._host.count] == v)
               {
                  this._host.charRelationship[char][this._host.count] = 0;
               }
               if (this._host.charRelationship[v][this._host.count] == char)
               {
                  this._host.charRelationship[v][this._host.count] = 0;
               }
            }
         }
      }

      public function FormTeam(char:int, v:int):void
      {
         if (this._host.gamMode > 0)
         {
            this._host.ResetRelationship(char, v);
            this._host.charRelationship[char][2] = v;
            this._host.charRelationship[v][2] = char;
         }
      }

      public function BecomeFriends(char:int, v:int, real:int):void
      {
         if (this._host.gamMode > 0)
         {
            this._host.charRelationship[char][3 + real * 2] = v;
            if (this._host.charRelationship[char][4 + real * 2] == v)
            {
               this._host.charRelationship[char][4 + real * 2] = 0;
            }
            this._host.charRelationship[v][3 + real * 2] = char;
            if (this._host.charRelationship[v][4 + real * 2] == char)
            {
               this._host.charRelationship[v][4 + real * 2] = 0;
            }
            if (this._host.gamMode == 1)
            {
               this._host.ConsistentRelationships(char, real);
               this._host.ConsistentRelationships(v, real);
            }
         }
      }

      public function BecomeEnemies(char:int, v:int, real:int):void
      {
         if (this._host.gamMode > 0)
         {
            this._host.charRelationship[char][4 + real * 2] = v;
            if (this._host.charRelationship[char][3 + real * 2] == v)
            {
               this._host.charRelationship[char][3 + real * 2] = 0;
            }
            if (this._host.charRelationship[char][1] == v)
            {
               this._host.charRelationship[char][1] = 0;
            }
            if (this._host.charRelationship[char][2] == v)
            {
               this._host.charRelationship[char][2] = 0;
            }
            this._host.charRelationship[v][4 + real * 2] = char;
            if (this._host.charRelationship[v][3 + real * 2] == char)
            {
               this._host.charRelationship[v][3 + real * 2] = 0;
            }
            if (this._host.charRelationship[v][1] == char)
            {
               this._host.charRelationship[v][1] = 0;
            }
            if (this._host.charRelationship[v][2] == char)
            {
               this._host.charRelationship[v][2] = 0;
            }
            if (this._host.gamMode == 1)
            {
               this._host.ConsistentRelationships(char, real);
               this._host.ConsistentRelationships(v, real);
            }
         }
      }

      public function ConsistentRelationships(char:int, real:int):void
      {
         if (real < 0)
         {
            if (this._host.charRelationship[char][3] > 0 && this._host.charRelationship[char][5] == 0)
            {
               this._host.charRelationship[char][5] = this._host.charRelationship[char][3];
            }
            if (this._host.charRelationship[char][5] > 0 && this._host.charRelationship[char][3] == 0)
            {
               this._host.charRelationship[char][3] = this._host.charRelationship[char][5];
            }
            if (this._host.charRelationship[char][4] > 0 && this._host.charRelationship[char][6] == 0)
            {
               this._host.charRelationship[char][6] = this._host.charRelationship[char][4];
            }
            if (this._host.charRelationship[char][6] > 0 && this._host.charRelationship[char][4] == 0)
            {
               this._host.charRelationship[char][4] = this._host.charRelationship[char][6];
            }
         }
         if (real == 0)
         {
            this._host.charRelationship[char][5] = this._host.charRelationship[char][3];
            this._host.charRelationship[char][6] = this._host.charRelationship[char][4];
         }
         if (real > 0)
         {
            this._host.charRelationship[char][3] = this._host.charRelationship[char][5];
            this._host.charRelationship[char][4] = this._host.charRelationship[char][6];
         }
      }

      public function FindFriendship(char:int, v:int, real:int):int
      {
         var friendly:int = 0;
         var count:int = 0;
         friendly = 0;
         if (char > 0 && v > 0)
         {
            if (real > 0)
            {
               if (this._host.charRelationship[char][5] == v || this._host.charRelationship[v][5] == char)
               {
                  friendly = 1;
               }
            }
            else
            {
               for (count = 1; count <= 3; count++)
               {
                  if (this._host.charRelationship[char][count] == v || this._host.charRelationship[v][count] == char)
                  {
                     friendly = 1;
                  }
               }
            }
         }
         return friendly;
      }

      public function FindRivalry(char:int, v:int, real:int):int
      {
         var rivalry:int = 0;
         rivalry = 0;
         if (char > 0 && v > 0)
         {
            if (real > 0)
            {
               if (v == this._host.charRelationship[char][6] || char == this._host.charRelationship[v][6])
               {
                  rivalry = 1;
               }
            }
            else if (v == this._host.charRelationship[char][4] || char == this._host.charRelationship[v][4])
            {
               rivalry = 1;
            }
         }
         return rivalry;
      }

      public function FindCorruption(ref:int, cyc:int, v:int):int
      {
         var corrupt:int = 0;
         corrupt = 0;
         if (cyc > 0)
         {
            if (this._host.charRelationship[this._host.pChar[ref]][4] == this._host.pChar[cyc] || this._host.charRelationship[this._host.pChar[cyc]][4] == this._host.pChar[ref])
            {
               corrupt = 1;
               trace("P" + ref + " corrupt againt P" + cyc);
            }
         }
         if (v > 0)
         {
            for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
            {
               if (this._host.charRelationship[this._host.pChar[ref]][this._host.count] == this._host.pChar[v] || this._host.charRelationship[this._host.pChar[v]][this._host.count] == this._host.pChar[ref])
               {
                  corrupt = 1;
                  trace("P" + ref + " corrupt in favour of P" + v);
               }
            }
         }
         return corrupt;
      }

      public function GimmickCompatible(gimmick:int, fed:int):int
      {
         var viable:int = 0;
         viable = 1;
         if (gimmick == 23)
         {
            if (this._host.TitleHolder(this._host.gamChar) == 0 && this._host.TitleHolder(this._host.negChar) == 0)
            {
               viable = 0;
            }
         }
         if (gimmick == 24 || gimmick >= 27 && gimmick <= 32)
         {
            viable = 0;
         }
         return viable;
      }

      public function CareerMissions():void
      {
         if (this._host.matchPromo >= 201 && this._host.matchPromo < 250)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I\'ve been keeping a close eye on";
               this._host.promoLineB = "your progress and I think changes need to be made...";
            }
            if (this._host.negStage == 0 && this._host.promoPage >= 2 && this._host.promoPage <= 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
            }
            if (this._host.negStage == 0 && this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.gamMission = this._host.negTopic - 200;
               this._host.go = 1;
            }
         }
         if (this._host.gamDeadline > 48)
         {
            this._host.gamDeadline = 48;
         }
         if (this._host.matchPromo == 201)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               if (this._host.fed == 7)
               {
                  this._host.promoLineA = "You\'re not popular enough to cut it as a wrestler!";
                  this._host.promoLineB = "A company can\'t hire somebody they\'ve never heard of.";
               }
               else
               {
                  this._host.promoLineA = "You\'re not popular enough to represent this brand!";
                  this._host.promoLineB = "The fans pay to see people that they care about.";
               }
               this._host.gamTarget = this._host.charStat[this._host.gamChar][1] + 5;
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Raise your popularity to " + this._host.gamTarget + "% by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
               this._host.promoLineB = "or we\'ll have to assume that you\'re never going to make it.";
            }
         }
         if (this._host.matchPromo == 202)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You\'re not strong enough to cut it as a wrestler!";
               this._host.promoLineB = "Fans pay to see people that are larger than life.";
               this._host.gamTarget = this._host.charStat[this._host.gamChar][2] + 5;
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Get your strength up to " + this._host.gamTarget + "% by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
               this._host.promoLineB = "or the only work for you will be behind a desk!";
            }
         }
         if (this._host.matchPromo == 203)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You\'re not talented enough to give fans the";
               this._host.promoLineB = "technical wrestling that they pay to see!";
               this._host.gamTarget = this._host.charStat[this._host.gamChar][3] + 5;
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Improve your skill to " + this._host.gamTarget + "% by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
               this._host.promoLineB = "or you\'ll be applying new skills to a new job!";
            }
         }
         if (this._host.matchPromo == 204)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You\'re not agile enough to give the fans a show!";
               this._host.promoLineB = "It\'s like watching a slow motion replay.";
               this._host.gamTarget = this._host.charStat[this._host.gamChar][4] + 5;
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Get your agility up to " + this._host.gamTarget + "% by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
               this._host.promoLineB = "or I\'ll show you how fast I can get you out of here!";
            }
         }
         if (this._host.matchPromo == 205)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You\'re not fit enough to give fans their money\'s";
               this._host.promoLineB = "worth! They pay to see athletes go the distance.";
               this._host.gamTarget = this._host.charStat[this._host.gamChar][5] + 5;
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You\'ve got until the " + this._host.DescribeDate(this._host.gamDeadline, -1) + " to get";
               this._host.promoLineB = "your stamina up to " + this._host.gamTarget + "% or I\'ll throw in the towel!";
            }
         }
         if (this._host.matchPromo == 206)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You\'re not tough enough to cut it as a wrestler!";
               this._host.promoLineB = "The fans pay to see you take some punishment.";
               this._host.gamTarget = this._host.charStat[this._host.gamChar][6] + 5;
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "If you don\'t increase your toughness to " + this._host.gamTarget + "% by the";
               this._host.promoLineB = this._host.DescribeDate(this._host.gamDeadline, -1) + " I\'ll show you how tough I can be!";
            }
         }
         if (this._host.matchPromo == 207)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You\'ll never make it in this business with that attitude";
               this._host.promoLineB = "of yours! You need to KISS as much ass as you KICK.";
               this._host.gamTarget = this._host.charStat[this._host.gamChar][7] + 5;
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Improve your attitude to " + this._host.gamTarget + "% by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
               this._host.promoLineB = "or I\'ll show you how bad MY attitude can be!";
            }
         }
         if (this._host.matchPromo == 208)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Why do you bother doing this if it doesn\'t make";
               this._host.promoLineB = "you happy? The fans can sense your negativity!";
               this._host.gamTarget = this._host.charStat[this._host.gamChar][8] + 5;
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "If you\'re not " + this._host.gamTarget + "% happy by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
               this._host.promoLineB = "I\'ll really give you something to cry about!";
            }
         }
         if (this._host.matchPromo == 209)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               if (this._host.fed == 7)
               {
                  this._host.promoLineA = "You\'ll never make it in this business";
                  this._host.promoLineB = "if you can\'t manage your finances!";
               }
               else
               {
                  this._host.promoLineA = "Your financial status brings shame on the company!";
                  this._host.promoLineB = "Our stars are supposed to be rich and famous.";
               }
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
               this._host.gamTarget = this._host.RoundOff(this._host.gamBank + this._host.charWorth[this._host.gamChar] * 2, 100);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               if (this._host.gamBank >= 0)
               {
                  this._host.promoLineA = "Amass savings of $" + this._host.DisplayFigure(this._host.gamTarget) + " by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
                  this._host.promoLineB = "or I\'ll make sure you never earn another dollar here!";
               }
               else
               {
                  this._host.promoLineA = "Get out of debt by the " + this._host.DescribeDate(this._host.gamDeadline, -1) + " or";
                  this._host.promoLineB = "I\'ll put you out on the street where you belong!";
                  this._host.gamTarget = 0;
               }
            }
         }
         if (this._host.matchPromo == 210)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You can\'t bide your time here forever! I\'ve got";
               this._host.promoLineB = "other people waiting for their opportunity.";
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sign with a major company by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
               this._host.promoLineB = "or we\'ll have to assume it\'s never going to happen.";
            }
         }
         if (this._host.matchPromo == 211)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "I\'m not convinced you\'ll ever be a champion,";
               this._host.promoLineB = "which makes me wonder what you\'re doing here?!";
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Get your hands on a title by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
               this._host.promoLineB = "or we\'ll have to assume it\'s never going to happen.";
            }
         }
         if (this._host.matchPromo == 212)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Did you know that you\'ve only won " + this._host.MatchRecord(1) + "%";
               this._host.promoLineB = "of your " + this._host.MatchRecord(0) + " matches in " + this._host.gamYear + " so far?";
               this._host.gamTarget = this._host.MatchRecord(1) + 5;
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Improve your win rate by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
               this._host.promoLineB = "or I\'ll give your spot to someone who deserves it!";
            }
         }
         if (this._host.matchPromo == 215 && this._host.charFed[this._host.gamChar] != 7)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "There\'s only so long you can be employed";
               this._host.promoLineB = "here if you don\'t even have a Pro license!";
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Get your license by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
               this._host.promoLineB = "or I\'ll send you back to the amateurs.";
            }
         }
         if (this._host.matchPromo == 215 && this._host.charFed[this._host.gamChar] == 7)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "There\'s only so far you can go in this";
               this._host.promoLineB = "business if you don\'t have a Pro license!";
               this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Get your license by the " + this._host.DescribeDate(this._host.gamDeadline, -1) + " or";
               this._host.promoLineB = "you\'ll no longer be entitled to MY professionalism!";
            }
         }
         if (this._host.matchPromo == 250)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Congratulations, " + this._host.charName[this._host.gamChar] + "! You followed my";
               this._host.promoLineB = "advice and made your prospects better than ever.";
               if (this._host.promoTim > 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               if (this._host.fed == 7)
               {
                  this._host.promoLineA = "I wish I could offer you a reward, but at this";
                  this._host.promoLineB = "level experience is the only reward there is!";
               }
               else if (this._host.gamMission == 9 && this._host.gamTarget > 0)
               {
                  this._host.promoLineA = "You obviously don\'t need my help to make money,";
                  this._host.promoLineB = "so there\'s no point in giving you a bonus!";
               }
               else
               {
                  this._host.promoLineA = "As a reward for your efforts, here\'s a $" + this._host.DisplayFigure(this._host.negPayOff) + " bonus!";
                  this._host.promoLineB = "I\'ll still be watching though, so don\'t get complacent...";
                  if (this._host.promoTim > 25 && this._host.promoReact < this._host.promoPage)
                  {
                     this._host.sCash.play();
                     this._host.gamBank += this._host.negPayOff;
                     this._host.promoReact = this._host.promoPage;
                  }
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.charStat[this._host.gamChar][7] += 1;
               this._host.charStat[this._host.gamChar][8] += 1;
               this._host.gamMission = 0;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 251)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Well, " + this._host.charName[this._host.gamChar] + ", your time is up and it";
               this._host.promoLineB = "seems you\'ve failed to follow my advice.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.fed == 7)
               {
                  this._host.promoLineA = "Unfortunately, this is the end of the road for you.";
                  this._host.promoLineB = "Maybe you\'ll put more effort into your next big idea...";
               }
               else
               {
                  this._host.promoLineA = "Slackers like you don\'t belong at " + this._host.fedName[this._host.fed] + "!";
                  this._host.promoLineB = "Clean out your locker and get out of my sight...";
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.charStat[this._host.gamChar][7] = this._host.charStat[this._host.gamChar][7] - 1;
               this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
               this._host.gamMission = 0;
               this._host.go = 1;
            }
         }
      }

      public function BookingMissions():void
      {
         if (this._host.matchPromo >= 201 && this._host.matchPromo < 250)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", I\'ve been keeping a close eye on";
               this._host.promoLineB = "the show and I think changes need to be made...";
            }
            if (this._host.negStage == 0 && this._host.promoPage >= 2 && this._host.promoPage <= 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
            }
            if (this._host.negStage == 0 && this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.gamMission = this._host.negTopic - 200;
               this._host.go = 1;
               if (this._host.gamMission >= 1 && this._host.gamMission <= 8)
               {
                  this._host.gamTarget = this._host.charStat[this._host.fedChamp[this._host.fed][1]][this._host.gamMission] + 5;
                  if (this._host.gamTarget < 75)
                  {
                     this._host.gamTarget = 75;
                  }
               }
            }
         }
         if (this._host.gamDeadline > 48)
         {
            this._host.gamDeadline = 48;
         }
         this._host.namer = this._host.charName[this._host.fedChamp[this._host.fed][1]];
         this._host.g = this._host.charGender[this._host.fedChamp[this._host.fed][1]];
         if (this._host.negTopic >= 201 && this._host.negTopic <= 208)
         {
            this._host.gamDeadline = this._host.gamDate + 4;
         }
         if (this._host.matchPromo == 201)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = this._host.namer + " isn\'t a big enough draw to be the champion!";
               this._host.promoLineB = "The fans pay to see a major star in the main event.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Put the title on someone more popular by the";
               this._host.promoLineB = this._host.DescribeDate(this._host.gamDeadline, -1) + " or I\'ll do it myself!";
            }
         }
         if (this._host.matchPromo == 202)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = this._host.namer + " isn\'t strong enough to be the champion!";
               this._host.promoLineB = "The fans pay to see someone who\'s larger than life.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Put the title on a more powerful wrestler by the";
               this._host.promoLineB = this._host.DescribeDate(this._host.gamDeadline, -1) + " or I\'ll do it myself!";
            }
         }
         if (this._host.matchPromo == 203)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = this._host.namer + " isn\'t talented enough to be the champion!";
               this._host.promoLineB = "The fans pay to see someone who can actually wrestle.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Put the title on a more skilful wrestler by the";
               this._host.promoLineB = this._host.DescribeDate(this._host.gamDeadline, -1) + " or I\'ll do it myself!";
            }
         }
         if (this._host.matchPromo == 204)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = this._host.namer + " isn\'t quick enough to be the champion!";
               this._host.promoLineB = "The fans pay to see athletes move around the ring.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Put the title on a more agile wrestler by the";
               this._host.promoLineB = this._host.DescribeDate(this._host.gamDeadline, -1) + " or I\'ll do it myself!";
            }
         }
         if (this._host.matchPromo == 205)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = this._host.namer + " isn\'t fit enough to be the champion!";
               this._host.promoLineB = "The fans pay to see someone who can go the distance.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Put the title on a durable athlete by the";
               this._host.promoLineB = this._host.DescribeDate(this._host.gamDeadline, -1) + " or I\'ll do it myself!";
            }
         }
         if (this._host.matchPromo == 206)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = this._host.namer + " isn\'t tough enough to be the champion!";
               this._host.promoLineB = "The fans pay to see someone who can actually fight.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Put the title on a tougher wrestler by the";
               this._host.promoLineB = this._host.DescribeDate(this._host.gamDeadline, -1) + " or I\'ll do it myself!";
            }
         }
         if (this._host.matchPromo == 207)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = this._host.namer + " isn\'t reliable enough to be the champion!";
               this._host.promoLineB = this._host.He[this._host.g] + " doesn\'t have any respect for what the title means.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Give the honour to someone with a better attitude";
               this._host.promoLineB = "by the " + this._host.DescribeDate(this._host.gamDeadline, -1) + " or I\'ll do it myself!";
            }
         }
         if (this._host.matchPromo == 208)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = this._host.namer + " is too miserable to be the champion!";
               this._host.promoLineB = "The fans pay to see someone who shares their enthusiasm.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Put the title on a happier individual by the";
               this._host.promoLineB = this._host.DescribeDate(this._host.gamDeadline, -1) + " or I\'ll do it myself!";
            }
         }
         if (this._host.matchPromo == 209)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               if (this._host.gamBank > 0)
               {
                  this._host.promoLineA = "Wrestling is a business first and foremost,";
                  this._host.promoLineB = "so we need to focus on making money!";
               }
               else
               {
                  this._host.promoLineA = "You\'ll never make it in this business";
                  this._host.promoLineB = "if you can\'t manage your finances!";
               }
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
                  this._host.gamTarget = this._host.RoundOff(this._host.gamBank + this._host.CountWages(this._host.fed), 100);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               if (this._host.gamBank >= 0)
               {
                  this._host.promoLineA = "Amass savings of $" + this._host.DisplayFigure(this._host.gamTarget) + " by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
                  this._host.promoLineB = "or I\'ll put you down as a bad investment!";
               }
               else
               {
                  this._host.promoLineA = "Get out of debt by the " + this._host.DescribeDate(this._host.gamDeadline, -1) + " or";
                  this._host.promoLineB = "I\'ll put you out on the street where you belong!";
                  this._host.gamTarget = 0;
               }
            }
         }
         if (this._host.matchPromo == 210)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "We\'re merely making up the numbers in the";
               this._host.promoLineB = "ratings when we should be number one!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
                  this._host.gamTarget = this._host.fedPop[this._host.fed] + (this._host.gamDeadline - this._host.gamDate) / 2;
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Get the ratings up to " + this._host.gamTarget + "% by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
               this._host.promoLineB = "or I\'ll just have to find somebody else who can!";
            }
         }
         if (this._host.matchPromo == 211)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "I\'ve heard good things about a wrestler called";
               this._host.promoLineB = "\'" + this._host.charName[this._host.negVariable] + "\' from " + this._host.fedName[this._host.charFed[this._host.negVariable]] + "?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.gamDeadline = this._host.gamDate + 4;
                  this._host.gamTarget = this._host.negVariable;
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sign " + this._host.Him[this._host.g].toLowerCase() + " to " + this._host.fedName[this._host.fed] + " by the";
               this._host.promoLineB = this._host.DescribeDate(this._host.gamDeadline, -1) + " or I\'ll give " + this._host.Him[this._host.g].toLowerCase() + " YOUR spot!";
            }
         }
         if (this._host.matchPromo == 212)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Are you aware that there aren\'t any women";
               this._host.promoLineB = "on the " + this._host.fedName[this._host.fed] + " roster?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.gamDeadline = this._host.gamDate + 4;
                  this._host.gamTarget = 0;
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sign one by the " + this._host.DescribeDate(this._host.gamDeadline, -1);
               this._host.promoLineB = "or I\'ll have to give a woman YOUR job!";
            }
         }
         if (this._host.matchPromo == 213)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "There isn\'t enough depth to our roster";
               this._host.promoLineB = "to stage different matches each week!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
                  this._host.gamTarget = int(this._host.fedSize[this._host.fed]) + this._host.Rnd(1, 4);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Expand the roster to " + this._host.gamTarget + " wrestlers by the";
               this._host.promoLineB = this._host.DescribeDate(this._host.gamDeadline, -1) + " or I\'ll cut YOU to make room!";
            }
         }
         if (this._host.matchPromo == 214)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "The locker room is overflowing with";
               this._host.promoLineB = "people who aren\'t even being used!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
                  this._host.gamTarget = int(this._host.fedSize[this._host.fed]) - this._host.Rnd(1, 4);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Reduce the roster to " + this._host.gamTarget + " wrestlers by the";
               this._host.promoLineB = this._host.DescribeDate(this._host.gamDeadline, -1) + " or I\'ll cut YOU to make room!";
            }
         }
         if (this._host.matchPromo == 215)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "There\'s only so long you can stay in a position";
               this._host.promoLineB = "of responsibility like this without a Pro license!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.gamDeadline = this._host.gamDate + this._host.Rnd(4, 8);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Get your license by the " + this._host.DescribeDate(this._host.gamDeadline, -1) + " or";
               this._host.promoLineB = "I\'ll give the job to someone more professional.";
            }
         }
         if (this._host.matchPromo == 250)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Congratulations, " + this._host.charName[this._host.gamChar] + "! You followed my";
               this._host.promoLineB = "advice and made the show better than ever.";
               if (this._host.promoTim > 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               if (this._host.gamMission == 9 && this._host.gamTarget > 0)
               {
                  this._host.promoLineA = "You obviously don\'t need my help to make money,";
                  this._host.promoLineB = "so there\'s no point in giving you a bonus!";
               }
               else
               {
                  this._host.promoLineA = "As a reward for your efforts, here\'s a $" + this._host.DisplayFigure(this._host.negPayOff) + " bonus!";
                  this._host.promoLineB = "I\'ll still be watching though, so don\'t get complacent...";
                  if (this._host.promoTim > 25 && this._host.promoReact < this._host.promoPage)
                  {
                     this._host.sCash.play();
                     this._host.gamBank += this._host.negPayOff;
                     this._host.promoReact = this._host.promoPage;
                  }
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.gamMission = 0;
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 251)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Well, " + this._host.charName[this._host.gamChar] + ", your time is up and it";
               this._host.promoLineB = "seems you\'ve failed to follow my advice.";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "You don\'t deserve to be in charge of " + this._host.fedName[this._host.fed] + "!";
               this._host.promoLineB = "Get out of my office and let me get things back on track...";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.gamMission = 0;
               this._host.go = 1;
            }
         }
      }

      public function FindContractOffers():void
      {
         this._host.negChar = 0;
         this._host.negTopic = 0;
         this._host.negSetting = 1;
         this._host.negView = 0;
         this._host.chance = 110 - this._host.StatAverage(this._host.gamChar, 1);
         if (this._host.LastResult() < 1)
         {
            this._host.chance *= 2;
         }
         if (this._host.charContract[this._host.gamChar] > 0)
         {
            this._host.chance *= this._host.charContract[this._host.gamChar];
         }
         if (this._host.charInjuryTime[this._host.gamChar] > 0)
         {
            this._host.chance *= this._host.charInjuryTime[this._host.gamChar];
         }
         if (this._host.charFed[this._host.gamChar] == 7 && this._host.charRelationship[this._host.gamChar][1] > 0)
         {
            this._host.chance *= 0.75;
         }
         if (this._host.gamMission == 10)
         {
            this._host.chance /= 2;
         }
         if (this._host.chance < 10)
         {
            this._host.chance = 10;
         }
         trace("Finding contract offers (chance=" + this._host.chance + ")");
         this._host.randy = this._host.Rnd(0, this._host.chance);
         if (this._host.randy >= 1 && this._host.randy <= 12 && this._host.randy != 7)
         {
            this._host.negChar = this._host.fedBooker[this._host.randy];
         }
         this._host.v = this._host.charRelationship[this._host.gamChar][5];
         if (this._host.v > 0 && this._host.charFed[this._host.v] > 0 && this._host.charFed[this._host.v] != 7 && this._host.charFed[this._host.v] != this._host.charFed[this._host.gamChar])
         {
            if (this._host.Rnd(0, 10) == 0)
            {
               this._host.negChar = this._host.fedBooker[this._host.charFed[this._host.v]];
            }
         }
         this._host.v = this._host.Rnd(1, this._host.no_chars);
         if (this._host.charRelationship[this._host.v][5] == this._host.gamChar && this._host.charFed[this._host.v] > 0 && this._host.charFed[this._host.v] != 7 && this._host.charFed[this._host.v] != this._host.charFed[this._host.gamChar])
         {
            this._host.negChar = this._host.fedBooker[this._host.charFed[this._host.v]];
         }
         if (this._host.gamDate > 1 && this._host.gamResult[this._host.gamDate - 1] > 0 && this._host.gamOpponent[this._host.gamDate - 1] > 0 && this._host.charFed[this._host.gamOpponent[this._host.gamDate - 1]] != this._host.charFed[this._host.gamChar] && this._host.charFed[this._host.gamOpponent[this._host.gamDate - 1]] != 7)
         {
            if (this._host.Rnd(0, 4) == 0 || this._host.Rnd(0, 1) == 0 && this._host.charFed[this._host.gamChar] == 7)
            {
               this._host.negChar = this._host.fedBooker[this._host.charFed[this._host.gamOpponent[this._host.gamDate - 1]]];
            }
         }
         if (this._host.negChar > 0)
         {
            if (this._host.negChar == this._host.fedBooker[7])
            {
               this._host.negChar = 0;
            }
            if (this._host.negChar == this._host.fedBooker[8] && this._host.charFed[this._host.gamChar] == 7)
            {
               this._host.negChar = 0;
            }
            if (this._host.gamChar == this._host.charRelationship[this._host.negChar][6])
            {
               this._host.negChar = 0;
            }
            if (this._host.negChar == this._host.fedBooker[this._host.charFed[this._host.gamChar]] && this._host.charContract[this._host.gamChar] > 0)
            {
               this._host.negChar = 0;
            }
            if (this._host.charFed[this._host.negChar] == 0)
            {
               this._host.negChar = 0;
            }
         }
         if (this._host.charContract[this._host.gamChar] == 0 && this._host.charFed[this._host.gamChar] != 7)
         {
            this._host.negChar = this._host.fedBooker[this._host.charFed[this._host.gamChar]];
         }
         if (this._host.negChar > 0 && this._host.negChar != this._host.gamChar)
         {
            this._host.screen = 71;
         }
         else
         {
            this._host.gamMeetings += 1;
            this._host.FindMeetings();
         }
      }

      public function ContractContext():void
      {
         this._host.fed = this._host.charFed[this._host.negChar];
         if (this._host.negTopic == 0)
         {
            if (this._host.fed == this._host.charFed[this._host.gamChar])
            {
               this._host.negTopic = 1;
               if (this._host.fed == 8)
               {
                  this._host.negTopic = 6;
               }
               if (this._host.gamMode == 1 && this._host.charStat[this._host.gamChar][1] < this._host.fedPop[this._host.fed] && this._host.TitleHolder(this._host.gamChar) == 0)
               {
                  if (this._host.Rnd(0, 3) <= 1 - this._host.gamPaid[1] || this._host.gamChar == this._host.charRelationship[this._host.fedBooker[this._host.fed]][6])
                  {
                     this._host.negTopic = 7;
                  }
               }
            }
            else
            {
               this._host.negTopic = 2;
               if (this._host.gamOpponent[this._host.gamDate - 1] > 0 && this._host.charFed[this._host.gamOpponent[this._host.gamDate - 1]] == this._host.fed)
               {
                  this._host.negTopic = 8;
               }
               if (this._host.fed == 8)
               {
                  this._host.negTopic = 3;
               }
            }
         }
      }

      public function PrepareContract():void
      {
         this._host.negWorth = this._host.CalculateWorth(this._host.gamChar);
         if (this._host.fed == 8)
         {
            this._host.negWorth *= 2;
         }
         this._host.negWorth *= 0.5 + Math.random() / 2;
         this._host.negSalary = this._host.negWorth * (0.6 + Math.random() / 2);
         this._host.negContract = this._host.Rnd(4, 44);
         if (this._host.fedPolicy[this._host.fed] == 3)
         {
            this._host.negContract = this._host.Rnd(4, 24);
         }
         if (this._host.fedPolicy[this._host.fed] == 4)
         {
            this._host.negContract = this._host.Rnd(24, 48);
         }
         if (this._host.fed == 8)
         {
            this._host.negContract = this._host.Rnd(2, 8);
         }
         if (this._host.negContract < this._host.charInjuryTime[this._host.gamChar])
         {
            this._host.negContract = this._host.charInjuryTime[this._host.gamChar];
         }
         for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
         {
            this._host.negClause[this._host.count] = this._host.Rnd(-1, 1);
            if (this._host.negClause[this._host.count] < 0)
            {
               this._host.negClause[this._host.count] = 0;
            }
         }
         if (this._host.fedPolicy[this._host.fed] == 5)
         {
            this._host.negClause[1] = 0;
         }
         if (this._host.fedPolicy[this._host.fed] == 6)
         {
            this._host.negClause[1] = 1;
         }
         if (this._host.fedPolicy[this._host.fed] == 7)
         {
            this._host.negClause[2] = 0;
         }
         if (this._host.fedPolicy[this._host.fed] == 8)
         {
            this._host.negClause[2] = 1;
         }
         if (this._host.fedPolicy[this._host.fed] == 9)
         {
            this._host.negClause[3] = 0;
         }
         if (this._host.fedPolicy[this._host.fed] == 10)
         {
            this._host.negClause[3] = 1;
         }
         this._host.negSalary = this._host.ContractFilter(this._host.negSalary, this._host.negContract, this._host.fed);
         this._host.negSalary = this._host.ClauseFilter(this._host.gamChar, this._host.negSalary, this._host.negClause[1], this._host.negClause[2], this._host.negClause[3], this._host.fed);
         this._host.randy = this._host.Rnd(-8, 4);
         if (this._host.fedPolicy[this._host.fed] == 1)
         {
            this._host.randy = 4;
         }
         if (this._host.fedPolicy[this._host.fed] == 2)
         {
            this._host.randy = 0;
         }
         if (this._host.randy <= 0)
         {
            this._host.negPayOff = 0;
         }
         if (this._host.randy == 1)
         {
            this._host.negPayOff = this._host.negSalary * this._host.negContract * 0.25;
            this._host.negSalary *= 0.75;
         }
         if (this._host.randy == 2)
         {
            this._host.negPayOff = this._host.negSalary * this._host.negContract * 0.5;
            this._host.negSalary *= 0.5;
         }
         if (this._host.randy == 3)
         {
            this._host.negPayOff = this._host.negSalary * this._host.negContract * 0.75;
            this._host.negSalary *= 0.25;
         }
         if (this._host.randy == 4)
         {
            this._host.negPayOff = this._host.negSalary * this._host.negContract;
            this._host.negSalary = 0;
         }
         this._host.negSalary = this._host.RoundOff(this._host.negSalary, 100);
         this._host.negPayOff = this._host.RoundOff(this._host.negPayOff, 1000);
         if (this._host.gamPaid[1] == 0)
         {
            if (this._host.Rnd(0, 4) == 0)
            {
               this._host.negPayOffLimit = 1;
               this._host.negPayOff = 0;
            }
            else
            {
               this._host.negPayOffLimit = 0;
            }
            if (this._host.Rnd(0, 4) == 0)
            {
               this._host.negSalaryLimit = 1;
               this._host.negSalary = 0;
            }
            else
            {
               this._host.negSalaryLimit = 0;
            }
            for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
            {
               if (this._host.Rnd(0, 4) == 0)
               {
                  this._host.negClauseLimit[this._host.count] = 1;
                  this._host.negClause[this._host.count] = 0;
               }
               else
               {
                  this._host.negClauseLimit[this._host.count] = 0;
               }
            }
            if (this._host.Rnd(0, 4) == 0)
            {
               this._host.negContractLimit = 1;
               this._host.negContract = 4;
            }
            else
            {
               this._host.negContractLimit = 0;
            }
         }
         this._host.negOldPayOff = this._host.negPayOff;
         this._host.negOldSalary = this._host.negSalary;
         this._host.negOldContract = this._host.negContract;
         for (this._host.count = 1; this._host.count <= 3; this._host.negOldClause[this._host.count] = this._host.negClause[this._host.count], ++this._host.count)
         {
         }
         this._host.negStage = 0;
         this._host.negVerdict = 0;
         this._host.negChangeTim = 0;
         this._host.negSignTim = 0;
         this._host.negChances = this._host.Rnd(0, 8);
      }

      public function ContractScripts():void
      {
         if (this._host.negStage == 0)
         {
            if (this._host.negTopic == 1)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(2, 1, 2, 0);
                  this._host.promoLineA = "Listen, " + this._host.charName[this._host.pChar[1]] + ", your contract with us has";
                  this._host.promoLineB = "expired so we need to talk about your future...";
               }
               if (this._host.promoPage == 2 && this._host.promoTim > 0)
               {
                  if (this._host.negWorth >= this._host.charWorth[this._host.pChar[1]])
                  {
                     this._host.MakeSpeech(2, 1, 3, 0);
                     this._host.promoLineA = "I must say that I\'m pleased with your progress,";
                     this._host.promoLineB = "so I\'d be happy to keep you on with this deal:";
                  }
                  else
                  {
                     this._host.MakeSpeech(2, 1, 1, 0);
                     this._host.promoLineA = "To be honest, things aren\'t working out too well";
                     this._host.promoLineB = "and we\'d like to reflect that with these changes:";
                  }
               }
               if (this._host.promoPage > 2 && this._host.promoTim > 0)
               {
                  if (this._host.gamMode == 1 && this._host.charRelationship[this._host.pChar[1]][1] > 0 && this._host.charRelationship[this._host.pChar[1]][1] != this._host.negChar)
                  {
                     this._host.NextStage(0);
                     this._host.negTopic = 5;
                  }
                  else
                  {
                     this._host.NextStage(3);
                  }
               }
            }
            if (this._host.negTopic == 2 || this._host.negTopic == 9)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  if (this._host.negTopic == 9)
                  {
                     this._host.MakeSpeech(4, 1, 3, 0);
                     this._host.promoLineA = "Hey, " + this._host.charName[this._host.pChar[1]] + ", I\'ve convinced " + this._host.charName[this._host.pChar[2]];
                     this._host.promoLineB = "to discuss bringing you to " + this._host.fedName[this._host.fed] + "!";
                  }
                  else if (this._host.gamMode == 1 && this._host.charRelationship[this._host.pChar[1]][1] > 0)
                  {
                     this._host.MakeSpeech(3, 1, 3, 0);
                     this._host.promoLineA = "Good news, " + this._host.charName[this._host.pChar[1]] + "! I managed to convince";
                     this._host.promoLineB = this._host.fedName[this._host.fed] + " to discuss employing you...";
                  }
                  else
                  {
                     this._host.MakeSpeech(2, 1, 3, 0);
                     this._host.promoLineA = "Nice to meet you, " + this._host.charName[this._host.pChar[1]] + ". We invited you here";
                     this._host.promoLineB = "today to discuss working for " + this._host.fedName[this._host.fed] + "?";
                  }
               }
               if (this._host.promoPage == 2 && this._host.promoTim > 0)
               {
                  if (this._host.negWorth >= this._host.charWorth[this._host.pChar[1]])
                  {
                     this._host.MakeSpeech(2, 1, 3, 0);
                     this._host.promoLineA = "We feel you\'d make a great addition to the roster";
                     this._host.promoLineB = "and we\'re prepared to make it happen with this deal:";
                  }
                  else
                  {
                     this._host.MakeSpeech(2, 1, 2, 0);
                     this._host.promoLineA = "You\'re not exactly a priority for us right now,";
                     this._host.promoLineB = "but we\'d consider bringing you onboard with this deal:";
                  }
               }
               if (this._host.promoPage > 2 && this._host.promoTim > 0)
               {
                  if (this._host.gamMode == 1 && this._host.charRelationship[this._host.pChar[1]][1] > 0 && this._host.charRelationship[this._host.pChar[1]][1] != this._host.negChar)
                  {
                     this._host.NextStage(0);
                     this._host.negTopic = 5;
                  }
                  else
                  {
                     this._host.NextStage(3);
                  }
               }
            }
            if (this._host.negTopic == 3)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(2, 1, 3, 0);
                  this._host.promoLineA = "This is your big break, " + this._host.charName[this._host.pChar[1]] + "!";
                  this._host.promoLineB = "It\'s about time you became an even bigger star.";
               }
               if (this._host.promoPage == 2 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(2, 1, 3, 0);
                  this._host.promoLineA = "We\'re always looking for wrestlers to appear in action";
                  this._host.promoLineB = "movies and we have some roles you\'d be perfect for!";
               }
               if (this._host.promoPage == 3 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(2, 1, 3, 0);
                  this._host.promoLineA = "It\'s no different to the performing you normally do - except";
                  this._host.promoLineB = "I\'m sure you\'ll find these terms are much more attractive:";
               }
               if (this._host.promoPage > 3 && this._host.promoTim > 0)
               {
                  if (this._host.gamMode == 1 && this._host.charRelationship[this._host.pChar[1]][1] > 0 && this._host.charRelationship[this._host.pChar[1]][1] != this._host.negChar)
                  {
                     this._host.NextStage(0);
                     this._host.negTopic = 5;
                  }
                  else
                  {
                     this._host.NextStage(3);
                  }
               }
            }
            if (this._host.negTopic == 4)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(2, 1, 1, 0);
                  this._host.promoLineA = this._host.charName[this._host.pChar[1]] + ", it has been brought to our attention";
                  this._host.promoLineB = "that your professional license is no longer valid!";
               }
               if (this._host.promoPage == 2 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(2, 1, 1, 0);
                  this._host.promoLineA = "The only way you can stay at " + this._host.fedName[this._host.fed];
                  this._host.promoLineB = "is if you accept the following changes to your deal:";
               }
               if (this._host.promoPage > 2 && this._host.promoTim > 0)
               {
                  this._host.NextStage(3);
               }
            }
            if (this._host.negTopic == 5)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(3, 1, 3, 0);
                  this._host.promoLineA = "Before you agree to anything, bear in mind that";
                  this._host.promoLineB = "your worth to them is around $" + this._host.DisplayFigure(this._host.RoundOff(this._host.negWorth, 100)) + " per week...";
                  if (this._host.fed != this._host.charFed[this._host.gamChar] && this._host.charFed[this._host.gamChar] != 7 && this._host.charFed[this._host.gamChar] != 8)
                  {
                     if (this._host.fedPop[this._host.fed] > this._host.fedPop[this._host.charFed[this._host.gamChar]])
                     {
                        this._host.promoLineA = "This could be a step up for you because theirs";
                        this._host.promoLineB = "is the superior brand with ratings of " + this._host.fedPop[this._host.fed] + "%!";
                     }
                     else
                     {
                        this._host.promoLineA = "Before you agree to anything, bear in mind that";
                        this._host.promoLineB = "they\'re an inferior brand with ratings of " + this._host.fedPop[this._host.fed] + "%...";
                     }
                  }
               }
               if (this._host.promoPage > 1 && this._host.promoTim > 0)
               {
                  this._host.NextStage(3);
               }
            }
            if (this._host.negTopic == 6)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(2, 1, 2, 0);
                  this._host.promoLineA = "Thanks for your input, " + this._host.charName[this._host.pChar[1]] + ", but I\'m";
                  this._host.promoLineB = "afraid we\'ve reached the end of your time here.";
               }
               if (this._host.promoPage == 2 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(2, 1, 3, 0);
                  this._host.promoLineA = "Good luck on your return to the ring, and I\'ll";
                  this._host.promoLineB = "let you know if we have anything else for you.";
               }
               if (this._host.promoPage > 2 && this._host.promoTim > 0)
               {
                  this._host.go = -1;
               }
            }
            if (this._host.negTopic == 7)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(2, 1, 2, 0);
                  this._host.promoLineA = "Thanks for your time, " + this._host.charName[this._host.pChar[1]] + ", but I\'m";
                  this._host.promoLineB = "afraid we won\'t be renewing your contract.";
               }
               if (this._host.promoPage == 2 && this._host.promoTim > 0)
               {
                  if (this._host.gamChar == this._host.charRelationship[this._host.fedBooker[this._host.fed]][6])
                  {
                     this._host.MakeSpeech(2, 1, 1, 0);
                     this._host.promoLineA = "I\'ve waited a long time to get rid of you";
                     this._host.promoLineB = "and I\'m not going to waste this opportunity!";
                  }
                  else if (this._host.gamPaid[1] > 0)
                  {
                     this._host.MakeSpeech(2, 1, 3, 0);
                     this._host.promoLineA = "On behalf of all of us here at " + this._host.fedName[this._host.fed] + ",";
                     this._host.promoLineB = "I wish you the best of luck in your future endeavours...";
                  }
                  else
                  {
                     this._host.MakeSpeech(2, 1, 1, 0);
                     this._host.promoLineA = "There\'s only so long we can employ wrestlers";
                     this._host.promoLineB = "who don\'t even have their Pro license yet!";
                  }
               }
               if (this._host.promoPage > 2 && this._host.promoTim > 0)
               {
                  this._host.go = -1;
               }
            }
            if (this._host.negTopic == 8)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(2, 1, 2, 0);
                  this._host.promoLineA = "Hey, " + this._host.charName[this._host.pChar[1]] + ", we heard about the beating";
                  this._host.promoLineB = "that you gave " + this._host.charName[this._host.gamOpponent[this._host.gamDate - 1]] + " last week!";
               }
               if (this._host.promoPage == 2 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(2, 1, 3, 0);
                  this._host.promoLineA = "It seems that you belong at " + this._host.fedName[this._host.fed];
                  this._host.promoLineB = "as well, so this is the deal we\'d like to offer you:";
               }
               if (this._host.promoPage > 2 && this._host.promoTim > 0)
               {
                  if (this._host.gamMode == 1 && this._host.charRelationship[this._host.pChar[1]][1] > 0 && this._host.charRelationship[this._host.pChar[1]][1] != this._host.negChar)
                  {
                     this._host.NextStage(0);
                     this._host.negTopic = 5;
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
            if (this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.negVisitor;
            }
            if (this._host.negVerdict == 0)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = "OK, I\'m happy to sign off on that contract for you!";
                  this._host.promoColourA = 43520;
                  this._host.promoLineB = "Just confirm the details and it\'s a done deal.";
                  this._host.promoColourB = 43520;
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
                  this._host.promoLineA = "Alright, if you insist on those terms then";
                  this._host.promoColourA = 43520;
                  this._host.promoLineB = "I suppose we can make an exception for you.";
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
               this._host.promoLineA = "No, I\'m not signing off on that contract.";
               this._host.promoLineB = "It\'s weighed too heavily in your favour.";
            }
            if (this._host.negVerdict == 2 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "What\'s the point in signing up for just " + this._host.negContract + " weeks?!";
               this._host.promoLineB = "We can\'t invest in someone that\'s not committed.";
            }
            if (this._host.negVerdict == 3 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You\'re not getting $" + this._host.DisplayFigure(this._host.negPayOff) + " now AND $" + this._host.DisplayFigure(this._host.negSalary) + " per week!";
               this._host.promoLineB = "At least one of those figures will have to come down.";
            }
            if (this._host.negVerdict == 4 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "No, you\'re not worth that much to " + this._host.fedName[this._host.fed] + "!";
               this._host.promoLineB = "The amount we offered you was perfectly reasonable.";
            }
            if (this._host.negVerdict == 5 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "No, I don\'t see you earning $" + this._host.DisplayFigure(this._host.negSalary) + " per week!";
               this._host.promoLineB = "The salary we offered you was perfectly reasonable.";
            }
            if (this._host.negVerdict == 6 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "No, even a " + this._host.negContract + "-week contract isn\'t worth that much!";
               this._host.promoLineB = "You\'ll have to come up with a more realistic figure.";
            }
            if (this._host.negVerdict == 7 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "No, we can\'t invest that much for just " + this._host.negContract + " weeks!";
               this._host.promoLineB = "That kind of money requires a bigger commitment.";
            }
            if (this._host.negVerdict == 8 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Who do you think you are to make those demands?!";
               this._host.promoLineB = "You\'re obviously not taking this very seriously.";
            }
            if (this._host.negVerdict == 9 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but you can\'t receive $" + this._host.DisplayFigure(this._host.negPayOff) + " of your payment upfront!";
               this._host.promoLineB = "You\'ll have to re-negotiate that as a weekly wage.";
            }
            if (this._host.negVerdict == 11 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "No, we can\'t trust you with creative control.";
               this._host.promoLineB = "We know what is best for your career.";
            }
            if (this._host.negVerdict == 13 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "No, we can\'t give you unconditional pay! Very few";
               this._host.promoLineB = "performers are THAT important to the company.";
            }
            if (this._host.negVerdict == 15 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "No, you\'re not an ideal candidate for health cover.";
               this._host.promoLineB = "You need an incentive to look after yourself!";
            }
            if (this._host.negVerdict == 17 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You want big money AND a cushy contract?!";
               this._host.promoLineB = "We gave you those sweeteners to reduce the price.";
            }
            if (this._host.negVerdict == 18 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You can\'t have a cushier contract for the same money!";
               this._host.promoLineB = "Either your expectations come down or your price does.";
            }
            if (this._host.negVerdict == 19 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Sorry, but even those sacrifices don\'t justify what";
               this._host.promoLineB = "you\'re asking for! The figures simply don\'t add up.";
            }
            if (this._host.negVerdict == 20 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "You may have commanded that much in the past,";
               this._host.promoLineB = "but I\'m afraid those days are behind you now!";
            }
            if (this._host.negVerdict == 31 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but we prefer to pay talent upfront.";
               this._host.promoLineB = "You\'ll have to accept that salary as a lump sum.";
            }
            if (this._host.negVerdict == 32 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but we prefer to pay talent on a weekly basis.";
               this._host.promoLineB = "You can\'t have $" + this._host.DisplayFigure(this._host.negPayOff) + " upfront.";
            }
            if (this._host.negVerdict == 33 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but we prefer short-term agreements.";
               this._host.promoLineB = this._host.negContract + " weeks is too long for " + this._host.fedName[this._host.fed] + ".";
            }
            if (this._host.negVerdict == 34 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but we prefer long-term commitments.";
               this._host.promoLineB = this._host.negContract + " weeks is too short for " + this._host.fedName[this._host.fed] + ".";
            }
            if (this._host.negVerdict == 35 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but we don\'t give creative control";
               this._host.promoLineB = "to any wrestler at " + this._host.fedName[this._host.fed] + ".";
            }
            if (this._host.negVerdict == 37 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but we don\'t give unconditional pay";
               this._host.promoLineB = "to any employee at " + this._host.fedName[this._host.fed] + ".";
            }
            if (this._host.negVerdict == 39 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but we don\'t offer health cover";
               this._host.promoLineB = "to any wrestler at " + this._host.fedName[this._host.fed] + ".";
            }
            if (this._host.negVerdict == 40 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but you\'re not entitled to an upfront";
               this._host.promoLineB = "payment unless you have a professional license.";
            }
            if (this._host.negVerdict == 41 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but you\'re not entitled to a weekly";
               this._host.promoLineB = "salary unless you have a professional license.";
            }
            if (this._host.negVerdict == 42 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but we can\'t employ you for " + this._host.negContract + " weeks";
               this._host.promoLineB = "unless you have a professional license.";
            }
            if (this._host.negVerdict == 43 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but we can only give creative control";
               this._host.promoLineB = "to wrestlers with a professional license.";
            }
            if (this._host.negVerdict == 44 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but we can only guarantee payments";
               this._host.promoLineB = "for wrestlers with a professional license.";
            }
            if (this._host.negVerdict == 45 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but we can only give health cover";
               this._host.promoLineB = "to wrestlers with a professional license.";
            }
            if (this._host.negVerdict == 50 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You don\'t get to choose how long a job lasts!";
               this._host.promoLineB = "The part requires that you stay for " + this._host.negOldContract + " weeks.";
            }
            if (this._host.negVerdict > 0 && this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.PushLuck(1);
            }
         }
         if (this._host.negStage == 5 && this._host.negVerdict <= 0)
         {
            if (this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.negVisitor;
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               if (this._host.charFed[this._host.gamChar] == this._host.fed)
               {
                  this._host.promoLineA = "Good, I\'m glad we could come to an agreement!";
                  this._host.promoLineB = "Let\'s make the next " + this._host.negContract + " weeks your best yet.";
               }
               else if (this._host.negTopic == 8)
               {
                  this._host.promoLineA = "I\'m glad we could come to an agreement! This thing";
                  this._host.promoLineB = "with " + this._host.charName[this._host.gamOpponent[this._host.gamDate - 1]] + " could be the making of you...";
                  this._host.BecomeEnemies(this._host.gamChar, this._host.gamOpponent[this._host.gamDate - 1], 0);
               }
               else
               {
                  this._host.promoLineA = "Great, welcome to " + this._host.fedName[this._host.fed] + "!";
                  this._host.promoLineB = "I\'m sure you\'ll be a valuable asset to the show.";
               }
               if (this._host.promoTim > 10 && this._host.promoReact < this._host.promoPage && this._host.negPayOff > 0)
               {
                  this._host.sCash.play();
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.negStage == 5 && this._host.negVerdict > 0)
         {
            if (this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.negVisitor;
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0 && this._host.charFed[this._host.gamChar] == this._host.fed)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Well, it seems " + this._host.fedName[this._host.fed] + " is no longer the place";
               this._host.promoLineB = "for you so we wish you luck finding employment elsewhere.";
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0 && this._host.charFed[this._host.gamChar] != this._host.fed)
            {
               if (this._host.negTopic == 9)
               {
                  this._host.MakeSpeech(4, 1, 1, 0);
                  this._host.promoLineA = "This has been a waste of time, " + this._host.charName[this._host.gamChar] + "!";
                  this._host.promoLineB = "It\'s the last time I try to do you a favour...";
                  if (this._host.promoReact < this._host.promoPage)
                  {
                     this._host.ResetRelationship(this._host.gamChar, this._host.pChar[4]);
                     this._host.promoReact = this._host.promoPage;
                  }
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = "Alright, this meeting isn\'t going anywhere.";
                  this._host.promoLineB = "Let\'s just forget about it for the time being.";
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = -1;
            }
         }
      }

      public function StatAverage(char:int, bias:int):int
      {
         var average:int = 0;
         average = 0;
         for (this._host.count = 1; this._host.count <= 6; ++this._host.count)
         {
            average += this._host.charStat[char][this._host.count];
            if (bias == this._host.count)
            {
               average += this._host.charStat[char][this._host.count] * 4;
            }
         }
         if (bias > 0)
         {
            average /= 9;
         }
         else
         {
            average /= 5;
         }
         return average;
      }

      public function PhysicalAverage(char:int):int
      {
         var average:int = 0;
         average = 0;
         for (this._host.count = 2; this._host.count <= 6; average += this._host.charStat[char][this._host.count], ++this._host.count)
         {
         }
         return average / 5;
      }

      public function CalculateWorth(char:int):int
      {
         var chunk:int = 0;
         var worth:int = 0;
         var champ:int = 0;
         chunk = this._host.StatAverage(char, 1) - 40;
         if (chunk < 15)
         {
            chunk = 15;
         }
         this._host.factor = chunk / 15;
         worth = chunk * chunk * this._host.factor;
         if (this._host.charFed[char] == 7)
         {
            worth /= 2;
         }
         if (this._host.charFed[char] == 8)
         {
            worth *= 1.5;
         }
         if (this._host.charInjured[char] > 0)
         {
            worth *= 0.75;
         }
         champ = this._host.TitleHolder(char);
         if (champ == 1)
         {
            worth *= 1.5;
         }
         if (champ == 2 || champ == 3)
         {
            worth *= 1.25;
         }
         if (char == this._host.fedBooker[this._host.charFed[char]])
         {
            worth *= 1.5;
         }
         worth = this._host.RoundOff(worth, 10);
         if (worth < 100)
         {
            worth = 100;
         }
         return worth;
      }

      public function ContractFilter(sum:int, contractLength:int, promotion:int):int
      {
         this._host.factor = 1;
         if (contractLength < 24)
         {
            this._host.factor = (24 - (24 - contractLength) / 3) / 24;
         }
         if (contractLength > 24)
         {
            this._host.factor = (24 + (contractLength - 24) / 4) / 24;
         }
         return Math.round(sum * this._host.factor);
      }

      public function ClauseEntitled(char:int, clause:int, promotion:int):int
      {
         var entitled:int = 0;
         entitled = 0;
         if (clause == 1)
         {
            if (this._host.charStat[char][1] >= this._host.fedPop[promotion])
            {
               entitled = 1;
            }
            if (this._host.fedPolicy[promotion] == 5)
            {
               entitled = 0;
            }
            if (this._host.fedPolicy[promotion] == 6)
            {
               entitled = 1;
            }
         }
         if (clause == 2)
         {
            if (this._host.charStat[char][1] >= this._host.fedPop[promotion])
            {
               entitled = 1;
            }
            if (this._host.fedPolicy[promotion] == 7)
            {
               entitled = 0;
            }
            if (this._host.fedPolicy[promotion] == 8)
            {
               entitled = 1;
            }
         }
         if (clause == 3)
         {
            if (this._host.charStat[char][1] >= this._host.fedPop[promotion])
            {
               entitled = 1;
            }
            if (this._host.fedPolicy[promotion] == 9)
            {
               entitled = 0;
            }
            if (this._host.fedPolicy[promotion] == 10)
            {
               entitled = 1;
            }
         }
         return entitled;
      }

      public function ClauseFilter(char:int, sum:int, clauseA:int, clauseB:int, clauseC:int, promotion:int):int
      {
         this._host.factor = 1;
         if (clauseA > 0)
         {
            if (this._host.ClauseEntitled(char, 1, promotion) == 0)
            {
               this._host.factor -= 0.2;
            }
            else
            {
               this._host.factor -= 0.1;
            }
         }
         if (clauseB > 0)
         {
            if (this._host.ClauseEntitled(char, 2, promotion) == 0)
            {
               this._host.factor -= 0.4;
            }
            else
            {
               this._host.factor -= 0.2;
            }
         }
         if (clauseC > 0)
         {
            if (this._host.ClauseEntitled(char, 3, promotion) == 0)
            {
               this._host.factor -= 0.1;
            }
            else
            {
               this._host.factor -= 0.05;
            }
         }
         return Math.round(sum * this._host.factor);
      }

      public function GetContractVerdict(char:int):void
      {
         var ignoreClauses:int = 0;
         this._host.negVerdict = 0;
         trace("negWorth=" + this._host.negWorth);
         this._host.negContractWorth = this._host.ContractFilter(this._host.negWorth, this._host.negContract, this._host.fed);
         trace("Contract Worth=" + this._host.negContractWorth);
         this._host.negClauseWorth = this._host.ClauseFilter(char, this._host.negContractWorth, this._host.negClause[1], this._host.negClause[2], this._host.negClause[3], this._host.fed);
         trace("Clause Worth=" + this._host.negClauseWorth);
         this._host.negPayment = this._host.negSalary * this._host.negContract + this._host.negPayOff;
         this._host.negOldPayment = this._host.negOldSalary * this._host.negOldContract + this._host.negOldPayOff;
         this._host.negMax = this._host.negClauseWorth * this._host.negContract;
         if (this._host.negPayment > this._host.negClauseWorth * this._host.negContract)
         {
            this._host.its = 0;
            do
            {
               this._host.randy = this._host.Rnd(1, 9);
               this._host.its += 1;
               if (this._host.negClause[1] < this._host.negOldClause[1] || this._host.negClause[2] < this._host.negOldClause[2] || this._host.negClause[3] < this._host.negOldClause[3] || this._host.negClause[1] + this._host.negClause[2] + this._host.negClause[3] == 0)
               {
                  if (this._host.randy == 1)
                  {
                     this._host.negVerdict = 19;
                  }
               }
               if (this._host.negOldClause[1] > 0 || this._host.negOldClause[2] > 0 || this._host.negOldClause[3] > 0)
               {
                  if (this._host.negClause[1] + this._host.negClause[2] + this._host.negClause[3] >= this._host.negOldClause[1] + this._host.negOldClause[2] + this._host.negOldClause[3])
                  {
                     if (this._host.randy == 2 && this._host.negSalary + this._host.negPayOff > this._host.negOldSalary + this._host.negOldPayOff)
                     {
                        this._host.negVerdict = 17;
                     }
                  }
                  if (this._host.negClause[1] + this._host.negClause[2] + this._host.negClause[3] > this._host.negOldClause[1] + this._host.negOldClause[2] + this._host.negOldClause[3])
                  {
                     if (this._host.randy == 3 && this._host.negSalary + this._host.negPayOff >= this._host.negOldSalary + this._host.negOldPayOff)
                     {
                        this._host.negVerdict = 18;
                     }
                  }
               }
               if (this._host.randy >= 4 && this._host.randy <= 5 && this._host.negClause[3] > this._host.negOldClause[3] && this._host.negClause[3] > this._host.ClauseEntitled(char, 3, this._host.fed))
               {
                  this._host.negVerdict = 15;
               }
               if (this._host.randy >= 6 && this._host.randy <= 7 && this._host.negClause[2] > this._host.negOldClause[2] && this._host.negClause[2] > this._host.ClauseEntitled(char, 2, this._host.fed))
               {
                  this._host.negVerdict = 13;
               }
               if (this._host.randy >= 8 && this._host.randy <= 9 && this._host.negClause[1] > this._host.negOldClause[1] && this._host.negClause[1] > this._host.ClauseEntitled(char, 1, this._host.fed))
               {
                  this._host.negVerdict = 11;
               }
            }
            while (this._host.negVerdict == 0 && this._host.its < 100);

         }
         ignoreClauses = 0;
         if (this._host.negPayOff != this._host.negOldPayOff || this._host.negSalary != this._host.negOldSalary || this._host.negContract != this._host.negOldContract)
         {
            this._host.randy = this._host.Rnd(0, 3);
            if (this._host.randy == 0 && this._host.negVerdict >= 11 && this._host.negVerdict <= 16)
            {
               ignoreClauses = 1;
            }
            if (this._host.randy <= 1 && this._host.negVerdict >= 17 && this._host.negVerdict <= 19)
            {
               ignoreClauses = 1;
            }
            if (this._host.negVerdict == 0)
            {
               ignoreClauses = 1;
            }
         }
         if (ignoreClauses == 1 && this._host.negPayment > this._host.negClauseWorth * this._host.negContract || this._host.negPayment > this._host.negContractWorth * this._host.negContract)
         {
            this._host.its = 0;
            do
            {
               this._host.randy = this._host.Rnd(1, 5);
               this._host.its += 1;
               if (this._host.randy == 1 && this._host.negSalary > this._host.negOldSalary && this._host.negPayOff <= this._host.negOldPayOff)
               {
                  this._host.negVerdict = 5;
               }
               if (this._host.randy == 2 && this._host.negPayOff > this._host.negOldPayOff && this._host.negSalary <= this._host.negOldSalary)
               {
                  this._host.negVerdict = 4;
               }
               if (this._host.randy == 3 && this._host.negPayOff > this._host.negOldPayOff && this._host.negSalary > this._host.negOldSalary)
               {
                  this._host.negVerdict = 3;
               }
               if (this._host.randy >= 4 && this._host.negContract < this._host.negOldContract && this._host.fedPolicy[this._host.fed] != 3)
               {
                  this._host.negVerdict = 7;
               }
               if (this._host.randy >= 4 && this._host.negContract > this._host.negOldContract && this._host.fedPolicy[this._host.fed] != 4)
               {
                  this._host.negVerdict = 6;
               }
               if (this._host.randy == 5 && this._host.charWorth[char] * this._host.negContract > this._host.negPayment)
               {
                  this._host.negVerdict = 20;
               }
               if (this._host.its >= 100)
               {
                  this._host.negVerdict = 0;
               }
            }
            while (this._host.its < 100 && (this._host.negVerdict < 3 || this._host.negVerdict > 7) && this._host.negVerdict != 20);

            if (this._host.negVerdict == 0)
            {
               this._host.negVerdict = 1;
            }
         }
         if (this._host.negPayOff > this._host.negMax / 2 && this._host.negPayOff > this._host.negOldPayOff && this._host.fedPolicy[this._host.fed] != 1)
         {
            this._host.negVerdict = 9;
         }
         if (this._host.negPayment > this._host.negMax * 2 && this._host.Rnd(0, 1) == 0)
         {
            this._host.negVerdict = 8;
         }
         if (this._host.negContract != this._host.negOldContract)
         {
            if (this._host.negContract <= 4 && this._host.negPayment > this._host.negMax / 2 && this._host.fedPolicy[this._host.fed] != 3 || this._host.negContract <= 1)
            {
               this._host.negVerdict = 2;
            }
         }
         if (this._host.fedPolicy[this._host.fed] == 1 && this._host.negSalary > 0)
         {
            this._host.negVerdict = 31;
         }
         if (this._host.fedPolicy[this._host.fed] == 2 && this._host.negPayOff > 0)
         {
            this._host.negVerdict = 32;
         }
         if (this._host.fedPolicy[this._host.fed] == 3 && this._host.negContract > 24 && this._host.negContract != this._host.negOldContract)
         {
            this._host.negVerdict = 33;
         }
         if (this._host.fedPolicy[this._host.fed] == 4 && this._host.negContract < 24 && this._host.negContract != this._host.negOldContract)
         {
            this._host.negVerdict = 34;
         }
         if (this._host.fedPolicy[this._host.fed] == 5 && this._host.negClause[1] > 0)
         {
            this._host.negVerdict = 35;
         }
         if (this._host.fedPolicy[this._host.fed] == 7 && this._host.negClause[2] > 0)
         {
            this._host.negVerdict = 37;
         }
         if (this._host.fedPolicy[this._host.fed] == 9 && this._host.negClause[3] > 0)
         {
            this._host.negVerdict = 39;
         }
         if (this._host.fed == 8 && this._host.negContract != this._host.negOldContract)
         {
            this._host.negVerdict = 50;
         }
         if (this._host.negChanged == 0)
         {
            this._host.negChances = 0;
         }
         if (this._host.negChances <= 1 && this._host.negVerdict > 0 && this._host.negPayment < this._host.negMax * 2)
         {
            if (this._host.Rnd(0, 2) == 0)
            {
               this._host.negVerdict = -1;
            }
         }
         if (this._host.gamPaid[1] == 0)
         {
            if (this._host.negClauseLimit[2] > 0 && this._host.negClause[2] > 0)
            {
               this._host.negVerdict = 44;
            }
            if (this._host.negClauseLimit[1] > 0 && this._host.negClause[1] > 0)
            {
               this._host.negVerdict = 43;
            }
            if (this._host.negClauseLimit[3] > 0 && this._host.negClause[3] > 0)
            {
               this._host.negVerdict = 45;
            }
            if (this._host.negContractLimit > 0 && this._host.negContract > this._host.negOldContract)
            {
               this._host.negVerdict = 42;
            }
            if (this._host.negPayOffLimit > 0 && this._host.negPayOff > 0)
            {
               this._host.negVerdict = 40;
            }
            if (this._host.negSalaryLimit > 0 && this._host.negSalary > 0)
            {
               this._host.negVerdict = 41;
            }
         }
      }

      public function PushLuck(decrement:int):void
      {
         if (decrement > 0)
         {
            this._host.negChances -= decrement;
         }
         else
         {
            this._host.negChances = 0;
         }
         if (this._host.negChances > 0)
         {
            this._host.NextStage(3);
         }
         else
         {
            this._host.NextStage(5);
         }
      }

      public function DealChanged():int
      {
         var changed:int = 0;
         changed = 0;
         if (this._host.negPayOff != this._host.negOldPayOff || this._host.negSalary != this._host.negOldSalary || this._host.negContract != this._host.negOldContract)
         {
            changed = 1;
         }
         for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
         {
            if (this._host.negClause[this._host.count] != this._host.negOldClause[this._host.count])
            {
               changed = 1;
            }
         }
         return changed;
      }

      public function GenerateContract(char:int):void
      {
         this._host.charContract[char] = this._host.Rnd(8, 48);
         if (this._host.charFed[char] > 0)
         {
            if (this._host.fedPolicy[this._host.charFed[char]] == 3)
            {
               this._host.charContract[char] = this._host.Rnd(4, 24);
            }
            if (this._host.fedPolicy[this._host.charFed[char]] == 4)
            {
               this._host.charContract[char] = this._host.Rnd(24, 48);
            }
         }
         this._host.charSalary[char] = this._host.CalculateWorth(char);
         this._host.charSalary[char] *= 0.5 + Math.random() / 2;
         for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
         {
            this._host.charClause[char][this._host.count] = this._host.Rnd(-2, 1);
            this._host.charClause[char][this._host.count] += this._host.Rnd(0, this._host.ClauseEntitled(char, this._host.count, this._host.charFed[char]));
            if (this._host.charClause[char][this._host.count] < 0)
            {
               this._host.charClause[char][this._host.count] = 0;
            }
         }
         if (this._host.charFed[char] > 0)
         {
            if (this._host.fedPolicy[this._host.charFed[char]] == 5)
            {
               this._host.charClause[char][1] = 0;
            }
            if (this._host.fedPolicy[this._host.charFed[char]] == 6)
            {
               this._host.charClause[char][1] = 1;
            }
            if (this._host.fedPolicy[this._host.charFed[char]] == 7)
            {
               this._host.charClause[char][2] = 0;
            }
            if (this._host.fedPolicy[this._host.charFed[char]] == 8)
            {
               this._host.charClause[char][2] = 1;
            }
            if (this._host.fedPolicy[this._host.charFed[char]] == 9)
            {
               this._host.charClause[char][3] = 0;
            }
            if (this._host.fedPolicy[this._host.charFed[char]] == 10)
            {
               this._host.charClause[char][3] = 1;
            }
         }
         this._host.charSalary[char] = this._host.ContractFilter(this._host.charSalary[char], this._host.charContract[char], this._host.charFed[char]);
         this._host.charSalary[char] = this._host.ClauseFilter(char, this._host.charSalary[char], this._host.charClause[char][1], this._host.charClause[char][2], this._host.charClause[char][3], this._host.charFed[char]);
         this._host.charSalary[char] = this._host.RoundOff(this._host.charSalary[char], 100);
         if (this._host.charFed[char] > 0)
         {
            if (this._host.fedPolicy[this._host.charFed[char]] == 1)
            {
               this._host.charSalary[char] = 0;
            }
         }
         if (this._host.charFed[char] >= 7 && this._host.charFed[char] <= 8)
         {
            if (char != this._host.fedBooker[this._host.charFed[char]])
            {
               this._host.charContract[char] = 0;
               if (this._host.charFed[char] == 7)
               {
                  this._host.charSalary[char] = 0;
                  this._host.charClause[char][1] = 1;
                  this._host.charClause[char][2] = 0;
                  this._host.charClause[char][3] = 0;
               }
            }
         }
         if (this._host.gamMode == 2 && char == this._host.gamChar)
         {
            this._host.charContract[char] = 0;
            this._host.charSalary[char] = 0;
            this._host.charClause[char][1] = 1;
            this._host.charClause[char][2] = 0;
            this._host.charClause[char][3] = 0;
         }
      }

      public function FindContractMeetings():void
      {
         this._host.negChar = 0;
         this._host.negTopic = 0;
         this._host.negSetting = 1;
         this._host.negView = 0;
         this._host.fed = this._host.charFed[this._host.gamChar];
         this._host.no_renewals = 0;
         if (this._host.fed != 7 && this._host.fed != 8)
         {
            for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; ++this._host.count)
            {
               this._host.char = this._host.fedRoster[this._host.fed][this._host.count];
               if (this._host.charContract[this._host.char] <= 0 && this._host.char != this._host.gamChar && this._host.char != this._host.gamWrestler)
               {
                  if (this._host.Rnd(0, this._host.no_renewals) == 0)
                  {
                     this._host.no_renewals += 1;
                     this._host.negRenewChar[this._host.no_renewals] = this._host.char;
                     this._host.negRenewTopic[this._host.no_renewals] = 1;
                  }
               }
            }
         }
         this._host.negChar = this._host.Rnd(1, this._host.no_chars * 5);
         if (this._host.negChar <= this._host.no_chars)
         {
            if (this._host.charFed[this._host.negChar] > 0 && this._host.charFed[this._host.negChar] != this._host.charFed[this._host.gamChar] && this._host.negChar != this._host.fedBooker[this._host.charFed[this._host.negChar]] && this._host.negChar != this._host.fedOwner[this._host.charFed[this._host.gamChar]])
            {
               if (this._host.gamChar != this._host.charRelationship[this._host.negChar][6] && this._host.negChar != this._host.charRelationship[this._host.gamChar][6])
               {
                  if (this._host.charFed[this._host.negChar] == 7 || this._host.charContract[this._host.negChar] <= 1 || this._host.Rnd(0, 1) == 0)
                  {
                     this._host.no_renewals += 1;
                     this._host.negRenewChar[this._host.no_renewals] = this._host.negChar;
                     this._host.negRenewTopic[this._host.no_renewals] = 4;
                  }
               }
            }
         }
         this._host.negChar = this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])];
         this._host.v = this._host.charRelationship[this._host.negChar][5];
         if (this._host.negChar != this._host.gamChar && this._host.v > 0 && this._host.charFed[this._host.v] > 0 && this._host.charFed[this._host.v] != this._host.charFed[this._host.gamChar] && this._host.v != this._host.gamChar && this._host.v != this._host.fedBooker[this._host.charFed[this._host.v]] && this._host.v != this._host.fedOwner[this._host.charFed[this._host.gamChar]])
         {
            this._host.chance = this._host.charContract[this._host.v] / 4;
            if (this._host.Rnd(0, this._host.chance) == 0)
            {
               this._host.no_renewals += 1;
               this._host.negRenewChar[this._host.no_renewals] = this._host.v;
               this._host.negRenewTopic[this._host.no_renewals] = 5;
            }
         }
         if (this._host.no_renewals > 0)
         {
            this._host.negChar = this._host.negRenewChar[1];
            this._host.negRenewChar[1] = 0;
            this._host.negTopic = this._host.negRenewTopic[1];
            this._host.screen = 71;
         }
         else
         {
            this._host.gamMeetings += 1;
            this._host.FindMeetings();
         }
      }

      public function BookingContractContext():void
      {
         this._host.fed = this._host.charFed[this._host.gamChar];
         if (this._host.negTopic == 0)
         {
            if (this._host.charFed[this._host.negChar] == this._host.fed)
            {
               this._host.negTopic = 1;
            }
            else
            {
               this._host.negTopic = 2;
               if (this._host.charContract[this._host.negChar] > 2 && this._host.negChar != this._host.fedBooker[this._host.charFed[this._host.negChar]])
               {
                  this._host.negTopic = 3;
               }
            }
         }
      }

      public function PrepareBookingContract():void
      {
         this._host.negBuyOut = 0;
         if (this._host.charContract[this._host.negChar] > 2 && this._host.charFed[this._host.negChar] != this._host.fed && this._host.negTopic != 4 && this._host.negTopic != 5)
         {
            if (this._host.charSalary[this._host.negChar] > 0)
            {
               this._host.negBuyOut = this._host.charContract[this._host.negChar] * this._host.charSalary[this._host.negChar];
            }
            else
            {
               this._host.negBuyOut = this._host.charContract[this._host.negChar] * this._host.charWorth[this._host.negChar];
            }
         }
         this._host.negPayOff = this._host.negBuyOut;
         this._host.negArriveDelay = this._host.Rnd(-1, 2);
         if (this._host.negArriveDelay < 0)
         {
            this._host.negArriveDelay = 0;
         }
         if (this._host.negArriveDelay > 1)
         {
            this._host.negArriveDelay -= this._host.Rnd(0, 1);
         }
         if (this._host.negTopic != 4 && this._host.negTopic != 5)
         {
            if (this._host.charContract[this._host.negChar] <= 2 && this._host.negArriveDelay < this._host.charContract[this._host.negChar])
            {
               this._host.negArriveDelay = this._host.charContract[this._host.negChar];
            }
         }
         if (this._host.negArriveDelay < this._host.charInjuryTime[this._host.negChar])
         {
            this._host.negArriveDelay = this._host.charInjuryTime[this._host.negChar];
         }
         if (this._host.negArriveDelay < this._host.charVacant[this._host.negChar])
         {
            this._host.negArriveDelay = this._host.charVacant[this._host.negChar];
         }
         if (this._host.negArriveDelay > 2)
         {
            this._host.negArriveDelay = 2;
         }
         this._host.negWorth = this._host.CalculateWorth(this._host.negChar);
         if (this._host.negTopic == 4 || this._host.negTopic == 5)
         {
            this._host.negWorth /= 2;
         }
         this._host.negWorth *= 0.5 + Math.random() / 2;
         this._host.negSalary = this._host.charSalary[this._host.negChar];
         if (this._host.negTopic == 4 || this._host.negTopic == 5)
         {
            this._host.negSalary = 0;
         }
         this._host.negContract = this._host.Rnd(8, 48);
         if (this._host.charFed[this._host.negChar] == 8)
         {
            this._host.negContract /= 2;
         }
         for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
         {
            this._host.negClause[this._host.count] = this._host.charClause[this._host.negChar][this._host.count];
            if (this._host.charFed[this._host.negChar] == 7 || this._host.negTopic == 4 || this._host.negTopic == 5)
            {
               this._host.negClause[this._host.count] = 0;
            }
            this._host.negClausePrefer[this._host.count] = this._host.Rnd(-2, 1);
            if (this._host.charFed[this._host.negChar] != 7 && this._host.charFed[this._host.negChar] != 8)
            {
               this._host.negClausePrefer[this._host.count] += this._host.Rnd(0, this._host.charClause[this._host.negChar][this._host.count]);
            }
            if (this._host.negClausePrefer[this._host.count] < 0)
            {
               this._host.negClausePrefer[this._host.count] = 0;
            }
            if (this._host.negClausePrefer[this._host.count] > 1)
            {
               this._host.negClausePrefer[this._host.count] = 1;
            }
         }
         this._host.negPayOffPrefer = 0;
         this._host.randy = this._host.Rnd(-3, 1);
         if (this._host.randy == 0)
         {
            this._host.negPayOffPrefer = -1;
         }
         if (this._host.randy == 1)
         {
            this._host.negPayOffPrefer = 0.25 * this._host.Rnd(1, 4);
         }
         if (this._host.gamBank < this._host.negWorth * this._host.negContract * this._host.negPayOffPrefer)
         {
            this._host.negPayOffPrefer = 0;
         }
         this._host.negOldPayOff = this._host.negPayOff;
         this._host.negOldSalary = this._host.negSalary;
         this._host.negOldContract = this._host.negContract;
         for (this._host.count = 1; this._host.count <= 3; this._host.negOldClause[this._host.count] = this._host.negClause[this._host.count], ++this._host.count)
         {
         }
         this._host.negStage = 0;
         this._host.negVerdict = 0;
         this._host.negChangeTim = 0;
         this._host.negSignTim = 0;
         this._host.negChances = this._host.Rnd(0, 10);
      }

      public function BookingContractScripts():void
      {
         var champ:int = 0;
         if (this._host.negStage == 0)
         {
            if (this._host.negTopic == 1)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 3, 0);
                  this._host.promoLineA = "Listen, " + this._host.charName[this._host.negChar] + ", your contract with us has";
                  this._host.promoLineB = "expired so we need to talk about your future...";
               }
               if (this._host.promoPage == 2 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 2, 0);
                  this._host.promoLineA = "If you were to stay at " + this._host.fedName[this._host.fed];
                  this._host.promoLineB = "it would have to be under these conditions:";
               }
               if (this._host.promoPage > 2 && this._host.promoTim > 0)
               {
                  this._host.NextStage(3);
               }
            }
            if (this._host.negTopic == 2)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 3, 0);
                  if (this._host.charOldFed[this._host.negChar] == this._host.fed)
                  {
                     this._host.promoLineA = "Hello again, " + this._host.charName[this._host.negChar] + ". We invited you here";
                     this._host.promoLineB = "today to discuss coming back to " + this._host.fedName[this._host.fed] + "?";
                  }
                  else
                  {
                     this._host.promoLineA = "Nice to meet you, " + this._host.charName[this._host.negChar] + ". We invited you here";
                     this._host.promoLineB = "today to discuss working for " + this._host.fedName[this._host.fed] + "?";
                  }
               }
               if (this._host.promoPage == 2 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 3, 0);
                  this._host.promoLineA = "We feel you\'d make a great addition to the roster";
                  this._host.promoLineB = "and we\'re prepared to make it happen with this deal:";
               }
               if (this._host.promoPage > 2 && this._host.promoTim > 0)
               {
                  this._host.NextStage(3);
               }
            }
            if (this._host.negTopic == 3)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 3, 0);
                  if (this._host.charOldFed[this._host.negChar] == this._host.fed)
                  {
                     this._host.promoLineA = "Hello again, " + this._host.charName[this._host.negChar] + ". We invited you here";
                     this._host.promoLineB = "today to discuss coming back to " + this._host.fedName[this._host.fed] + "?";
                  }
                  else
                  {
                     this._host.promoLineA = "Nice to meet you, " + this._host.charName[this._host.negChar] + ". We invited you here";
                     this._host.promoLineB = "today to discuss working for " + this._host.fedName[this._host.fed] + "?";
                  }
               }
               if (this._host.promoPage == 2 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 1, 0);
                  this._host.promoLineA = this._host.charName[this._host.negChar] + " still has " + this._host.charContract[this._host.negChar] + " weeks left at";
                  this._host.promoLineB = this._host.fedName[this._host.charFed[this._host.negChar]] + " at $" + this._host.DisplayFigure(this._host.charSalary[this._host.negChar]) + " per week!";
               }
               if (this._host.promoPage == 3 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 1, 0);
                  this._host.g = this._host.charGender[this._host.negChar];
                  this._host.promoLineA = "It\'ll cost at least $" + this._host.DisplayFigure(this._host.negBuyOut) + " to buy " + this._host.Him[this._host.g].toLowerCase();
                  this._host.promoLineB = "out of that contract, " + this._host.charName[this._host.gamChar] + "...";
               }
               if (this._host.promoPage == 4 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor + 2, 2, 0);
                  this._host.promoLineA = "Alright, " + this._host.charName[this._host.pChar[this._host.negVisitor + 2]] + ", I understand the situation!";
                  this._host.promoLineB = "With that in mind, we\'re prepared to offer this deal:";
               }
               if (this._host.promoPage > 4 && this._host.promoTim > 0)
               {
                  this._host.NextStage(3);
               }
            }
            if (this._host.negTopic == 4)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = "Hey, " + this._host.charName[this._host.gamChar] + ", I\'m a huge fan of what you\'re doing";
                  this._host.promoLineB = "at " + this._host.fedName[this._host.fed] + " and I\'d love to be a part of it!";
               }
               if (this._host.promoPage == 2 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
                  this._host.promoLineA = "What would you be prepared to offer me";
                  this._host.promoLineB = "if I came here from " + this._host.fedName[this._host.charFed[this._host.negChar]] + "?";
               }
               if (this._host.promoPage > 2 && this._host.promoTim > 0)
               {
                  this._host.NextStage(3);
               }
            }
            if (this._host.negTopic == 5)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 3, 0);
                  this._host.g = this._host.charGender[this._host.negChar];
                  this._host.promoLineA = this._host.charName[this._host.negChar] + " is a friend of mine and I\'ve convinced";
                  this._host.promoLineB = this._host.Him[this._host.g].toLowerCase() + " to consider joining us at " + this._host.fedName[this._host.fed] + "!";
               }
               if (this._host.promoPage == 2 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor + 2, this._host.matchPlayer, 2, 0);
                  this._host.promoLineA = "What deal could you offer " + this._host.charName[this._host.negChar];
                  this._host.promoLineB = "if " + this._host.He[this._host.g].toLowerCase() + " came here from " + this._host.fedName[this._host.charFed[this._host.negChar]] + "?";
               }
               if (this._host.promoPage > 2 && this._host.promoTim > 0)
               {
                  this._host.NextStage(3);
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               if (this._host.gamNegotiated[this._host.negChar] > 0)
               {
                  this._host.NextStage(2);
                  this._host.negVerdict = 1;
               }
            }
         }
         if (this._host.negStage == 2)
         {
            if (this._host.negVerdict == 0)
            {
               if (this._host.promoPage == 1 && this._host.promoTim > 0)
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  this._host.promoLineA = "OK, I\'m happy to sign up for that deal!";
                  this._host.promoColourA = 43520;
                  if (this._host.fed == this._host.charFed[this._host.negChar])
                  {
                     this._host.promoLineB = "Just confirm the details and it\'s done.";
                     this._host.promoColourB = 43520;
                  }
                  else
                  {
                     if (this._host.negArriveDelay == 0)
                     {
                        this._host.promoLineB = "I\'m available to start right away.";
                        this._host.promoColourB = 43520;
                     }
                     if (this._host.negArriveDelay == 1)
                     {
                        this._host.promoLineB = "I\'ll be available to start next week?";
                        this._host.promoColourB = 43520;
                     }
                     if (this._host.negArriveDelay == 2)
                     {
                        this._host.promoLineB = "But I won\'t be available for a couple of weeks?";
                        this._host.promoColourB = 43520;
                     }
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
                  this._host.promoLineA = "Alright, if that\'s as good as it\'s going";
                  this._host.promoColourA = 43520;
                  this._host.promoLineB = "to get then I suppose it will have to do.";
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
               this._host.promoLineA = "We\'ve already talked about this enough for one day!";
               this._host.promoLineB = "Come back when you\'ve given it some more thought.";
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
               this._host.promoLineA = "In case you haven\'t noticed, I\'m dead! This";
               this._host.promoLineB = "entire conversation is in your imagination.";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 4 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but I wouldn\'t work for an asshole";
               this._host.promoLineB = "like you for all the money in the world!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 5 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You don\'t have $" + this._host.DisplayFigure(this._host.negPayOff) + " to pay me!";
               this._host.promoLineB = "Don\'t make promises you can\'t keep.";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 6 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "I\'m already the owner of " + this._host.fedName[this._host.fed] + "!";
               this._host.promoLineB = "I suggest you start paying more attention...";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 10 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "That doesn\'t even cover the $" + this._host.DisplayFigure(this._host.negBuyOut);
               this._host.promoLineB = "that you need to buy out my existing contract!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 11 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Even a " + this._host.negContract + "-week contract is worth more than that!";
               this._host.promoLineB = "My time is more valuable than you seem to think.";
            }
            if (this._host.negVerdict == 12 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "If you want me to commit to " + this._host.negContract + " weeks then you";
               this._host.promoLineB = "need to pay me what my future self would earn!";
            }
            if (this._host.negVerdict == 13 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Don\'t try to hypnotize me with $" + this._host.DisplayFigure(this._host.negPayOff - this._host.negBuyOut) + " in cash!";
               this._host.promoLineB = "That works out at about $" + this._host.DisplayFigure(int(this._host.negPayOff / this._host.negContract)) + " per week.";
            }
            if (this._host.negVerdict == 14 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "If that\'s all I\'m worth to " + this._host.fedName[this._host.fed];
               this._host.promoLineB = "why are we even having this conversation?";
            }
            if (this._host.negVerdict == 15 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "We both know I\'m worth more than $" + this._host.DisplayFigure(this._host.negSalary) + " per week!";
               this._host.promoLineB = "I suggest you come up with a more reasonable figure.";
            }
            if (this._host.negVerdict == 16 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "No, I\'m not signing off on that contract.";
               this._host.promoLineB = "It\'s weighed too heavily in your favour.";
            }
            if (this._host.negVerdict == 17 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "$" + this._host.DisplayFigure(this._host.negBuyOut) + " of that is for " + this._host.fedName[this._host.charFed[this._host.negChar]] + "!";
               this._host.promoLineB = "I\'m only interested in what I will be earning.";
            }
            if (this._host.negVerdict == 18 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "I\'d rather not receive any money upfront.";
               this._host.promoLineB = "Let\'s just plough that into a decent weekly wage.";
            }
            if (this._host.negVerdict == 19 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "I\'d prefer to receive " + int(this._host.negPayOffPrefer * 100) + "% of my payment upfront?";
               this._host.promoLineB = "I don\'t want to chase you up for money each week!";
            }
            if (this._host.negVerdict == 20 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "What\'s the point in signing up for just " + this._host.negContract + " weeks?!";
               this._host.promoLineB = "We wouldn\'t have time to get anything done.";
            }
            if (this._host.negVerdict == 21 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "How am I supposed to live on $" + this._host.DisplayFigure(this._host.negSalary) + " per week?!";
               this._host.promoLineB = "That wouldn\'t even cover my expenses.";
            }
            if (this._host.negVerdict == 22 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "How dare you offer me such a pathetic contract?!";
               this._host.promoLineB = "You\'re obviously not taking this very seriously.";
            }
            if (this._host.negVerdict == 23 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "You expect me to work for you for FREE?!";
               this._host.promoLineB = "I\'m not a slave and you\'re not my master.";
            }
            if (this._host.negVerdict == 24 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "I\'m earning more than that already!";
               if (this._host.fed == this._host.charFed[this._host.negChar])
               {
                  this._host.promoLineB = "Why should I tolerate a pay-cut?";
               }
               if (this._host.fed != this._host.charFed[this._host.negChar])
               {
                  this._host.promoLineB = "I\'d need an incentive to switch sides.";
               }
            }
            if (this._host.negVerdict == 25 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but I can\'t give you " + this._host.negContract + " weeks!";
               this._host.promoLineB = "There\'s more to my life than wrestling.";
            }
            if (this._host.negVerdict == 26 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "There was a time when I would accept a deal";
               this._host.promoLineB = "like that - but those days are behind me now!";
            }
            if (this._host.negVerdict == 27 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "It seems you don\'t value the gold";
               this._host.promoLineB = "I\'m holding very much?";
            }
            if (this._host.negVerdict == 28 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "It would take more than $" + this._host.DisplayFigure(this._host.negPayOff - this._host.negBuyOut);
               this._host.promoLineB = "to make me sign that contract!";
            }
            if (this._host.negVerdict == 29 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "If you want that kind of commitment from me";
               this._host.promoLineB = "then I need more of a commitment from YOU.";
            }
            if (this._host.negVerdict == 31 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "It\'s important that I have creative control.";
               this._host.promoLineB = "Only I know what is best for my career.";
            }
            if (this._host.negVerdict == 32 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "It\'s important that I get paid no matter what.";
               this._host.promoLineB = "Otherwise you won\'t use me properly.";
            }
            if (this._host.negVerdict == 33 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "It\'s important that I have health cover.";
               this._host.promoLineB = "You\'re asking me to put my life on the line!";
            }
            if (this._host.negVerdict == 34 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "I\'m entitled to creative control, so you\'d";
               this._host.promoLineB = "have to compensate me for sacrificing it!";
            }
            if (this._host.negVerdict == 35 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "If you don\'t want to pay me when I\'m not used,";
               this._host.promoLineB = "then you better pay me better when I AM used!";
            }
            if (this._host.negVerdict == 36 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "I\'m entitled to health cover, so you\'d";
               this._host.promoLineB = "have to compensate me for sacrificing it!";
            }
            if (this._host.negVerdict == 37 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "If you\'re not prepared to give me any benefits";
               this._host.promoLineB = "then you better give me a more generous salary!";
            }
            if (this._host.negVerdict == 41 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but I\'m a " + this._host.fedName[this._host.charFed[this._host.negChar]] + " champion";
               this._host.promoLineB = "and I take that responsibility seriously.";
            }
            if (this._host.negVerdict == 42 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but I\'ve got a lot of friends here";
               this._host.promoLineB = "and I would hate to leave them behind!";
            }
            if (this._host.negVerdict == 43 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.fed == this._host.charFed[this._host.negChar])
               {
                  this._host.promoLineA = "Sorry, but I can\'t stay in the same company";
                  this._host.promoLineB = "as an asshole like " + this._host.charName[this._host.charRelationship[this._host.negChar][6]] + " any longer!";
               }
               else
               {
                  this._host.promoLineA = "Sorry, but I could never work in the same";
                  this._host.promoLineB = "company as an asshole like " + this._host.charName[this._host.charRelationship[this._host.negChar][6]] + "!";
               }
            }
            if (this._host.negVerdict == 44 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but I haven\'t enjoyed working for you!";
               this._host.promoLineB = "It would take a lot to convince me to stay.";
            }
            if (this._host.negVerdict == 45 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Why should I leave a superior brand like";
               this._host.promoLineB = this._host.fedName[this._host.charFed[this._host.negChar]] + " to slum it at " + this._host.fedName[this._host.fed] + "?!";
            }
            if (this._host.negVerdict == 46 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "Sorry, but I\'m too big a star for " + this._host.fedName[this._host.fed] + "!";
               this._host.promoLineB = "I have nothing to gain and everything to lose.";
            }
            if (this._host.negVerdict == 47 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charContract[this._host.negChar] > 0)
               {
                  this._host.promoLineA = "I don\'t know - it didn\'t work out too well the";
                  this._host.promoLineB = "last time I worked for " + this._host.fedName[this._host.fed] + "!";
               }
               else
               {
                  this._host.promoLineA = "I used to work for " + this._host.fedName[this._host.fed] + "!";
                  this._host.promoLineB = "I knew you\'d come crawling back eventually...";
                  this._host.negChances = 0;
               }
            }
            if (this._host.negVerdict == 48 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "I don\'t know about another " + this._host.negContract + " weeks. I\'ve got";
               this._host.promoLineB = "a lot of other projects that need my attention!";
            }
            if (this._host.negVerdict == 100 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.promoLineA = "That is a tempting offer, but I can\'t work for a";
               this._host.promoLineB = "booker who doesn\'t even have a professional license!";
               this._host.negChances = 0;
            }
            if (this._host.negVerdict == 1 || this._host.negVerdict == 3 || this._host.negVerdict == 4 || this._host.negVerdict == 6)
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
               if (this._host.charFed[this._host.negChar] == this._host.fed)
               {
                  this._host.promoLineA = "Good, I\'m glad we could come to an agreement!";
                  this._host.promoLineB = "I look forward to the next " + this._host.negContract + " weeks.";
               }
               else
               {
                  this._host.promoLineA = "Great, I\'m glad we could come to an agreement.";
                  this._host.promoLineB = "I can\'t wait to debut for " + this._host.fedName[this._host.fed] + "!";
                  if (this._host.charOldFed[this._host.negChar] == this._host.fed)
                  {
                     this._host.promoLineB = "I can\'t wait to catch up with everybody again!";
                  }
                  if (this._host.charRelationship[this._host.negChar][5] > 0 && this._host.charFed[this._host.charRelationship[this._host.negChar][5]] == this._host.fed)
                  {
                     this._host.promoLineB = "I can\'t wait to catch up with " + this._host.charName[this._host.charRelationship[this._host.negChar][5]] + "!";
                  }
                  if (this._host.negTopic == 5)
                  {
                     this._host.promoLineB = "Thanks for arranging this, " + this._host.charName[this._host.pChar[this._host.negVisitor + 2]] + "!";
                  }
               }
               if (this._host.promoTim > 10 && this._host.promoReact < this._host.promoPage && this._host.negPayOff > 0)
               {
                  this._host.sCash.play();
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.negStage == 5 && this._host.negVerdict > 0)
         {
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charFed[this._host.negChar] == this._host.fed)
               {
                  this._host.promoLineA = "Well, we\'re obviously not on the same page anymore";
                  this._host.promoLineB = "so I think it\'s best if we go our separate ways.";
                  champ = this._host.TitleHolder(this._host.negChar);
                  if (champ >= 1 && champ <= 2)
                  {
                     this._host.promoLineA = "Well, it looks like you\'ll have to find a new " + this._host.fedBeltName[this._host.fed][champ];
                     this._host.promoLineB = "Champion because you obviously don\'t value this one!";
                  }
                  if (champ == 3)
                  {
                     this._host.promoLineA = "Well, it looks like you\'ll have to find a new Tag";
                     this._host.promoLineB = "Champion because you obviously don\'t value this one!";
                  }
               }
               else
               {
                  this._host.promoLineA = "Alright, this meeting isn\'t going anywhere.";
                  this._host.promoLineB = "Let\'s just forget about it for the time being.";
                  if (this._host.negTopic == 5)
                  {
                     this._host.promoLineB = "I told " + this._host.charName[this._host.pChar[this._host.negVisitor + 2]] + " it would be a waste of time!";
                  }
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = -1;
            }
         }
      }

      public function SaleMeeting():void
      {
         if (this._host.matchPromo == 1000)
         {
            this._host.g = this._host.charGender[this._host.negVariable];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.gamChar] + ", we\'re interested in bringing";
               this._host.promoLineB = this._host.charName[this._host.negVariable] + " to " + this._host.fedName[this._host.charFed[this._host.negChar]] + ".";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.negPayOff = this._host.charWorth[this._host.negVariable] * this._host.charContract[this._host.negVariable];
                  if (this._host.charContract[this._host.negVariable] == 0)
                  {
                     this._host.negPayOff = this._host.charWorth[this._host.negVariable] * 10;
                  }
                  this._host.negPayOff *= 0.5 + Math.random() / 2;
                  this._host.negPayOff = this._host.RoundOff(this._host.negPayOff, 100);
                  this._host.negChances = this._host.Rnd(-1, 4);
                  this._host.negPitch = this._host.Rnd(1, 3);
                  if (this._host.negChances <= 0)
                  {
                     this._host.negPitch = this._host.Rnd(1, 2);
                  }
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "I know " + this._host.He[this._host.g].toLowerCase() + "\'s still under contract for another " + this._host.charContract[this._host.negVariable] + " weeks,";
               this._host.promoLineB = "but would you be willing to release " + this._host.Him[this._host.g].toLowerCase() + " for $" + this._host.DisplayFigure(this._host.negPayOff) + "?";
               if (this._host.charFed[this._host.negVariable] == 7)
               {
                  this._host.promoLineA = "We appreciate everything you\'ve done to get " + this._host.Him[this._host.g].toLowerCase() + " to this point,";
                  this._host.promoLineB = "and would be willing take " + this._host.Him[this._host.g].toLowerCase() + " off your hands for $" + this._host.DisplayFigure(this._host.negPayOff) + "?";
               }
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "Accept $" + this._host.DisplayFigure(this._host.negPayOff) + " for " + this._host.charName[this._host.negVariable] + ".";
            this._host.optionB = "No, " + this._host.charName[this._host.negVariable] + " isn\'t for sale!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Good, I\'m glad we could come to an agreement!";
               this._host.promoLineB = this._host.charName[this._host.negVariable] + " will fit in at " + this._host.fedName[this._host.charFed[this._host.negChar]] + ".";
               if (this._host.promoTim > 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.sCash.play();
                  this._host.gamBank += this._host.negPayOff;
                  this._host.MoveChar(this._host.negVariable, this._host.charFed[this._host.negChar]);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.negChances > 0)
               {
                  if (this._host.promoReact < this._host.promoPage)
                  {
                     this._host.negPayOff *= 1.1 + Math.random() / 2;
                     this._host.negPayOff = this._host.RoundOff(this._host.negPayOff, 100);
                     this._host.promoReact = this._host.promoPage;
                  }
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
                  if (this._host.negPitch == 1)
                  {
                     this._host.promoLineA = "Well, what would you say to...";
                  }
                  if (this._host.negPitch == 2)
                  {
                     this._host.promoLineA = "I suppose we could stretch to...";
                  }
                  if (this._host.negPitch == 3)
                  {
                     this._host.promoLineA = "In that case, perhaps we could offer you...";
                  }
                  this._host.promoTim += 1;
                  if (this._host.promoTim > 30)
                  {
                     this._host.promoLineB = "$" + this._host.DisplayFigure(this._host.negPayOff) + " for " + this._host.charName[this._host.negVariable] + "?";
                  }
                  else
                  {
                     this._host.promoLineB = " ";
                  }
               }
               else
               {
                  this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
                  if (this._host.negPitch == 1)
                  {
                     this._host.promoLineA = "Alright, you obviously can\'t be reasoned with!";
                     this._host.promoLineB = "We\'ll just have to wait until " + this._host.His[this._host.g].toLowerCase() + " contract expires...";
                     if (this._host.charFed[this._host.negVariable] == 7)
                     {
                        this._host.promoLineB = "Maybe we\'ll just cut you out of the loop next time...";
                     }
                  }
                  if (this._host.negPitch == 2)
                  {
                     this._host.promoLineA = "Fine, we didn\'t want " + this._host.Him[this._host.g].toLowerCase() + " that much anyway!";
                     this._host.promoLineB = "Keep burying " + this._host.Him[this._host.g].toLowerCase() + " here for as long as you want.";
                  }
                  if (this._host.negPitch == 3)
                  {
                     this._host.promoLineA = "Alright, we\'re going round in circles here!";
                     this._host.promoLineB = "Let\'s just forget about it for the time being.";
                  }
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               if (this._host.negVerdict <= 0 && this._host.negChances > 0)
               {
                  --this._host.negChances;
                  this._host.negPitch = this._host.Rnd(1, 3);
                  this._host.NextStage(1);
                  this._host.negVerdict = 0;
               }
               else
               {
                  this._host.go = 1;
               }
            }
         }
         if (this._host.matchPromo == 1001)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 2, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.negChar] + ", I\'m not sure things are working";
               this._host.promoLineB = "out so how would you feel if we terminated our agreement?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               if (this._host.charContract[this._host.negChar] > 1)
               {
                  this._host.stringer = this._host.charContract[this._host.negChar] + " weeks";
               }
               else
               {
                  this._host.stringer = "a week";
               }
               this._host.promoLineA = "I still have " + this._host.stringer + " left on my contract, so";
               this._host.promoLineB = "you\'d have to offer me $" + this._host.DisplayFigure(this._host.negPayOff) + " in compensation!";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, pay $" + this._host.DisplayFigure(this._host.negPayOff) + " in compensation.";
            this._host.optionB = "No, I think we will hang onto you after all!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Well, the only person losing out here is YOU!";
               this._host.promoLineB = "I\'ll never work for your indecisive ass again...";
               if (this._host.promoReact == 0)
               {
                  this._host.sCash.play();
                  this._host.gamBank -= this._host.negPayOff;
                  this._host.MoveChar(this._host.negChar, 7);
                  this._host.BecomeEnemies(this._host.negChar, this._host.gamChar, 1);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Then why are we having this conversation at all? Your";
               this._host.promoLineB = "management style doesn\'t exactly inspire confidence!";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.negChar][7] = this._host.charStat[this._host.negChar][7] - 1;
                  this._host.charStat[this._host.negChar][8] = this._host.charStat[this._host.negChar][8] - 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
         if (this._host.matchPromo == 1002)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 1, 0);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.negChar] + ", I\'m not sure you\'re cut out";
               this._host.promoLineB = "for this business so I think it\'s about time you moved on?";
            }
            if (this._host.negStage == 0 && this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "But if you give up on me I have nowhere else to go!";
               this._host.promoLineB = "Are you sure you can\'t give me a few more weeks?";
            }
            if (this._host.negStage == 0 && this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.NextStage(1);
            }
            this._host.optionA = "OK, let\'s see how the next few weeks pan out.";
            this._host.optionB = "No, I never want to see you in a ring again!";
            if (this._host.negStage == 2 && this._host.negVerdict > 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 3, 0);
               this._host.promoLineA = "Thanks for giving me another chance, " + this._host.charName[this._host.gamChar] + "!";
               this._host.promoLineB = "I won\'t make you regret this decision...";
               if (this._host.promoReact == 0)
               {
                  this._host.charStat[this._host.negChar][7] += 1;
                  this._host.charStat[this._host.negChar][8] += 1;
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.negVerdict < 0 && this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.negVisitor, this._host.matchPlayer, 1, 0);
               this._host.promoLineA = "Well I suppose it\'s better to get out now than";
               this._host.promoLineB = "to end up a broken down has-been like YOU!";
               if (this._host.promoReact == 0)
               {
                  this._host.MoveChar(this._host.negChar, 0);
                  this._host.promoReact = 1;
               }
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.go = 1;
            }
         }
      }

      public function GetBookingContractVerdict(char:int):void
      {
         var ignoreClauses:int = 0;
         var complaint:int = 0;
         this._host.negVerdict = 0;
         trace("negWorth=" + this._host.negWorth);
         this._host.negContractWorth = this._host.ContractFilter(this._host.negWorth, this._host.negContract, this._host.fed);
         trace("Contract Worth=" + this._host.negContractWorth);
         this._host.negClauseWorth = this._host.ClauseFilter(char, this._host.negContractWorth, this._host.negClause[1], this._host.negClause[2], this._host.negClause[3], this._host.fed);
         trace("Clause Worth=" + this._host.negClauseWorth);
         this._host.negPayment = this._host.negSalary * this._host.negContract + (this._host.negPayOff - this._host.negBuyOut);
         this._host.negOldPayment = this._host.negOldSalary * this._host.negOldContract + this._host.negOldPayOff;
         this._host.negMax = this._host.negClauseWorth * this._host.negContract;
         if (this._host.gamPaid[1] == 0 && this._host.charFed[char] != this._host.fed && this._host.negTopic != 4 && this._host.negTopic != 5)
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.negVerdict = 100;
            }
         }
         if (this._host.negPayment < this._host.negMax * 2 && this._host.negTopic != 4 && this._host.negTopic != 5)
         {
            if (this._host.charFed[char] != this._host.fed && this._host.charOldFed[char] == this._host.fed)
            {
               this._host.negVerdict = 47;
            }
            if (this._host.charFed[char] == this._host.fed && this._host.charOldFed[char] == 8)
            {
               this._host.negVerdict = 48;
            }
            if (this._host.charStat[char][1] >= this._host.fedPop[this._host.fed] + 5 && this._host.charFed[char] != 7 && this._host.Rnd(0, 1) == 0)
            {
               this._host.negVerdict = 46;
            }
            if (this._host.charRelationship[char][6] > 0 && this._host.charFed[this._host.charRelationship[char][6]] == this._host.fed && this._host.charStat[char][8] < 80)
            {
               this._host.negVerdict = 43;
            }
            if (this._host.charFed[char] == this._host.fed && this._host.charStat[char][8] <= 75 && this._host.Rnd(0, 1) == 0)
            {
               this._host.negVerdict = 44;
            }
            if (this._host.charFed[char] != this._host.fed && this._host.charFed[char] != 7 && this._host.charStat[char][8] >= 75)
            {
               if (this._host.fedPop[this._host.charFed[char]] >= this._host.fedPop[this._host.fed] + 5 && this._host.charFed[char] != 8 && this._host.Rnd(0, 1) == 0)
               {
                  this._host.negVerdict = 45;
               }
               if (this._host.charRelationship[char][5] > 0 && this._host.charFed[this._host.charRelationship[char][5]] == this._host.charFed[char] && this._host.Rnd(0, 1) == 0)
               {
                  this._host.negVerdict = 42;
               }
               if (this._host.TitleHolder(char) > 0)
               {
                  this._host.negVerdict = 41;
               }
            }
         }
         if (this._host.negPayment < this._host.negMax * 2)
         {
            if (this._host.negClause[3] < this._host.negClausePrefer[3])
            {
               this._host.negVerdict = 33;
            }
            if (this._host.negClause[2] < this._host.negClausePrefer[2])
            {
               this._host.negVerdict = 32;
            }
            if (this._host.negClause[1] < this._host.negClausePrefer[1])
            {
               this._host.negVerdict = 31;
            }
         }
         if (this._host.negPayment < this._host.negMax)
         {
            if (this._host.negClause[1] == 0 && this._host.negClause[2] == 0 && this._host.negClause[3] == 0)
            {
               this._host.negVerdict = 27;
            }
            if (this._host.negClause[3] < this._host.ClauseEntitled(char, 3, this._host.fed))
            {
               this._host.negVerdict = 36;
            }
            if (this._host.negClause[2] < this._host.ClauseEntitled(char, 2, this._host.fed))
            {
               this._host.negVerdict = 35;
            }
            if (this._host.negClause[1] < this._host.ClauseEntitled(char, 1, this._host.fed))
            {
               this._host.negVerdict = 34;
            }
         }
         ignoreClauses = 1;
         complaint = 0;
         if (this._host.negVerdict >= 31 && this._host.negVerdict <= 33)
         {
            if (this._host.Rnd(0, 2) == 0)
            {
               ignoreClauses = 0;
            }
         }
         if (this._host.negVerdict >= 34 && this._host.negVerdict <= 36)
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               ignoreClauses = 0;
            }
         }
         if (this._host.negPayment < this._host.negMax * 2)
         {
            if (this._host.negPayOffPrefer > 0 && this._host.negPayOff - this._host.negBuyOut < this._host.negMax * this._host.negPayOffPrefer)
            {
               this._host.negVerdict = 19;
            }
         }
         if (ignoreClauses == 1 && this._host.negPayment < this._host.negMax)
         {
            this._host.its = 0;
            do
            {
               this._host.randy = this._host.Rnd(0, 7);
               this._host.its += 1;
               if (this._host.randy == 0 && this._host.negContract < 20)
               {
                  this._host.negVerdict = 11;
                  complaint = this._host.negVerdict;
               }
               if (this._host.randy == 1 && this._host.negContract > 24)
               {
                  this._host.negVerdict = this._host.RndOr(12, 29);
                  complaint = this._host.negVerdict;
               }
               if (this._host.randy == 2 && this._host.negSalary > 0 && this._host.negPayOffPrefer <= 0)
               {
                  if (this._host.negSalary < this._host.negWorth / 2)
                  {
                     this._host.negVerdict = 21;
                  }
                  else
                  {
                     this._host.negVerdict = 15;
                  }
                  complaint = this._host.negVerdict;
               }
               if (this._host.randy == 3 && this._host.negPayOff - this._host.negBuyOut > 0)
               {
                  this._host.negVerdict = 28;
                  complaint = this._host.negVerdict;
               }
               if (this._host.randy == 4 && this._host.its > 5)
               {
                  this._host.negVerdict = 16;
                  complaint = this._host.negVerdict;
               }
               if (this._host.randy == 5 && this._host.its > 5)
               {
                  this._host.negVerdict = 14;
                  complaint = this._host.negVerdict;
               }
               if (this._host.randy >= 4 && this._host.randy <= 6 && this._host.negPayOff - this._host.negBuyOut > this._host.negMax / 4 && this._host.negPayOffPrefer <= 0)
               {
                  this._host.negVerdict = 13;
                  complaint = this._host.negVerdict;
               }
               if (this._host.randy == 7 && this._host.negBuyOut > 0 && this._host.negPayOff >= this._host.negBuyOut)
               {
                  this._host.negVerdict = 17;
                  complaint = this._host.negVerdict;
               }
            }
            while (complaint == 0 && this._host.its < 100);

            if (this._host.negPayment >= this._host.charWorth[char] * this._host.negContract)
            {
               this._host.negVerdict = 26;
            }
            if (this._host.Rnd(0, 1) == 0 && this._host.charFed[char] == this._host.fed && this._host.TitleHolder(char) > 0)
            {
               this._host.negVerdict = 27;
            }
            if (this._host.negPayOff - this._host.negBuyOut > 0 && this._host.negPayOffPrefer < 0)
            {
               this._host.negVerdict = 18;
            }
         }
         if (this._host.charContract[this._host.negChar] > 0 && this._host.fed != this._host.charFed[this._host.negChar] && this._host.negPayment < this._host.charSalary[char] * this._host.negContract && this._host.negTopic != 4 && this._host.negTopic != 5)
         {
            if (this._host.negVerdict == 0 || this._host.Rnd(0, 1) == 0)
            {
               this._host.negVerdict = 24;
            }
         }
         if (this._host.negPayment < this._host.negMax * 2)
         {
            if (this._host.charFed[char] == 8)
            {
               if (this._host.negContract > 12)
               {
                  this._host.negVerdict = 25;
               }
            }
            else if (this._host.negContract <= 4)
            {
               this._host.negVerdict = 20;
            }
            if (this._host.negContract <= 1)
            {
               this._host.negVerdict = 20;
            }
         }
         if (this._host.negPayment < this._host.negMax / 2 && this._host.Rnd(0, 1) == 0)
         {
            this._host.negVerdict = 22;
         }
         if (this._host.negPayment == 0)
         {
            this._host.negVerdict = 23;
         }
         if (this._host.negChanged == 0)
         {
            this._host.negChances = 0;
         }
         if (this._host.negChances <= 1 && this._host.negVerdict > 0 && this._host.negVerdict != 100 && this._host.negPayment > this._host.negMax / 2)
         {
            if (this._host.charFed[char] == this._host.fed || this._host.charFed[char] == 7 || this._host.charContract[char] == 0)
            {
               if (this._host.charFed[char] == this._host.fed)
               {
                  this._host.chance = 1;
               }
               else
               {
                  this._host.chance = 2;
               }
               if (this._host.Rnd(0, this._host.chance) == 0)
               {
                  this._host.negVerdict = -1;
               }
            }
         }
         if (this._host.negTopic != 4 && this._host.negTopic != 5)
         {
            if (this._host.negPayOff > 0 && this._host.negPayOff > this._host.gamBank)
            {
               this._host.negVerdict = 5;
            }
            if (this._host.negPayOff < this._host.negBuyOut)
            {
               this._host.negVerdict = 10;
            }
            if (char == this._host.fedBooker[this._host.charFed[char]] && this._host.negPayment < this._host.negWorth * 100)
            {
               this._host.negVerdict = 2;
            }
            if (this._host.charRelationship[char][6] == this._host.gamChar && this._host.negPayment < this._host.negMax * 2)
            {
               this._host.negVerdict = 4;
            }
            if (this._host.charFed[char] != this._host.fed && this._host.charOldFed[char] == this._host.fed && this._host.charContract[char] == 0 && this._host.negPayment < this._host.negMax * 2)
            {
               this._host.negVerdict = 47;
            }
            if (char == this._host.fedOwner[this._host.fed])
            {
               this._host.negVerdict = 6;
            }
            if (this._host.charFed[char] == 0)
            {
               this._host.negVerdict = 3;
            }
            if (this._host.gamNegotiated[char] > 0)
            {
               this._host.negVerdict = 1;
            }
         }
      }

      public function AdvanceDate():void
      {
         var bookingBlock:int = 0;
         this._host.gamDate += 1;
         if (this._host.gamDate > 48)
         {
            this._host.gamDate = 1;
            this._host.gamYear += 1;
            this._host.ResetSchedule(this._host.gamDate);
         }
         this._host.gamCostumeChanges = 0;
         if (this._host.gamMode == 2)
         {
            if (this._host.gamSchedule[this._host.gamDate] == 5)
            {
               this._host.promoCategory = 1;
               this._host.promoScript = 12;
            }
            if (this._host.gamSchedule[this._host.gamDate] == 6)
            {
               this._host.promoCategory = 1;
               this._host.promoScript = 13;
            }
         }
         for (this._host.fed = 1; this._host.fed <= this._host.no_feds; ++this._host.fed)
         {
            if (this._host.fedBooker[this._host.fed] > 0 && this._host.fedBooker[this._host.fed] != this._host.gamBooker)
            {
               this._host.fedOwner[this._host.fed] = this._host.fedBooker[this._host.fed];
            }
            if (this._host.gamMode == 1 || this._host.gamMode == 2 && this._host.fed != this._host.charFed[this._host.gamChar])
            {
               if (this._host.fed != 7 && this._host.fed != 8)
               {
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.fedPop[this._host.fed] = int(this._host.fedPop[this._host.fed]) + this._host.Rnd(-1, 1);
                  }
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.fedRep[this._host.fed] = int(this._host.fedRep[this._host.fed]) + this._host.Rnd(-1, 1);
                  }
                  if (this._host.fedPop[this._host.fed] < 65)
                  {
                     this._host.fedPop[this._host.fed] = 65;
                  }
               }
            }
            if (this._host.fedPop[this._host.fed] < 60)
            {
               this._host.fedPop[this._host.fed] = 60;
            }
            if (this._host.fedPop[this._host.fed] > 99)
            {
               this._host.fedPop[this._host.fed] = 99;
            }
            if (this._host.fedRep[this._host.fed] < 50)
            {
               this._host.fedRep[this._host.fed] = 50;
            }
            if (this._host.fedRep[this._host.fed] > 99)
            {
               this._host.fedRep[this._host.fed] = 99;
            }
         }
         if (this._host.gamMode == 2)
         {
            this._host.fedPolicy[this._host.charFed[this._host.gamChar]] = 0;
         }
         this._host.fedOldLeader = this._host.fedLeader;
         this._host.fedLeader = this._host.FindTopFed();
         this._host.fedOldLoser = this._host.fedLoser;
         this._host.fedLoser = this._host.FindWorstFed();
         this._host.UpdateTVListings();
         for (this._host.char = 1; this._host.char <= this._host.no_chars; ++this._host.char)
         {
            this._host.fed = this._host.charFed[this._host.char];
            bookingBlock = 0;
            this._host.ResetOldStats(this._host.char);
            this._host.charOldInjured[this._host.char] = this._host.charInjured[this._host.char];
            if (this._host.charInjuryTime[this._host.char] > 0)
            {
               this._host.charInjuryTime[this._host.char] = this._host.charInjuryTime[this._host.char] - 1;
            }
            if (this._host.charInjuryTime[this._host.char] <= 0)
            {
               this._host.charInjured[this._host.char] = 0;
            }
            this._host.charOldHealth[this._host.char] = this._host.charHealth[this._host.char];
            if (this._host.charInjured[this._host.char] > 0)
            {
               this._host.charHealth[this._host.char] = 0;
            }
            else
            {
               this._host.factor = 0.5 + Math.random() / 2;
               this._host.charHealth[this._host.char] += this._host.charStat[this._host.char][5] * this._host.factor;
            }
            if (this._host.gamMode == 2 && this._host.char == this._host.fedBooker[this._host.fed] && this._host.charHealth[this._host.char] > 50)
            {
               this._host.charHealth[this._host.char] = 50;
            }
            this._host.charOldVacant[this._host.char] = this._host.charVacant[this._host.char];
            if (this._host.charVacant[this._host.char] > 0)
            {
               this._host.charVacant[this._host.char] = this._host.charVacant[this._host.char] - 1;
            }
            if (this._host.charVacant[this._host.char] == 0)
            {
               this._host.charArrived[this._host.char] += 1;
            }
            if (this._host.charArrived[this._host.char] > 0 && this._host.charContract[this._host.char] > 0 && bookingBlock == 0)
            {
               this._host.charContract[this._host.char] = this._host.charContract[this._host.char] - 1;
            }
            if (this._host.gamMode == 2 && this._host.char == this._host.gamChar)
            {
               this._host.charContract[this._host.char] = 0;
               this._host.charSalary[this._host.char] = 0;
               this._host.charClause[this._host.char][1] = 1;
               this._host.charClause[this._host.char][2] = 0;
               this._host.charClause[this._host.char][3] = 0;
            }
            if (this._host.gamMode == 1)
            {
               if (this._host.charRole[this._host.char] == 3 || this._host.char == this._host.fedBooker[7])
               {
                  for (this._host.count = 1; this._host.count <= 6; this._host.charRelationship[this._host.char][this._host.count] = 0, ++this._host.count)
                  {
                  }
               }
            }
            if (this._host.fedChamp[this._host.fed][3] != this._host.fedChamp[this._host.fed][4])
            {
               if (this._host.char == this._host.fedChamp[this._host.fed][3] && this._host.charFed[this._host.fedChamp[this._host.fed][4]] == this._host.fed)
               {
                  this._host.charRelationship[this._host.char][2] = this._host.fedChamp[this._host.fed][4];
               }
               if (this._host.char == this._host.fedChamp[this._host.fed][4] && this._host.charFed[this._host.fedChamp[this._host.fed][3]] == this._host.fed)
               {
                  this._host.charRelationship[this._host.char][2] = this._host.fedChamp[this._host.fed][3];
               }
            }
            if (this._host.gamMode == 1)
            {
               this._host.ConsistentRelationships(this._host.char, -1);
            }
            if (this._host.char == this._host.fedBooker[this._host.fed])
            {
               if (this._host.charStat[this._host.char][1] < this._host.fedPop[this._host.fed])
               {
                  this._host.charStat[this._host.char][1] += 1;
               }
               if (this._host.charStat[this._host.char][1] > this._host.fedPop[this._host.fed])
               {
                  this._host.charStat[this._host.char][1] = this._host.charStat[this._host.char][1] - 1;
               }
               if (this._host.charStat[this._host.char][8] < this._host.fedPop[this._host.fed])
               {
                  this._host.charStat[this._host.char][8] += 1;
               }
               if (this._host.charStat[this._host.char][8] > this._host.fedPop[this._host.fed])
               {
                  this._host.charStat[this._host.char][8] = this._host.charStat[this._host.char][8] - 1;
               }
            }
            if (this._host.gamMode == 1 && this._host.char != this._host.gamChar && this._host.char != this._host.gamOpponent[this._host.gamDate] || this._host.gamMode == 2 && this._host.fed != this._host.charFed[this._host.gamChar])
            {
               if (this._host.Rnd(0, 1) == 0 && this._host.charHealth[this._host.char] > 0 && this._host.fed != 8)
               {
                  this._host.charHealth[this._host.char] = this._host.Rnd(0, this._host.charStat[this._host.char][5]);
                  if (this._host.gamMode == 1 && this._host.char == this._host.charRelationship[this._host.gamChar][2])
                  {
                     this._host.charHealth[this._host.char] = this._host.Rnd(this._host.charStat[this._host.char][5] / 2, this._host.charStat[this._host.char][5]);
                  }
                  if (this._host.Rnd(0, 1000) == 0 && this._host.charInjured[this._host.char] == 0)
                  {
                     this._host.charInjured[this._host.char] = this._host.Rnd(1, 4);
                     this._host.charInjuryTime[this._host.char] = this._host.Rnd(1, 4);
                  }
                  for (this._host.count = 1; this._host.count <= 8; ++this._host.count)
                  {
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        this._host.charStat[this._host.char][this._host.count] += this._host.Rnd(-1, 1);
                     }
                     if (this._host.charPeaked[this._host.char] > 0 && this._host.count >= 2 && this._host.count <= 6)
                     {
                        if (this._host.charStat[this._host.char][this._host.count] > this._host.charOldStat[this._host.char][this._host.count])
                        {
                           this._host.charStat[this._host.char][this._host.count] = this._host.charOldStat[this._host.char][this._host.count];
                        }
                     }
                  }
               }
            }
            if (this._host.charVacant[this._host.char] > 0 || this._host.charInjured[this._host.char] > 0 || this._host.fed != this._host.charFed[this._host.gamChar])
            {
               this._host.charTraining[this._host.char] = 0;
            }
            if (this._host.gamMode == 2 && this._host.charTraining[this._host.char] > 0 && this._host.charHealth[this._host.char] > 50)
            {
               this._host.charHealth[this._host.char] = 50;
               if (this._host.charPeaked[this._host.char] == 0)
               {
                  for (this._host.count = 2; this._host.count <= 6; ++this._host.count)
                  {
                     if (this._host.charTraining[this._host.char] == this._host.count)
                     {
                        this._host.charStat[this._host.char][this._host.count] += 1;
                        this._host.TrainingSideEffects(this._host.char, this._host.count);
                        this._host.charStat[this._host.char][7] += this._host.Rnd(-1, 1);
                        this._host.charStat[this._host.char][8] += this._host.Rnd(-1, 1);
                     }
                  }
               }
            }
            this._host.CheckStatLimits(this._host.char);
            this._host.ResetNewStats(this._host.char);
            this._host.gamNegotiated[this._host.char] = 0;
            if (this._host.Rnd(0, 2) == 0)
            {
               this._host.charEditBlock[this._host.char] = 0;
            }
         }
         this._host.fed = this._host.charFed[this._host.gamChar];
         this._host.GenerateArena(this._host.fed);
         if (this._host.gamMode == 2)
         {
            for (this._host.count = 2; this._host.count <= this._host.arenaParts; ++this._host.count)
            {
               trace("Restoring previous arena part " + this._host.count + " as " + this._host.gamOldArena[this._host.count]);
               if (this._host.count != 9)
               {
                  this._host.gamArena[this._host.count] = this._host.gamOldArena[this._host.count];
               }
            }
            this._host.BackupArena();
            this._host.RestoreArena();
         }
         this._host.gamProduction = 0;
         this._host.gamBlackOut = 0;
         this._host.ResetCard();
         if (this._host.gamMode == 2)
         {
            this._host.GenerateExhibition(this._host.fed);
         }
      }

      public function FindWeeklyNews():void
      {
         var age:int = 0;
         var champ:int = 0;
         this._host.no_events = 0;
         for (this._host.fed = 1; this._host.fed <= this._host.no_feds; ++this._host.fed)
         {
            if (this._host.fed != 8)
            {
               for (this._host.count = 1; this._host.count <= 4; this._host.fedOldChamp[this._host.fed][this._host.count] = this._host.fedChamp[this._host.fed][this._host.count], ++this._host.count)
               {
               }
               if (this._host.gamMode == 2 && this._host.fed == this._host.charFed[this._host.gamChar])
               {
                  if (this._host.fed != 7)
                  {
                     if (this._host.fedChamp[this._host.fed][1] == 0 || this._host.charFed[this._host.fedChamp[this._host.fed][1]] != this._host.fed)
                     {
                        this._host.AddEvent(this._host.fedBooker[this._host.fed], 232);
                     }
                     if (this._host.fedChamp[this._host.fed][2] == 0 || this._host.charFed[this._host.fedChamp[this._host.fed][2]] != this._host.fed)
                     {
                        this._host.AddEvent(this._host.fedBooker[this._host.fed], 233);
                     }
                     if (this._host.fedChamp[this._host.fed][3] == 0 || this._host.charFed[this._host.fedChamp[this._host.fed][3]] != this._host.fed || this._host.fedChamp[this._host.fed][4] == 0 || this._host.charFed[this._host.fedChamp[this._host.fed][4]] != this._host.fed)
                     {
                        if (this._host.fed != 10)
                        {
                           this._host.AddEvent(this._host.fedBooker[this._host.fed], 234);
                        }
                     }
                  }
                  this._host.v = this._host.fedOwner[this._host.fed];
                  this._host.randy = Math.round(Math.random() * 100);
                  if (this._host.randy == 0 || this._host.v == 0 || this._host.charFed[this._host.v] != 8 || this._host.v == this._host.fedBooker[this._host.charFed[this._host.v]])
                  {
                     this._host.AddEvent(0, 235);
                  }
               }
               if (this._host.gamMode == 1 || this._host.gamMode == 2 && this._host.fed != this._host.charFed[this._host.gamChar])
               {
                  this._host.randy = Math.round(Math.random() * 1000);
                  if (this._host.randy == 0 && this._host.fedBooker[this._host.fed] != this._host.gamBooker || this._host.fedBooker[this._host.fed] == 0 || this._host.charFed[this._host.fedBooker[this._host.fed]] != this._host.fed)
                  {
                     this._host.AddEvent(0, 200);
                     if (this._host.fed != 7)
                     {
                        this._host.randy = Math.round(Math.random() * 2);
                        if (this._host.randy == 0)
                        {
                           this._host.AddEvent(this._host.fedBooker[this._host.fed], 207);
                        }
                        if (this._host.randy == 1 && this._host.fedPolicy[this._host.fed] > 0)
                        {
                           this._host.AddEvent(this._host.fedBooker[this._host.fed], 208);
                        }
                     }
                  }
                  if (this._host.fed != 7)
                  {
                     this._host.randy = Math.round(Math.random() * 50);
                     if (this._host.randy == 1 && this._host.fedOldChamp[this._host.fed][1] > 0 && this._host.fedOldChamp[this._host.fed][1] != this._host.gamChar)
                     {
                        this._host.AddEvent(0, 202);
                     }
                     if (this._host.fedChamp[this._host.fed][1] == 0 || this._host.charFed[this._host.fedChamp[this._host.fed][1]] != this._host.fed)
                     {
                        this._host.AddEvent(0, 201);
                     }
                     if (this._host.randy == 2 && this._host.fedOldChamp[this._host.fed][2] > 0 && this._host.fedOldChamp[this._host.fed][2] != this._host.gamChar)
                     {
                        this._host.AddEvent(0, 204);
                     }
                     if (this._host.fedChamp[this._host.fed][2] == 0 || this._host.charFed[this._host.fedChamp[this._host.fed][2]] != this._host.fed)
                     {
                        this._host.AddEvent(0, 203);
                     }
                     if (this._host.fed != 10)
                     {
                        if (this._host.randy == 3 && this._host.fedOldChamp[this._host.fed][3] > 0 && this._host.fedOldChamp[this._host.fed][4] > 0 && this._host.fedOldChamp[this._host.fed][3] != this._host.gamChar && this._host.fedOldChamp[this._host.fed][4] != this._host.gamChar)
                        {
                           this._host.AddEvent(0, 206);
                        }
                        if (this._host.fedChamp[this._host.fed][3] == 0 || this._host.charFed[this._host.fedChamp[this._host.fed][3]] != this._host.fed || this._host.fedChamp[this._host.fed][4] == 0 || this._host.charFed[this._host.fedChamp[this._host.fed][4]] != this._host.fed || this._host.fedChamp[this._host.fed][3] == this._host.fedChamp[this._host.fed][4])
                        {
                           this._host.AddEvent(0, 205);
                        }
                     }
                  }
                  if (this._host.fed != 7 && this._host.fedBooker[this._host.fed] != this._host.gamBooker)
                  {
                     this._host.randy = Math.round(Math.random() * 50);
                     if (this._host.randy == 0)
                     {
                        this._host.AddEvent(this._host.fedBooker[this._host.fed], 207);
                     }
                     if (this._host.randy == 1 && this._host.fedPolicy[this._host.fed] > 0)
                     {
                        this._host.AddEvent(this._host.fedBooker[this._host.fed], 208);
                     }
                  }
                  this._host.randy = this._host.Rnd(0, this._host.fedSize[this._host.fed] * 2);
                  if (this._host.randy == 0 && this._host.fed != 7)
                  {
                     this._host.AddEvent(0, 26);
                     this._host.TradeReactions(this._host.eChar[this._host.no_events][1]);
                  }
                  if (this._host.fed == 7)
                  {
                     this._host.chance = 100;
                  }
                  else
                  {
                     this._host.chance = 500;
                  }
                  this._host.randy = this._host.Rnd(0, this._host.chance);
                  if (this._host.randy == 0 || this._host.randy <= 1 && this._host.fedSize[0] > 0)
                  {
                     this._host.AddEvent(0, 27);
                  }
               }
               this._host.randy = Math.round(Math.random() * 100);
               if (this._host.randy == 0 && this._host.fed != 7 && this._host.fedPop[this._host.fed] < 90)
               {
                  this._host.AddEvent(this._host.fedBooker[this._host.fed], 225);
               }
               if (this._host.randy == 1 && this._host.fed != 7 && this._host.fedPop[this._host.fed] > 70)
               {
                  this._host.AddEvent(this._host.fedBooker[this._host.fed], 226);
               }
               if (this._host.fedChamp[this._host.fed][1] > 0)
               {
                  this._host.chance = 50;
                  if (this._host.gamMode == 2 && this._host.fed == this._host.charFed[this._host.gamChar])
                  {
                     this._host.chance /= 3;
                  }
                  this._host.randy = Math.round(Math.random() * this._host.chance);
                  if (this._host.randy == 0 && this._host.charStat[this._host.fedChamp[this._host.fed][1]][1] > this._host.fedPop[this._host.fed] && this._host.fedPop[this._host.fed] < 99)
                  {
                     this._host.AddEvent(this._host.fedChamp[this._host.fed][1], 227);
                  }
                  if (this._host.randy == 1 && this._host.charStat[this._host.fedChamp[this._host.fed][1]][1] < this._host.fedPop[this._host.fed] && this._host.fedPop[this._host.fed] > 65)
                  {
                     this._host.AddEvent(this._host.fedChamp[this._host.fed][1], 228);
                  }
                  if (this._host.gamMode == 1)
                  {
                     this._host.randy = this._host.Rnd(0, 200);
                     if (this._host.randy == 0 && this._host.charFed[this._host.gamChar] == 7 && this._host.gamDate <= 44 && this._host.gamSchedule[this._host.gamDate + 4] >= 1 && this._host.gamSchedule[this._host.gamDate + 4] <= 2 && this._host.charInjured[this._host.gamChar] == 0)
                     {
                        this._host.AddEvent(this._host.fedChamp[this._host.fed][1], 229);
                     }
                  }
               }
               if (this._host.fedLeader == this._host.fed && this._host.fedOldLeader != this._host.fed)
               {
                  this._host.AddEvent(this._host.fedBooker[this._host.fed], 209);
               }
               if (this._host.fedLoser == this._host.fed && this._host.fedOldLoser != this._host.fed)
               {
                  this._host.AddEvent(this._host.fedBooker[this._host.fed], 224);
               }
               this._host.randy = Math.round(Math.random() * 1000);
               if (this._host.randy >= 0 && this._host.randy <= 6 || this._host.randy == 9)
               {
                  this._host.AddEvent(0, 210 + this._host.randy);
               }
               if (this._host.gamDate <= 44 && this._host.fed == this._host.charFed[this._host.gamChar] && this._host.charInjured[this._host.gamChar] == 0)
               {
                  this._host.randy = this._host.Rnd(0, 50);
                  if (this._host.randy <= 1 && this._host.gamSchedule[this._host.gamDate + 1] > 0 && this._host.gamSchedule[this._host.gamDate + 1] < 10)
                  {
                     this._host.AddEvent(this._host.fedBooker[this._host.fed], 220);
                  }
                  if (this._host.gamMode == 1)
                  {
                     this._host.chance = 50;
                     if (this._host.fed == 7)
                     {
                        this._host.chance *= 2;
                     }
                     this._host.randy = this._host.Rnd(0, this._host.chance);
                     if (this._host.randy == 1 && this._host.fed != 7)
                     {
                        this._host.AddEvent(this._host.fedBooker[this._host.fed], 221);
                     }
                     if (this._host.randy == 2)
                     {
                        this._host.AddEvent(this._host.fedBooker[this._host.fed], 222);
                     }
                     if (this._host.randy == 3 && this._host.gamDate <= 43)
                     {
                        this._host.AddEvent(this._host.fedBooker[this._host.fed], 223);
                     }
                  }
               }
               for (this._host.cyc = 1; this._host.cyc <= this._host.fedSize[this._host.fed]; ++this._host.cyc)
               {
                  this._host.char = this._host.fedRoster[this._host.fed][this._host.cyc];
                  age = this._host.CareerAge(this._host.char);
                  this._host.charEvent[this._host.char] = 0;
                  if (this._host.fed == this._host.charFed[this._host.gamChar])
                  {
                     this._host.chance = 50;
                     if (this._host.gamMode == 1 && this._host.char == this._host.gamChar)
                     {
                        this._host.chance /= 2;
                     }
                     this._host.randy = int(Math.random() * this._host.chance);
                     if (this._host.randy == 0 && this._host.charInjuryTime[this._host.char] > 0)
                     {
                        this._host.AddEvent(this._host.char, 17);
                     }
                     if (this._host.randy == 1 && this._host.charInjuryTime[this._host.char] > 1)
                     {
                        this._host.AddEvent(this._host.char, 18);
                     }
                  }
                  if (this._host.char != this._host.gamChar && this._host.char != this._host.gamOpponent[this._host.gamDate])
                  {
                     if (this._host.gamMode == 1 || this._host.gamMode == 2 && this._host.fed != this._host.charFed[this._host.gamChar])
                     {
                        this._host.chance = this._host.charStat[this._host.char][6] * 1000;
                        this._host.randy = int(Math.random() * this._host.chance);
                        if (this._host.randy <= 4)
                        {
                           this._host.AddEvent(this._host.char, 1);
                        }
                        if (this._host.randy >= 5 && this._host.randy <= 6)
                        {
                           this._host.AddEvent(this._host.char, 2);
                        }
                        if (this._host.randy == 7)
                        {
                           this._host.AddEvent(this._host.char, 3);
                        }
                        if (this._host.randy == 8 && this._host.char != this._host.gamWrestler && this._host.char != this._host.gamBooker)
                        {
                           this._host.AddEvent(this._host.char, 4);
                        }
                     }
                     this._host.chance = this._host.charStat[this._host.char][6] * 1000;
                     this._host.randy = int(Math.random() * this._host.chance);
                     if (this._host.randy <= 4)
                     {
                        this._host.AddEvent(this._host.char, 5);
                     }
                     if (this._host.randy >= 5 && this._host.randy <= 6)
                     {
                        this._host.AddEvent(this._host.char, 6);
                     }
                     if (this._host.randy == 7)
                     {
                        this._host.AddEvent(this._host.char, 7);
                     }
                     if (this._host.char != this._host.gamWrestler && this._host.char != this._host.gamBooker)
                     {
                        if (this._host.randy == 8)
                        {
                           this._host.AddEvent(this._host.char, 8);
                        }
                        this._host.chance = this._host.charStat[this._host.char][7] * this._host.charStat[this._host.char][7] * 10;
                        this._host.randy = int(Math.random() * this._host.chance);
                        if (this._host.randy == 0)
                        {
                           this._host.AddEvent(this._host.char, 9);
                        }
                        if (this._host.randy == 1 && this._host.charRelationship[this._host.char][6] > 0)
                        {
                           this._host.AddEvent(this._host.char, 10);
                        }
                        this._host.chance = this._host.charStat[this._host.char][8] * this._host.charStat[this._host.char][8] * 10;
                        this._host.randy = int(Math.random() * this._host.chance);
                        if (this._host.randy == 0)
                        {
                           this._host.AddEvent(this._host.char, 11);
                        }
                        this._host.chance = (100 - age) * (100 - age) * 10;
                        this._host.randy = int(Math.random() * this._host.chance);
                        if (this._host.randy == 0 && age > 50)
                        {
                           this._host.AddEvent(this._host.char, 12);
                        }
                     }
                  }
                  if (this._host.gamMode == 1 || this._host.gamMode == 2 && this._host.fed != this._host.charFed[this._host.gamChar])
                  {
                     if (this._host.charInjuryTime[this._host.char] >= 4 || this._host.charVacant[this._host.char] >= 4)
                     {
                        champ = this._host.TitleHolder(this._host.char);
                        if (champ > 0)
                        {
                           this._host.AddEvent(this._host.char, 13 + champ);
                        }
                     }
                  }
                  if (this._host.fed == this._host.charFed[this._host.gamChar])
                  {
                     if (this._host.charInjured[this._host.char] == 0 && this._host.charOldInjured[this._host.char] > 0)
                     {
                        this._host.AddEvent(this._host.char, 13);
                     }
                     if (this._host.charVacant[this._host.char] == 0 && this._host.charOldVacant[this._host.char] > 0 && this._host.charArrived[this._host.char] > 1)
                     {
                        this._host.AddEvent(this._host.char, 28);
                     }
                  }
                  if (this._host.charContract[this._host.char] == 1 && this._host.fed != 7)
                  {
                     if (this._host.gamMode == 1 && this._host.char == this._host.gamChar || this._host.gamMode == 2 && this._host.fed == this._host.charFed[this._host.gamChar] && this._host.char != this._host.gamChar)
                     {
                        this._host.AddEvent(this._host.char, 20);
                     }
                     if (this._host.gamMode == 2 && this._host.fed != this._host.charFed[this._host.gamChar])
                     {
                        if (this._host.Rnd(0, 6) == 0)
                        {
                           this._host.AddEvent(this._host.char, 21);
                        }
                     }
                  }
                  if (this._host.char != this._host.gamWrestler && this._host.char != this._host.gamBooker && this._host.charContract[this._host.char] == 0)
                  {
                     this._host.chance = 50;
                     if (this._host.fed == 7 && this._host.char != this._host.fedBooker[this._host.fed])
                     {
                        this._host.chance = 100 - this._host.StatAverage(this._host.char, 1);
                        if (this._host.gamMode == 1 || this._host.gamMode == 2 && this._host.charOldFed[this._host.char] != this._host.charFed[this._host.gamChar])
                        {
                           this._host.chance *= this._host.chance / 10;
                        }
                        if (this._host.chance < 10)
                        {
                           this._host.chance = 10;
                        }
                     }
                     this._host.randy = this._host.Rnd(-5, this._host.chance);
                     if (this._host.char == this._host.fedBooker[this._host.fed])
                     {
                        this._host.randy = this._host.Rnd(-this._host.chance, this._host.chance);
                     }
                     if (this._host.gamMode == 1 || this._host.gamMode == 2 && this._host.fed != this._host.charFed[this._host.gamChar])
                     {
                        if (this._host.fed != 7 || this._host.char == this._host.fedBooker[this._host.fed])
                        {
                           if (this._host.randy <= 8)
                           {
                              this._host.AddEvent(this._host.char, 22);
                           }
                        }
                     }
                     if (this._host.fedSize[this._host.fed] > 18 && (this._host.charRole[this._host.char] != 3 || this._host.gamMode == 2))
                     {
                        if (this._host.randy == 9)
                        {
                           if (this._host.Rnd(0, 1) == 0 || this._host.gamMode == 2 && this._host.fed == 7 && this._host.charOldFed[this._host.char] == this._host.charFed[this._host.gamChar])
                           {
                              this._host.AddEvent(this._host.char, 23);
                              this._host.TradeReactions(this._host.char);
                           }
                        }
                        if (this._host.gamMode == 1 || this._host.gamMode == 2 && this._host.fed != this._host.charFed[this._host.gamChar])
                        {
                           if (this._host.fed != 7 && this._host.char != this._host.fedBooker[this._host.fed] && this._host.TitleHolder(this._host.char) == 0)
                           {
                              if (this._host.randy == 10 && this._host.charStat[this._host.char][1] < this._host.fedPop[this._host.fed] || this._host.randy == 11 && this._host.gamMode == 2)
                              {
                                 this._host.AddEvent(this._host.char, 24);
                                 this._host.TradeReactions(this._host.char);
                              }
                           }
                        }
                        this._host.chance = (70 - age) * 20;
                        if (this._host.fed == 7 && this._host.char != this._host.fedBooker[this._host.fed])
                        {
                           this._host.chance *= 10;
                        }
                        this._host.randy = Math.round(Math.random() * this._host.chance);
                        if (this._host.randy <= this._host.charInjuryTime[this._host.char] && this._host.fedSize[this._host.fed] > 18)
                        {
                           this._host.AddEvent(this._host.char, 25);
                           this._host.TradeReactions(this._host.char);
                        }
                     }
                  }
                  if (this._host.gamMode == 2 && this._host.fed == this._host.charFed[this._host.gamChar] && this._host.char != this._host.gamChar)
                  {
                     if (this._host.charVacant[this._host.char] == 0 && this._host.charArrived[this._host.char] == 1)
                     {
                        this._host.AddEvent(this._host.char, 34);
                     }
                  }
                  if (this._host.gamMode == 1 && this._host.char == this._host.gamChar || this._host.gamMode == 2 && this._host.fed == this._host.charFed[this._host.gamChar])
                  {
                     if (this._host.charArrived[this._host.char] == 1 && this._host.charFed[this._host.char] != this._host.charOldFed[this._host.char])
                     {
                        this._host.TradeReactions(this._host.char);
                     }
                  }
                  this._host.chance = (100 - age) * (100 - age);
                  if (this._host.char == this._host.gamChar || this._host.gamMode == 2 && this._host.fed == this._host.charFed[this._host.gamChar])
                  {
                     this._host.chance /= 2;
                  }
                  this._host.randy = int(Math.random() * this._host.chance);
                  if (this._host.randy == 0 && age >= 40)
                  {
                     this._host.AddEvent(this._host.char, 40);
                  }
                  if (this._host.charFed[this._host.char] == this._host.charFed[this._host.gamChar] && this._host.charInjured[this._host.char] == 0)
                  {
                     this._host.randy = Math.round(Math.random() * 300);
                     if (this._host.randy == 0 && this._host.charHealth[this._host.char] > 50)
                     {
                        this._host.AddEvent(this._host.char, 41);
                     }
                     if (this._host.randy == 1 && this._host.charHealth[this._host.char] < 75)
                     {
                        this._host.AddEvent(this._host.char, 42);
                     }
                  }
                  if (this._host.charFed[this._host.char] == this._host.charFed[this._host.gamChar])
                  {
                     this._host.randy = Math.round(Math.random() * 500);
                     if (this._host.randy == 0 && age < 30 && this._host.charHeight[this._host.char] < 122)
                     {
                        this._host.AddEvent(this._host.char, 43);
                     }
                     if (this._host.randy == 1 && age > 40 && this._host.charHeight[this._host.char] > 74)
                     {
                        this._host.AddEvent(this._host.char, 44);
                     }
                     if (this._host.char == this._host.gamChar)
                     {
                        this._host.chance = 100;
                     }
                     else
                     {
                        this._host.chance = 1000;
                     }
                     this._host.randy = this._host.Rnd(0, this._host.chance);
                     if (this._host.charGender[this._host.char] == 1)
                     {
                        this._host.min = 1;
                        this._host.max = 2;
                     }
                     else
                     {
                        this._host.min = 3;
                        this._host.max = this._host.no_builds;
                     }
                     if (this._host.randy == 0 && this._host.charBuild[this._host.char] < this._host.max)
                     {
                        this._host.AddEvent(this._host.char, 45);
                     }
                     if (this._host.randy == 1 && this._host.charBuild[this._host.char] > this._host.min)
                     {
                        this._host.AddEvent(this._host.char, 46);
                     }
                  }
                  if (this._host.charFed[this._host.char] == this._host.charFed[this._host.gamChar] && this._host.charInjured[this._host.char] == 0)
                  {
                     this._host.chance = (110 - this._host.charStat[this._host.char][7]) * 50;
                     this._host.randy = Math.round(Math.random() * this._host.chance);
                     if (this._host.randy == 1 || this._host.randy >= 2 && this._host.randy <= 6 && this._host.charPeaked[this._host.char] == 0 || this._host.randy >= 7 && this._host.randy <= 8 && this._host.char != this._host.gamChar)
                     {
                        if (this._host.charStat[this._host.char][this._host.randy] < 90)
                        {
                           this._host.AddEvent(this._host.char, 46 + this._host.randy);
                        }
                     }
                     this._host.chance = this._host.charStat[this._host.char][7] * 20;
                     this._host.randy = Math.round(Math.random() * this._host.chance);
                     if (this._host.randy >= 1 && this._host.randy <= 6 || this._host.randy >= 7 && this._host.randy <= 8 && this._host.char != this._host.gamChar)
                     {
                        if (this._host.charStat[this._host.char][this._host.randy] > 60)
                        {
                           this._host.AddEvent(this._host.char, 54 + this._host.randy);
                        }
                     }
                  }
                  if (this._host.char != this._host.gamChar)
                  {
                     if (this._host.Rnd(0, 20000) == 0)
                     {
                        this._host.AddEvent(this._host.char, 63);
                     }
                  }
                  if (this._host.fed == this._host.charFed[this._host.gamChar])
                  {
                     if (this._host.char != this._host.gamChar)
                     {
                        if (this._host.gamMode == 1)
                        {
                           this._host.randy = Math.round(Math.random() * 500);
                           if (this._host.randy <= 1 && this._host.charRelationship[this._host.char][1] == 0 && this._host.char != this._host.gamChar)
                           {
                              this._host.AddEvent(this._host.char, 80);
                           }
                           if (this._host.charRelationship[this._host.char][1] > 0 && this._host.charRelationship[this._host.char][1] != this._host.gamChar)
                           {
                              if (this._host.randy == 2 || this._host.charFed[this._host.charRelationship[this._host.char][1]] != this._host.charFed[this._host.char])
                              {
                                 this._host.AddEvent(this._host.char, 81);
                              }
                              if (this._host.randy == 3)
                              {
                                 this._host.AddEvent(this._host.char, 82);
                              }
                           }
                           this._host.randy = Math.round(Math.random() * 500);
                           if (this._host.randy <= 1 && this._host.charRelationship[this._host.char][2] == 0 && this._host.char != this._host.gamChar && this._host.fed != 9)
                           {
                              this._host.AddEvent(this._host.char, 83);
                           }
                           if (this._host.charRelationship[this._host.char][2] > 0 && this._host.charRelationship[this._host.char][2] != this._host.gamChar)
                           {
                              if (this._host.randy == 2 || this._host.charFed[this._host.charRelationship[this._host.char][2]] != this._host.charFed[this._host.char])
                              {
                                 this._host.AddEvent(this._host.char, 84);
                              }
                              if (this._host.randy == 3)
                              {
                                 this._host.AddEvent(this._host.char, 85);
                              }
                           }
                        }
                        this._host.randy = Math.round(Math.random() * 500);
                        if (this._host.randy == 0)
                        {
                           this._host.AddEvent(this._host.char, 92);
                        }
                        if (this._host.randy == 1)
                        {
                           this._host.AddEvent(this._host.char, 93);
                        }
                        if (this._host.randy == 2 && this._host.charRelationship[this._host.char][5] > 0 && this._host.charRelationship[this._host.char][5] != this._host.gamChar)
                        {
                           this._host.AddEvent(this._host.char, 94);
                        }
                        if (this._host.randy == 3 && this._host.charRelationship[this._host.char][6] > 0 && this._host.charRelationship[this._host.char][6] != this._host.gamChar)
                        {
                           this._host.AddEvent(this._host.char, 95);
                        }
                     }
                     this._host.randy = Math.round(Math.random() * 500);
                     if (this._host.gamMode == 1)
                     {
                        if (this._host.randy == 0 && this._host.char != this._host.gamChar)
                        {
                           this._host.AddEvent(this._host.char, 96);
                        }
                     }
                     if (this._host.randy == 1 || this._host.randy <= 5 && this._host.char == this._host.gamChar && this._host.gamMode == 1)
                     {
                        this._host.AddEvent(this._host.char, 97);
                     }
                     this._host.chance = 500;
                     if (this._host.gamMode == 1 && this._host.char == this._host.gamChar)
                     {
                        this._host.chance /= 5;
                     }
                     this._host.randy = this._host.Rnd(0, this._host.chance);
                     for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
                     {
                        if (this._host.charRelationship[this._host.char][this._host.count] > 0)
                        {
                           if (this._host.randy == this._host.count && this._host.charStat[this._host.charRelationship[this._host.char][this._host.count]][1] > this._host.charStat[this._host.char][1])
                           {
                              this._host.AddEvent(this._host.char, 85 + this._host.count);
                           }
                           if (this._host.randy == 10 + this._host.count && this._host.charStat[this._host.charRelationship[this._host.char][this._host.count]][1] < this._host.charStat[this._host.char][1])
                           {
                              this._host.AddEvent(this._host.char, 88 + this._host.count);
                           }
                           if (this._host.randy == 20 + this._host.count && this._host.charHeel[this._host.charRelationship[this._host.char][this._host.count]] != this._host.charHeel[this._host.char])
                           {
                              this._host.AddEvent(this._host.char, 97 + this._host.count);
                           }
                        }
                     }
                  }
                  if (this._host.gamMode == 2 && this._host.fed == this._host.charFed[this._host.gamChar] && this._host.char != this._host.gamChar)
                  {
                     if (this._host.gamDate > 1 && this._host.gamSchedule[this._host.gamDate - 1] > 0 && this._host.gamSchedule[this._host.gamDate - 1] != 4 && this._host.charWorked[this._host.char] == 0 && this._host.charArrived[this._host.char] > 1 && this._host.charRole[this._host.char] == 1)
                     {
                        if (this._host.charOldHealth[this._host.char] >= 50 && this._host.charInjured[this._host.char] == 0 && this._host.charOldInjured[this._host.char] == 0 && this._host.charVacant[this._host.char] == 0 && this._host.charOldVacant[this._host.char] == 0)
                        {
                           this._host.chance = (110 - this._host.charStat[this._host.char][1]) / 5;
                           if (this._host.charClause[this._host.char][2] > 0)
                           {
                              this._host.chance *= 2;
                           }
                           if (this._host.gamSchedule[this._host.gamDate - 1] == 2)
                           {
                              this._host.chance /= 2;
                           }
                           if (this._host.TitleHolder(this._host.char))
                           {
                              this._host.chance /= 2;
                           }
                           if (this._host.Rnd(0, this._host.chance) == 0)
                           {
                              this._host.AddEvent(this._host.char, 101);
                           }
                        }
                        if (this._host.Rnd(0, 20) == 0)
                        {
                           this._host.AddEvent(this._host.char, 408);
                        }
                     }
                     if (this._host.charVacant[this._host.char] == 0 && this._host.charInjured[this._host.char] == 0 && this._host.gamSchedule[this._host.gamDate] > 0)
                     {
                        this._host.randy = this._host.Rnd(0, (this._host.charStat[this._host.char][7] - 30) * 5);
                        if (this._host.randy == 0)
                        {
                           this._host.AddEvent(this._host.char, 102);
                        }
                        if (this._host.randy == 1)
                        {
                           this._host.AddEvent(this._host.char, 103);
                        }
                        this._host.v = this._host.charRelationship[this._host.char][6];
                        if (this._host.randy == 2 && this._host.v > 0 && this._host.charFed[this._host.v] == this._host.fed)
                        {
                           this._host.AddEvent(this._host.char, 106);
                        }
                     }
                     this._host.randy = this._host.Rnd(0, (this._host.charStat[this._host.char][1] - 30) * 3);
                     this._host.v = this._host.charRelationship[this._host.char][4];
                     if (this._host.randy == 0 && this._host.v > 0 && this._host.charFed[this._host.v] == this._host.fed)
                     {
                        this._host.AddEvent(this._host.char, 109);
                     }
                     if (this._host.charTraining[this._host.char] > 0)
                     {
                        if (this._host.charPeaked[this._host.char] > 0)
                        {
                           this._host.AddEvent(this._host.char, 104);
                        }
                        if (this._host.Rnd(0, this._host.charStat[this._host.char][6]) == 0)
                        {
                           this._host.AddEvent(this._host.char, 105);
                        }
                     }
                     if (this._host.gamSchedule[this._host.gamDate - 1] > 0 && this._host.charWorked[this._host.char] > 0)
                     {
                        this._host.randy = this._host.Rnd(0, 1000);
                        if (this._host.randy == 0)
                        {
                           this._host.AddEvent(this._host.char, 107);
                        }
                        if (this._host.randy == 1)
                        {
                           this._host.AddEvent(this._host.char, 108);
                        }
                     }
                  }
                  if (this._host.gamMode == 1 && this._host.char == this._host.gamChar)
                  {
                     if (this._host.gamDate == 1)
                     {
                        this._host.AddEvent(this._host.char, 400);
                     }
                     if (this._host.gamDate == 48)
                     {
                        this._host.AddEvent(this._host.char, 401);
                     }
                     if (this._host.gamMission > 0)
                     {
                        this._host.AddEvent(this._host.char, 402);
                     }
                     this._host.randy = this._host.Rnd(0, 30);
                     if (this._host.gamDate <= 44 && this._host.gamOpponent[this._host.gamDate + 3] == 0 && this._host.charInjured[this._host.char] == 0)
                     {
                        if (this._host.randy <= 1 && this._host.gamSchedule[this._host.gamDate + 3] == 1 || this._host.randy <= 5 && this._host.gamSchedule[this._host.gamDate + 3] == 2)
                        {
                           this._host.AddEvent(this._host.char, 403);
                        }
                     }
                     if (this._host.gamDate <= 47 && this._host.gamOpponent[this._host.gamDate + 1] > 0)
                     {
                        this._host.randy = this._host.Rnd(0, 10);
                        if (this._host.randy == 0)
                        {
                           this._host.AddEvent(this._host.char, 404);
                        }
                        if (this._host.randy == 1)
                        {
                           this._host.AddEvent(this._host.gamOpponent[this._host.gamDate + 1], 405);
                        }
                     }
                     if (this._host.gamDate > 1 && this._host.gamOpponent[this._host.gamDate - 1] > 0 && this._host.gamSchedule[this._host.gamDate - 1] > 0 && this._host.gamSchedule[this._host.gamDate - 1] < 10 && this._host.gamSchedule[this._host.gamDate - 2] != 10)
                     {
                        this._host.randy = this._host.Rnd(0, 2);
                        if (this._host.randy == 0 && this._host.charInjured[this._host.gamOpponent[this._host.gamDate - 1]] > 0)
                        {
                           this._host.AddEvent(this._host.char, 406);
                        }
                        if (this._host.randy == 1 && this._host.charInjured[this._host.gamChar] > 0)
                        {
                           this._host.AddEvent(this._host.gamOpponent[this._host.gamDate - 1], 406);
                        }
                        if (this._host.charFed[this._host.gamOpponent[this._host.gamDate - 1]] == 0)
                        {
                           this._host.AddEvent(this._host.char, 407);
                        }
                     }
                     if (this._host.gamDate > 1 && (this._host.gamSchedule[this._host.gamDate - 1] == 0 || this._host.gamSchedule[this._host.gamDate - 1] == 10))
                     {
                        if (this._host.Rnd(0, 3) == 0)
                        {
                           this._host.AddEvent(this._host.char, 408);
                        }
                     }
                  }
                  if (this._host.char == this._host.gamChar)
                  {
                     if (this._host.gamBank > 1000000 && this._host.gamBankMilestone < 1000000)
                     {
                        this._host.AddEvent(this._host.char, 413);
                     }
                  }
               }
            }
         }
         if (this._host.gamMode == 2)
         {
            this._host.char = this._host.gamChar;
            this._host.fed = this._host.charFed[this._host.gamChar];
            if (this._host.gamBestMatchScore[this._host.gamDate - 1] >= 5000)
            {
               if (this._host.Rnd(60, 110) > this._host.fedPop[this._host.fed])
               {
                  this._host.AddEvent(this._host.gamBestMatchChar[this._host.gamDate - 1], 409);
               }
            }
            if (this._host.gamDate == 48)
            {
               this._host.AddEvent(this._host.char, 410);
               this._host.AddEvent(this._host.char, 411);
            }
            if (this._host.gamDate == 1)
            {
               this._host.AddEvent(this._host.char, 400);
            }
            if (this._host.gamMission > 0)
            {
               this._host.AddEvent(this._host.char, 402);
            }
         }
         this._host.fed = 8;
         this._host.randy = Math.round(Math.random() * 1000);
         if (this._host.randy == 0 || this._host.fedBooker[this._host.fed] == 0 || this._host.charFed[this._host.fedBooker[this._host.fed]] != this._host.fed)
         {
            this._host.AddEvent(0, 200);
         }
         this._host.randy = Math.round(Math.random() * 400);
         if (this._host.randy >= 0 && this._host.randy <= 6 || this._host.randy == 9)
         {
            this._host.AddEvent(0, 300 + this._host.randy);
         }
         this._host.randy = Math.round(Math.random() * 50);
         if (this._host.randy == 0)
         {
            this._host.AddEvent(this._host.gamChar, 311);
         }
         if (this._host.randy == 1)
         {
            this._host.AddEvent(this._host.gamChar, 312);
         }
         if (this._host.gamMode == 2)
         {
            this._host.randy = Math.round(Math.random() * 20);
         }
         else
         {
            this._host.randy = -1;
         }
         if (this._host.randy == 0 && this._host.gamTicket < 16)
         {
            this._host.AddEvent(this._host.fedBooker[this._host.charFed[this._host.gamChar]], 313);
         }
         if (this._host.randy == 1 && this._host.gamTicket > 10)
         {
            this._host.AddEvent(this._host.fedBooker[this._host.charFed[this._host.gamChar]], 314);
         }
         if (this._host.gamMode == 1 && this._host.eFatality > 0)
         {
            this._host.AddEvent(this._host.eFatality, 310);
            this._host.eFatality = 0;
         }
         for (this._host.char = 1; this._host.char <= this._host.no_chars; this._host.charWorked[this._host.char] = 0, ++this._host.char)
         {
         }
         if (this._host.gamMode == 1)
         {
            this._host.AdjustSchedule();
         }
      }

      public function FindMatchNews():void
      {
         var lastWord:String = null;
         var adjective:String = null;
         var oldEvent:int = 0;
         var underdog:int = 0;
         this._host.negChar = 0;
         this._host.negTopic = 0;
         if (this._host.gamMode > 0 && this._host.matchState >= 0)
         {
            this._host.matchFinalist = 0;
            if (this._host.pEliminated[this._host.matchPlayer] > 0)
            {
               this._host.matchWinStyle = 6;
            }
            else
            {
               this._host.matchWinStyle = 0;
            }
            if (this._host.matchType > 0)
            {
               if (this._host.matchLoser == 0 || this._host.pEliminated[this._host.matchPlayer] == 0)
               {
                  this._host.matchLoser = this._host.matchPlayer;
               }
               do
               {
                  this._host.matchWinner = this._host.Rnd(1, this._host.no_wrestlers);
               }
               while (this._host.pEliminated[this._host.matchWinner] > 0 || this._host.pTeam[this._host.matchWinner] == this._host.pTeam[this._host.matchPlayer]);

            }
            this._host.pActive[this._host.matchPlayer] = 1;
            this._host.pActive[this._host.matchWinner] = 1;
            if (this._host.matchWinner == 0)
            {
               this._host.pActive[this._host.FindCharacter(this._host.gamOpponent[this._host.gamDate])] = 1;
            }
         }
         if (this._host.gamMode == 1 && this._host.matchPlayer <= this._host.no_wrestlers && this._host.matchWinner > 0 && this._host.matchType > 0 && this._host.matchLegit > 0 && this._host.gamResult[this._host.gamDate] == 0)
         {
            if (this._host.pTeam[this._host.matchWinner] == this._host.pTeam[this._host.matchPlayer])
            {
               this._host.gamResult[this._host.gamDate] = 1;
            }
            else
            {
               if (this._host.matchLoser == 0)
               {
                  this._host.matchLoser = this._host.matchPlayer;
               }
               this._host.gamResult[this._host.gamDate] = -1;
            }
         }
         this._host.revTime = this._host.matchMins + ":" + this._host.Dig(this._host.matchSecs);
         this._host.namer = this._host.DescribeMatch();
         if (this._host.namer == "One On One" && this._host.DescribeGimmick() != "")
         {
            this._host.namer = this._host.DescribeGimmick();
         }
         if (this._host.matchRated > 0)
         {
            adjective = this._host.entAdjective[this._host.Rnd(0, 2)][this._host.GetMatchRating(this._host.entTotal)];
            if (this._host.namer == "One On One")
            {
               this._host.namer = adjective;
            }
            else
            {
               this._host.namer = adjective + " " + this._host.namer;
            }
         }
         lastWord = this._host.LastWord(this._host.namer).toLowerCase();
         if (lastWord != "fight" && lastWord != "confrontation" && lastWord != "session" && lastWord != "royal" && lastWord != "contest" && lastWord != "war")
         {
            this._host.namer += " match";
         }
         if (this._host.matchWinner > 0)
         {
            this._host.char = this._host.pChar[this._host.matchWinner];
            this._host.v = this._host.pChar[this._host.matchLoser];
            this._host.revResult = this._host.charName[this._host.char] + " won a " + this._host.namer + " match";
            if (this._host.matchTeams > 0 && (this._host.no_wrestlers > 3 || this._host.matchWinner > 1))
            {
               this._host.revResult = this._host.FindTeamName(this._host.matchWinner) + " won a " + this._host.namer;
            }
            if (this._host.matchLoser > 0 && this._host.pTeam[this._host.matchLoser] != this._host.pTeam[this._host.matchWinner])
            {
               if (this._host.no_wrestlers <= 2)
               {
                  this._host.revResult = this._host.charName[this._host.char] + " defeated " + this._host.charName[this._host.v];
                  if (this._host.matchWinStyle == 1)
                  {
                     this._host.revResult = this._host.charName[this._host.char] + " pinned " + this._host.charName[this._host.v];
                  }
                  if (this._host.matchWinStyle == 2)
                  {
                     this._host.revResult = this._host.charName[this._host.char] + " made " + this._host.charName[this._host.v] + " submit";
                  }
                  if (this._host.matchWinStyle == 3)
                  {
                     this._host.revResult = this._host.charName[this._host.char] + " knocked out " + this._host.charName[this._host.v];
                  }
                  if (this._host.matchWinStyle == 4)
                  {
                     this._host.revResult = this._host.charName[this._host.char] + " beat " + this._host.charName[this._host.v] + " by stoppage";
                  }
                  if (this._host.matchWinStyle == 6)
                  {
                     this._host.revResult = this._host.charName[this._host.v] + " lost to " + this._host.charName[this._host.char] + " by DQ";
                  }
                  if (this._host.matchType >= 2 && this._host.matchType <= 4)
                  {
                     this._host.revResult = this._host.charName[this._host.char] + " beat " + this._host.charName[this._host.v] + " by " + this._host.pFalls[this._host.matchWinner] + " falls to " + this._host.pFalls[this._host.matchLoser];
                  }
                  if (this._host.namer != "One On One match")
                  {
                     this._host.revResult += " in a " + this._host.namer;
                  }
               }
               if (this._host.matchTeams > 0 && this._host.no_wrestlers > 3 && this._host.pTeam[this._host.matchWinner] != this._host.pTeam[this._host.matchLoser])
               {
                  this._host.revResult = this._host.FindTeamName(this._host.matchWinner) + " defeated " + this._host.FindTeamName(this._host.matchLoser);
                  if (this._host.matchType >= 2 && this._host.matchType <= 4)
                  {
                     this._host.revResult += " by " + this._host.teamFalls[this._host.pTeam[this._host.matchWinner]] + " falls to " + this._host.teamFalls[this._host.pTeam[this._host.matchLoser]];
                  }
                  this._host.revResult += " in a " + this._host.namer;
               }
            }
            if (this._host.gamSchedule[this._host.gamDate] == 4 && this._host.gamMode == 2)
            {
               if (this._host.gamSegment == 1)
               {
                  if (this._host.pTeam[this._host.matchLoser] != this._host.pTeam[this._host.matchWinner])
                  {
                     this._host.revResult = this._host.fedName[this._host.charFed[this._host.char]] + " defeated " + this._host.fedName[this._host.charFed[this._host.v]];
                  }
                  else
                  {
                     this._host.revResult = this._host.fedName[this._host.charFed[this._host.char]] + " won the war";
                  }
               }
               if (this._host.gamSegment == 2)
               {
                  this._host.revResult = this._host.charName[this._host.char] + " won the " + this._host.fedBeltName[this._host.charFed[this._host.gamChar]][1] + " Championship round";
               }
               if (this._host.gamSegment == 3)
               {
                  this._host.revResult = this._host.charName[this._host.char] + " won the " + this._host.fedBeltName[this._host.charFed[this._host.gamChar]][2] + " Championship round";
               }
               if (this._host.gamSegment == 4)
               {
                  this._host.revResult = this._host.FindTeamName(this._host.matchWinner) + " won the Tag Championship round";
               }
            }
            if (this._host.matchRated == 0)
            {
               if (this._host.matchType >= 2 && this._host.matchType <= 4)
               {
                  this._host.revResult += " after " + this._host.revTime;
               }
               else
               {
                  this._host.revResult += " at " + this._host.revTime;
               }
            }
         }
         else
         {
            this._host.revResult = "a " + this._host.namer + " failed to produce a winner";
            if (this._host.no_wrestlers <= 2)
            {
               this._host.revResult = this._host.charName[this._host.pChar[1]] + " and " + this._host.charName[this._host.pChar[2]] + " fought to a tie";
            }
            if (this._host.matchTeams > 0 && this._host.no_wrestlers >= 3)
            {
               this._host.revResult = this._host.FindTeamName(1) + " and " + this._host.FindTeamName(3) + " fought to a tie";
            }
            this._host.revResult += " after " + this._host.revTime;
            if (this._host.matchLegit == 0)
            {
               this._host.revResult = this._host.charName[this._host.pChar[1]] + " sparred with " + this._host.charName[this._host.pChar[2]] + "";
            }
         }
         if (this._host.gamMode == 2 && this._host.matchLegit > 0)
         {
            this._host.segDescription[this._host.gamSegment] = this._host.revResult;
            this._host.segTime[this._host.gamSegment] = this._host.matchMins * 60 + this._host.matchSecs;
            this._host.segScore[this._host.gamSegment] = this._host.entTotal;
            this._host.segHardcore[this._host.gamSegment] = this._host.entHardcore / this._host.entWorkers;
            if (this._host.segScore[this._host.gamSegment] < 1)
            {
               this._host.segScore[this._host.gamSegment] = 1;
            }
            if (this._host.matchWinner > 0)
            {
               this._host.segChar[this._host.gamSegment] = this._host.pChar[this._host.matchWinner];
            }
            else if (this._host.no_wrestlers <= 2)
            {
               this._host.segChar[this._host.gamSegment] = this._host.pChar[1];
            }
            if (this._host.no_wrestlers <= 4 || this._host.matchTeams > 0)
            {
               if (this._host.segScore[this._host.gamSegment] > this._host.gamBestMatchScore[this._host.gamDate])
               {
                  this._host.gamBestMatchScore[this._host.gamDate] = this._host.segScore[this._host.gamSegment];
                  if (this._host.matchWinner > 0)
                  {
                     this._host.gamBestMatchChar[this._host.gamDate] = this._host.pChar[this._host.matchWinner];
                  }
                  else
                  {
                     this._host.gamBestMatchChar[this._host.gamDate] = this._host.pChar[1];
                  }
                  this._host.gamBestMatchDescribe[this._host.gamDate] = this._host.segDescription[this._host.gamSegment];
               }
            }
            this._host.DescribeSegment(this._host.gamSegment, this._host.matchWinner);
            for (this._host.count = 1; this._host.count <= 5; this._host.segCardText[this._host.gamSegment][this._host.count] = this._host.cardText[this._host.gamSegment][this._host.count], ++this._host.count)
            {
            }
            this._host.segCardHighlight[this._host.gamSegment] = this._host.cardWinlight[this._host.gamSegment];
            this._host.gamSaved = 0;
         }
         this._host.revContext = "In all the latest action from ";
         if (this._host.gamMode == 2)
         {
            this._host.revContext = "In the " + this._host.DescribeNumber(this._host.CountSegments()) + " segment of ";
            if (this._host.CountSegments() == 1)
            {
               this._host.revContext = "In the opening segment of ";
            }
            if (this._host.gamSegment == 1)
            {
               this._host.revContext = "In the main event of ";
            }
         }
         if (this._host.fed > 0 && this._host.gamSchedule[this._host.gamDate] != 4)
         {
            this._host.revContext += this._host.fedName[this._host.fed] + "\'s ";
            if (this._host.fed == 7 && this._host.gamSchedule[this._host.gamDate] <= 2)
            {
               if (this._host.gamSchedule[this._host.gamDate] == 1)
               {
                  this._host.revContext += "training session";
               }
               if (this._host.gamSchedule[this._host.gamDate] == 2)
               {
                  this._host.revContext += "public show";
               }
            }
            else
            {
               this._host.revContext += this._host.textEvent[this._host.gamSchedule[this._host.gamDate]];
            }
         }
         else
         {
            this._host.revContext += "the " + this._host.textEvent[this._host.gamSchedule[this._host.gamDate]] + " event";
         }
         if (this._host.fed == 7 && this._host.gamSchedule[this._host.gamDate] == 1)
         {
            this._host.revContext += ",";
         }
         else
         {
            this._host.revContext += " before " + this._host.DisplayFigure(this._host.gamAttendance) + " fans,";
         }
         if (this._host.matchLegit <= 0)
         {
            this._host.revContext = "In all the latest gossip from behind the scenes,";
         }
         this._host.no_events = 0;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
         {
            this._host.char = this._host.pChar[this._host.cyc];
            this._host.ResetOldStats(this._host.char);
            this._host.charHealth[this._host.char] = int(this._host.pHealth[this._host.cyc] / (this._host.optLength * 5000) * 100);
            this._host.ResetNewStats(this._host.char);
            this._host.charEvent[this._host.char] = 0;
            if (this._host.pActive[this._host.cyc] != 0)
            {
               this._host.factor = 0.25 + Math.random() / 4;
               if (this._host.gamMode == 2)
               {
                  this._host.factor /= 2;
               }
               this._host.charNewHealth[this._host.char] += int(this._host.charStat[this._host.char][5] * this._host.factor);
               if (this._host.charNewHealth[this._host.char] > this._host.charOldHealth[this._host.char])
               {
                  this._host.charNewHealth[this._host.char] = this._host.charOldHealth[this._host.char];
               }
               if (this._host.matchLegit == 0 && this._host.charNewHealth[this._host.char] > this._host.charOldHealth[this._host.char] - 25)
               {
                  this._host.charNewHealth[this._host.char] = this._host.charOldHealth[this._host.char] - 25;
               }
               if (this._host.pRole[this._host.cyc] == 1)
               {
                  if (this._host.matchLegit > 0)
                  {
                     if (this._host.charWorked[this._host.char] < 0)
                     {
                        this._host.charWorked[this._host.char] = 0;
                     }
                     this._host.charWorked[this._host.char] += 1;
                  }
                  if (this._host.matchMins > this._host.optLength || this._host.matchLegit == 0 && this._host.matchMins > 0)
                  {
                     for (this._host.count = 2; this._host.count <= 7; ++this._host.count)
                     {
                        if (this._host.Rnd(0, 1) == 0 || this._host.matchLegit == 0)
                        {
                           this._host.charNewStat[this._host.char][this._host.count] += this._host.Rnd(-1, 1);
                        }
                        if (this._host.charPeaked[this._host.char] > 0 && this._host.count >= 2 && this._host.count <= 6)
                        {
                           if (this._host.charNewStat[this._host.char][this._host.count] > this._host.charOldStat[this._host.char][this._host.count])
                           {
                              this._host.charNewStat[this._host.char][this._host.count] = this._host.charOldStat[this._host.char][this._host.count];
                           }
                        }
                        if (this._host.matchLegit == 0 && this._host.charNewStat[this._host.char][this._host.count] < this._host.charOldStat[this._host.char][this._host.count])
                        {
                           this._host.charNewStat[this._host.char][this._host.count] = this._host.charOldStat[this._host.char][this._host.count];
                        }
                        if (this._host.charOldStat[this._host.char][this._host.count] < 99 && this._host.charNewStat[this._host.char][this._host.count] > this._host.charOldStat[this._host.char][this._host.count] && this._host.charEvent[this._host.char] == 0)
                        {
                           this._host.charEvent[this._host.char] = -(100 + this._host.count);
                        }
                     }
                  }
                  oldEvent = int(this._host.charEvent[this._host.char]);
                  if (this._host.matchWinner > 0 && this._host.pTeam[this._host.cyc] == this._host.pTeam[this._host.matchWinner] && this._host.matchType > 0 && this._host.matchWinStyle > 0 && this._host.matchLegit != 0)
                  {
                     this._host.charEvent[this._host.char] = -1;
                     this._host.WinEffects(this._host.char, 1);
                     if (this._host.matchLegit < 0)
                     {
                        this._host.charEvent[this._host.char] = -35;
                        this._host.charStat[this._host.char][6] += this._host.Rnd(0, 1);
                        this._host.charStat[this._host.char][7] -= this._host.Rnd(0, 1);
                     }
                     if (this._host.matchReward == 3 && this._host.matchWinStyle != 6 && this._host.matchLegit > 0)
                     {
                        if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][3] || this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][4])
                        {
                           this._host.WinEffects(this._host.char, 1);
                        }
                     }
                     if (this._host.matchWinner == this._host.cyc && this._host.matchLegit > 0)
                     {
                        if (this._host.matchWinStyle != 6)
                        {
                           if (this._host.no_wrestlers > 2 && (this._host.matchTeams <= 0 || this._host.no_wrestlers > 3))
                           {
                              this._host.charEvent[this._host.char] = -2;
                              this._host.WinEffects(this._host.char, 1);
                           }
                           if (this._host.no_wrestlers > 4)
                           {
                              this._host.charEvent[this._host.char] = -2;
                              this._host.WinEffects(this._host.char, 1);
                           }
                           if (this._host.gamSchedule[this._host.gamDate] > 1)
                           {
                              this._host.charEvent[this._host.char] = -3;
                              this._host.WinEffects(this._host.char, 1);
                           }
                           if (this._host.FindUnderdog(this._host.cyc, this._host.matchLoser) == this._host.cyc)
                           {
                              this._host.charEvent[this._host.char] = -4;
                              this._host.WinEffects(this._host.char, 1);
                           }
                           if (this._host.FindSquash())
                           {
                              this._host.charEvent[this._host.char] = -5;
                              this._host.WinEffects(this._host.char, 1);
                           }
                           if (this._host.matchReward >= 1 && this._host.matchReward <= 2 && this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][this._host.matchReward])
                           {
                              this._host.charEvent[this._host.char] = -(5 + this._host.matchReward);
                              this._host.WinEffects(this._host.char, 1);
                           }
                           if (this._host.matchReward == 3)
                           {
                              if (this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][3] || this._host.char == this._host.fedChamp[this._host.charFed[this._host.char]][4])
                              {
                                 this._host.charEvent[this._host.char] = -8;
                              }
                           }
                        }
                        if (this._host.charFed[this._host.char] != this._host.charFed[this._host.pChar[this._host.matchLoser]] && this._host.charFed[this._host.pChar[this._host.matchLoser]] != 7 && this._host.charFed[this._host.char] > 0 && this._host.charFed[this._host.pChar[this._host.matchLoser]] > 0)
                        {
                           this._host.charEvent[this._host.char] = -9;
                           this._host.WinEffects(this._host.char, 1);
                           this._host.fedPop[this._host.charFed[this._host.char]] = int(this._host.fedPop[this._host.charFed[this._host.char]]) + 1;
                        }
                     }
                  }
                  if (this._host.charEvent[this._host.char] != oldEvent && this._host.charNewStat[this._host.char][1] == this._host.charOldStat[this._host.char][1])
                  {
                     if (this._host.charEvent[this._host.char] > -6 || this._host.charEvent[this._host.char] < -9 || this._host.char == this._host.fedOldChamp[this._host.charFed[this._host.char]][this._host.matchReward])
                     {
                        this._host.charEvent[this._host.char] = oldEvent;
                     }
                  }
                  oldEvent = int(this._host.charEvent[this._host.char]);
                  if (this._host.matchWinner > 0 && this._host.pTeam[this._host.cyc] != this._host.pTeam[this._host.matchWinner] && this._host.matchType > 0 && this._host.fed != 8 && this._host.matchLegit != 0)
                  {
                     this._host.charEvent[this._host.char] = -21;
                     this._host.WinEffects(this._host.char, -1);
                     if (this._host.matchLegit < 0)
                     {
                        this._host.charEvent[this._host.char] = -34;
                        this._host.charStat[this._host.char][6] -= this._host.Rnd(0, 1);
                        this._host.charStat[this._host.char][7] -= this._host.Rnd(0, 1);
                     }
                     if (this._host.matchLoser == this._host.cyc && this._host.matchLegit > 0)
                     {
                        if (this._host.matchWinStyle > 0 && this._host.matchWinStyle != 6)
                        {
                           if (this._host.no_wrestlers > 2 && (this._host.matchTeams <= 0 || this._host.no_wrestlers > 3))
                           {
                              this._host.charEvent[this._host.char] = -22;
                              this._host.WinEffects(this._host.char, -1);
                           }
                           if (this._host.no_wrestlers > 4)
                           {
                              this._host.charEvent[this._host.char] = -22;
                              this._host.WinEffects(this._host.char, -1);
                           }
                           if (this._host.gamSchedule[this._host.gamDate] > 1)
                           {
                              this._host.charEvent[this._host.char] = -23;
                              this._host.WinEffects(this._host.char, -1);
                           }
                           if (this._host.FindUnderdog(this._host.matchWinner, this._host.cyc) == this._host.matchWinner)
                           {
                              this._host.charEvent[this._host.char] = -24;
                              this._host.WinEffects(this._host.char, -1);
                           }
                           if (this._host.FindSquash())
                           {
                              this._host.charEvent[this._host.char] = -25;
                              this._host.WinEffects(this._host.char, -1);
                           }
                           if (this._host.matchReward >= 1 && this._host.matchReward <= 2 && this._host.char == this._host.fedOldChamp[this._host.charFed[this._host.char]][this._host.matchReward])
                           {
                              this._host.charEvent[this._host.char] = -(25 + this._host.matchReward);
                              this._host.WinEffects(this._host.char, -1);
                           }
                           if (this._host.matchReward == 3)
                           {
                              if (this._host.char == this._host.fedOldChamp[this._host.charFed[this._host.char]][3] || this._host.char == this._host.fedOldChamp[this._host.charFed[this._host.char]][4])
                              {
                                 this._host.charEvent[this._host.char] = -28;
                                 this._host.WinEffects(this._host.char, -1);
                              }
                           }
                        }
                        if (this._host.charFed[this._host.char] != this._host.charFed[this._host.pChar[this._host.matchWinner]] && this._host.charFed[this._host.char] != 7 && this._host.charFed[this._host.char] > 0 && this._host.charFed[this._host.pChar[this._host.matchWinner]] > 0)
                        {
                           this._host.charEvent[this._host.char] = -29;
                           this._host.WinEffects(this._host.char, -1);
                           this._host.fedPop[this._host.charFed[this._host.char]] = int(this._host.fedPop[this._host.charFed[this._host.char]]) - 1;
                        }
                     }
                  }
                  if (this._host.charEvent[this._host.char] != oldEvent && this._host.charNewStat[this._host.char][1] == this._host.charOldStat[this._host.char][1])
                  {
                     this._host.charEvent[this._host.char] = oldEvent;
                  }
                  if (this._host.fed >= 1 && this._host.fed != 7 && this._host.matchLegit > 0 && this._host.matchType > 0)
                  {
                     if (this._host.charOldStat[this._host.char][1] < 60 && this._host.charNewStat[this._host.char][1] <= this._host.charOldStat[this._host.char][1])
                     {
                        this._host.WinEffects(this._host.char, 1);
                        if (this._host.charNewStat[this._host.char][1] >= this._host.charOldStat[this._host.char][1])
                        {
                           this._host.charEvent[this._host.char] = -11;
                        }
                     }
                  }
                  if (this._host.fed == 8)
                  {
                     this._host.charNewStat[this._host.char][1] += 1;
                     this._host.charNewStat[this._host.char][8] += 1;
                     if (this._host.charEvent[this._host.char] == 0 || this._host.charEvent[this._host.char] == -11)
                     {
                        this._host.charEvent[this._host.char] = -12;
                     }
                  }
                  if (this._host.matchLegit > 0 && this._host.charOldStat[this._host.char][1] <= 50 && this._host.charNewStat[this._host.char][1] <= this._host.charOldStat[this._host.char][1])
                  {
                     this._host.charEvent[this._host.char] = -31;
                     this._host.WinEffects(this._host.char, -1);
                  }
                  if (this._host.gamMode == 1 && this._host.matchLegit > 0)
                  {
                     if (this._host.no_wrestlers == 2 && this._host.matchMins >= 5 + this._host.optLength || this._host.matchTeams > 0 && this._host.no_wrestlers == 4 && this._host.matchMins >= 10)
                     {
                        if (this._host.matchType == 1 || this._host.matchType == 5 || this._host.teamFalls[this._host.pTeam[this._host.matchLoser]] >= this._host.teamFalls[this._host.pTeam[this._host.matchWinner]] - 1)
                        {
                           if (this._host.pHealth[this._host.teamLegal[1]] < 500 * this._host.optLength && this._host.pHealth[this._host.teamLegal[2]] < 500 * this._host.optLength && this._host.fed != 8)
                           {
                              this._host.charEvent[this._host.char] = -14;
                              this._host.WinEffects(this._host.char, 1);
                           }
                        }
                     }
                  }
                  if (this._host.gamMode == 2 && this._host.matchLegit > 0 && this._host.gamSchedule[this._host.gamDate] != 4)
                  {
                     if (this._host.no_wrestlers <= 4)
                     {
                        if (this._host.charStat[this._host.char][1] >= 60 && this._host.entTotal < this._host.charStat[this._host.char][1] * 25)
                        {
                           this._host.WinEffects(this._host.char, -1);
                           if (this._host.charNewStat[this._host.char][1] <= this._host.charOldStat[this._host.char][1])
                           {
                              if ((this._host.charEvent[this._host.char] > -6 || this._host.charEvent[this._host.char] < -9) && this._host.charEvent[this._host.char] != -29)
                              {
                                 this._host.charEvent[this._host.char] = -15;
                              }
                           }
                        }
                        if (this._host.entTotal > this._host.charStat[this._host.char][1] * 60)
                        {
                           this._host.WinEffects(this._host.char, 1);
                           if (this._host.charNewStat[this._host.char][1] >= this._host.charOldStat[this._host.char][1])
                           {
                              if ((this._host.charEvent[this._host.char] > -6 || this._host.charEvent[this._host.char] < -9) && this._host.charEvent[this._host.char] != -29)
                              {
                                 this._host.charEvent[this._host.char] = -14;
                              }
                           }
                        }
                     }
                  }
                  oldEvent = int(this._host.charEvent[this._host.char]);
                  if (this._host.matchLegit > 0 && this._host.matchType == 5 && this._host.matchWinner > 0 && this._host.cyc != this._host.matchWinner)
                  {
                     if (this._host.no_wrestlers >= 4 && this._host.matchTeams <= 0 || this._host.no_wrestlers >= 6 && this._host.matchTeams > 0)
                     {
                        if (this._host.pFalls[this._host.cyc] > 1)
                        {
                           this._host.charEvent[this._host.char] = -37;
                           this._host.WinEffects(this._host.char, 1);
                        }
                        if (this._host.pTeam[this._host.cyc] != this._host.pTeam[this._host.matchWinner])
                        {
                           if (this._host.pFalls[this._host.cyc] > 0)
                           {
                              this._host.charEvent[this._host.char] = -37;
                              this._host.WinEffects(this._host.char, 1);
                           }
                           if (this._host.matchFinalist == this._host.cyc)
                           {
                              this._host.charEvent[this._host.char] = -36;
                              this._host.WinEffects(this._host.char, 1);
                           }
                        }
                     }
                  }
                  if (this._host.charEvent[this._host.char] != oldEvent && this._host.charNewStat[this._host.char][1] < this._host.charOldStat[this._host.char][1])
                  {
                     this._host.charEvent[this._host.char] = oldEvent;
                  }
                  if (this._host.matchLegit > 0 && this._host.matchMins > this._host.optLength * 2 && this._host.no_wrestlers == 2 && this._host.matchLegit > 0 && this._host.matchWinner == 0 && this._host.matchType > 0 && this._host.fed != 8)
                  {
                     underdog = this._host.FindUnderdog(1, 2);
                     if (underdog > 0)
                     {
                        if (underdog == this._host.cyc)
                        {
                           this._host.WinEffects(this._host.char, 1);
                           if (this._host.charNewStat[this._host.char][1] > this._host.charOldStat[this._host.char][1])
                           {
                              this._host.charEvent[this._host.char] = -10;
                           }
                        }
                        else
                        {
                           this._host.WinEffects(this._host.char, -1);
                           if (this._host.charNewStat[this._host.char][1] < this._host.charOldStat[this._host.char][1])
                           {
                              this._host.charEvent[this._host.char] = -30;
                           }
                        }
                     }
                  }
                  if (this._host.matchTeams == 2 && this._host.pActive[this._host.cyc] > 0 && this._host.pActive[this._host.cyc] <= 1000 && this._host.matchMins >= this._host.optLength)
                  {
                     this._host.charStat[this._host.char][7] -= this._host.Rnd(0, 1);
                     if (this._host.pActive[this._host.cyc] <= 100)
                     {
                        this._host.charStat[this._host.char][8] = this._host.charStat[this._host.char][8] - 1;
                     }
                     else
                     {
                        this._host.charStat[this._host.char][8] -= this._host.Rnd(0, 1);
                     }
                     if (this._host.charNewStat[this._host.char][8] <= this._host.charOldStat[this._host.char][8])
                     {
                        this._host.charEvent[this._host.char] = -75;
                     }
                  }
                  if (this._host.matchLegit > 0 && this._host.charNewStat[this._host.char][1] > this._host.charOldStat[this._host.char][1])
                  {
                     if (this._host.gamSchedule[this._host.gamDate] == 1)
                     {
                        if (this._host.charNewStat[this._host.char][1] >= this._host.fedPop[this._host.charFed[this._host.char]] && this._host.charNewStat[this._host.char][1] < this._host.fedPop[this._host.charFed[this._host.char]] + 5)
                        {
                           if (this._host.charOldStat[this._host.char][1] < this._host.fedPop[this._host.charFed[this._host.char]])
                           {
                              this._host.charNewStat[this._host.char][1] = this._host.fedPop[this._host.charFed[this._host.char]];
                           }
                           else
                           {
                              this._host.charNewStat[this._host.char][1] = this._host.charOldStat[this._host.char][1] + this._host.Rnd(0, 1);
                           }
                           if (this._host.charNewStat[this._host.char][1] == this._host.charOldStat[this._host.char][1])
                           {
                              this._host.charEvent[this._host.char] = -18;
                              this._host.charOldStat[this._host.char][8] -= this._host.Rnd(0, 1);
                           }
                        }
                        if (this._host.charNewStat[this._host.char][1] >= this._host.fedPop[this._host.charFed[this._host.char]] + 5)
                        {
                           this._host.charNewStat[this._host.char][1] = this._host.fedPop[this._host.charFed[this._host.char]] + 5;
                           if (this._host.charOldStat[this._host.char][1] > this._host.fedPop[this._host.charFed[this._host.char]] + 5)
                           {
                              this._host.charNewStat[this._host.char][1] = this._host.charOldStat[this._host.char][1];
                           }
                           this._host.charEvent[this._host.char] = -19;
                           this._host.charOldStat[this._host.char][8] -= this._host.Rnd(0, 1);
                        }
                     }
                  }
                  this._host.randy = this._host.Rnd(0, this._host.charStat[this._host.char][5]);
                  if (this._host.randy <= 1 && this._host.pInjured[this._host.cyc] == 0 && this._host.charHealth[this._host.char] > 25 && this._host.matchMins >= this._host.optLength)
                  {
                     this._host.charNewHealth[this._host.char] = 0;
                     this._host.charEvent[this._host.char] = -46;
                  }
                  if (this._host.gamMode == 2)
                  {
                     if (this._host.matchLegit > 0 && this._host.charInjured[this._host.char] > 0 && this._host.Rnd(50, 110) > this._host.charStat[this._host.char][7])
                     {
                        this._host.charNewStat[this._host.char][7] -= this._host.Rnd(0, 1);
                        this._host.charNewStat[this._host.char][8] = this._host.charNewStat[this._host.char][8] - 1;
                        if (this._host.charNewStat[this._host.char][8] < this._host.charOldStat[this._host.char][8])
                        {
                           this._host.charEvent[this._host.char] = -67;
                        }
                     }
                     if (this._host.matchLegit > 0 && this._host.charWorked[this._host.char] >= 2 && this._host.Rnd(50, 110) > this._host.charStat[this._host.char][7])
                     {
                        this._host.charNewStat[this._host.char][7] -= this._host.Rnd(0, 1);
                        this._host.charNewStat[this._host.char][8] = this._host.charNewStat[this._host.char][8] - 1;
                        if (this._host.charNewStat[this._host.char][8] < this._host.charOldStat[this._host.char][8])
                        {
                           this._host.charEvent[this._host.char] = -66;
                        }
                     }
                     this._host.chance = (this._host.charStat[this._host.char][7] - 30) * (this._host.no_wrestlers * 2);
                     this._host.randy = this._host.Rnd(0, this._host.chance);
                     if (this._host.randy >= 1 && this._host.randy <= this._host.no_wrestlers && this._host.randy != this._host.cyc)
                     {
                        this._host.BecomeEnemies(this._host.char, this._host.pChar[this._host.randy], 1);
                        this._host.charNewStat[this._host.char][7] = this._host.charNewStat[this._host.char][7] - 1;
                        this._host.charNewStat[this._host.char][8] = this._host.charNewStat[this._host.char][8] - 1;
                        this._host.charEvent[this._host.char] = -73;
                     }
                     this._host.chance = (120 - this._host.charStat[this._host.char][7]) * (this._host.no_wrestlers * 2);
                     this._host.randy = this._host.Rnd(0, this._host.chance);
                     if (this._host.randy >= 1 && this._host.randy <= this._host.no_wrestlers && this._host.randy != this._host.cyc)
                     {
                        this._host.BecomeFriends(this._host.char, this._host.pChar[this._host.randy], 1);
                        this._host.charNewStat[this._host.char][7] += 1;
                        this._host.charNewStat[this._host.char][8] += 1;
                        this._host.charEvent[this._host.char] = -74;
                     }
                     this._host.randy = this._host.Rnd(0, (this._host.charStat[this._host.char][7] - 30) * this._host.no_wrestlers);
                     if (this._host.randy <= 1 && this._host.pTeam[this._host.cyc] != this._host.pTeam[this._host.matchWinner])
                     {
                        this._host.charEvent[this._host.char] = -71;
                        this._host.charNewStat[this._host.char][7] = this._host.charNewStat[this._host.char][7] - 1;
                        this._host.charNewStat[this._host.char][8] = this._host.charNewStat[this._host.char][8] - 1;
                     }
                     if (this._host.randy == 2)
                     {
                        this._host.charEvent[this._host.char] = -72;
                        this._host.charNewStat[this._host.char][7] = this._host.charNewStat[this._host.char][7] - 1;
                        this._host.charNewStat[this._host.char][8] += 1;
                     }
                  }
                  if (this._host.charHeel[this._host.char] != this._host.charOldHeel[this._host.char])
                  {
                     this._host.charEvent[this._host.char] = -63;
                  }
                  if (this._host.gamMode == 1 && this._host.char == this._host.gamChar || this._host.gamMode == 2 && this._host.cyc == 1)
                  {
                     if (this._host.promoConsequence == 1)
                     {
                        this._host.charNewStat[this._host.char][1] += this._host.Rnd(1, 5);
                        this._host.charNewStat[this._host.char][7] += this._host.Rnd(1, 5);
                        this._host.charNewStat[this._host.char][8] += this._host.Rnd(1, 5);
                        this._host.charEvent[this._host.char] = -76;
                     }
                  }
                  if (this._host.promoShoot == this._host.cyc)
                  {
                     this._host.fedPop[this._host.charFed[this._host.char]] = this._host.fedPop[this._host.charFed[this._host.char]] - 1;
                     this._host.charNewStat[this._host.char][1] += 1;
                     this._host.charNewStat[this._host.char][7] = this._host.charNewStat[this._host.char][7] - 1;
                     this._host.charNewStat[this._host.char][8] += this._host.Rnd(-1, 1);
                     this._host.charEvent[this._host.char] = -70;
                  }
                  if (this._host.gamMode == 2 && this._host.promoNonsense == this._host.cyc)
                  {
                     this._host.WinEffects(this._host.char, -1);
                     this._host.charEvent[this._host.char] = -68;
                  }
                  if (this._host.promoScrewUp == this._host.cyc)
                  {
                     this._host.WinEffects(this._host.char, -1);
                     this._host.charEvent[this._host.char] = -69;
                  }
                  if (this._host.matchReward == 5 && this._host.matchWinner > 0 && this._host.pTeam[this._host.cyc] != this._host.pTeam[this._host.matchWinner])
                  {
                     this._host.charEvent[this._host.char] = -60;
                     this._host.charEditBlock[this._host.char] = 1;
                     this._host.charNewStat[this._host.char][8] -= this._host.Rnd(0, 5);
                  }
                  if (this._host.matchReward == 6 && this._host.matchWinner > 0 && this._host.pTeam[this._host.cyc] != this._host.pTeam[this._host.matchWinner])
                  {
                     if (this._host.gamMode == 2)
                     {
                        this._host.charVacant[this._host.char] = 4;
                     }
                     else
                     {
                        if (this._host.charFed[this._host.char] == 7)
                        {
                           if (this._host.gamMode == 1)
                           {
                              this._host.MoveChar(this._host.char, 0);
                           }
                           else
                           {
                              this._host.MoveChar(this._host.char, 8);
                           }
                        }
                        else
                        {
                           this._host.MoveChar(this._host.char, 7);
                        }
                        this._host.charNewContract[this._host.char] = this._host.charContract[this._host.char];
                        this._host.charContract[this._host.char] = this._host.charOldContract[this._host.char];
                        this._host.charNewSalary[this._host.char] = this._host.charSalary[this._host.char];
                        this._host.charSalary[this._host.char] = this._host.charOldSalary[this._host.char];
                        this._host.charNewStat[this._host.char][8] -= this._host.Rnd(0, 5);
                     }
                     this._host.charEvent[this._host.char] = -61;
                  }
               }
               if (this._host.gamMode == 1 && this._host.matchLegit != 0 && this._host.matchLoser == this._host.cyc && this._host.matchWinStyle == 0)
               {
                  this._host.charEvent[this._host.char] = -20;
                  this._host.WinEffects(this._host.char, -5);
               }
               if (this._host.pRole[this._host.cyc] != 1 && this._host.charWorked[this._host.char] == 0)
               {
                  this._host.charWorked[this._host.char] = -1;
               }
               if (this._host.pRole[this._host.cyc] == 2)
               {
                  if (this._host.cyc > this._host.no_wrestlers + this._host.no_refs + this._host.no_managers && this._host.pRole[this._host.cyc] == 2 && this._host.pClient[this._host.cyc] == 0 && this._host.matchLegit > 0)
                  {
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        this._host.charEvent[this._host.char] = -62;
                        this._host.WinEffects(this._host.char, 1);
                        this._host.charNewStat[this._host.char][7] -= this._host.Rnd(0, 1);
                     }
                  }
                  if (this._host.gamMode == 1 && this._host.cyc <= this._host.no_wrestlers + this._host.no_refs + this._host.no_managers && this._host.matchLegit > 0 && this._host.matchLoser > 0)
                  {
                     if (this._host.Rnd(0, 1) == 0 && this._host.matchWinner > 0 && this._host.matchWinner == this._host.pClient[this._host.cyc])
                     {
                        this._host.charEvent[this._host.char] = -13;
                        this._host.charNewStat[this._host.char][8] += 1;
                     }
                     if (this._host.Rnd(0, 1) == 0 && this._host.matchLoser > 0 && this._host.matchLoser == this._host.pClient[this._host.cyc])
                     {
                        this._host.charEvent[this._host.char] = -33;
                        this._host.charNewStat[this._host.char][8] = this._host.charNewStat[this._host.char][8] - 1;
                     }
                  }
               }
               if (this._host.gamPromo[this._host.gamDate] == 238 && this._host.char == this._host.gamChar)
               {
                  this._host.charEvent[this._host.char] = -65;
                  this._host.charNewStat[this._host.char][1] -= this._host.Rnd(1, 5);
                  this._host.charNewStat[this._host.char][7] -= this._host.Rnd(1, 5);
                  this._host.charNewStat[this._host.char][8] -= this._host.Rnd(0, 1);
               }
               if (this._host.pRole[this._host.cyc] == 1 && this._host.matchBannedMove == this._host.cyc)
               {
                  this._host.charEvent[this._host.char] = -64;
                  this._host.charNewStat[this._host.char][1] += this._host.Rnd(0, 1);
                  this._host.charNewStat[this._host.char][7] = this._host.charNewStat[this._host.char][7] - 1;
                  this._host.charNewStat[this._host.char][8] -= this._host.Rnd(0, 1);
               }
               if (this._host.pInjured[this._host.cyc] == 0 && this._host.pBlood[this._host.cyc] > 0)
               {
                  this._host.chance = 20 / this._host.pBlood[this._host.cyc];
                  this._host.randy = this._host.Rnd(0, this._host.chance);
                  if (this._host.randy == 0)
                  {
                     this._host.charInjured[this._host.char] = 1;
                     this._host.charInjuryTime[this._host.char] = 1;
                     this._host.charNewHealth[this._host.char] = 0;
                     this._host.charNewStat[this._host.char][6] = this._host.charNewStat[this._host.char][6] - 1;
                     this._host.charNewStat[this._host.char][8] = this._host.charNewStat[this._host.char][8] - 1;
                     this._host.charEvent[this._host.char] = -45;
                  }
               }
               if (this._host.pInjured[this._host.cyc] > 0 && this._host.charInjured[this._host.char] == 0)
               {
                  this._host.randy = this._host.Rnd(0, 10);
                  if (this._host.randy == 0)
                  {
                     this._host.pInjured[this._host.cyc] = 0;
                     this._host.charNewStat[this._host.char][8] += 1;
                     this._host.charEvent[this._host.char] = -40;
                  }
                  if (this._host.randy >= 1 && this._host.randy <= 6)
                  {
                     this._host.ApplyInjury(this._host.char, this._host.pInjured[this._host.cyc], 1);
                     this._host.charEvent[this._host.char] = -41;
                  }
                  if (this._host.randy >= 7 && this._host.randy <= 8)
                  {
                     this._host.ApplyInjury(this._host.char, this._host.pInjured[this._host.cyc], 2);
                     this._host.charEvent[this._host.char] = -42;
                  }
                  if (this._host.randy == 9)
                  {
                     this._host.ApplyInjury(this._host.char, this._host.pInjured[this._host.cyc], 99);
                     this._host.charEvent[this._host.char] = -43;
                  }
                  if (this._host.gamMode == 1 && this._host.char != this._host.gamBooker || this._host.gamMode == 2 && this._host.char != this._host.gamWrestler)
                  {
                     if (this._host.randy == 10)
                     {
                        this._host.charEvent[this._host.char] = -44;
                     }
                  }
               }
               if (this._host.charEvent[this._host.char] != 0 || this._host.pRole[this._host.cyc] == 1 && this._host.charEvent[this._host.char] == 0)
               {
                  this._host.AddEvent(this._host.char, this._host.charEvent[this._host.char]);
               }
            }
         }
         if (this._host.matchLegit > 0 && this._host.gamMeetings <= 4 && this._host.negChar == 0 && this._host.negTopic == 0)
         {
            if (this._host.gamMode == 2)
            {
               this._host.FindBookedMatchMeetings();
            }
            else
            {
               this._host.FindMatchMeetings();
            }
         }
      }

      public function AddEvent(char:int, newsEvent:int):void
      {
         var f:int = 0;
         var leader:int = 0;
         var randy:int = 0;
         var age:int = 0;
         trace("Adding event " + newsEvent);
         randy = 0;
         if (this._host.charFed[char] > 0 || char == 0 || newsEvent == 310)
         {
            this._host.no_events += 1;
            this._host.eEvent[this._host.no_events] = newsEvent;
            this._host.charEvent[char] = newsEvent;
            this._host.eText[this._host.no_events] = "";
            this._host.eHeadline[this._host.no_events] = this._host.charName[char];
            this._host.eSubline[this._host.no_events] = "";
            this._host.eReaction[this._host.no_events] = 0;
            this._host.eBG[this._host.no_events] = 0;
            this._host.eZoom[this._host.no_events] = this._host.Rnd(0, 3);
            this._host.eChar[this._host.no_events] = new Array();
            this._host.eCostume[this._host.no_events] = new Array();
            this._host.eAnim[this._host.no_events] = new Array();
            this._host.eDir[this._host.no_events] = new Array();
            this._host.eChar[this._host.no_events][1] = char;
            this._host.eChar[this._host.no_events][2] = char;
            for (this._host.v = 1; this._host.v <= 2; ++this._host.v)
            {
               if (char > 0)
               {
                  this._host.eCostume[this._host.no_events][this._host.v] = this._host.charRole[char];
               }
               else
               {
                  this._host.eCostume[this._host.no_events][this._host.v] = 2;
               }
               this._host.eAnim[this._host.no_events][this._host.v] = this._host.GetTaunt(this._host.tauntNews);
               this._host.eDir[this._host.no_events][this._host.v] = this._host.Rnd(120, 225);
            }
            this._host.g = this._host.charGender[char];
            age = this._host.CareerAge(char);
            if (newsEvent == -108)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s happiness has risen to " + this._host.charNewStat[char][8] + "% after participating in that match.";
            }
            if (newsEvent == -107)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s attitude has risen to " + this._host.charNewStat[char][7] + "% after participating in that match.";
            }
            if (newsEvent == -106)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s toughness has risen to " + this._host.charNewStat[char][6] + "% after participating in that match.";
            }
            if (newsEvent == -105)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s stamina has risen to " + this._host.charNewStat[char][5] + "% after participating in that match.";
            }
            if (newsEvent == -104)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s agility has risen to " + this._host.charNewStat[char][4] + "% after participating in that match.";
            }
            if (newsEvent == -103)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s skill has risen to " + this._host.charNewStat[char][3] + "% after participating in that match.";
            }
            if (newsEvent == -102)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s strength has risen to " + this._host.charNewStat[char][2] + "% after participating in that match.";
            }
            if (newsEvent == -76)
            {
               this._host.eAnim[this._host.no_events][1] = this._host.animID[0] + 25;
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has garnered the attention of the media after coming out as a homosexual!";
            }
            if (newsEvent == -75)
            {
               if (this._host.pActive[this._host.cyc] <= 100)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " is upset that " + this._host.He[this._host.g].toLowerCase() + " wasn\'t tagged into that match!";
               }
               if (this._host.pActive[this._host.cyc] > 100)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " is upset that " + this._host.He[this._host.g].toLowerCase() + " was barely used in that match.";
               }
            }
            if (newsEvent == -74)
            {
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][5];
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has become good friends with " + this._host.charName[this._host.charRelationship[char][5]] + " after working that match!";
            }
            if (newsEvent == -73)
            {
               this._host.eSubline[this._host.no_events] = "Afterburn";
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][6];
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has fallen out with " + this._host.charName[this._host.charRelationship[char][6]] + " after working that match!";
            }
            if (newsEvent == -72)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has decided to go home early now that " + this._host.His[this._host.g].toLowerCase() + " match is over and will not be available for the rest of the show.";
               this._host.charVacant[char] = 1;
            }
            if (newsEvent == -71)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " was upset about the outcome of that match and has stormed out of the arena!";
               this._host.charVacant[char] = this._host.Rnd(1, 2);
            }
            if (newsEvent == -70)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s controversial remarks have made " + this._host.Him[this._host.g].toLowerCase() + " the talk of the industry!";
            }
            if (newsEvent == -69)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " is embarrassed that " + this._host.He[this._host.g].toLowerCase() + " stumbled over " + this._host.His[this._host.g].toLowerCase() + " words in that promo!";
            }
            if (newsEvent == -68)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " is embarrassed to have taken part in a promo that didn\'t make any sense!";
            }
            if (newsEvent == -67)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " is upset about being made to work through an injury!";
            }
            if (newsEvent == -66)
            {
               if (this._host.charWorked[char] == 2)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " is upset about having to wrestle twice in one night!";
               }
               if (this._host.charWorked[char] > 2)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " is upset about having to wrestle so many times in one night!";
               }
            }
            if (newsEvent == -65)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has damaged " + this._host.His[this._host.g].toLowerCase() + " reputation by abusing " + this._host.His[this._host.g].toLowerCase() + " position to endorse a " + this._host.weapName[this._host.charProp[char]].toLowerCase() + ".";
            }
            if (newsEvent == -64)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " will be disciplined for using the banned \'" + this._host.textMove[this._host.fedBannedMove[this._host.charFed[char]] - 200] + "\' move in that match!";
            }
            if (newsEvent == -63)
            {
               if (this._host.charHeel[char] > 0)
               {
                  this._host.eText[this._host.no_events] = "That encounter established " + this._host.charName[char] + " as a \'Heel\' who is despised by the fans.";
                  this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
                  this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
                  this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               }
               else
               {
                  this._host.eText[this._host.no_events] = "That encounter established " + this._host.charName[char] + " as a \'Face\' who has the support of the fans.";
                  if (this._host.charNewStat[char][1] < this._host.fedPop[this._host.charFed[char]] + 5)
                  {
                     this._host.charNewStat[char][1] += 1;
                  }
                  this._host.charNewStat[char][7] += 1;
                  this._host.charNewStat[char][8] += 1;
               }
            }
            if (newsEvent == -62)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has generated a buzz by interfering in that match!";
            }
            if (newsEvent == -61)
            {
               if (this._host.gamMode == 1)
               {
                  this._host.eText[this._host.no_events] = "In accordance with the stipulation of that match, " + this._host.charName[char] + " must leave " + this._host.fedName[this._host.charOldFed[char]] + "!";
               }
               if (this._host.gamMode == 2)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " must stay out of the ring for the next " + this._host.charVacant[char] + " weeks to sell the stipulation of that match.";
               }
            }
            if (newsEvent == -60)
            {
               this._host.eText[this._host.no_events] = "In accordance with the stipulation of that match, " + this._host.charName[char] + " has had " + this._host.His[this._host.g].toLowerCase() + " hair shaved off!";
            }
            if (newsEvent == -46)
            {
               this._host.eSubline[this._host.no_events] = "Running On Empty";
               this._host.eAnim[this._host.no_events][1] = this._host.animID[5] + this._host.Rnd(22, 23);
               this._host.eText[this._host.no_events] = this._host.charName[char] + " appears to have been sustained by adrenaline in that match and is suffering from exhaustion now that it\'s over.";
            }
            if (newsEvent == -45)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " required stitches after incurring some facial damage in that match. ";
               this._host.eText[this._host.no_events] += this._host.He[this._host.g] + " will be nursing the wound until next week.";
               this._host.charInjuryTime[char] += 1;
            }
            if (newsEvent == -44)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " sustained an extremely serious injury in that match. ";
               this._host.eText[this._host.no_events] += "Despite their best efforts, medics were not able to resuscitate " + this._host.Him[this._host.g].toLowerCase() + ".";
               this._host.eText[this._host.no_events] += this._host.charName[char] + " has died as a result of " + this._host.His[this._host.g].toLowerCase() + " injuries. ";
               this._host.eText[this._host.no_events] += this._host.He[this._host.g] + " was " + age + ".";
               this._host.eReaction[this._host.no_events] = -1;
               this._host.MoveChar(char, 0);
               this._host.charNewHealth[char] = 0;
               this._host.eFatality = char;
               this._host.RemoveOpponent(char);
               if (this._host.gamMode == 2)
               {
                  this._host.fed = this._host.charFed[this._host.gamChar];
                  this._host.negChar = this._host.fedOwner[this._host.fed];
                  this._host.negTopic = 24;
               }
            }
            if (newsEvent == -43)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " sustained an extremely serious injury in that match and was rushed to hospital, where it\'s feared " + this._host.He[this._host.g].toLowerCase() + " may be paralyzed. ";
               this._host.eText[this._host.no_events] += this._host.His[this._host.g] + " wrestling career is almost certainly over.";
               this._host.eReaction[this._host.no_events] = -1;
            }
            if (newsEvent == -42)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " severely injured " + this._host.His[this._host.g].toLowerCase() + " " + this._host.textInjury[this._host.charInjured[char]].toLowerCase() + " in that match ";
               if (this._host.charInjuryTime[char] > 1)
               {
                  this._host.eText[this._host.no_events] += "and will be unable to wrestle for the next " + this._host.charInjuryTime[char] + " weeks.";
               }
               else
               {
                  this._host.eText[this._host.no_events] += "and will be out of action for a week.";
               }
               this._host.eText[this._host.no_events] += " Even then, " + this._host.He[this._host.g].toLowerCase() + " may be a shadow of " + this._host.His[this._host.g].toLowerCase() + " former self.";
               this._host.charInjuryTime[char] += 1;
            }
            if (newsEvent == -41)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " injured " + this._host.His[this._host.g].toLowerCase() + " " + this._host.textInjury[this._host.charInjured[char]].toLowerCase() + " in that match ";
               if (this._host.charInjuryTime[char] > 1)
               {
                  this._host.eText[this._host.no_events] += "and will be out of action for the next " + this._host.charInjuryTime[char] + " weeks.";
               }
               else
               {
                  this._host.eText[this._host.no_events] += "and will be out of action for a week.";
               }
               this._host.charInjuryTime[char] += 1;
            }
            if (newsEvent == -40)
            {
               this._host.eText[this._host.no_events] = "Upon closer inspection, " + this._host.charName[char] + "\'s injury appears to have been a false alarm and no lasting damage has been done.";
            }
            if (newsEvent == -37)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has emerged from that match with some credit after ";
               if (this._host.pFalls[this._host.cyc] > 1)
               {
                  this._host.eText[this._host.no_events] += "eliminating " + this._host.pFalls[this._host.cyc] + " opponents!";
               }
               else
               {
                  this._host.eText[this._host.no_events] += "scoring an elimination.";
               }
            }
            if (newsEvent == -36)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has emerged from that match with some credit after surviving to the end.";
            }
            if (newsEvent == -35)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s reputation has benefited from coming out on top in that altercation.";
            }
            if (newsEvent == -34)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s reputation has been damaged after losing that altercation.";
            }
            if (newsEvent == -33)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " is disappointed that " + this._host.His[this._host.g].toLowerCase() + " client, " + this._host.charName[this._host.pChar[this._host.pClient[this._host.cyc]]] + ", lost that match.";
            }
            if (newsEvent == -31)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has been firmly established as a jobber and is no longer expected to win matches.";
            }
            if (newsEvent == -30)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s reputation has suffered after failing to finish off an inferior opponent in that match.";
            }
            if (newsEvent == -29)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has damaged the reputation of " + this._host.fedName[this._host.charFed[char]] + " by failing to win that inter-promotional contest.";
            }
            if (newsEvent == -28)
            {
               if (char == this._host.fedOldChamp[this._host.charFed[char]][3])
               {
                  this._host.eChar[this._host.no_events][2] = this._host.fedOldChamp[this._host.charFed[char]][4];
               }
               else
               {
                  this._host.eChar[this._host.no_events][2] = this._host.fedOldChamp[this._host.charFed[char]][3];
               }
               this._host.eText[this._host.no_events] = this._host.charName[this._host.fedOldChamp[this._host.charFed[char]][3]] + " and " + this._host.charName[this._host.fedOldChamp[this._host.charFed[char]][4]] + " have damaged their profiles by losing the Tag Championships in that match.";
            }
            if (newsEvent == -27)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s status has dropped after losing the " + this._host.fedBeltName[this._host.charFed[char]][2] + " Championship in that match.";
            }
            if (newsEvent == -26)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s status has dropped after losing the " + this._host.fedBeltName[this._host.charFed[char]][1] + " Championship in that match.";
            }
            if (newsEvent == -25)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has suffered considerably after being defeated so easily in that match.";
            }
            if (newsEvent == -24)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has suffered considerably after losing to an inferior opponent in that match.";
            }
            if (newsEvent == -23)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has suffered considerably after incurring a loss at a major event.";
            }
            if (newsEvent == -22)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has suffered considerably from being the losing participant in that match.";
            }
            if (newsEvent == -21)
            {
               if (this._host.matchTeams <= 0)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has suffered after failing to win that match.";
               }
               if (this._host.matchTeams > 0)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has suffered from being on the losing team in that match.";
               }
            }
            if (newsEvent == -20)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s reputation has been damaged considerably by bailing out of that match before it had finished!";
            }
            if (newsEvent == -19)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has reached the limit of " + this._host.fedName[this._host.charFed[char]] + "\'s popularity and must find new audiences elsewhere.";
            }
            if (newsEvent == -18)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s progress is being hindered by the limitations of " + this._host.fedName[this._host.charFed[char]] + ".";
            }
            if (newsEvent == -15)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s reputation has been damaged by taking part in such a disappointing match.";
            }
            if (newsEvent == -14 && this._host.gamMode == 1)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has risen after taking part in such a compelling match!";
            }
            if (newsEvent == -14 && this._host.gamMode == 2)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has risen after taking part in such an entertaining match!";
            }
            if (newsEvent == -13)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " is happy that " + this._host.His[this._host.g].toLowerCase() + " client, " + this._host.charName[this._host.pChar[this._host.pClient[this._host.cyc]]] + ", won that match.";
            }
            if (newsEvent == -12)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has benefited from the exposure of appearing in a movie.";
            }
            if (newsEvent == -11)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has benefited from the exposure of wrestling for a major promotion.";
            }
            if (newsEvent == -10)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has improved by going the distance with a superior opponent in that match!";
            }
            if (newsEvent == -9)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has raised the profile of " + this._host.fedName[this._host.charFed[char]] + " by winning that inter-promotional contest!";
            }
            if (newsEvent == -8)
            {
               if (char == this._host.fedOldChamp[this._host.charFed[char]][3] || char == this._host.fedOldChamp[this._host.charFed[char]][4])
               {
                  this._host.eText[this._host.no_events] = this._host.charName[this._host.fedChamp[this._host.charFed[char]][3]] + " and " + this._host.charName[this._host.fedChamp[this._host.charFed[char]][4]] + " have cemented their reign by defending the Tag Team Championships in that match.";
               }
               else
               {
                  this._host.eText[this._host.no_events] = "Congratulations to " + this._host.charName[this._host.fedChamp[this._host.charFed[char]][3]] + " and " + this._host.charName[this._host.fedChamp[this._host.charFed[char]][4]] + " for becoming the NEW Tag Team Champions of " + this._host.fedName[this._host.charFed[char]] + "!";
               }
               if (char == this._host.fedChamp[this._host.charFed[char]][3])
               {
                  this._host.eChar[this._host.no_events][2] = this._host.fedChamp[this._host.charFed[char]][4];
               }
               else
               {
                  this._host.eChar[this._host.no_events][2] = this._host.fedChamp[this._host.charFed[char]][3];
               }
            }
            if (newsEvent == -7)
            {
               if (char == this._host.fedOldChamp[this._host.charFed[char]][2])
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " has cemented " + this._host.His[this._host.g].toLowerCase() + " reign by defending the " + this._host.fedBeltName[this._host.charFed[char]][2] + " Championship in that match.";
               }
               else
               {
                  this._host.eReaction[this._host.no_events] = 9;
                  this._host.eText[this._host.no_events] = "Congratulations to " + this._host.charName[char] + " for becoming the NEW " + this._host.fedBeltName[this._host.charFed[char]][2] + " Champion of " + this._host.fedName[this._host.charFed[char]] + "!";
               }
            }
            if (newsEvent == -6)
            {
               if (char == this._host.fedOldChamp[this._host.charFed[char]][1])
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " has cemented " + this._host.His[this._host.g].toLowerCase() + " reign by defending the " + this._host.fedBeltName[this._host.charFed[char]][1] + " Championship in that match.";
               }
               else
               {
                  this._host.eReaction[this._host.no_events] = 9;
                  this._host.eText[this._host.no_events] = "Congratulations to " + this._host.charName[char] + " for becoming the NEW " + this._host.fedBeltName[this._host.charFed[char]][1] + " Champion of " + this._host.fedName[this._host.charFed[char]] + "!";
               }
            }
            if (newsEvent == -5)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has improved considerably by winning so convincingly in that match!";
            }
            if (newsEvent == -4)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has improved considerably by defying the odds to be the unlikely winner of that match!";
            }
            if (newsEvent == -3)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has improved considerably by winning at a major event.";
            }
            if (newsEvent == -2)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has improved significantly by being the winning participant in that match.";
            }
            if (newsEvent == -1)
            {
               if (this._host.matchTeams <= 0)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has improved by securing a victory in that match.";
               }
               if (this._host.matchTeams > 0)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has improved by being on the winning team in that match.";
                  this._host.eHeadline[this._host.no_events] = "Get With The";
                  this._host.eSubline[this._host.no_events] = "Winning Team";
               }
            }
            if (newsEvent == 0)
            {
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s status has not been affected by participating in that match.";
            }
            if (newsEvent == 1 || newsEvent == 5)
            {
               this._host.ApplyInjury(char, this._host.Rnd(1, 10), 1);
               this._host.eHeadline[this._host.no_events] = "Don\'t try this at home";
               if (newsEvent == 1)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " injured " + this._host.His[this._host.g].toLowerCase() + " " + this._host.textInjury[this._host.charInjured[char]].toLowerCase() + " in a recent match";
               }
               if (newsEvent == 5)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " hurt " + this._host.His[this._host.g].toLowerCase() + " " + this._host.textInjury[this._host.charInjured[char]].toLowerCase() + " in an accident";
               }
               if (this._host.charInjuryTime[char] > 1)
               {
                  this._host.eText[this._host.no_events] += " and will be out of action for the next " + this._host.charInjuryTime[char] + " weeks.";
               }
               else
               {
                  this._host.eText[this._host.no_events] += " and will be out of action for a week.";
               }
               randy = Math.round(Math.random());
               if (randy == 0 || this._host.charFed[char] != this._host.charFed[this._host.gamChar])
               {
                  this._host.UnreportEvent(char);
               }
            }
            if (newsEvent == 2 || newsEvent == 6)
            {
               this._host.ApplyInjury(char, this._host.Rnd(1, 10), 2);
               this._host.RemoveOpponent(char);
               this._host.eHeadline[this._host.no_events] = "Career Threatening Injury";
               if (newsEvent == 2)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " severely injured " + this._host.His[this._host.g].toLowerCase() + " " + this._host.textInjury[this._host.charInjured[char]].toLowerCase() + " in a recent match";
               }
               if (newsEvent == 6)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " had " + this._host.His[this._host.g].toLowerCase() + " " + this._host.textInjury[this._host.charInjured[char]].toLowerCase() + " seriously damaged in an accident";
               }
               if (this._host.charInjuryTime[char] > 1)
               {
                  this._host.eText[this._host.no_events] += " and will be unable to wrestle for the next " + this._host.charInjuryTime[char] + " weeks.";
               }
               else
               {
                  this._host.eText[this._host.no_events] += " and will be out of action for a week.";
               }
               this._host.eText[this._host.no_events] += " Even then, " + this._host.He[this._host.g].toLowerCase() + " may be a shadow of " + this._host.His[this._host.g].toLowerCase() + " former self.";
            }
            if (newsEvent == 3 || newsEvent == 7)
            {
               this._host.ApplyInjury(char, this._host.Rnd(1, 10), 99);
               this._host.RemoveOpponent(char);
               this._host.eHeadline[this._host.no_events] = this._host.charName[char] + " Paralyzed";
               if (newsEvent == 3)
               {
                  this._host.stringer = "a recent match";
               }
               else
               {
                  this._host.stringer = "an accident";
               }
               this._host.eText[this._host.no_events] = this._host.charName[char] + " sustained an extremely serious injury in " + this._host.stringer + " and was rushed to hospital, where it\'s feared " + this._host.He[this._host.g].toLowerCase() + " may be paralyzed. ";
               this._host.eText[this._host.no_events] += this._host.His[this._host.g] + " wrestling career is almost certainly over.";
               this._host.eReaction[this._host.no_events] = -1;
            }
            if (newsEvent == 4 || newsEvent >= 8 && newsEvent <= 12)
            {
               this._host.eHeadline[this._host.no_events] = this._host.charName[char] + " " + (this._host.gamStartYear - this._host.charAge[char]) + " - " + this._host.gamYear;
               if (newsEvent == 4)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " sustained an extremely serious injury in a recent match. ";
                  this._host.eText[this._host.no_events] += "Despite their best efforts, medics were not able to resuscitate " + this._host.Him[this._host.g].toLowerCase() + " and ";
                  this._host.eText[this._host.no_events] += "the " + age + " year old died from " + this._host.His[this._host.g].toLowerCase() + " injuries.";
               }
               if (newsEvent == 8)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " was involved in a horrific accident and later died in hospital. ";
                  this._host.eText[this._host.no_events] += this._host.fedName[this._host.fed] + " has been shaken by the untimely death of the " + age + " year old.";
               }
               if (newsEvent == 9)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " was found dead in " + this._host.His[this._host.g].toLowerCase() + " hotel room this morning. ";
                  this._host.eText[this._host.no_events] += "The hedonistic " + age + " year old is thought to have died of a drug overdose.";
               }
               if (newsEvent == 10)
               {
                  this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][6];
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " was found dead at " + this._host.His[this._host.g].toLowerCase() + " home last night. ";
                  this._host.eText[this._host.no_events] += "The " + age + " year old\'s death has been linked to a dispute with " + this._host.charName[this._host.eChar[this._host.no_events][2]] + ", who is now being questioned by police.";
               }
               if (newsEvent == 11)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " was found dead in " + this._host.His[this._host.g].toLowerCase() + " hotel room this morning. ";
                  this._host.eText[this._host.no_events] += "The troubled " + age + " year old is thought to have taken " + this._host.His[this._host.g].toLowerCase() + " own life.";
               }
               if (newsEvent == 12)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " was found dead at " + this._host.His[this._host.g].toLowerCase() + " home last night. ";
                  this._host.eText[this._host.no_events] += "The " + age + " year old is thought to have died of natural causes. ";
                  this._host.eText[this._host.no_events] += this._host.His[this._host.g] + " contribution to wrestling will never be forgotten.";
               }
               this._host.eReaction[this._host.no_events] = -1;
               this._host.MoveChar(char, 0);
               this._host.charNewHealth[char] = 0;
               this._host.eFatality = char;
               this._host.RemoveOpponent(char);
            }
            if (newsEvent == 13)
            {
               this._host.eHeadline[this._host.no_events] = "Back In Action";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has recovered from " + this._host.His[this._host.g].toLowerCase() + " injury and looks forward to getting back into the ring.";
               this._host.charNewStat[char][8] += 1;
               if (this._host.gamMode == 1 && char == this._host.gamChar && this._host.gamSchedule[this._host.gamDate] > 0 && this._host.gamSchedule[this._host.gamDate] < 10)
               {
                  this._host.gamPromo[this._host.gamDate] = 210;
                  this._host.gamPromoVariable[this._host.gamDate] = this._host.charOldInjured[char];
               }
            }
            if (newsEvent == 14)
            {
               this._host.eHeadline[this._host.no_events] = this._host.fedBeltName[this._host.charFed[char]][1] + " Champion Stripped";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has been stripped of the " + this._host.fedBeltName[this._host.charFed[char]][1] + " Championship due to being unable to defend it.";
               this._host.fedChamp[this._host.charFed[char]][1] = 0;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 15)
            {
               this._host.eSubline[this._host.no_events] = this._host.fedBeltName[this._host.charFed[char]][2] + "Champion Stripped";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has been stripped of the " + this._host.fedBeltName[this._host.charFed[char]][2] + " Championship due to being unable to defend it.";
               this._host.fedChamp[this._host.charFed[char]][2] = 0;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 16)
            {
               this._host.eHeadline[this._host.no_events] = "Tag Champions Stripped";
               this._host.eText[this._host.no_events] = this._host.charName[this._host.fedChamp[this._host.charFed[char]][3]] + " and " + this._host.charName[this._host.fedChamp[this._host.charFed[char]][4]] + " have been stripped of the Tag Championships due to being unable to defend them.";
               if (char == this._host.fedChamp[this._host.charFed[char]][3])
               {
                  this._host.eChar[this._host.no_events][2] = this._host.fedChamp[this._host.charFed[char]][4];
               }
               else
               {
                  this._host.eChar[this._host.no_events][2] = this._host.fedChamp[this._host.charFed[char]][3];
               }
               this._host.fedChamp[this._host.charFed[char]][3] = 0;
               this._host.fedChamp[this._host.charFed[char]][4] = 0;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 17)
            {
               this._host.charInjuryTime[char] += 4;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               this._host.eHeadline[this._host.no_events] = "Critical Condition";
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s injury is worse than first thought. The " + age + " year old will need another " + this._host.charInjuryTime[char] + " weeks to recover.";
            }
            if (newsEvent == 18)
            {
               this._host.charInjuryTime[char] = int(this._host.charInjuryTime[this._host.gamChar] / 2);
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               this._host.eHeadline[this._host.no_events] = "Back In No Time";
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s rehabilitation is going better than expected!";
               if (this._host.charInjuryTime[char] <= 1)
               {
                  this._host.eText[this._host.no_events] += " The " + age + " year old could be back as soon as next week.";
               }
               if (this._host.charInjuryTime[char] > 1)
               {
                  this._host.eText[this._host.no_events] += " The " + age + " year old will only be out for another " + this._host.charInjuryTime[char] + " weeks.";
               }
            }
            if (newsEvent == 20)
            {
               this._host.eHeadline[this._host.no_events] = "The End Is Nigh";
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s contract with " + this._host.fedName[this._host.charFed[char]] + " expires soon. The " + age + " year old will be contemplating where " + this._host.His[this._host.g].toLowerCase() + " future lies.";
            }
            if (newsEvent == 21)
            {
               this._host.eHeadline[this._host.no_events] = "Transfer Window";
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s contract with " + this._host.fedName[this._host.charFed[char]] + " expires soon. Now may be an ideal time to poach the " + age + " year old.";
            }
            if (newsEvent == 22)
            {
               this._host.GenerateContract(char);
               this._host.charNewContract[char] = this._host.charContract[char];
               this._host.charContract[char] = this._host.charOldContract[char];
               this._host.charNewSalary[char] = this._host.charSalary[char];
               this._host.charSalary[char] = this._host.charOldSalary[char];
               this._host.charNewStat[char][8] += 1;
               this._host.eHeadline[this._host.no_events] = "Contract Extension";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has renewed " + this._host.His[this._host.g].toLowerCase() + " contract with " + this._host.fedName[this._host.charFed[char]] + " and will remain on the roster for the next " + this._host.charNewContract[char] + " weeks.";
               if (this._host.Rnd(0, 1) == 0 || this._host.charFed[char] != this._host.charFed[this._host.gamChar] || this._host.no_events >= 10)
               {
                  this._host.UnreportEvent(char);
                  trace(this._host.charName[char] + "\'s contract renewal unreported");
               }
            }
            if (newsEvent == 23)
            {
               do
               {
                  this._host.newbie = this._host.Rnd(0, 6);
                  if (this._host.newbie == 0)
                  {
                     this._host.newbie = 9;
                  }
                  if (this._host.fedSize[this._host.newbie] > 30)
                  {
                     this._host.newbie = this._host.Rnd(1, 6);
                  }
               }
               while (this._host.newbie == this._host.charFed[char] || this._host.gamMode == 2 && this._host.newbie == this._host.charFed[this._host.gamChar]);

               this._host.MoveChar(char, this._host.newbie);
               if (this._host.charOldFed[char] == 7)
               {
                  this._host.charSalary[char] = this._host.RoundOff(this._host.charSalary[char] / 2, 100);
               }
               this._host.charNewContract[char] = this._host.charContract[char];
               this._host.charContract[char] = this._host.charOldContract[char];
               this._host.charNewSalary[char] = this._host.charSalary[char];
               this._host.charSalary[char] = this._host.charOldSalary[char];
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += Math.round(Math.random() * 5);
               this._host.eHeadline[this._host.no_events] = "Moving On";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has left " + this._host.fedName[this._host.charOldFed[char]] + " to pursue a career at " + this._host.fedName[this._host.charFed[char]] + ".";
            }
            if (newsEvent == 24)
            {
               this._host.MoveChar(char, 7);
               this._host.charNewContract[char] = this._host.charContract[char];
               this._host.charContract[char] = this._host.charOldContract[char];
               this._host.charNewSalary[char] = this._host.charSalary[char];
               this._host.charSalary[char] = this._host.charOldSalary[char];
               this._host.charNewStat[char][1] -= Math.round(Math.random() * 5);
               this._host.charNewStat[char][8] -= Math.round(Math.random() * 5);
               this._host.eHeadline[this._host.no_events] = "Free Agent";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has been released by " + this._host.fedName[this._host.charOldFed[char]] + " and must now makes ends meet on the independent circuit.";
            }
            if (newsEvent == 25)
            {
               this._host.MoveChar(char, 8);
               this._host.charNewContract[char] = this._host.charContract[char];
               this._host.charContract[char] = this._host.charOldContract[char];
               this._host.charNewSalary[char] = this._host.charSalary[char];
               this._host.charSalary[char] = this._host.charOldSalary[char];
               this._host.charNewStat[char][1] += Math.round(Math.random() * 5);
               this._host.charNewStat[char][8] += Math.round(Math.random() * 5);
               this._host.eHeadline[this._host.no_events] = "Retirement Plan";
               this._host.eText[this._host.no_events] = "At the age of " + age + ", " + this._host.charName[char] + " has retired from wrestling to pursue other ambitions.";
            }
            if (newsEvent == 26)
            {
               do
               {
                  char = this._host.Rnd(1, this._host.no_chars);
                  this._host.satisfied = 1;
                  randy = Math.round(Math.random());
                  if (randy == 0 && this._host.charFed[char] != 8)
                  {
                     this._host.satisfied = 0;
                  }
                  if (this._host.charFed[char] == this._host.fed || this._host.charFed[char] == 0)
                  {
                     this._host.satisfied = 0;
                  }
                  if (this._host.gamMode == 2 && this._host.charFed[char] == this._host.charFed[this._host.gamChar])
                  {
                     this._host.satisfied = 0;
                  }
                  if (char == this._host.gamChar)
                  {
                     this._host.satisfied = 0;
                  }
               }
               while (this._host.satisfied == 0);

               this._host.MoveChar(char, this._host.fed);
               this._host.charNewContract[char] = this._host.charContract[char];
               this._host.charContract[char] = this._host.charOldContract[char];
               this._host.charNewSalary[char] = this._host.charSalary[char] * 2;
               this._host.charSalary[char] = this._host.charOldSalary[char];
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += Math.round(Math.random() * 5);
               this._host.eChar[this._host.no_events][1] = char;
               this._host.eChar[this._host.no_events][2] = char;
               this._host.eHeadline[this._host.no_events] = "Sold Out";
               if (this._host.charOldFed[char] == 8)
               {
                  this._host.namer = "signed";
               }
               else
               {
                  this._host.namer = "poached";
               }
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.charFed[char]] + " have " + this._host.namer + " " + this._host.charName[char] + " from " + this._host.fedName[this._host.charOldFed[char]] + " in a deal worth $";
               if (this._host.charNewSalary[char] > 0)
               {
                  this._host.eText[this._host.no_events] += this._host.DisplayFigure(this._host.charNewSalary[char] * this._host.charNewContract[char]) + "!";
               }
               else
               {
                  this._host.eText[this._host.no_events] += this._host.DisplayFigure(this._host.charWorth[char] * this._host.charNewContract[char]) + "!";
               }
               if (this._host.gamMode == 1 && this._host.fed == this._host.charFed[this._host.gamChar] && this._host.charOldFed[char] == 8)
               {
                  if (this._host.gamOpponent[this._host.gamDate] == 0)
                  {
                     this._host.gamOpponent[this._host.gamDate] = char;
                     this._host.gamPromo[this._host.gamDate] = this._host.Rnd(271, 272);
                     this._host.gamPromoPerspective[this._host.gamDate] = -1;
                  }
               }
               this._host.eReaction[this._host.no_events] = -2;
            }
            if (newsEvent == 27)
            {
               do
               {
                  this._host.satisfied = 1;
                  if (this._host.fedSize[0] > 1)
                  {
                     char = int(this._host.fedRoster[0][this._host.Rnd(1, this._host.fedSize[0])]);
                  }
                  else
                  {
                     char = this._host.Rnd(1, this._host.no_chars);
                  }
                  if (this._host.charFed[char] >= 1 && this._host.charFed[char] <= 6 || this._host.charFed[char] == 9 || char == this._host.fedBooker[this._host.charFed[char]])
                  {
                     this._host.satisfied = 0;
                  }
                  if (this._host.gamMode == 2 && this._host.charFed[char] == this._host.charFed[this._host.gamChar])
                  {
                     this._host.satisfied = 0;
                  }
                  if (char == this._host.gamWrestler || char == this._host.gamBooker || char == this._host.charRelationship[this._host.gamChar][1] || char == this._host.charRelationship[this._host.gamChar][2])
                  {
                     this._host.satisfied = 0;
                  }
               }
               while (this._host.satisfied == 0);

               this._host.GenerateCharacter(char);
               this._host.MoveChar(char, this._host.fed);
               for (this._host.count = 1; this._host.count <= 8; ++this._host.count)
               {
                  this._host.charNewStat[char][this._host.count] = this._host.charStat[char][this._host.count];
                  this._host.charStat[char][this._host.count] = 50;
               }
               this._host.charNewContract[char] = this._host.charContract[char];
               this._host.charContract[char] = 0;
               this._host.charNewSalary[char] = this._host.charSalary[char];
               this._host.charSalary[char] = 0;
               this._host.eChar[this._host.no_events][1] = char;
               this._host.eChar[this._host.no_events][2] = char;
               this._host.eHeadline[this._host.no_events] = "Fresh Meat";
               if (this._host.fed != 7)
               {
                  this._host.eText[this._host.no_events] = this._host.fedName[this._host.charFed[char]] + " have discovered a new talent by the name of \'" + this._host.charName[char] + "\'.";
               }
               if (this._host.fed == 7)
               {
                  this._host.eText[this._host.no_events] = "A new wrestler called \'" + this._host.charName[char] + "\' has started training.";
               }
               this._host.charNewStat[char][1] = this._host.Rnd(55, 65);
            }
            if (newsEvent == 28)
            {
               this._host.eHeadline[this._host.no_events] = "Back To Work";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has returned from " + this._host.His[this._host.g].toLowerCase() + " absence and is once again available to compete for " + this._host.fedName[this._host.charFed[char]] + ".";
            }
            if (newsEvent == 29)
            {
               this._host.MoveChar(char, 7);
               this._host.charNewContract[char] = this._host.charContract[char];
               this._host.charContract[char] = this._host.charOldContract[char];
               this._host.charNewSalary[char] = this._host.charSalary[char];
               this._host.charSalary[char] = this._host.charOldSalary[char];
               this._host.eHeadline[this._host.no_events] = "Back To Reality";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has finished filming in Hollywood and will resume wrestling competitively.";
               this._host.gamPromo[this._host.NextFreeDate(this._host.gamDate)] = this._host.Rnd(271, 272);
            }
            if (newsEvent == 30)
            {
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][5];
               this._host.eHeadline[this._host.no_events] = "Warm Welcome";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " is pleased that " + this._host.charName[this._host.eChar[this._host.no_events][2]] + " has joined " + this._host.fedName[this._host.charFed[char]] + "!";
               this._host.charNewStat[char][8] += 1;
            }
            if (newsEvent == 31)
            {
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][6];
               this._host.eHeadline[this._host.no_events] = "Hostile Reception";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " is disappointed that " + this._host.charName[this._host.eChar[this._host.no_events][2]] + " has joined " + this._host.fedName[this._host.charFed[char]] + ".";
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 32)
            {
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][6];
               this._host.eHeadline[this._host.no_events] = "Good Riddance";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " is glad that " + this._host.charName[this._host.eChar[this._host.no_events][2]] + " has ";
               if (this._host.charFed[this._host.eChar[this._host.no_events][2]] > 0)
               {
                  this._host.eText[this._host.no_events] += "left " + this._host.fedName[this._host.charFed[char]] + "!";
               }
               else
               {
                  this._host.eText[this._host.no_events] += "died!";
               }
               this._host.charNewStat[char][8] += 1;
               trace(this._host.eText[this._host.no_events]);
            }
            if (newsEvent == 33)
            {
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][5];
               this._host.eHeadline[this._host.no_events] = "Empty Nest";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " is sad that " + this._host.charName[this._host.eChar[this._host.no_events][2]] + " has ";
               if (this._host.charFed[this._host.eChar[this._host.no_events][2]] > 0)
               {
                  this._host.eText[this._host.no_events] += "left " + this._host.fedName[this._host.charFed[char]] + "!";
               }
               else
               {
                  this._host.eText[this._host.no_events] += "died!";
               }
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 34)
            {
               this._host.eHeadline[this._host.no_events] = "New Arrival";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has arrived to work for " + this._host.fedName[this._host.charFed[char]] + "!";
            }
            if (newsEvent == 40)
            {
               this._host.eHeadline[this._host.no_events] = "Over The Hill";
               this._host.eText[this._host.no_events] = "At the age of " + age + ", " + this._host.charName[char] + " has reached " + this._host.His[this._host.g].toLowerCase() + " physical peak and is as good as " + this._host.He[this._host.g].toLowerCase() + " will ever be.";
               this._host.charPeaked[char] = age;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 41)
            {
               this._host.eHeadline[this._host.no_events] = "Under The Weather";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has come down with an illness and is in poor health this week.";
               this._host.charNewHealth[char] = 0;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 42)
            {
               this._host.eHeadline[this._host.no_events] = "Feeling Good";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " feels great today and is in perfect health!";
               this._host.charNewHealth[char] = 100;
               this._host.charNewStat[char][8] += 1;
            }
            if (newsEvent == 43)
            {
               this._host.charHeight[char] += 1;
               this._host.charNewStat[char][8] += 1;
               this._host.eHeadline[this._host.no_events] = "Growth Spurt";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " appears to have grown taller. The " + age + " year old now measures " + this._host.DescribeHeight(this._host.charHeight[char]) + ".";
            }
            if (newsEvent == 44)
            {
               --this._host.charHeight[char];
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               this._host.eHeadline[this._host.no_events] = "Shrinking Violet";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " appears to be getting shorter. The " + age + " year old now measures " + this._host.DescribeHeight(this._host.charHeight[char]) + ".";
            }
            if (newsEvent == 45)
            {
               this._host.ChangeWeight(char, 1);
               this._host.charNewStat[char][2] += this._host.Rnd(1, 5);
               this._host.charNewStat[char][4] -= this._host.Rnd(1, 5);
               this._host.charNewStat[char][5] -= this._host.Rnd(1, 5);
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               this._host.eHeadline[this._host.no_events] = "Piling On The Pounds";
               this._host.eAnim[this._host.no_events][1] = this._host.animID[4] + 55;
               this._host.eText[this._host.no_events] = this._host.charName[char] + " appears to have gained a considerable amount of weight in recent weeks.";
            }
            if (newsEvent == 46)
            {
               this._host.ChangeWeight(char, -1);
               this._host.charNewStat[char][2] -= this._host.Rnd(1, 5);
               this._host.charNewStat[char][4] += this._host.Rnd(1, 5);
               this._host.charNewStat[char][5] += this._host.Rnd(1, 5);
               this._host.charNewStat[char][7] += 1;
               this._host.charNewStat[char][8] += 1;
               this._host.eHeadline[this._host.no_events] = "The Biggest Loser";
               this._host.eAnim[this._host.no_events][1] = this._host.animID[4] + 52;
               this._host.eText[this._host.no_events] = this._host.charName[char] + " appears to have lost a considerable amount of weight in recent weeks.";
            }
            if (newsEvent >= 47 && newsEvent <= 54)
            {
               this._host.charNewStat[char][newsEvent - 46] += this._host.PursueStat(this._host.charStat[char][newsEvent - 46], 99, 0);
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s " + this._host.textStat[newsEvent - 46].toLowerCase() + " has improved considerably in recent weeks!";
               if (newsEvent - 46 == 1)
               {
                  this._host.eHeadline[this._host.no_events] = "The Next Big Thing";
                  this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has improved considerably after being hyped by the press!";
               }
               if (newsEvent - 46 == 2)
               {
                  this._host.eHeadline[this._host.no_events] = "Getting Stronger";
                  this._host.eAnim[this._host.no_events][1] = this._host.animID[8] + 17;
               }
               if (newsEvent - 46 == 3)
               {
                  this._host.eHeadline[this._host.no_events] = "Skills To Pay The Bills";
               }
               if (newsEvent - 46 == 4)
               {
                  this._host.eHeadline[this._host.no_events] = "Fancy Footwork";
               }
               if (newsEvent - 46 == 5)
               {
                  this._host.eHeadline[this._host.no_events] = "Going The Distance";
               }
               if (newsEvent - 46 == 6)
               {
                  this._host.eHeadline[this._host.no_events] = "Tough Enough";
               }
               if (newsEvent - 46 == 7)
               {
                  this._host.eHeadline[this._host.no_events] = "Model Employee";
               }
               if (newsEvent - 46 == 8)
               {
                  this._host.eHeadline[this._host.no_events] = "The Pursuit Of Happiness";
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " has been enjoying " + this._host.His[this._host.g].toLowerCase() + " role at " + this._host.fedName[this._host.fed] + " in recent weeks!";
               }
            }
            if (newsEvent >= 55 && newsEvent <= 62)
            {
               this._host.charNewStat[char][newsEvent - 54] += this._host.PursueStat(this._host.charStat[char][newsEvent - 54], 50, 0);
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s " + this._host.textStat[newsEvent - 54].toLowerCase() + " has deteriorated considerably in recent weeks.";
               if (newsEvent - 54 == 1)
               {
                  this._host.eHeadline[this._host.no_events] = "Old News";
                  this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has deteriorated considerably after being criticized in the press.";
               }
               if (newsEvent - 54 == 2)
               {
                  this._host.eHeadline[this._host.no_events] = "Power Cut";
               }
               if (newsEvent - 54 == 3)
               {
                  this._host.eHeadline[this._host.no_events] = "Out Of Touch";
               }
               if (newsEvent - 54 == 4)
               {
                  this._host.eHeadline[this._host.no_events] = "Slow Motion";
               }
               if (newsEvent - 54 == 5)
               {
                  this._host.eHeadline[this._host.no_events] = "Out Of Breath";
               }
               if (newsEvent - 54 == 6)
               {
                  this._host.eHeadline[this._host.no_events] = "Glass Jaw";
               }
               if (newsEvent - 54 == 7)
               {
                  this._host.eHeadline[this._host.no_events] = "Problem Child";
               }
               if (newsEvent - 54 == 8)
               {
                  this._host.eHeadline[this._host.no_events] = "The Great Depression";
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " has become dissatisfied with " + this._host.His[this._host.g].toLowerCase() + " role at " + this._host.fedName[this._host.fed] + " in recent weeks.";
               }
            }
            if (newsEvent == 63)
            {
               this._host.eHeadline[this._host.no_events] = "Glad To Be Gay";
               this._host.eAnim[this._host.no_events][1] = this._host.animID[0] + 25;
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has garnered the attention of the media after coming out as a homosexual!";
               this._host.charNewStat[char][1] += this._host.Rnd(1, 5);
               this._host.charNewStat[char][7] += this._host.Rnd(-1, 1);
               this._host.charNewStat[char][8] += this._host.Rnd(1, 5);
               this._host.charBrows[char] = 3;
               this._host.charStance[char] = 7;
            }
            if (newsEvent == 80)
            {
               this._host.its = 0;
               do
               {
                  this._host.newbie = this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])];
                  this._host.satisfied = 1;
                  this._host.its += 1;
                  randy = Math.round(Math.random());
                  if (randy == 0 && this._host.charStat[this._host.newbie][1] > this._host.charStat[char][1])
                  {
                     this._host.satisfied = 0;
                  }
                  randy = Math.round(Math.random());
                  if (randy == 0 && this._host.charHeel[this._host.newbie] != this._host.charHeel[char])
                  {
                     this._host.satisfied = 0;
                  }
                  if (this._host.newbie == char || this._host.newbie == this._host.gamChar || this._host.TitleHolder(this._host.newbie) > 0)
                  {
                     this._host.satisfied = 0;
                  }
               }
               while (this._host.satisfied == 0 && this._host.its < 100);

               this._host.BecomeFriends(char, this._host.newbie, 1);
               this._host.charRelationship[char][1] = this._host.newbie;
               this._host.charNewStat[char][8] += 1;
               this._host.eChar[this._host.no_events][2] = this._host.newbie;
               this._host.eCostume[this._host.no_events][2] = 2;
               this._host.eHeadline[this._host.no_events] = "Under New Management";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has hired " + this._host.charName[this._host.charRelationship[char][1]] + " as " + this._host.His[this._host.g].toLowerCase() + " new manager.";
            }
            if (newsEvent == 81)
            {
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][1];
               this._host.eCostume[this._host.no_events][2] = 2;
               this._host.eHeadline[this._host.no_events] = "Flying Solo";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " will no longer be wrestling under the management of " + this._host.charName[this._host.charRelationship[char][1]] + ".";
               this._host.charRelationship[char][1] = 0;
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.charNewStat[char][8] += 1;
            }
            if (newsEvent == 82)
            {
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][1];
               this._host.eCostume[this._host.no_events][2] = 2;
               this._host.eHeadline[this._host.no_events] = "Battle Of Wills";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has fallen out with " + this._host.His[this._host.g].toLowerCase() + " manager, " + this._host.charName[this._host.charRelationship[char][1]] + ".";
               this._host.BecomeEnemies(char, this._host.charRelationship[char][1], 1);
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 83)
            {
               this._host.newbie = this._host.AssignPartner(char, -1);
               this._host.BecomeFriends(char, this._host.newbie, 1);
               this._host.charRelationship[char][2] = this._host.newbie;
               this._host.charNewStat[char][8] += 1;
               this._host.eChar[this._host.no_events][2] = this._host.newbie;
               this._host.eHeadline[this._host.no_events] = "Double Up";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has formed a new team with " + this._host.charName[this._host.charRelationship[char][2]] + ".";
            }
            if (newsEvent == 84)
            {
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][2];
               this._host.eHeadline[this._host.no_events] = "Separate Ways";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " and " + this._host.charName[this._host.charRelationship[char][2]] + " have agreed to disband their team.";
               this._host.charRelationship[char][2] = 0;
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.charNewStat[char][8] += 1;
            }
            if (newsEvent == 85)
            {
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][2];
               this._host.eHeadline[this._host.no_events] = "Civil War";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has fallen out with " + this._host.His[this._host.g].toLowerCase() + " partner, " + this._host.charName[this._host.charRelationship[char][2]] + ".";
               this._host.BecomeEnemies(char, this._host.charRelationship[char][2], 1);
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent >= 86 && newsEvent <= 88)
            {
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][newsEvent - 85];
               this._host.eHeadline[this._host.no_events] = "Friends In High Places";
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s reputation has benefited from being associated with " + this._host.charName[this._host.charRelationship[char][newsEvent - 85]] + "!";
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][7] += 1;
               this._host.charNewStat[char][8] += 1;
            }
            if (newsEvent >= 89 && newsEvent <= 91)
            {
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][newsEvent - 88];
               this._host.eHeadline[this._host.no_events] = "Bad Influence";
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s reputation is suffering from being associated with " + this._host.charName[this._host.charRelationship[char][newsEvent - 88]] + ".";
               this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 92)
            {
               do
               {
                  this._host.newbie = this._host.Rnd(1, this._host.no_chars);
                  this._host.satisfied = 1;
                  randy = Math.round(Math.random());
                  if (randy == 0)
                  {
                     this._host.newbie = this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])];
                  }
                  randy = Math.round(Math.random());
                  if (randy == 0 && this._host.charHeel[this._host.newbie] != this._host.charHeel[char])
                  {
                     this._host.satisfied = 0;
                  }
                  if (this._host.newbie == char || this._host.newbie == this._host.gamChar || this._host.charFed[this._host.newbie] == 0)
                  {
                     this._host.satisfied = 0;
                  }
               }
               while (this._host.satisfied == 0);

               this._host.BecomeFriends(char, this._host.newbie, 1);
               this._host.charNewStat[char][7] += 1;
               this._host.charNewStat[char][8] += 1;
               this._host.eChar[this._host.no_events][2] = this._host.newbie;
               this._host.eHeadline[this._host.no_events] = "Friend Request";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has become good friends with " + this._host.charName[this._host.newbie];
               if (this._host.charFed[this._host.newbie] != this._host.charFed[char])
               {
                  this._host.eText[this._host.no_events] += " of " + this._host.fedName[this._host.charFed[this._host.newbie]] + ".";
               }
               else
               {
                  this._host.eText[this._host.no_events] += ".";
               }
            }
            if (newsEvent == 93)
            {
               do
               {
                  this._host.newbie = this._host.Rnd(1, this._host.no_chars);
                  this._host.satisfied = 1;
                  randy = Math.round(Math.random());
                  if (randy == 0)
                  {
                     this._host.newbie = this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])];
                  }
                  randy = Math.round(Math.random());
                  if (randy == 0 && this._host.charHeel[this._host.newbie] == this._host.charHeel[char])
                  {
                     this._host.satisfied = 0;
                  }
                  if (this._host.newbie == char || this._host.newbie == this._host.gamChar || this._host.charFed[this._host.newbie] == 0)
                  {
                     this._host.satisfied = 0;
                  }
               }
               while (this._host.satisfied == 0);

               this._host.BecomeEnemies(char, this._host.newbie, 1);
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               this._host.eChar[this._host.no_events][2] = this._host.newbie;
               this._host.eHeadline[this._host.no_events] = "Grudge Match";
               if (this._host.charFed[this._host.newbie] == this._host.charFed[char])
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " has embarked on a feud with " + this._host.charName[this._host.newbie] + ".";
               }
               if (this._host.gamMode == 2)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " has developed a heated rivalry with " + this._host.charName[this._host.newbie] + " behind the scenes.";
               }
               if (this._host.charFed[this._host.newbie] != this._host.charFed[char])
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " has developed a heated rivalry with " + this._host.charName[this._host.newbie] + " of " + this._host.fedName[this._host.charFed[this._host.newbie]] + ".";
               }
            }
            if (newsEvent == 94)
            {
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][5];
               this._host.eHeadline[this._host.no_events] = "Good Friends, Better Enemies";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has fallen out with " + this._host.His[this._host.g].toLowerCase() + " friend, " + this._host.charName[this._host.charRelationship[char][5]] + ".";
               this._host.BecomeEnemies(char, this._host.charRelationship[char][5], 1);
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 95)
            {
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][6];
               this._host.eHeadline[this._host.no_events] = "Bury The Hatchet";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has settled " + this._host.His[this._host.g].toLowerCase() + " differences with " + this._host.charName[this._host.charRelationship[char][6]];
               if (this._host.charFed[this._host.charRelationship[char][6]] != this._host.charFed[char])
               {
                  this._host.eText[this._host.no_events] += " of " + this._host.fedName[this._host.charFed[this._host.charRelationship[char][6]]] + ".";
               }
               else
               {
                  this._host.eText[this._host.no_events] += ".";
               }
               this._host.BecomeFriends(char, this._host.charRelationship[char][6], 1);
               this._host.charNewStat[char][7] += 1;
               this._host.charNewStat[char][8] += 1;
            }
            if (newsEvent == 96)
            {
               this._host.SwitchAllegiance(char, -1);
               if (this._host.charHeel[char] > 0)
               {
                  this._host.eHeadline[this._host.no_events] = "Breaking Bad";
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " has turned \'Heel\' and will now be portrayed in a negative light.";
                  this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
                  this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
                  this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               }
               else
               {
                  this._host.eHeadline[this._host.no_events] = "Turn The Other Cheek";
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " has turned \'Face\' and will now be portrayed in a positive light.";
                  this._host.charNewStat[char][1] += 1;
                  this._host.charNewStat[char][7] += 1;
                  this._host.charNewStat[char][8] += 1;
               }
            }
            if (newsEvent == 97)
            {
               this._host.SwitchAllegiance(char, -1);
               if (this._host.charHeel[char] > 0)
               {
                  this._host.eHeadline[this._host.no_events] = "Heel Heat";
                  this._host.eText[this._host.no_events] = "The fans insist on treating " + this._host.charName[char] + " as a Heel despite " + this._host.His[this._host.g].toLowerCase() + " attempts to play Face!";
                  this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
                  this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
                  this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               }
               else
               {
                  this._host.eHeadline[this._host.no_events] = "Too Good To Be Bad";
                  this._host.eText[this._host.no_events] = "The fans insist on treating " + this._host.charName[char] + " as a Face despite " + this._host.His[this._host.g].toLowerCase() + " attempts to play Heel!";
                  this._host.charNewStat[char][1] += 1;
                  this._host.charNewStat[char][7] += 1;
                  this._host.charNewStat[char][8] += 1;
               }
            }
            if (newsEvent >= 98 && newsEvent <= 100)
            {
               this._host.SwitchAllegiance(char, this._host.charHeel[this._host.charRelationship[char][newsEvent - 97]]);
               this._host.eChar[this._host.no_events][2] = this._host.charRelationship[char][newsEvent - 97];
               if (this._host.charHeel[char] > 0)
               {
                  this._host.eHeadline[this._host.no_events] = "Bad Company";
                  this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s association with " + this._host.charName[this._host.charRelationship[char][newsEvent - 97]] + " has established " + this._host.Him[this._host.g].toLowerCase() + " as a Heel.";
                  this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
                  this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
                  this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               }
               else
               {
                  this._host.eHeadline[this._host.no_events] = "Good Company";
                  this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s association with " + this._host.charName[this._host.charRelationship[char][newsEvent - 97]] + " has established " + this._host.Him[this._host.g].toLowerCase() + " as a Face.";
                  this._host.charNewStat[char][1] += 1;
                  this._host.charNewStat[char][7] += 1;
                  this._host.charNewStat[char][8] += 1;
               }
            }
            if (newsEvent == 101)
            {
               this._host.eHeadline[this._host.no_events] = "On The Bench";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " is upset about being left off last week\'s show.";
               this._host.charNewStat[char][7] -= this._host.Rnd(0, 1);
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 102)
            {
               this._host.eHeadline[this._host.no_events] = "No Show";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has failed to turn up at the arena and will not be available for tonight\'s show.";
               this._host.charVacant[char] = this._host.Rnd(1, 2);
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.charNewStat[char][8] += this._host.Rnd(-1, 1);
            }
            if (newsEvent == 103)
            {
               this._host.eHeadline[this._host.no_events] = "Under The Influence";
               this._host.eAnim[this._host.no_events][1] = this._host.animID[3] + this._host.Rnd(58, 60);
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has turned up drunk and is in no condition to perform!";
               this._host.charNewHealth[char] = 0;
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.charNewStat[char][8] += this._host.Rnd(-1, 1);
            }
            if (newsEvent == 104)
            {
               this._host.eHeadline[this._host.no_events] = "Over The Hill";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " resents being forced to train at the age of " + age + "!";
               this._host.charNewStat[char][7] -= this._host.Rnd(0, 1);
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 105)
            {
               this._host.ApplyInjury(char, this._host.Rnd(1, 10), 1);
               this._host.charTraining[char] = 0;
               this._host.eHeadline[this._host.no_events] = "No Pain, No Gain";
               if (newsEvent == 1)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " injured " + this._host.His[this._host.g].toLowerCase() + " " + this._host.textInjury[this._host.charInjured[char]].toLowerCase() + " while training";
               }
               if (this._host.charInjuryTime[char] > 1)
               {
                  this._host.eText[this._host.no_events] += " and will be resting up for the next " + this._host.charInjuryTime[char] + " weeks.";
               }
               else
               {
                  this._host.eText[this._host.no_events] += " and will be resting up until next week.";
               }
            }
            if (newsEvent == 106)
            {
               this._host.v = this._host.charRelationship[char][6];
               this._host.charNewHealth[char] = 0;
               this._host.charInjured[char] = this._host.Rnd(1, 10);
               this._host.charInjuryTime[char] = 1;
               this._host.charHealth[this._host.v] = 0;
               this._host.charInjured[this._host.v] = this._host.Rnd(1, 10);
               this._host.charInjuryTime[this._host.v] = 1;
               this._host.eHeadline[this._host.no_events] = "Backstage Brawl";
               this._host.eChar[this._host.no_events][2] = this._host.v;
               this._host.eText[this._host.no_events] = "A fight erupted backstage between " + this._host.charName[char] + " and " + this._host.charName[this._host.v] + " - leaving them both bruised up!";
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               this._host.charStat[this._host.v][7] = this._host.charStat[this._host.v][7] - 1;
               this._host.charStat[this._host.v][8] = this._host.charStat[this._host.v][8] - 1;
            }
            if (newsEvent == 107)
            {
               this._host.eHeadline[this._host.no_events] = "Botchamania";
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s botched spot from last week\'s show has been ridiculed in an online video!";
               this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 108)
            {
               this._host.eHeadline[this._host.no_events] = "Everyone Talks Too Much";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " was overheard calling spots in last week\'s match and has been mocked in an online video!";
               this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 109)
            {
               this._host.v = this._host.charRelationship[char][4];
               this._host.charRelationship[char][4] = 0;
               if (this._host.charRelationship[char][6] == char)
               {
                  this._host.charRelationship[char][6] = 0;
               }
               if (this._host.charRelationship[this._host.v][4] == char)
               {
                  this._host.charRelationship[this._host.v][4] = 0;
               }
               if (this._host.charRelationship[this._host.v][6] == char)
               {
                  this._host.charRelationship[this._host.v][6] = 0;
               }
               this._host.eHeadline[this._host.no_events] = "Off The Boil";
               this._host.eChar[this._host.no_events][2] = this._host.v;
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s feud with " + this._host.charName[this._host.v] + " seems to have lost momentum and is no longer over with the fans.";
               this._host.charNewStat[char][1] -= this._host.Rnd(0, 1);
               this._host.charNewStat[char][8] -= this._host.Rnd(0, 1);
            }
            if (newsEvent == 200)
            {
               this._host.its = 0;
               this._host.level = 60;
               do
               {
                  char = int(this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])]);
                  this._host.satisfied = 1;
                  this._host.its += 1;
                  --this._host.level;
                  if (this._host.CareerAge(char) < this._host.level)
                  {
                     this._host.satisfied = 0;
                  }
                  if (char == this._host.gamWrestler || char == this._host.gamBooker || char == this._host.fedBooker[this._host.fed])
                  {
                     this._host.satisfied = 0;
                  }
               }
               while (this._host.satisfied == 0 && this._host.its < 100);

               if (this._host.fed == this._host.charFed[this._host.gamChar])
               {
                  this._host.gamMission = 0;
               }
               this._host.fedBooker[this._host.fed] = char;
               this._host.charRole[char] = 2;
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += 1;
               this._host.eChar[this._host.no_events][1] = char;
               this._host.eChar[this._host.no_events][2] = char;
               this._host.eCostume[this._host.no_events][1] = 2;
               this._host.eHeadline[this._host.no_events] = "Game Of Thrones";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has been appointed as the new booker of " + this._host.fedName[this._host.fed] + ".";
            }
            if (newsEvent == 201 || newsEvent == 202)
            {
               this._host.its = 0;
               this._host.level = 90;
               do
               {
                  char = int(this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])]);
                  this._host.satisfied = 1;
                  this._host.its += 1;
                  if (this._host.its > 10 && this._host.level > 10)
                  {
                     this._host.level -= 10;
                     this._host.its = 0;
                  }
                  if (this._host.charStat[char][1] < this._host.level)
                  {
                     this._host.satisfied = 0;
                  }
                  if (char == this._host.gamWrestler || char == this._host.gamBooker || this._host.TitleHolder(char) > 0 || this._host.charRole[char] != 1)
                  {
                     this._host.satisfied = 0;
                  }
               }
               while (this._host.satisfied == 0 && this._host.its < 100);

               this._host.fedChamp[this._host.fed][1] = char;
               this._host.charRole[char] = 1;
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += 1;
               this._host.eChar[this._host.no_events][1] = char;
               this._host.eChar[this._host.no_events][2] = char;
               this._host.eCostume[this._host.no_events][1] = 1;
               this._host.eHeadline[this._host.no_events] = "New " + this._host.fedBeltName[this._host.fed][1] + " Champion";
               if (newsEvent == 202)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " has defeated " + this._host.charName[this._host.fedOldChamp[this._host.fed][1]] + " to become the new " + this._host.fedBeltName[this._host.fed][1] + " Champion of " + this._host.fedName[this._host.fed] + ".";
               }
               else
               {
                  this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " have crowned " + this._host.charName[char] + " as their new " + this._host.fedBeltName[this._host.fed][1] + " Champion.";
               }
            }
            if (newsEvent == 203 || newsEvent == 204)
            {
               this._host.its = 0;
               do
               {
                  char = int(this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])]);
                  this._host.satisfied = 1;
                  this._host.its += 1;
                  if (char == this._host.gamWrestler || char == this._host.gamBooker || this._host.TitleHolder(char) > 0 || this._host.charRole[char] != 1)
                  {
                     this._host.satisfied = 0;
                  }
               }
               while (this._host.satisfied == 0 && this._host.its < 100);

               this._host.fedChamp[this._host.fed][2] = char;
               this._host.charRole[char] = 1;
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += 1;
               this._host.eChar[this._host.no_events][1] = char;
               this._host.eChar[this._host.no_events][2] = char;
               this._host.eCostume[this._host.no_events][1] = 1;
               this._host.eHeadline[this._host.no_events] = "New " + this._host.fedBeltName[this._host.fed][2] + " Champion";
               if (newsEvent == 204)
               {
                  this._host.eText[this._host.no_events] = this._host.charName[char] + " has defeated " + this._host.charName[this._host.fedOldChamp[this._host.fed][2]] + " to become the new " + this._host.fedBeltName[this._host.fed][2] + " Champion of " + this._host.fedName[this._host.fed] + ".";
               }
               else
               {
                  this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " have crowned " + this._host.charName[char] + " as their new " + this._host.fedBeltName[this._host.fed][2] + " Champion.";
               }
            }
            if (newsEvent == 205 || newsEvent == 206)
            {
               this._host.its = 0;
               do
               {
                  char = int(this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])]);
                  this._host.satisfied = 1;
                  this._host.its += 1;
                  randy = Math.round(Math.random() * 2);
                  if (randy <= 1 && char == this._host.charRelationship[char][2] == 0)
                  {
                     this._host.satisfied = 0;
                  }
                  if (randy == 2 && char == this._host.charRelationship[char][3] == 0)
                  {
                     this._host.satisfied = 0;
                  }
                  if (this._host.TitleHolder(char) > 0 || this._host.charRole[char] != 1)
                  {
                     this._host.satisfied = 0;
                  }
                  if (char == this._host.gamWrestler || char == this._host.gamBooker || char == this._host.charRelationship[char][2] || this._host.gamChar == this._host.charRelationship[char][2])
                  {
                     this._host.satisfied = 0;
                  }
               }
               while (this._host.satisfied == 0 && this._host.its < 100);

               this._host.fedChamp[this._host.fed][3] = char;
               this._host.fedChamp[this._host.fed][4] = 0;
               this._host.fedChamp[this._host.fed][4] = this._host.AssignPartner(char, -1);
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += 1;
               this._host.eChar[this._host.no_events][1] = char;
               this._host.eChar[this._host.no_events][2] = char;
               this._host.eCostume[this._host.no_events][1] = 1;
               this._host.eCostume[this._host.no_events][2] = 1;
               this._host.eHeadline[this._host.no_events] = "New Tag Champions";
               if (newsEvent == 206)
               {
                  if (this._host.fedChamp[this._host.fed][4] == this._host.fedOldChamp[this._host.fed][3] || this._host.fedChamp[this._host.fed][4] == this._host.fedOldChamp[this._host.fed][4])
                  {
                     this._host.eText[this._host.no_events] = this._host.charName[this._host.fedChamp[this._host.fed][4]] + " is now holding the " + this._host.fedName[this._host.fed] + " Tag titles with " + this._host.charName[this._host.fedChamp[this._host.fed][3]] + ".";
                  }
                  else
                  {
                     this._host.eText[this._host.no_events] = this._host.charName[this._host.fedChamp[this._host.fed][3]] + " and " + this._host.charName[this._host.fedChamp[this._host.fed][4]] + " have defeated " + this._host.charName[this._host.fedOldChamp[this._host.fed][3]] + " and " + this._host.charName[this._host.fedOldChamp[this._host.fed][4]] + " to become the new Tag Champions of " + this._host.fedName[this._host.fed] + ".";
                  }
               }
               else
               {
                  this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " have crowned " + this._host.charName[this._host.fedChamp[this._host.fed][3]] + " and " + this._host.charName[this._host.fedChamp[this._host.fed][4]] + " as their new Tag Champions.";
               }
               if (char == this._host.fedChamp[this._host.fed][3])
               {
                  this._host.eChar[this._host.no_events][2] = this._host.fedChamp[this._host.fed][4];
               }
               else
               {
                  this._host.eChar[this._host.no_events][2] = this._host.fedChamp[this._host.fed][3];
               }
            }
            if (newsEvent == 207)
            {
               this._host.fedPolicy[this._host.fed] = this._host.Rnd(1, 10);
               this._host.eHeadline[this._host.no_events] = "Philosophical Differences";
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " have adopted a new policy of ";
               if (this._host.fedPolicy[this._host.fed] == 1)
               {
                  this._host.eText[this._host.no_events] += "paying wrestlers upfront instead of a regular salary.";
               }
               if (this._host.fedPolicy[this._host.fed] == 2)
               {
                  this._host.eText[this._host.no_events] += "paying wrestlers a regular salary instead of lucrative advances.";
               }
               if (this._host.fedPolicy[this._host.fed] == 3)
               {
                  this._host.eText[this._host.no_events] += "signing wrestlers to short-term contracts.";
               }
               if (this._host.fedPolicy[this._host.fed] == 4)
               {
                  this._host.eText[this._host.no_events] += "signing wrestlers to long-term contracts.";
               }
               if (this._host.fedPolicy[this._host.fed] == 5)
               {
                  this._host.eText[this._host.no_events] += "withholding creative control from their wrestlers.";
               }
               if (this._host.fedPolicy[this._host.fed] == 6)
               {
                  this._host.eText[this._host.no_events] += "making wrestlers responsible for their own gimmicks!";
               }
               if (this._host.fedPolicy[this._host.fed] == 7)
               {
                  this._host.eText[this._host.no_events] += "withholding payment from wrestlers who do not perform.";
               }
               if (this._host.fedPolicy[this._host.fed] == 8)
               {
                  this._host.eText[this._host.no_events] += "giving their wrestlers guaranteed payments!";
               }
               if (this._host.fedPolicy[this._host.fed] == 9)
               {
                  this._host.eText[this._host.no_events] += "withholding payment from injured wrestlers.";
               }
               if (this._host.fedPolicy[this._host.fed] == 10)
               {
                  this._host.eText[this._host.no_events] += "granting health cover to all of their employees!";
               }
               for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; ++this._host.count)
               {
                  char = int(this._host.fedRoster[this._host.fed][this._host.count]);
                  if (this._host.fedPolicy[this._host.fed] == 5)
                  {
                     this._host.charClause[char][1] = 0;
                  }
                  if (this._host.fedPolicy[this._host.fed] == 6)
                  {
                     this._host.charClause[char][1] = 1;
                  }
                  if (this._host.fedPolicy[this._host.fed] == 7)
                  {
                     this._host.charClause[char][2] = 0;
                  }
                  if (this._host.fedPolicy[this._host.fed] == 8)
                  {
                     this._host.charClause[char][2] = 1;
                  }
                  if (this._host.fedPolicy[this._host.fed] == 9)
                  {
                     this._host.charClause[char][3] = 0;
                  }
                  if (this._host.fedPolicy[this._host.fed] == 10)
                  {
                     this._host.charClause[char][3] = 1;
                  }
               }
            }
            if (newsEvent == 208)
            {
               this._host.eHeadline[this._host.no_events] = "U Turn";
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " have abandoned their policy of ";
               if (this._host.fedPolicy[this._host.fed] == 1)
               {
                  this._host.eText[this._host.no_events] += "paying wrestlers upfront instead of a regular salary.";
               }
               if (this._host.fedPolicy[this._host.fed] == 2)
               {
                  this._host.eText[this._host.no_events] += "paying wrestlers a regular salary instead of lucrative advances.";
               }
               if (this._host.fedPolicy[this._host.fed] == 3)
               {
                  this._host.eText[this._host.no_events] += "signing wrestlers to short-term contracts.";
               }
               if (this._host.fedPolicy[this._host.fed] == 4)
               {
                  this._host.eText[this._host.no_events] += "signing wrestlers to long-term contracts.";
               }
               if (this._host.fedPolicy[this._host.fed] == 5)
               {
                  this._host.eText[this._host.no_events] += "withholding creative control from their wrestlers.";
               }
               if (this._host.fedPolicy[this._host.fed] == 6)
               {
                  this._host.eText[this._host.no_events] += "making wrestlers responsible for their own gimmicks.";
               }
               if (this._host.fedPolicy[this._host.fed] == 7)
               {
                  this._host.eText[this._host.no_events] += "withholding payment from wrestlers who do not perform.";
               }
               if (this._host.fedPolicy[this._host.fed] == 8)
               {
                  this._host.eText[this._host.no_events] += "giving their wrestlers guaranteed payments.";
               }
               if (this._host.fedPolicy[this._host.fed] == 9)
               {
                  this._host.eText[this._host.no_events] += "withholding payment from injured wrestlers.";
               }
               if (this._host.fedPolicy[this._host.fed] == 10)
               {
                  this._host.eText[this._host.no_events] += "granting health cover to all of their employees.";
               }
               this._host.fedPolicy[this._host.fed] = 0;
            }
            if (newsEvent == 209)
            {
               this._host.eHeadline[this._host.no_events] = "The Only Show In Town";
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " have overtaken " + this._host.fedName[this._host.fedOldLeader] + " as the world\'s leading brand of wrestling with ratings of " + this._host.fedPop[this._host.fed] + "%.";
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += 1;
            }
            if (newsEvent >= 210 && newsEvent <= 219)
            {
               char = this._host.FindBestChar(this._host.fed, newsEvent - 210);
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += 1;
               this._host.eChar[this._host.no_events][1] = char;
               this._host.eChar[this._host.no_events][2] = char;
               this._host.eHeadline[this._host.no_events] = "Best In Show";
               this._host.eText[this._host.no_events] = "A magazine poll has identified " + this._host.charName[char] + " as ";
               if (newsEvent == 210)
               {
                  this._host.eText[this._host.no_events] += "the best overall wrestler in " + this._host.fedName[this._host.fed] + "!";
               }
               if (newsEvent == 211)
               {
                  this._host.eText[this._host.no_events] += "the most popular wrestler in " + this._host.fedName[this._host.fed] + "!";
               }
               if (newsEvent == 212)
               {
                  this._host.eText[this._host.no_events] += "the strongest wrestler in " + this._host.fedName[this._host.fed] + "!";
               }
               if (newsEvent == 213)
               {
                  this._host.eText[this._host.no_events] += "the most skilful wrestler in " + this._host.fedName[this._host.fed] + "!";
               }
               if (newsEvent == 214)
               {
                  this._host.eText[this._host.no_events] += "the most agile wrestler in " + this._host.fedName[this._host.fed] + "!";
               }
               if (newsEvent == 215)
               {
                  this._host.eText[this._host.no_events] += "the fittest wrestler in " + this._host.fedName[this._host.fed] + "!";
               }
               if (newsEvent == 216)
               {
                  this._host.eText[this._host.no_events] += "the toughest wrestler in " + this._host.fedName[this._host.fed] + "!";
               }
               if (newsEvent == 217)
               {
                  this._host.eText[this._host.no_events] += "the most reliable wrestler in " + this._host.fedName[this._host.fed] + "!";
               }
               if (newsEvent == 218)
               {
                  this._host.eText[this._host.no_events] += "the happiest wrestler in " + this._host.fedName[this._host.fed] + "!";
               }
               if (newsEvent == 219)
               {
                  this._host.eText[this._host.no_events] += "the highest paid wrestler in " + this._host.fedName[this._host.fed] + "!";
               }
            }
            if (newsEvent == 220)
            {
               this._host.date = this._host.gamDate + 1;
               this._host.eHeadline[this._host.no_events] = "No Show";
               this._host.stringer = "\'" + this._host.textEvent[this._host.gamSchedule[this._host.date]] + "\'";
               if (this._host.gamSchedule[this._host.date] != 1)
               {
                  this._host.stringer += " event";
               }
               if (this._host.gamSchedule[this._host.date] == 1 && this._host.fed == 7)
               {
                  this._host.stringer = "training session";
               }
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " have cancelled next week\'s scheduled " + this._host.stringer + ".";
               this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               this._host.ResetDate(this._host.date);
               this._host.gamSchedule[this._host.date] = 0;
            }
            if (newsEvent == 221)
            {
               this._host.date = this._host.gamDate + 4;
               this._host.gamSchedule[this._host.date] = 4;
               do
               {
                  f = this._host.Rnd(1, this._host.no_feds);
               }
               while (f == this._host.fed || this._host.fedBooker[f] == 0);

               this._host.gamOpponent[this._host.date] = -f;
               this._host.eChar[this._host.no_events][2] = this._host.fedBooker[f];
               this._host.eHeadline[this._host.no_events] = this._host.fedName[this._host.fed] + " vs " + this._host.fedName[f];
               this._host.eReaction[this._host.no_events] = 6;
               this._host.eText[this._host.no_events] = this._host.fedName[f] + " have challenged " + this._host.fedName[this._host.fed] + " to an inter-promotional showdown on the " + this._host.DescribeDate(this._host.date, -1) + "!";
               this._host.charNewStat[char][1] += 1;
            }
            if (newsEvent == 222)
            {
               this._host.date = this._host.gamDate + 4;
               this._host.gamSchedule[this._host.date] = 5;
               this._host.eHeadline[this._host.no_events] = "Tough Love";
               this._host.eReaction[this._host.no_events] = 9;
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " will be staging a special charity event on the " + this._host.DescribeDate(this._host.date, -1) + "!";
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][7] += 1;
               this._host.charNewStat[char][8] += 1;
            }
            if (newsEvent == 223)
            {
               this._host.gamSchedule[this._host.gamDate + 3] = 2;
               this._host.gamSchedule[this._host.gamDate + 4] = 2;
               this._host.gamSchedule[this._host.gamDate + 5] = 2;
               this._host.eHeadline[this._host.no_events] = "On Tour";
               this._host.eReaction[this._host.no_events] = 6;
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " will be going on the road with a whole series of spectacular shows next month!";
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += 1;
            }
            if (newsEvent == 224)
            {
               this._host.eHeadline[this._host.no_events] = "Worst Promotion Ever";
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " has sunk below " + this._host.fedName[this._host.fedOldLoser] + " to become the world\'s least popular brand of wrestling with ratings of " + this._host.fedPop[this._host.fed] + "%.";
               this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 225)
            {
               this._host.fedPop[this._host.fed] = int(this._host.fedPop[this._host.fed]) + this._host.Rnd(1, 5);
               this._host.eHeadline[this._host.no_events] = "Getting Over";
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " has become significantly more popular in recent weeks with ratings up to " + this._host.fedPop[this._host.fed] + "%.";
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += 1;
            }
            if (newsEvent == 226)
            {
               this._host.fedPop[this._host.fed] = int(this._host.fedPop[this._host.fed]) - this._host.Rnd(1, 5);
               this._host.eHeadline[this._host.no_events] = "Losing Viewers";
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " seems to have lost its appeal in recent weeks with ratings down to " + this._host.fedPop[this._host.fed] + "%.";
               this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 227)
            {
               this._host.fedPop[this._host.fed] = int(this._host.fedPop[this._host.fed]) + 1;
               this._host.eHeadline[this._host.no_events] = "Big Draw";
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + "\'s ratings have risen to " + this._host.fedPop[this._host.fed] + "% since " + this._host.charName[char] + " became their " + this._host.fedBeltName[this._host.fed][1] + " Champion!";
            }
            if (newsEvent == 228)
            {
               this._host.fedPop[this._host.fed] = int(this._host.fedPop[this._host.fed]) - 1;
               this._host.eHeadline[this._host.no_events] = "Fatal Attraction";
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + "\'s ratings have slumped to " + this._host.fedPop[this._host.fed] + "% since " + this._host.charName[char] + " became their " + this._host.fedBeltName[this._host.fed][1] + " Champion.";
            }
            if (newsEvent == 229)
            {
               this._host.eHeadline[this._host.no_events] = "Masterclass";
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + "\'s " + this._host.fedBeltName[this._host.fed][1] + " Champion, " + this._host.charName[char] + ", will visit schools next month to inspire the students!";
               this._host.date = this._host.gamDate + 4;
               this._host.gamSchedule[this._host.date] = 4;
               this._host.gamOpponent[this._host.date] = char;
               this._host.BookDate(this._host.date);
            }
            if (newsEvent == 230)
            {
               do
               {
                  this._host.fedBannedMove[this._host.fed] = this._host.libMove[this._host.Rnd(0, this._host.libMove.length - 1)];
               }
               while (this._host.fedBannedMove[this._host.fed] == 210 || this._host.fedBannedMove[this._host.fed] == 216 || this._host.fedBannedMove[this._host.fed] == 217 || this._host.fedBannedMove[this._host.fed] == 361);

               this._host.eHeadline[this._host.no_events] = "Bad Move";
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " have banned the \'" + this._host.textMove[this._host.fedBannedMove[this._host.fed] - 200] + "\' move! Any wrestler caught using it will be fined and suspended.";
            }
            if (newsEvent == 231)
            {
               this._host.eHeadline[this._host.no_events] = "Good Move";
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + " have lifted their ban on the \'" + this._host.textMove[this._host.fedBannedMove[this._host.fed] - 200] + "\' move.";
               this._host.fedBannedMove[this._host.fed] = 0;
            }
            if (newsEvent == 232 || newsEvent == 233)
            {
               this._host.eHeadline[this._host.no_events] = "Paper Champion";
               this._host.eText[this._host.no_events] = "The " + this._host.fedBeltName[this._host.fed][newsEvent - 231] + " title is currently vacant and " + this._host.fedName[this._host.fed] + " must crown a new champion as soon as possible.";
            }
            if (newsEvent == 234)
            {
               this._host.eHeadline[this._host.no_events] = "Paper Champions";
               this._host.eText[this._host.no_events] = "The Tag titles are currently vacant and " + this._host.fedName[this._host.fed] + " must crown new champions as soon as possible.";
            }
            if (newsEvent == 235)
            {
               this._host.its = 0;
               this._host.level = 60;
               do
               {
                  char = this._host.Rnd(1, this._host.no_chars);
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     char = int(this._host.fedRoster[8][this._host.Rnd(1, this._host.fedSize[8])]);
                  }
                  this._host.satisfied = 1;
                  this._host.its += 1;
                  --this._host.level;
                  if (age < this._host.level)
                  {
                     this._host.satisfied = 0;
                  }
                  if (char == this._host.gamWrestler || char == this._host.gamBooker || char == this._host.fedOwner[this._host.fed] || this._host.charFed[char] == 0)
                  {
                     this._host.satisfied = 0;
                  }
               }
               while (this._host.satisfied == 0 && this._host.its < 100);

               if (this._host.fed == this._host.charFed[this._host.gamChar])
               {
                  this._host.gamMission = 0;
               }
               if (this._host.charFed[char] != 8)
               {
                  this._host.MoveChar(char, 8);
               }
               this._host.fedOwner[this._host.fed] = char;
               this._host.charRole[char] = 2;
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += 1;
               this._host.eChar[this._host.no_events][1] = char;
               this._host.eChar[this._host.no_events][2] = char;
               this._host.eCostume[this._host.no_events][1] = 2;
               this._host.eCostume[this._host.no_events][2] = 2;
               if (this._host.fedBooker[this._host.fed] > 0)
               {
                  this._host.eChar[this._host.no_events][2] = this._host.fedBooker[this._host.fed];
               }
               this._host.eHeadline[this._host.no_events] = "Higher Power";
               this._host.g = this._host.charGender[char];
               this._host.eText[this._host.no_events] = this._host.charName[char] + " is the new owner of " + this._host.fedName[this._host.fed];
               if (this._host.fedBooker[this._host.fed] > 0 && this._host.fedBooker[this._host.fed] != char)
               {
                  this._host.eText[this._host.no_events] += " and " + this._host.charName[this._host.fedBooker[this._host.fed]] + " will now be reporting to " + this._host.Him[this._host.g].toLowerCase() + ".";
               }
               else
               {
                  this._host.eText[this._host.no_events] += ".";
               }
            }
            if (newsEvent >= 300 && newsEvent <= 309)
            {
               char = this._host.FindBestChar(0, newsEvent - 300);
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += 1;
               this._host.eChar[this._host.no_events][1] = char;
               this._host.eChar[this._host.no_events][2] = char;
               this._host.eHeadline[this._host.no_events] = "Best In The World";
               this._host.eText[this._host.no_events] = "A magazine poll has identified " + this._host.charName[char] + " as ";
               if (newsEvent == 300)
               {
                  this._host.eText[this._host.no_events] += "the best overall wrestler in the world!";
               }
               if (newsEvent == 301)
               {
                  this._host.eText[this._host.no_events] += "the most popular wrestler in the world!";
               }
               if (newsEvent == 302)
               {
                  this._host.eText[this._host.no_events] += "the strongest wrestler in the world!";
               }
               if (newsEvent == 303)
               {
                  this._host.eText[this._host.no_events] += "the most skilful wrestler in the world!";
               }
               if (newsEvent == 304)
               {
                  this._host.eText[this._host.no_events] += "the most agile wrestler in the world!";
               }
               if (newsEvent == 305)
               {
                  this._host.eText[this._host.no_events] += "the fittest wrestler in the world!";
               }
               if (newsEvent == 306)
               {
                  this._host.eText[this._host.no_events] += "the toughest wrestler in the world!";
               }
               if (newsEvent == 307)
               {
                  this._host.eText[this._host.no_events] += "the most reliable wrestler in the world!";
               }
               if (newsEvent == 308)
               {
                  this._host.eText[this._host.no_events] += "the happiest wrestler in the world!";
               }
               if (newsEvent == 309)
               {
                  this._host.eText[this._host.no_events] += "the highest paid wrestler in the world!";
               }
            }
            if (newsEvent == 310)
            {
               if (this._host.gamSchedule[this._host.gamDate] != 10)
               {
                  this._host.gamSchedule[this._host.gamDate] = 6;
                  this._host.GenerateArena(0);
               }
               this._host.eHeadline[this._host.no_events] = "Gone But Not Forgotten";
               this._host.eReaction[this._host.no_events] = 9;
               if (this._host.gamMode == 1)
               {
                  this._host.eText[this._host.no_events] = "The wrestling industry will come together to stage a tribute to " + this._host.charName[char] + " tonight.";
               }
               if (this._host.gamMode == 2)
               {
                  this._host.eText[this._host.no_events] = "Tonight\'s show will be in memory of " + this._host.charName[char] + ", with all proceeds donated to " + this._host.His[this._host.charGender[char]].toLowerCase() + " family.";
               }
            }
            if (newsEvent == 311)
            {
               this._host.eHeadline[this._host.no_events] = "Golden Age Of Wrestling";
               this._host.eText[this._host.no_events] = "The entire wrestling industry has been enjoying increased popularity in " + this._host.gamYear + "!";
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += 1;
               for (this._host.v = 1; this._host.v <= this._host.no_feds; ++this._host.v)
               {
                  if (this._host.fedPop[this._host.v] < 99)
                  {
                     this._host.fedPop[this._host.v] = int(this._host.fedPop[this._host.v]) + 1;
                  }
               }
               for (this._host.v = 1; this._host.v <= this._host.no_chars; ++this._host.v)
               {
                  if (this._host.v != char && this._host.charStat[this._host.v][1] < 99 && this._host.charFed[this._host.v] > 0)
                  {
                     this._host.charStat[this._host.v][1] += 1;
                     this._host.charStat[this._host.v][8] += 1;
                  }
               }
            }
            if (newsEvent == 312)
            {
               this._host.eHeadline[this._host.no_events] = "Wrestling To Stay Relevant";
               this._host.eText[this._host.no_events] = "The entire sport of wrestling seems to have suffered a lull throughout " + this._host.gamYear + ".";
               this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               for (this._host.v = 1; this._host.v <= this._host.no_feds; this._host.fedPop[this._host.v] = int(this._host.fedPop[this._host.v]) - 1, ++this._host.v)
               {
               }
               for (this._host.v = 1; this._host.v <= this._host.no_chars; ++this._host.v)
               {
                  if (this._host.v != char && this._host.charFed[this._host.v] > 0)
                  {
                     this._host.charStat[this._host.v][1] = this._host.charStat[this._host.v][1] - 1;
                     this._host.charStat[this._host.v][8] = this._host.charStat[this._host.v][8] - 1;
                  }
               }
            }
            if (newsEvent == 313)
            {
               this._host.gamTicket += 1;
               this._host.eReaction[this._host.no_events] = -2;
               this._host.eHeadline[this._host.no_events] = "Ticket Prices Rise";
               this._host.eText[this._host.no_events] = "Ticket prices have risen to $" + this._host.gamTicket + ", resulting in higher profits for wrestling shows.";
            }
            if (newsEvent == 314)
            {
               --this._host.gamTicket;
               this._host.eReaction[this._host.no_events] = -2;
               this._host.eHeadline[this._host.no_events] = "Ticket Prices Fall";
               this._host.eText[this._host.no_events] = "Ticket prices have fallen to $" + this._host.gamTicket + ", resulting in lower profits for wrestling shows.";
            }
            if (newsEvent == 400)
            {
               this._host.eHeadline[this._host.no_events] = "Happy New Year!";
               this._host.eText[this._host.no_events] = "The year is now " + this._host.gamYear + " and " + this._host.charName[char] + " is " + age + " years old.";
               this._host.charNewStat[char][8] += 1;
            }
            if (newsEvent == 401)
            {
               this._host.eHeadline[this._host.no_events] = "Vital Statistics";
               this._host.eText[this._host.no_events] = "Looking back at " + this._host.gamYear + ", " + this._host.charName[char] + " competed in " + this._host.MatchRecord(0) + " matches and won " + this._host.MatchRecord(1) + "% of them.";
            }
            if (newsEvent == 402)
            {
               if (this._host.gamMode == 1)
               {
                  this._host.eChar[this._host.no_events][2] = this._host.fedBooker[this._host.fed];
                  this._host.eCostume[this._host.no_events][2] = 2;
               }
               if (this._host.gamMode == 2)
               {
                  this._host.eChar[this._host.no_events][2] = this._host.fedOwner[this._host.fed];
                  this._host.eCostume[this._host.no_events][2] = 2;
               }
               this._host.eHeadline[this._host.no_events] = "Mission Impossible";
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has been challenged to ";
               if (this._host.gamMode == 1)
               {
                  if (this._host.gamMission >= 1 && this._host.gamMission <= 8)
                  {
                     this._host.eText[this._host.no_events] += "increase " + this._host.His[this._host.g].toLowerCase() + " " + this._host.textStat[this._host.gamMission].toLowerCase() + " to " + this._host.gamTarget + "%";
                  }
                  if (this._host.gamMission == 9 && this._host.gamTarget == 0)
                  {
                     this._host.eText[this._host.no_events] += "get out of debt";
                  }
                  if (this._host.gamMission == 9 && this._host.gamTarget > 0)
                  {
                     this._host.eText[this._host.no_events] += "amass a bank balance of $" + this._host.DisplayFigure(this._host.gamTarget);
                  }
                  if (this._host.gamMission == 10)
                  {
                     this._host.eText[this._host.no_events] += "sign with a major promotion";
                  }
                  if (this._host.gamMission == 11)
                  {
                     this._host.eText[this._host.no_events] += "win a title";
                  }
                  if (this._host.gamMission == 12)
                  {
                     this._host.eText[this._host.no_events] += "improve " + this._host.His[this._host.g].toLowerCase() + " win rate to " + this._host.gamTarget + "%";
                  }
                  if (this._host.gamMission == 15)
                  {
                     this._host.eText[this._host.no_events] += "get a Pro license";
                  }
               }
               if (this._host.gamMode == 2)
               {
                  if (this._host.gamMission >= 1 && this._host.gamMission <= 8)
                  {
                     this._host.eText[this._host.no_events] += "put the title on someone with " + this._host.textStat[this._host.gamMission].toLowerCase() + " of at least " + this._host.gamTarget + "%";
                  }
                  if (this._host.gamMission == 9 && this._host.gamTarget == 0)
                  {
                     this._host.eText[this._host.no_events] += "get out of debt";
                  }
                  if (this._host.gamMission == 9 && this._host.gamTarget > 0)
                  {
                     this._host.eText[this._host.no_events] += "amass a bank balance of $" + this._host.DisplayFigure(this._host.gamTarget);
                  }
                  if (this._host.gamMission == 10)
                  {
                     this._host.eText[this._host.no_events] += "get " + this._host.fedName[this._host.fed] + "\'s ratings up to " + this._host.gamTarget + "%";
                  }
                  if (this._host.gamMission == 11)
                  {
                     this._host.eText[this._host.no_events] += "sign " + this._host.charName[this._host.gamTarget] + " from " + this._host.fedName[this._host.charFed[this._host.gamTarget]];
                     this._host.eChar[this._host.no_events][2] = this._host.gamTarget;
                     this._host.eCostume[this._host.no_events][2] = 1;
                  }
                  if (this._host.gamMission == 12)
                  {
                     this._host.eText[this._host.no_events] += "sign a female wrestler";
                  }
                  if (this._host.gamMission == 13)
                  {
                     this._host.eText[this._host.no_events] += "expand the roster to " + this._host.gamTarget + " wrestlers";
                  }
                  if (this._host.gamMission == 14)
                  {
                     this._host.eText[this._host.no_events] += "reduce the roster to " + this._host.gamTarget + " wrestlers";
                  }
                  if (this._host.gamMission == 15)
                  {
                     this._host.eText[this._host.no_events] += "get a Pro license";
                  }
               }
               this._host.eText[this._host.no_events] += " by the " + this._host.DescribeDate(this._host.gamDeadline, -1) + ".";
            }
            if (newsEvent == 403)
            {
               this._host.date = this._host.gamDate + 3;
               if (this._host.gamSchedule[this._host.date] < 1)
               {
                  this._host.gamSchedule[this._host.date] = 1;
               }
               this._host.BookDate(this._host.date);
               this._host.eChar[this._host.no_events][2] = this._host.gamOpponent[this._host.date];
               this._host.eHeadline[this._host.no_events] = this._host.charName[char] + " vs " + this._host.charName[this._host.gamOpponent[this._host.date]];
               this._host.eReaction[this._host.no_events] = 6;
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has been booked to face " + this._host.charName[this._host.gamOpponent[this._host.date]] + " in a ";
               if (this._host.gamGimmick[this._host.date] > 0 && this._host.gamGimmick[this._host.date] < 100)
               {
                  this._host.eText[this._host.no_events] += "\'" + this._host.textGimmick[this._host.gamGimmick[this._host.date]] + "\' ";
               }
               this._host.eText[this._host.no_events] += this._host.textMatch[this._host.gamMatch[this._host.date]] + " match on the " + this._host.DescribeDate(this._host.date, -1) + "!";
            }
            if (newsEvent == 404)
            {
               this._host.date = this._host.gamDate + 1;
               this._host.eChar[this._host.no_events][2] = this._host.gamOpponent[this._host.date];
               this._host.eHeadline[this._host.no_events] = "Card Subject To Change";
               this._host.eReaction[this._host.no_events] = 3;
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s proposed match against " + this._host.charName[this._host.gamOpponent[this._host.date]] + " next week has been cancelled.";
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               this._host.ResetDate(this._host.date);
               this._host.gamSchedule[this._host.date] = 0;
            }
            if (newsEvent == 405)
            {
               this._host.eChar[this._host.no_events][2] = this._host.gamChar;
               this._host.eHeadline[this._host.no_events] = "Withdrawal Method";
               this._host.eReaction[this._host.no_events] = 3;
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has pulled out of " + this._host.His[this._host.g].toLowerCase() + " proposed match against " + this._host.charName[this._host.gamChar] + " next week.";
               this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.date = this._host.gamDate + 1;
               this._host.ResetDate(this._host.date);
               this._host.gamSchedule[this._host.date] = 0;
            }
            if (newsEvent == 406)
            {
               if (char == this._host.gamChar)
               {
                  this._host.v = this._host.gamOpponent[this._host.gamDate - 1];
               }
               else
               {
                  this._host.v = this._host.gamChar;
               }
               this._host.eChar[this._host.no_events][2] = this._host.v;
               this._host.eHeadline[this._host.no_events] = "Career Killer";
               this._host.eReaction[this._host.no_events] = 3;
               this._host.eText[this._host.no_events] = this._host.charName[char] + " has been branded negligent for injuring " + this._host.charName[this._host.v] + " in their recent match!";
               this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
               this._host.charNewStat[char][7] = this._host.charNewStat[char][7] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
               if (this._host.v != this._host.gamChar && this._host.charRelationship[this._host.v][3] > 0 && this._host.charRelationship[this._host.v][3] != this._host.gamChar && this._host.charFed[this._host.charRelationship[this._host.v][3]] == this._host.charFed[this._host.gamChar])
               {
                  this._host.date = this._host.NextFreeDate(this._host.gamDate);
                  this._host.gamOpponent[this._host.date] = this._host.charRelationship[this._host.v][3];
                  this._host.gamPromo[this._host.date] = 237;
                  this._host.gamPromoVariable[this._host.date] = this._host.v;
               }
            }
            if (newsEvent == 407)
            {
               this._host.v = this._host.gamOpponent[this._host.gamDate - 1];
               this._host.eChar[this._host.no_events][2] = this._host.v;
               this._host.eHeadline[this._host.no_events] = "Doctor Death";
               this._host.eReaction[this._host.no_events] = 3;
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s reputation is in tatters after being blamed for the death of " + this._host.charName[this._host.v] + "!";
               this._host.charNewStat[char][1] += this._host.PursueStat(this._host.charStat[char][1], 50, 0) * 2;
               this._host.charNewStat[char][7] += this._host.PursueStat(this._host.charStat[char][7], 50, 0) * 2;
               this._host.charNewStat[char][8] += this._host.PursueStat(this._host.charStat[char][8], 50, 0) * 2;
               if (this._host.charRelationship[this._host.v][3] > 0 && this._host.charRelationship[this._host.v][3] != this._host.gamChar && this._host.charFed[this._host.charRelationship[this._host.v][3]] == this._host.charFed[this._host.gamChar])
               {
                  this._host.date = this._host.NextFreeDate(this._host.gamDate);
                  this._host.gamOpponent[this._host.date] = this._host.charRelationship[this._host.v][3];
                  this._host.gamPromo[this._host.date] = 237;
                  this._host.gamPromoVariable[this._host.date] = this._host.v;
               }
            }
            if (newsEvent == 408)
            {
               this._host.eHeadline[this._host.no_events] = "Keeping Up Appearances";
               this._host.eText[this._host.no_events] = this._host.charName[char] + "\'s profile has suffered from a lack of exposure in recent weeks.";
               this._host.charNewStat[char][1] = this._host.charNewStat[char][1] - 1;
               this._host.charNewStat[char][8] = this._host.charNewStat[char][8] - 1;
            }
            if (newsEvent == 409)
            {
               this._host.eHeadline[this._host.no_events] = "5 Star Classic";
               this._host.eText[this._host.no_events] = "Videos of when " + this._host.gamBestMatchDescribe[this._host.gamDate - 1] + " have gone viral on the Internet!";
               this._host.fedPop[this._host.fed] += 1;
               this._host.charNewStat[char][1] += 1;
               this._host.charNewStat[char][8] += 1;
            }
            if (newsEvent == 410)
            {
               this._host.hi = -1;
               leader = 1;
               for (this._host.date = 1; this._host.date <= 48; ++this._host.date)
               {
                  if (this._host.gamBestMatchScore[this._host.date] > this._host.hi)
                  {
                     this._host.hi = this._host.gamBestMatchScore[this._host.date];
                     leader = this._host.date;
                  }
               }
               char = int(this._host.gamBestMatchChar[leader]);
               if (char > 0)
               {
                  this._host.eChar[this._host.no_events][1] = char;
                  this._host.eChar[this._host.no_events][2] = char;
                  this._host.eCostume[this._host.no_events][1] = 1;
                  this._host.eHeadline[this._host.no_events] = "Match Of The Year";
                  this._host.eText[this._host.no_events] = "The match where " + this._host.gamBestMatchDescribe[leader] + " on the " + this._host.DescribeDate(leader, -1) + " has been declared the best of " + this._host.gamYear + "!";
                  this._host.charNewStat[char][1] += 1;
                  this._host.charNewStat[char][8] += 1;
               }
               else
               {
                  this._host.UnreportEvent(char);
               }
            }
            if (newsEvent == 411)
            {
               this._host.hi = -1;
               leader = 1;
               for (this._host.date = 1; this._host.date <= 48; ++this._host.date)
               {
                  if (this._host.gamResult[this._host.date] > this._host.hi)
                  {
                     this._host.hi = this._host.gamResult[this._host.date];
                     leader = this._host.date;
                  }
               }
               this._host.eHeadline[this._host.no_events] = "The Greatest Show On Earth";
               if (this._host.fed == 7 && this._host.gamSchedule[leader] == 1)
               {
                  this._host.eText[this._host.no_events] = "The training session from";
               }
               else
               {
                  this._host.eText[this._host.no_events] = "The " + this._host.textEvent[this._host.gamSchedule[leader]] + " before " + this._host.DisplayFigure(this._host.gamDraw[leader]) + " fans in " + this._host.fedCity[this._host.fed][this._host.gamCity[leader]] + " on";
               }
               this._host.eText[this._host.no_events] += " the " + this._host.DescribeDate(leader, -1) + " has been declared the best show of " + this._host.gamYear + "!";
            }
            if (newsEvent == 412)
            {
               this._host.hi = -1;
               leader = 1;
               for (this._host.date = 1; this._host.date <= 48; ++this._host.date)
               {
                  if (this._host.gamDraw[this._host.date] > this._host.hi)
                  {
                     this._host.hi = this._host.gamDraw[this._host.date];
                     leader = this._host.date;
                  }
               }
               this._host.eHeadline[this._host.no_events] = "Attendance Records";
               this._host.eText[this._host.no_events] = this._host.fedName[this._host.fed] + "\'s biggest draw of " + this._host.gamYear + " was " + this._host.DisplayFigure(this._host.gamDraw[leader]) + " fans in " + this._host.fedCity[this._host.fed][this._host.gamCity[leader]] + " on the " + this._host.DescribeDate(leader, -1) + ".";
            }
            if (newsEvent == 413)
            {
               this._host.eHeadline[this._host.no_events] = "Million Dollar Man";
               this._host.eReaction[this._host.no_events] = -2;
               this._host.eText[this._host.no_events] = "Congratulations to " + this._host.charName[char] + " for becoming a millionaire with an estimated fortune of $" + this._host.DisplayFigure(this._host.gamBank) + "!";
               this._host.charNewStat[char][8] += this._host.Rnd(1, 5);
               this._host.gamBankMilestone = 1000000;
            }
            this._host.CheckStatLimits(char);
            for (this._host.v = 1; this._host.v <= 2; ++this._host.v)
            {
               char = int(this._host.eChar[this._host.no_events][this._host.v]);
               if (char > 0)
               {
                  if (this._host.charBuild[char] >= this._host.no_builds - 1)
                  {
                     this._host.eZoom[this._host.no_events] = 0;
                  }
                  if (this._host.charGender[char] > 0)
                  {
                     this._host.eAnim[this._host.no_events][this._host.v] = this._host.animID[0] + 25;
                  }
                  if (this._host.charInjured[char] >= 1 && this._host.charInjured[char] <= 3)
                  {
                     this._host.eAnim[this._host.no_events][this._host.v] = this._host.animID[4] + 1;
                  }
                  if (this._host.charInjured[char] >= 4 && this._host.charInjured[char] <= 9)
                  {
                     this._host.eAnim[this._host.no_events][this._host.v] = this._host.animID[4] + 2;
                  }
                  if (this._host.charInjured[char] == 10)
                  {
                     this._host.eAnim[this._host.no_events][this._host.v] = this._host.animID[4] + 34;
                  }
               }
            }
         }
      }

      public function UnreportEvent(char:int):void
      {
         if (this._host.no_events > 1)
         {
            --this._host.no_events;
            for (this._host.count = 1; this._host.count <= 8; this._host.charStat[char][this._host.count] = this._host.charNewStat[char][this._host.count], ++this._host.count)
            {
            }
            this._host.charHealth[char] = this._host.charNewHealth[char];
            this._host.charSalary[char] = this._host.charNewSalary[char];
            this._host.charContract[char] = this._host.charNewContract[char];
         }
      }

      public function NewsCycle():void
      {
         if (this._host.gotim >= 5)
         {
            if (this._host.gotim == 5)
            {
               this._host.gArticle.News.visible = true;
               if (this._host.eReaction[this._host.foc] > 0)
               {
                  this._host.ProduceSound(this._host.sCrowd[this._host.eReaction[this._host.foc]], 0, 0, 0.5);
               }
               if (this._host.eReaction[this._host.foc] == -1)
               {
                  this._host.ProduceSound(this._host.sCrowd[7], 0, 0, 0.5);
                  this._host.ChangeMusicVol(0);
               }
               if (this._host.eReaction[this._host.foc] == -2)
               {
                  this._host.sCash.play();
               }
            }
            this._host.char = this._host.eChar[this._host.foc][1];
            for (this._host.count = 0; this._host.count <= 10; ++this._host.count)
            {
               if (this._host.eStatChange[this._host.count] > 0)
               {
                  this._host.eStatChange[this._host.count] = this._host.eStatChange[this._host.count] - 1;
               }
            }
            if (this._host.gotim > 10)
            {
               if (this._host.eStatFoc == 0)
               {
                  if (int(this._host.charHealth[this._host.char]) != int(this._host.charNewHealth[this._host.char]))
                  {
                     this._host.charHealth[this._host.char] = this._host.PursueInt(this._host.charHealth[this._host.char], this._host.charNewHealth[this._host.char], 20, 1);
                     this._host.eStatChange[this._host.eStatFoc] = 5;
                  }
                  if (this._host.charSalary[this._host.char] != this._host.charNewSalary[this._host.char])
                  {
                     this._host.charSalary[this._host.char] = this._host.PursueInt(this._host.charSalary[this._host.char], this._host.charNewSalary[this._host.char], 5, 10);
                     this._host.eStatChange[this._host.eStatFoc] = 5;
                  }
                  if (this._host.charContract[this._host.char] != this._host.charNewContract[this._host.char])
                  {
                     this._host.charContract[this._host.char] = this._host.PursueInt(this._host.charContract[this._host.char], this._host.charNewContract[this._host.char], 10, 1);
                     this._host.eStatChange[this._host.eStatFoc] = 5;
                  }
                  if (this._host.eStatChange[this._host.eStatFoc] == 0)
                  {
                     this._host.eStatFoc += 1;
                  }
               }
               for (this._host.count = 1; this._host.count <= 8; ++this._host.count)
               {
                  if (this._host.eStatFoc == this._host.count)
                  {
                     if (this._host.charStat[this._host.char][this._host.count] == this._host.charNewStat[this._host.char][this._host.count])
                     {
                        if (this._host.eStatChange[this._host.eStatFoc] == 0)
                        {
                           this._host.eStatFoc += 1;
                        }
                     }
                     else
                     {
                        this._host.charStat[this._host.char][this._host.count] = this._host.PursueInt(this._host.charStat[this._host.char][this._host.count], this._host.charNewStat[this._host.char][this._host.count], 10, 1);
                        this._host.eStatChange[this._host.eStatFoc] = 5;
                     }
                  }
               }
            }
            if (this._host.eStatChange[this._host.eStatFoc] == 5 || this._host.eStatFoc >= 9)
            {
               this._host.UpdateProfile(this._host.char);
            }
            if (this._host.gotim > 15 && this._host.eStatFoc >= 9)
            {
               if (this._host.foc >= this._host.no_events && this._host.adShowing > 0)
               {
                  this._host.RemoveAd();
               }
               if (this._host.cClick > 0 || this._host.cExit > 0 || this._host.ButtonPressed(1) > 0)
               {
                  if (this._host.foc >= this._host.no_events)
                  {
                     this._host.sProceed.play();
                     this._host.go = 1;
                  }
                  else
                  {
                     this._host.sPage.play();
                     this._host.gotim = 0;
                     this._host.foc += 1;
                     this._host.eStatFoc = 0;
                     for (this._host.count = 0; this._host.count <= 10; this._host.eStatChange[this._host.count] = 0, ++this._host.count)
                     {
                     }
                     if (this._host.screen == 21)
                     {
                        for (this._host.cyc = 1; this._host.cyc <= this._host.no_portraits; this._host.UpdateProfilePortrait(this._host.cyc, this._host.eChar[this._host.foc][this._host.cyc]), ++this._host.cyc)
                        {
                        }
                     }
                     this._host.UpdateProfile(this._host.eChar[this._host.foc][1]);
                     this._host.UpdateArticle();
                  }
               }
            }
         }
      }

      public function UpdateArticle():void
      {
         this._host.gArticle.Dateline.text = this._host.DescribeDate(this._host.gamDate, 0);
         this._host.fontResize = new TextFormat();
         this._host.fontResize.italic = true;
         this._host.gArticle.Dateline.setTextFormat(this._host.fontResize);
         this._host.gArticle.Page.text = "Page " + this._host.foc + " / " + this._host.no_events;
         if (this._host.screen == 21)
         {
            this._host.gArticle.Headline.text = this._host.eHeadline[this._host.foc].toUpperCase();
            this._host.ResizeTextfield(this._host.gArticle.Headline, 300, 106, 17);
            this._host.fontResize = new TextFormat();
            this._host.fontResize.size = 48;
            this._host.fontResize.bold = true;
            this._host.gArticle.Headline.setTextFormat(this._host.fontResize);
            this._host.gArticle.Context.visible = false;
            this._host.gArticle.Result.visible = false;
         }
         else
         {
            this._host.gArticle.Context.text = this._host.revContext;
            this._host.gArticle.Result.text = this._host.revResult + ".";
            this._host.fontResize = new TextFormat();
            this._host.fontResize.size = 16;
            this._host.fontResize.bold = true;
            this._host.gArticle.Context.setTextFormat(this._host.fontResize);
            this._host.gArticle.Result.setTextFormat(this._host.fontResize);
            this._host.gArticle.Headline.visible = false;
         }
         this._host.gArticle.News.text = this._host.eText[this._host.foc];
         this._host.gArticle.News.visible = false;
         this._host.fontResize = new TextFormat();
         this._host.fontResize.size = this._host.SqueezeFont(this._host.gArticle.News.text, 26, 140);
         this._host.fontResize.bold = true;
         this._host.gArticle.News.setTextFormat(this._host.fontResize);
      }

      public function ResetOldStats(char:int):void
      {
         for (this._host.count = 1; this._host.count <= 8; this._host.charOldStat[char][this._host.count] = this._host.charStat[char][this._host.count], ++this._host.count)
         {
         }
         this._host.charOldHealth[char] = this._host.charHealth[char];
         this._host.charOldSalary[char] = this._host.charSalary[char];
         this._host.charOldContract[char] = this._host.charContract[char];
      }

      public function ResetNewStats(char:int):void
      {
         for (this._host.count = 1; this._host.count <= 8; this._host.charNewStat[char][this._host.count] = this._host.charStat[char][this._host.count], ++this._host.count)
         {
         }
         this._host.charNewHealth[char] = this._host.charHealth[char];
         this._host.charNewSalary[char] = this._host.charSalary[char];
         this._host.charNewContract[char] = this._host.charContract[char];
      }

      public function CheckStatLimits(char:int):void
      {
         for (this._host.count = 1; this._host.count <= 8; ++this._host.count)
         {
            if (this._host.charStat[char][this._host.count] < 50)
            {
               this._host.charStat[char][this._host.count] = 50;
            }
            if (this._host.charStat[char][this._host.count] > 99)
            {
               this._host.charStat[char][this._host.count] = 99;
            }
            if (this._host.charNewStat[char][this._host.count] < 50)
            {
               this._host.charNewStat[char][this._host.count] = 50;
            }
            if (this._host.charNewStat[char][this._host.count] > 99)
            {
               this._host.charNewStat[char][this._host.count] = 99;
            }
         }
         if (this._host.charHealth[char] < 0)
         {
            this._host.charHealth[char] = 0;
         }
         if (this._host.charHealth[char] > 100)
         {
            this._host.charHealth[char] = 100;
         }
         if (this._host.charNewHealth[char] < 0)
         {
            this._host.charNewHealth[char] = 0;
         }
         if (this._host.charNewHealth[char] > 100)
         {
            this._host.charNewHealth[char] = 100;
         }
      }

      public function ApplyInjury(char:int, limb:int, degree:int):*
      {
         if (limb == 9)
         {
            limb = 10;
         }
         this._host.charInjured[char] = limb;
         this._host.charInjuryTime[char] = this._host.Rnd(1, 5);
         if (degree == 2)
         {
            this._host.charInjuryTime[char] = this._host.Rnd(4, 10);
         }
         this._host.charNewStat[char][7] += this._host.Rnd(-5, 5);
         this._host.charNewStat[char][8] -= this._host.Rnd(1, 5) * degree;
         if (limb >= 1 && limb <= 3)
         {
            for (this._host.count = 2; this._host.count <= 6; this._host.charNewStat[char][this._host.count] -= this._host.Rnd(1, 2) * degree, ++this._host.count)
            {
            }
         }
         if (limb >= 4 && limb <= 9)
         {
            for (this._host.count = 2; this._host.count <= 6; ++this._host.count)
            {
               if (this._host.count == 2 || this._host.count == 5 || this._host.count == 6)
               {
                  this._host.charNewStat[char][this._host.count] -= this._host.Rnd(1, 5) * degree;
               }
               else
               {
                  this._host.charNewStat[char][this._host.count] -= this._host.Rnd(0, degree);
               }
            }
         }
         if (limb == 10)
         {
            this._host.charNewStat[char][2] -= this._host.Rnd(0, degree);
            this._host.charNewStat[char][3] -= this._host.Rnd(1, 5) * degree;
            this._host.charNewStat[char][4] -= this._host.Rnd(2, 8) * degree;
            this._host.charNewStat[char][5] -= this._host.Rnd(0, degree);
            this._host.charNewStat[char][6] -= this._host.Rnd(1, 5) * degree;
         }
         if (degree == 99)
         {
            this._host.charInjuryTime[char] = this._host.Rnd(8, 16);
            this._host.charNewStat[char][1] += this._host.PursueStat(this._host.charStat[char][1], 99, 0);
            for (this._host.count = 2; this._host.count <= 8; ++this._host.count)
            {
               if (this._host.count != 7)
               {
                  this._host.charNewStat[char][this._host.count] = 50;
               }
            }
         }
         this._host.charNewHealth[char] = 0;
         this._host.charTraining[char] = 0;
      }

      public function FindUnderdog(cyc:int, v:int):int
      {
         var underdog:int = 0;
         underdog = 0;
         if (this._host.pChar[cyc] != this._host.fedChamp[this._host.charFed[this._host.pChar[cyc]]][1])
         {
            if (this._host.charStat[this._host.pChar[cyc]][1] <= this._host.charStat[this._host.pChar[v]][1] - 10)
            {
               underdog = cyc;
            }
            if (this._host.StatAverage(this._host.pChar[cyc], 0) < this._host.StatAverage(this._host.pChar[v], 0) * 0.75)
            {
               underdog = cyc;
            }
         }
         if (this._host.pChar[v] != this._host.fedChamp[this._host.charFed[this._host.pChar[v]]][1])
         {
            if (this._host.charStat[this._host.pChar[v]][1] <= this._host.charStat[this._host.pChar[cyc]][1] - 10)
            {
               underdog = v;
            }
            if (this._host.StatAverage(this._host.pChar[v], 0) < this._host.StatAverage(this._host.pChar[cyc], 0) * 0.75)
            {
               underdog = v;
            }
         }
         if (this._host.charOldHealth[this._host.pChar[cyc]] < this._host.charOldHealth[this._host.pChar[v]] / 2 && this._host.charOldHealth[this._host.pChar[v]] > 50)
         {
            underdog = cyc;
         }
         if (this._host.charOldHealth[this._host.pChar[v]] < this._host.charOldHealth[this._host.pChar[cyc]] / 2 && this._host.charOldHealth[this._host.pChar[cyc]] > 50)
         {
            underdog = v;
         }
         if (this._host.pInjured[cyc] > 0 && this._host.pInjured[v] == 0)
         {
            underdog = cyc;
         }
         if (this._host.pInjured[v] > 0 && this._host.pInjured[cyc] == 0)
         {
            underdog = v;
         }
         if (this._host.matchTeams > 0 && this._host.no_wrestlers == 3)
         {
            if (cyc == 1)
            {
               underdog = cyc;
            }
            if (v == 1)
            {
               underdog = v;
            }
         }
         return underdog;
      }

      public function FindSquash():int
      {
         var squash:int = 0;
         squash = 0;
         if (this._host.matchWinner > 0 && this._host.matchLoser > 0 && this._host.pTeam[this._host.matchLoser] != this._host.pTeam[this._host.matchWinner] && this._host.matchWinStyle > 0 && this._host.matchWinStyle != 6 && this._host.matchSmashes == 0 && this._host.charInjured[this._host.pChar[this._host.matchLoser]] == 0)
         {
            if (this._host.no_wrestlers == 2 && this._host.matchMins <= this._host.optLength * 2 && this._host.pHealth[this._host.matchWinner] > this._host.pHealth[this._host.matchLoser] + 2500 * this._host.optLength)
            {
               squash = 1;
            }
            if (this._host.matchMins <= this._host.optLength - 1)
            {
               squash = 1;
            }
            if (this._host.matchType >= 2 && this._host.matchType <= 3)
            {
               if (this._host.matchTeams <= 0 && this._host.no_wrestlers == 2 && this._host.pFalls[this._host.matchWinner] >= this._host.pFalls[this._host.matchLoser] + 2)
               {
                  squash = 1;
               }
               if (this._host.matchTeams > 0 && this._host.teamFalls[this._host.pTeam[this._host.matchWinner]] >= this._host.teamFalls[this._host.pTeam[this._host.matchLoser]] + 2)
               {
                  squash = 1;
               }
            }
         }
         if (this._host.matchTeams > 0 && this._host.no_wrestlers == 3 && this._host.matchWinner > 1)
         {
            squash = 0;
         }
         return squash;
      }

      public function WinEffects(char:int, win:int):void
      {
         if (win > 0)
         {
            if (this._host.charNewStat[char][1] < this._host.charOldStat[char][1])
            {
               this._host.charNewStat[char][1] = this._host.charOldStat[char][1];
            }
            if (this._host.charNewStat[char][8] < this._host.charOldStat[char][8])
            {
               this._host.charNewStat[char][8] = this._host.charOldStat[char][8];
            }
         }
         else
         {
            if (this._host.charNewStat[char][1] > this._host.charOldStat[char][1])
            {
               this._host.charNewStat[char][1] = this._host.charOldStat[char][1];
            }
            if (this._host.charNewStat[char][8] > this._host.charOldStat[char][8])
            {
               this._host.charNewStat[char][8] = this._host.charOldStat[char][8];
            }
         }
         this._host.charNewStat[char][1] += this._host.Rnd(0, win);
         this._host.charNewStat[char][8] += this._host.Rnd(0, win);
      }

      public function TradeReactions(char:int):void
      {
         var v:int = 0;
         for (v = 1; v <= this._host.no_chars; v++)
         {
            if (this._host.charFed[v] > 0 && v != char && v != this._host.gamChar)
            {
               if (this._host.Rnd(0, 1) == 0)
               {
                  if (this._host.charFed[v] == this._host.charFed[char])
                  {
                     if (char == this._host.charRelationship[v][5] || v == this._host.charRelationship[char][5])
                     {
                        this._host.charRelationship[v][5] = char;
                        this._host.AddEvent(v, 30);
                     }
                     if (char == this._host.charRelationship[v][6] || v == this._host.charRelationship[char][6])
                     {
                        this._host.charRelationship[v][6] = char;
                        this._host.AddEvent(v, 31);
                     }
                  }
                  if (this._host.charFed[v] == this._host.charOldFed[char])
                  {
                     if (char == this._host.charRelationship[v][6] || v == this._host.charRelationship[char][6])
                     {
                        this._host.charRelationship[v][6] = char;
                        this._host.AddEvent(v, 32);
                     }
                     if (char == this._host.charRelationship[v][5] || v == this._host.charRelationship[char][5])
                     {
                        this._host.charRelationship[v][5] = char;
                        this._host.AddEvent(v, 33);
                     }
                  }
               }
            }
         }
      }

      public function CalculateFinances():void
      {
         for (this._host.cyc = 1; this._host.cyc <= 7; ++this._host.cyc)
         {
            this._host.gamFinances[this._host.cyc] = new Array();
            this._host.gamFinances[this._host.cyc][0] = 0;
            this._host.gamFinances[this._host.cyc][1] = 0;
         }
         if (this._host.gamSchedule[this._host.gamDate] == 0 || this._host.gamSchedule[this._host.gamDate] == 10)
         {
            this._host.gamAttendance = 0;
         }
         if (this._host.fed == 7 && this._host.gamSchedule[this._host.gamDate] == 1)
         {
            this._host.gamAttendance = this._host.fedSize[this._host.fed];
         }
         if (this._host.gamMode == 2 && this._host.gamSchedule[this._host.gamDate] == 4)
         {
            this._host.gamAttendance = int(this._host.gamAttendance / 2);
         }
         this._host.gamFinances[1][1] = int(this._host.gamAttendance * this._host.gamTicket);
         if (this._host.gamMode == 2 && this._host.CountSegments() == 0)
         {
            this._host.gamFinances[1][1] = 0;
         }
         if (this._host.gamMode == 1)
         {
            this._host.gamFinances[2][1] = this._host.charSalary[this._host.gamChar];
            if (this._host.gamSchedule[this._host.gamDate] == 2 || this._host.gamSchedule[this._host.gamDate] >= 4 && this._host.gamSchedule[this._host.gamDate] <= 6)
            {
               this._host.gamFinances[2][1] = this._host.RoundOff(this._host.charSalary[this._host.gamChar] * 1.2, 10);
            }
            if (this._host.charClause[this._host.gamChar][2] == 0)
            {
               if (this._host.gamResult[this._host.gamDate] < 1)
               {
                  this._host.gamFinances[2][1] = 0;
               }
               if (this._host.gamSchedule[this._host.gamDate] == 0 || this._host.gamSchedule[this._host.gamDate] == 10)
               {
                  this._host.gamFinances[2][1] = 0;
               }
            }
            if (this._host.gamSchedule[this._host.gamDate] == 5 || this._host.gamSchedule[this._host.gamDate] == 6)
            {
               this._host.gamFinances[2][1] = 0;
            }
            if (this._host.charRelationship[this._host.gamChar][1] > 0)
            {
               this._host.gamFinances[3][1] = int(this._host.PercentOf(this._host.gamFinances[2][1], this._host.gamManagerCut));
               if (this._host.gamFinances[3][1] < this._host.gamManagerCut * 10)
               {
                  this._host.gamFinances[3][1] = this._host.gamManagerCut * 10;
               }
            }
            this._host.gamFinances[4][1] = 0;
            if (this._host.charClause[this._host.gamChar][1] > 0)
            {
               this._host.gamFinances[4][1] = this._host.gamCostumeChanges;
               if (this._host.charProp[this._host.gamChar] > 0 && this._host.charEditBlock[this._host.gamChar] != 10)
               {
                  this._host.gamFinances[4][1] += this._host.weapCost[this._host.charProp[this._host.gamChar]];
               }
            }
            this._host.gamFinances[5][1] = int(this._host.gamBank / 50);
            if (this._host.gamFinances[5][1] < this._host.charSalary[this._host.gamChar] / 5)
            {
               this._host.gamFinances[5][1] = int(this._host.charSalary[this._host.gamChar] / 5);
            }
            if (this._host.gamFinances[5][1] > this._host.charWorth[this._host.gamChar] / 5)
            {
               this._host.gamFinances[5][1] = int(this._host.charWorth[this._host.gamChar] / 5);
            }
            if (this._host.gamFinances[5][1] < 100)
            {
               this._host.gamFinances[5][1] = 100;
            }
            if (this._host.gamSchedule[this._host.gamDate] == 10)
            {
               if (this._host.charClause[this._host.gamChar][3] > 0)
               {
                  if (this._host.gamFinances[2][1] < this._host.gamFinances[5][1])
                  {
                     this._host.gamFinances[2][1] = this._host.gamFinances[5][1];
                  }
                  if (this._host.gamFinances[2][1] < this._host.charSalary[this._host.gamChar])
                  {
                     this._host.gamFinances[2][1] = this._host.charSalary[this._host.gamChar];
                  }
               }
               else
               {
                  this._host.gamFinances[2][1] = 0;
               }
            }
            this._host.gamFinances[6][1] = this._host.gamFinances[2][1] - (this._host.gamFinances[3][1] + this._host.gamFinances[4][1] + this._host.gamFinances[5][1]);
         }
         if (this._host.gamMode == 2)
         {
            for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.fed]; ++this._host.count)
            {
               this._host.char = this._host.fedRoster[this._host.fed][this._host.count];
               if (this._host.charArrived[this._host.char] > 0)
               {
                  if (this._host.charWorked[this._host.char] != 0)
                  {
                     this._host.gamFinances[2][1] += this._host.charSalary[this._host.char];
                  }
                  if (this._host.charClause[this._host.char][2] > 0 && this._host.charWorked[this._host.char] == 0)
                  {
                     this._host.gamFinances[3][1] += this._host.charSalary[this._host.char];
                  }
                  if (this._host.charClause[this._host.char][3] > 0 && this._host.charInjured[this._host.char] > 0)
                  {
                     if (this._host.charSalary[this._host.char] > this._host.charWorth[this._host.char])
                     {
                        this._host.gamFinances[4][1] += this._host.charSalary[this._host.char];
                     }
                     else
                     {
                        this._host.gamFinances[4][1] += this._host.charWorth[this._host.char];
                     }
                  }
               }
            }
            if (this._host.gamSchedule[this._host.gamDate] > 0)
            {
               this._host.gamFinances[5][1] = this._host.gamProduction;
            }
            this._host.gamFinances[6][1] = this._host.gamFinances[1][1] - (this._host.gamFinances[2][1] + this._host.gamFinances[3][1] + this._host.gamFinances[4][1] + this._host.gamFinances[5][1]);
            if (this._host.gamSchedule[this._host.gamDate] == 5 || this._host.gamSchedule[this._host.gamDate] == 6)
            {
               if (this._host.gamFinances[6][1] > 0)
               {
                  this._host.gamFinances[6][1] = 0;
               }
            }
         }
         this._host.gamFinances[7][0] = this._host.gamBank;
         this._host.gamFinances[7][1] = this._host.gamBank + this._host.gamFinances[6][1];
      }

      public function UpdateFinances():void
      {
         if (this._host.gamSchedule[this._host.gamDate] == 0 || this._host.gamSchedule[this._host.gamDate] == 10)
         {
            this._host.gFinances.Attendance.text = "N/A";
            this._host.gFinances.Revenue.text = "N/A";
         }
         else
         {
            this._host.gFinances.Attendance.text = this._host.DisplayFigure(this._host.gamAttendance) + " x $" + this._host.gamTicket;
            this._host.gFinances.Revenue.text = "$" + this._host.DisplayFigure(this._host.gamFinances[1][0]);
            if (this._host.gamMode == 2 && this._host.CountSegments() == 0 && this._host.foc > 1)
            {
               this._host.gFinances.Revenue.text = "Refunded";
            }
         }
         this._host.gFinances.Salary.text = "$" + this._host.DisplayFigure(this._host.gamFinances[2][0]);
         if (this._host.gamMode == 1)
         {
            if (this._host.gamFinances[2][0] > 0)
            {
               this._host.gFinances.Salary.textColor = 43520;
            }
            this._host.affix = "";
            if (this._host.gamFinances[2][1] > 0 && this._host.gamFinances[2][0] == this._host.gamFinances[2][1])
            {
               if (this._host.gamFinances[2][1] > this._host.charSalary[this._host.gamChar])
               {
                  this._host.affix = " (Bonus)";
               }
               if (this._host.gamResult[this._host.gamDate] < 1 && this._host.charClause[this._host.gamChar][2] > 0)
               {
                  this._host.affix = " (Guaranteed)";
               }
            }
            if (this._host.gamSchedule[this._host.gamDate] == 5 || this._host.gamSchedule[this._host.gamDate] == 6)
            {
               this._host.affix = " (Donated)";
            }
            this._host.gFinances.Salary.text += this._host.affix;
         }
         this._host.gFinances.Management.text = "$" + this._host.DisplayFigure(this._host.gamFinances[3][0]);
         if (this._host.gamMode == 1)
         {
            if (this._host.gamFinances[3][0] > 0)
            {
               this._host.gFinances.Management.textColor = 15597568;
            }
            if (this._host.gamFinances[3][1] > 0 && this._host.gamFinances[3][0] == this._host.gamFinances[3][1])
            {
               if (this._host.gamFinances[3][1] == this._host.gamManagerCut * 10)
               {
                  this._host.gFinances.Management.text += " (Minimum)";
               }
               else
               {
                  this._host.gFinances.Management.text += " (" + this._host.gamManagerCut + "%)";
               }
            }
         }
         this._host.gFinances.Gimmick.text = "$" + this._host.DisplayFigure(this._host.gamFinances[4][0]);
         if (this._host.gamMode == 1 && this._host.gamFinances[4][0] > 0)
         {
            this._host.gFinances.Gimmick.textColor = 15597568;
         }
         this._host.gFinances.Lifestyle.text = "$" + this._host.DisplayFigure(this._host.gamFinances[5][0]);
         if (this._host.gamMode == 1 && this._host.gamFinances[5][0] > 0)
         {
            this._host.gFinances.Lifestyle.textColor = 15597568;
         }
         this._host.gFinances.Profit.text = "$" + this._host.DisplayFigure(this._host.gamFinances[6][0]);
         if (this._host.gamFinances[6][0] < 0)
         {
            this._host.gFinances.Profit.textColor = 15597568;
         }
         if (this._host.gamFinances[6][0] > 0)
         {
            this._host.gFinances.Profit.textColor = 43520;
         }
         if (this._host.gamMode == 2 && this._host.gamSchedule[this._host.gamDate] >= 5 && this._host.gamSchedule[this._host.gamDate] <= 6)
         {
            if (this._host.foc >= 6 && this._host.gamFinances[6][0] >= 0)
            {
               this._host.gFinances.Profit.text = "Donated";
            }
         }
         this._host.gFinances.Balance.text = "$" + this._host.DisplayFigure(this._host.gamFinances[7][0]);
         if (this._host.gamFinances[7][0] > this._host.gamBank)
         {
            this._host.gFinances.Balance.textColor = 43520;
         }
         if (this._host.gamFinances[7][0] < this._host.gamBank || this._host.gamFinances[7][0] < 0)
         {
            this._host.gFinances.Balance.textColor = 15597568;
         }
      }
   }
}
