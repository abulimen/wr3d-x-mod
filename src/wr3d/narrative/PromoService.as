package wr3d.narrative
{
   /**
    * Concrete promo, cutscene, tutorial, training script, and show angle subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving exact gameplay behavior.
    */
   public class PromoService implements IPromoService
   {
      private var _host:Object;

      public function PromoService(host:Object)
      {
         this._host = host;
      }

      public function AssignPromo():*
      {
         var perspective:int = 0;
         var opponent:int = 0;
         var history:int = 0;
         var ref:int = 0;
         var partner:int = 0;
         var champ:int = 0;
         this._host.matchStartPromo = 0;
         perspective = 0;
         opponent = int(this._host.gamOpponent[this._host.gamDate]);
         if (this._host.gamPromo[this._host.gamDate] > 0)
         {
            this._host.matchStartPromo = this._host.gamPromo[this._host.gamDate];
            perspective = int(this._host.gamPromoPerspective[this._host.gamDate]);
         }
         else
         {
            if (opponent == this._host.fedBooker[this._host.fed])
            {
               this._host.matchStartPromo = this._host.Rnd(285, 286);
               perspective = 0;
            }
            if (this._host.matchGimmick > 0 || this._host.matchPreset > 2 && this._host.matchPreset != 14 && (this._host.matchPreset != 11 || this._host.fed != 9))
            {
               this._host.randy = this._host.Rnd(0, 3);
               if (this._host.randy == 0 && this._host.no_refs > 0)
               {
                  this._host.matchStartPromo = 201;
                  perspective = 0;
               }
               if (this._host.randy == 1 && this._host.no_refs > 0)
               {
                  this._host.matchStartPromo = 256;
                  perspective = 0;
               }
            }
            if (this._host.Rnd(0, 1) == 0 && this._host.matchType >= 2 && this._host.matchType <= 4)
            {
               this._host.matchStartPromo = 251;
               perspective = this._host.Rnd(-1, 1);
            }
            if (this._host.Rnd(0, 2) == 0 && this._host.matchPreset >= 6 && this._host.matchPreset <= 11 && (this._host.fed != 9 || this._host.Rnd(0, 10) == 0))
            {
               this._host.matchStartPromo = 260;
               perspective = this._host.Rnd(-1, 1);
            }
            if (this._host.Rnd(0, 20) == 0 && this._host.matchRules == 2 || this._host.Rnd(0, 1) == 0 && this._host.matchGimmick == 9)
            {
               this._host.matchStartPromo = 261;
               perspective = this._host.Rnd(-1, 1);
            }
            if (this._host.Rnd(0, 4) == 0 && this._host.matchRules == 0 && this._host.matchCountOuts != 3)
            {
               this._host.matchStartPromo = 262;
               perspective = this._host.Rnd(-1, 1);
            }
            if (this._host.Rnd(0, 2) == 0 && this._host.arenaCage > 0 && (this._host.fed != 9 || this._host.Rnd(0, 10) == 0))
            {
               this._host.matchStartPromo = 263;
               perspective = this._host.Rnd(-1, 1);
            }
            if (this._host.matchGimmick == 4 || this._host.arenaShape <= 0)
            {
               if (this._host.Rnd(0, 1) == 0 && (this._host.fed != 7 || this._host.Rnd(0, 20) == 0))
               {
                  this._host.matchStartPromo = 264;
                  perspective = this._host.Rnd(-1, 1);
               }
            }
            if (this._host.no_wrestlers > 2 && this._host.matchTeams <= 0 || this._host.no_wrestlers > 4 && this._host.matchTeams > 0)
            {
               if (this._host.Rnd(0, 5) == 0)
               {
                  this._host.matchStartPromo = 284;
                  perspective = this._host.Rnd(-1, 0);
               }
            }
            if (this._host.fed != 7 && this._host.fed != 8)
            {
               if (this._host.charContract[this._host.gamChar] == 1)
               {
                  this._host.matchStartPromo = 212 + this._host.charHeel[this._host.gamChar];
                  perspective = 0;
               }
               if (this._host.charContract[opponent] == 1)
               {
                  this._host.matchStartPromo = 212 + this._host.charHeel[opponent];
                  perspective = -1;
               }
            }
            this._host.chance = 80;
            if (this._host.FindRivalry(this._host.gamChar, opponent, 0))
            {
               this._host.chance /= 4;
            }
            this._host.randy = this._host.Rnd(1, this._host.chance);
            if (this._host.randy <= 4)
            {
               this._host.matchStartPromo = this._host.Rnd(247, 250);
               if (this._host.charHeel[this._host.gamChar] > 0)
               {
                  perspective = this._host.Rnd(-2, 0);
               }
               else
               {
                  perspective = this._host.Rnd(-1, 2);
               }
            }
            if (this._host.randy == 5)
            {
               this._host.matchStartPromo = 273;
               if (this._host.charHeel[this._host.gamChar] == 0)
               {
                  perspective = 0;
               }
               else
               {
                  perspective = -1;
               }
            }
            if (this._host.randy == 6)
            {
               this._host.matchStartPromo = 278;
               if (this._host.charHeel[this._host.gamChar] > 0)
               {
                  perspective = 0;
               }
               else
               {
                  perspective = -1;
               }
            }
            this._host.chance = 10;
            if (this._host.charGender[this._host.gamChar] > 0 && this._host.charGender[opponent] == 0)
            {
               this._host.chance = 100;
            }
            if (opponent == this._host.charRelationship[this._host.gamChar][4] || this._host.gamChar == this._host.charRelationship[opponent][4])
            {
               this._host.chance = 100;
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.charGender[opponent] > 0 && this._host.charGender[this._host.gamChar] == 0)
            {
               if (this._host.randy <= this._host.charHeel[this._host.gamChar])
               {
                  this._host.matchStartPromo = 257;
                  perspective = -1;
               }
               if (this._host.randy >= 2 && this._host.randy <= 2 + this._host.charHeel[opponent])
               {
                  this._host.matchStartPromo = 258;
                  perspective = 0;
               }
            }
            if (this._host.charGender[this._host.gamChar] > 0 && this._host.charGender[opponent] == 0)
            {
               if (this._host.randy <= this._host.charHeel[opponent])
               {
                  this._host.matchStartPromo = 257;
                  perspective = 0;
               }
               if (this._host.randy >= 2 && this._host.randy <= 2 + this._host.charHeel[this._host.gamChar])
               {
                  this._host.matchStartPromo = 258;
                  perspective = -1;
               }
            }
            if (this._host.charGender[this._host.gamChar] > 0 && this._host.charGender[opponent] > 0)
            {
               if (this._host.randy <= this._host.charHeel[opponent])
               {
                  this._host.matchStartPromo = 259;
                  perspective = 0;
               }
               if (this._host.randy >= 2 && this._host.randy <= 2 + this._host.charHeel[this._host.gamChar])
               {
                  this._host.matchStartPromo = 259;
                  perspective = -1;
               }
            }
            if (this._host.no_wrestlers == 2)
            {
               this._host.randy = this._host.Rnd(0, 40);
               if (this._host.randy == 0 && this._host.gamBank > 0)
               {
                  this._host.matchStartPromo = 239;
                  perspective = 0;
               }
               if (this._host.randy == 1)
               {
                  this._host.matchStartPromo = 240;
                  perspective = 0;
               }
               if (this._host.randy == 2 && this._host.gamBank > 0)
               {
                  this._host.matchStartPromo = 241;
                  perspective = 0;
               }
               if (this._host.randy == 3 && this._host.gamBank > 0 && this._host.no_refs > 0 && this._host.matchPins > 0)
               {
                  this._host.matchStartPromo = 242;
                  perspective = 0;
                  if (this._host.Rnd(0, 1) == 0 && this._host.FindInCast(this._host.fedBooker[this._host.fed]) == 0)
                  {
                     this._host.pChar[this._host.no_wrestlers + 1] = this._host.fedBooker[this._host.fed];
                  }
               }
            }
            if (opponent != this._host.charRelationship[this._host.gamChar][4] && this._host.gamChar != this._host.charRelationship[opponent][4])
            {
               if (this._host.FindFriendship(this._host.gamChar, opponent, 0))
               {
                  this._host.matchStartPromo = 226;
                  perspective = this._host.Rnd(-1, 0);
                  this._host.randy = this._host.Rnd(0, 1);
                  if (this._host.randy == 0 && Boolean(this._host.FindFriendship(this._host.gamChar, this._host.charRelationship[opponent][4], 0)))
                  {
                     this._host.matchStartPromo = 235;
                     perspective = 0;
                     this._host.gamPromoVariable[this._host.gamDate] = this._host.charRelationship[opponent][4];
                  }
                  if (this._host.randy == 1 && Boolean(this._host.FindFriendship(opponent, this._host.charRelationship[this._host.gamChar][4], 0)))
                  {
                     this._host.matchStartPromo = 235;
                     perspective = -1;
                     this._host.gamPromoVariable[this._host.gamDate] = this._host.charRelationship[this._host.gamChar][4];
                  }
               }
               else
               {
                  this._host.randy = this._host.Rnd(0, 5);
                  if (this._host.FindFriendship(opponent, this._host.charRelationship[this._host.gamChar][4], 0))
                  {
                     if (this._host.randy <= 1)
                     {
                        this._host.matchStartPromo = 237;
                        perspective = 0;
                        this._host.gamPromoVariable[this._host.gamDate] = this._host.charRelationship[this._host.gamChar][4];
                     }
                     if (this._host.randy == 2)
                     {
                        this._host.matchStartPromo = 236;
                        perspective = -1;
                        this._host.gamPromoVariable[this._host.gamDate] = this._host.charRelationship[this._host.gamChar][4];
                     }
                  }
                  if (this._host.FindFriendship(this._host.gamChar, this._host.charRelationship[opponent][4], 0))
                  {
                     if (this._host.randy >= 3 && this._host.randy <= 4)
                     {
                        this._host.matchStartPromo = 237;
                        perspective = -1;
                        this._host.gamPromoVariable[this._host.gamDate] = this._host.charRelationship[opponent][4];
                     }
                     if (this._host.randy == 5)
                     {
                        this._host.matchStartPromo = 236;
                        perspective = 0;
                        this._host.gamPromoVariable[this._host.gamDate] = this._host.charRelationship[opponent][4];
                     }
                  }
               }
               for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
               {
                  this._host.randy = this._host.Rnd(0, 1);
                  if (this._host.randy == 0 && Boolean(this._host.FindFriendship(opponent, this._host.charRelationship[this._host.gamChar][this._host.count], 0)))
                  {
                     this._host.matchStartPromo = 234;
                     perspective = this._host.Rnd(-1, 1);
                     this._host.gamPromoVariable[this._host.gamDate] = this._host.charRelationship[this._host.gamChar][this._host.count];
                  }
                  if (this._host.randy == 1 && Boolean(this._host.FindFriendship(this._host.gamChar, this._host.charRelationship[opponent][this._host.count], 0)))
                  {
                     this._host.matchStartPromo = 234;
                     perspective = this._host.Rnd(-1, 1);
                     this._host.gamPromoVariable[this._host.gamDate] = this._host.charRelationship[opponent][this._host.count];
                  }
               }
            }
            if (this._host.charRelationship[this._host.gamChar][4] > 0 && this._host.FindInCast(this._host.charRelationship[this._host.gamChar][4]) == 0)
            {
               if (this._host.Rnd(0, 10) == 0)
               {
                  this._host.matchStartPromo = 279;
                  perspective = 0;
               }
            }
            if (this._host.charRelationship[opponent][4] > 0 && this._host.FindInCast(this._host.charRelationship[opponent][4]) == 0)
            {
               if (this._host.Rnd(0, 10) == 0)
               {
                  this._host.matchStartPromo = 279;
                  perspective = -1;
               }
            }
            if (this._host.TitleHolder(this._host.gamChar) == 0 && this._host.TitleHolder(opponent) == 0 && this._host.fed != 7 && this._host.fed != 8)
            {
               this._host.randy = this._host.Rnd(0, 100);
               if (this._host.charRelationship[this._host.gamChar][2] > 0 && this._host.fed != 9)
               {
                  if (this._host.randy == 0 || this._host.randy == 1 && this._host.FindRivalry(this._host.gamChar, this._host.fedChamp[this._host.fed][3], 0))
                  {
                     if (this._host.fedChamp[this._host.fed][3] > 0 && this._host.FindInCast(this._host.fedChamp[this._host.fed][3]) == 0)
                     {
                        this._host.matchStartPromo = 283;
                        perspective = this._host.Rnd(-1, 0);
                     }
                  }
                  if (this._host.randy == 2 || this._host.randy == 3 && this._host.FindRivalry(this._host.gamChar, this._host.fedChamp[this._host.fed][4], 0))
                  {
                     if (this._host.fedChamp[this._host.fed][4] > 0 && this._host.FindInCast(this._host.fedChamp[this._host.fed][4]) == 0)
                     {
                        this._host.matchStartPromo = 283;
                        perspective = this._host.Rnd(-1, 0);
                     }
                  }
               }
               else
               {
                  if (this._host.randy == 0 || this._host.randy == 1 && this._host.FindRivalry(this._host.gamChar, this._host.fedChamp[this._host.fed][1], 0))
                  {
                     if (this._host.fedChamp[this._host.fed][1] > 0 && this._host.FindInCast(this._host.fedChamp[this._host.fed][1]) == 0)
                     {
                        this._host.matchStartPromo = 281;
                        perspective = this._host.Rnd(-1, 0);
                     }
                  }
                  if (this._host.randy == 2 || this._host.randy == 3 && this._host.FindRivalry(this._host.gamChar, this._host.fedChamp[this._host.fed][2], 0))
                  {
                     if (this._host.fedChamp[this._host.fed][2] > 0 && this._host.FindInCast(this._host.fedChamp[this._host.fed][2]) == 0)
                     {
                        this._host.matchStartPromo = 282;
                        perspective = this._host.Rnd(-1, 0);
                     }
                  }
               }
            }
            if (this._host.matchReward == 0 && this._host.charFed[this._host.gamChar] == this._host.charFed[opponent])
            {
               this._host.chance = 20;
               if (this._host.FindRivalry(this._host.gamChar, opponent, 0))
               {
                  this._host.chance /= 2;
               }
               this._host.randy = this._host.Rnd(0, this._host.chance);
               if (this._host.TitleHolder(this._host.gamChar) > 0 || this._host.TitleHolder(opponent) > 0)
               {
                  if (this._host.randy == 0)
                  {
                     this._host.matchStartPromo = 270;
                     perspective = 99;
                  }
                  if (this._host.randy == 1)
                  {
                     this._host.matchStartPromo = 277;
                     perspective = 99;
                  }
                  if (this._host.randy >= 2 && this._host.randy <= 3 && this._host.FindRivalry(this._host.gamChar, opponent, 0) == 0)
                  {
                     this._host.matchStartPromo = 280;
                     perspective = 99;
                  }
                  if (perspective == 99)
                  {
                     if (this._host.TitleHolder(this._host.gamChar) > 0)
                     {
                        perspective = 0;
                     }
                     else
                     {
                        perspective = -1;
                     }
                  }
               }
            }
            if (this._host.no_wrestlers > 2 && this._host.matchTeams <= 0 && this._host.matchReward == 0 && this._host.charFed[this._host.gamChar] == this._host.charFed[opponent])
            {
               if (this._host.TitleHolder(this._host.gamChar) >= 1 && this._host.TitleHolder(this._host.gamChar) <= 2 && this._host.TitleHolder(opponent) == 0)
               {
                  this._host.matchStartPromo = 232;
                  perspective = 0;
               }
               if (this._host.TitleHolder(opponent) >= 1 && this._host.TitleHolder(opponent) <= 2 && this._host.TitleHolder(this._host.gamChar) == 0)
               {
                  this._host.matchStartPromo = 232;
                  perspective = -1;
               }
            }
            if (this._host.matchReward == -1 || this._host.Rnd(0, 3) == 0 && this._host.matchReward == 0 && this._host.matchTeams > 0)
            {
               if (this._host.TitleHolder(this._host.gamChar) >= 1 && this._host.TitleHolder(this._host.gamChar) <= 2 && this._host.TitleHolder(opponent) == 0)
               {
                  this._host.matchStartPromo = 233;
                  perspective = -1;
               }
               if (this._host.TitleHolder(opponent) >= 1 && this._host.TitleHolder(opponent) <= 2 && this._host.TitleHolder(this._host.gamChar) == 0)
               {
                  this._host.matchStartPromo = 233;
                  perspective = 0;
               }
            }
            if (this._host.FindStreak() > 4 && this._host.Rnd(0, 3) == 0)
            {
               this._host.matchStartPromo = 231;
               perspective = 0;
            }
            this._host.randy = this._host.Rnd(0, 50);
            if (this._host.randy <= 1)
            {
               this._host.matchStartPromo = 227;
               perspective = this._host.Rnd(-1, 1);
            }
            if (this._host.randy <= 3 && this._host.TitleHolder(this._host.gamChar) && this._host.TitleHolder(opponent) == 0)
            {
               this._host.matchStartPromo = 228;
               perspective = 0;
            }
            if (this._host.randy <= 3 && this._host.TitleHolder(this._host.gamChar) == 0 && Boolean(this._host.TitleHolder(opponent)))
            {
               this._host.matchStartPromo = 228;
               perspective = -1;
            }
            if (this._host.randy == 4 && this._host.fed != 7)
            {
               this._host.matchStartPromo = 252;
               perspective = this._host.Rnd(-1, 1);
            }
            history = this._host.OpponentHistory(opponent);
            if (history > 0)
            {
               if (this._host.Rnd(0, 5) == 0)
               {
                  this._host.matchStartPromo = 225;
                  perspective = 0;
               }
               if (this._host.Rnd(0, 10) == 0)
               {
                  this._host.matchStartPromo = 224;
                  perspective = -1;
               }
               if (this._host.matchType >= 2 && this._host.matchType <= 4)
               {
                  this._host.matchStartPromo = 251;
                  perspective = 0;
               }
            }
            if (history < 0)
            {
               if (this._host.Rnd(0, 5) == 0)
               {
                  this._host.matchStartPromo = 224;
                  perspective = 0;
               }
               if (this._host.Rnd(0, 10) == 0)
               {
                  this._host.matchStartPromo = 225;
                  perspective = -1;
               }
               if (this._host.matchType >= 2 && this._host.matchType <= 4)
               {
                  this._host.matchStartPromo = 251;
                  perspective = -1;
               }
            }
            this._host.randy = this._host.Rnd(0, 30);
            history = this._host.LastOpponent();
            if (this._host.randy == 1 && history > 0 && history != opponent)
            {
               this._host.matchStartPromo = 287;
               perspective = 0;
               this._host.gamPromoVariable[this._host.gamDate] = history;
            }
            if (this._host.randy == 2 && history < 0 && history != -opponent)
            {
               this._host.matchStartPromo = 288;
               perspective = 0;
               this._host.gamPromoVariable[this._host.gamDate] = -history;
            }
            this._host.randy = this._host.Rnd(0, 50);
            if (this._host.randy <= 1 && this._host.charRelationship[this._host.gamChar][2] > 0)
            {
               this._host.matchStartPromo = 254;
               perspective = 0;
            }
            if (this._host.randy >= 2 && this._host.randy <= 2 + this._host.charHeel[this._host.gamChar] && this._host.charRelationship[opponent][2] > 0)
            {
               this._host.matchStartPromo = 254;
               perspective = -1;
            }
            if (this._host.matchTeams > 0)
            {
               partner = 0;
               for (this._host.v = 1; this._host.v <= this._host.no_wrestlers; ++this._host.v)
               {
                  if (this._host.pTeam[this._host.v] == this._host.pTeam[this._host.matchPlayer] && partner == 0)
                  {
                     partner = int(this._host.pChar[this._host.v]);
                  }
               }
               if (partner > 0 && this._host.charRelationship[this._host.gamChar][2] == 0 && this._host.FindFriendship(this._host.gamChar, partner, 0) == 0)
               {
                  if (this._host.Rnd(0, 3) == 0)
                  {
                     this._host.matchStartPromo = 220;
                  }
                  if (this._host.charHeel[partner] != this._host.charHeel[this._host.gamChar] || partner == this._host.charRelationship[this._host.gamChar][4] || this._host.gamChar == this._host.charRelationship[partner][4])
                  {
                     this._host.matchStartPromo = 221;
                  }
               }
               if (this._host.matchTeams > 0 && this._host.no_wrestlers == 3)
               {
                  this._host.randy = this._host.Rnd(0, 3);
                  if (this._host.randy == 0 || this._host.randy == 1 && partner == 0 && this._host.charHeel[this._host.gamChar] == 0 || this._host.randy == 1 && partner > 0 && this._host.charHeel[this._host.gamChar] > 0)
                  {
                     this._host.matchStartPromo = 222;
                     perspective = 0;
                  }
                  if (this._host.randy == 2 || this._host.randy == 1 && partner == 0 && this._host.charHeel[this._host.gamChar] > 0 || this._host.randy == 1 && partner > 0 && this._host.charHeel[this._host.gamChar] == 0)
                  {
                     this._host.matchStartPromo = 255;
                     perspective = 0;
                  }
                  if (this._host.matchStartPromo == 222 || this._host.matchStartPromo == 255)
                  {
                     if (partner > 0)
                     {
                        perspective = -1;
                     }
                  }
               }
            }
            this._host.randy = this._host.Rnd(0, 30);
            if (this._host.randy == 0 && this._host.charRelationship[this._host.gamChar][1] > 0)
            {
               this._host.matchStartPromo = 253;
               perspective = 0;
            }
            if (this._host.randy == 1 && this._host.charRelationship[opponent][1] > 0)
            {
               this._host.matchStartPromo = 253;
               perspective = -1;
            }
            ref = int(this._host.pChar[this._host.no_wrestlers + 1]);
            if (this._host.no_refs > 0 && this._host.charRole[ref] != 3 && ref != this._host.fedBooker[7] && this._host.gamSchedule[this._host.gamDate] >= 1 && this._host.gamSchedule[this._host.gamDate] <= 2 && this._host.fed != 8)
            {
               if (this._host.Rnd(0, 4) == 0 && this._host.fed != 7 && this._host.matchStartPromo == 0)
               {
                  this._host.matchStartPromo = 205;
                  perspective = 0;
               }
               if (ref == this._host.charRelationship[this._host.gamChar][3] || this._host.gamChar == this._host.charRelationship[ref][3])
               {
                  this._host.matchStartPromo = 206;
                  perspective = -1;
               }
               if (ref == this._host.charRelationship[this._host.gamChar][4] || this._host.gamChar == this._host.charRelationship[ref][4])
               {
                  this._host.matchStartPromo = 206;
                  perspective = 0;
               }
               if (this._host.TitleHolder(this._host.gamChar) == 0)
               {
                  champ = this._host.TitleHolder(ref);
                  if (champ >= 1 && champ <= 2 && this._host.matchTeams <= 0)
                  {
                     this._host.matchStartPromo = 201 + champ;
                  }
                  if (champ == 3 && this._host.matchTeams > 0)
                  {
                     this._host.matchStartPromo = 201 + champ;
                     perspective = 0;
                     this._host.no_refs = 2;
                     this._host.no_plays = this._host.no_wrestlers + this._host.no_refs;
                     this._host.matchGimmick = 9;
                     if (ref == this._host.fedChamp[this._host.fed][3])
                     {
                        this._host.pChar[this._host.no_plays] = this._host.fedChamp[this._host.fed][4];
                     }
                     else
                     {
                        this._host.pChar[this._host.no_plays] = this._host.fedChamp[this._host.fed][3];
                     }
                  }
               }
               if (this._host.matchStartPromo >= 202 && this._host.matchStartPromo <= 206 && this._host.matchGimmick == 0)
               {
                  this._host.matchGimmick = 10;
               }
            }
         }
         if (this._host.gamSchedule[this._host.gamDate] == 4 && this._host.charFed[this._host.gamChar] != 7 && this._host.no_refs > 0)
         {
            this._host.matchStartPromo = 207;
            perspective = 0;
         }
         if (this._host.gamSchedule[this._host.gamDate] == 5)
         {
            this._host.matchStartPromo = 208;
            perspective = this._host.Rnd(-1, 0);
         }
         if (this._host.gamSchedule[this._host.gamDate] == 6)
         {
            this._host.matchStartPromo = 209;
            perspective = this._host.Rnd(-1, 0);
         }
         if (this._host.matchStartPromo == 217 && this._host.charRelationship[this._host.gamChar][1] == 0)
         {
            this._host.matchStartPromo = 0;
         }
         if (this._host.matchStartPromo == 218 && this._host.charRelationship[this._host.gamChar][2] == 0)
         {
            this._host.matchStartPromo = 0;
         }
         if (this._host.matchStartPromo > 0 && (this._host.matchStartPromo < 90 || this._host.matchStartPromo > 99))
         {
            if (this._host.PromoUsed(this._host.matchStartPromo))
            {
               this._host.matchStartPromo = 0;
            }
         }
         this._host.gamPromo[this._host.gamDate] = this._host.matchStartPromo;
         this._host.gamPromoPerspective[this._host.gamDate] = perspective;
      }

      public function PromoUsed(promo:int):int
      {
         var used:int = 0;
         used = 0;
         this._host.date = this._host.gamDate;
         for (this._host.count = 1; this._host.count <= 4; ++this._host.count)
         {
            --this._host.date;
            if (this._host.date > 0)
            {
               if (this._host.gamPromo[this._host.date] == promo)
               {
                  used = 1;
               }
            }
         }
         return used;
      }

      public function CareerPromos():void
      {
         var f:int = 0;
         if (this._host.matchPromo == 200)
         {
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoFoc, 0, 1, -6);
               this._host.promoLineA = "Er... what\'s my next line? Screw it! It was";
               this._host.promoLineB = "a stupid promo anyway! Just start the match...";
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         else if (this._host.promoFoc > 0 && this._host.promoTim > 0)
         {
            this._host.randy = this._host.Rnd(1, this._host.pPop[this._host.promoFoc] * 300);
            if (this._host.randy == 0 || this._host.randy <= 1 && this._host.gamMode == 2)
            {
               this._host.sChoke.play();
               this._host.Pop(0, 8, 1);
               this._host.Pop(0, 7, 1);
               this._host.matchPromo = 200;
               this._host.promoPage = 1;
               this._host.promoTim = 0;
               this._host.promoReact = 0;
               this._host.promoScrewUp = this._host.promoFoc;
            }
         }
         if (this._host.matchPromo == 201)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 1, 3, 137);
               this._host.promoLineA = "OK, before before we get started, let\'s go over";
               this._host.promoLineB = "the rules so there are no misunderstandings:";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 2, 2, 4);
               this._host.promoLineA = this._host.DescribeRules(1);
               this._host.promoLineB = this._host.DescribeRules(2);
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, -8);
               this._host.promoLineA = "Are we all agreed? Then let\'s ring";
               this._host.promoLineB = "the bell and see who comes out on top!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo >= 202 && this._host.matchPromo <= 204)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, -16);
               if (this._host.matchPromo == 204)
               {
                  this._host.promoLineA = "As I\'m sure you\'re all aware, we\'re the reigning";
                  this._host.promoLineB = "Tag Champions here at " + this._host.fedName[this._host.fed] + ".";
               }
               else
               {
                  this._host.promoLineA = "As I\'m sure you\'re all aware, I\'m the reigning";
                  if (this._host.matchPromo >= 202 && this._host.matchPromo <= 203)
                  {
                     this._host.promoLineB = this._host.fedBeltName[this._host.fed][this._host.matchPromo - 201] + " Champion here at " + this._host.fedName[this._host.fed] + ".";
                  }
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.TitleHolder(this._host.promoChar[1]) == 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 1, 1, 0);
               this._host.promoLineA = "But unfortunately, the competition is so";
               if (this._host.matchPromo != 204)
               {
                  this._host.promoLineB = "pathetic that I\'ve resorted to finding my own!";
               }
               if (this._host.matchPromo == 204)
               {
                  this._host.promoLineB = "pathetic that we\'ve resorted to finding our own!";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 2, 3, 0);
               if (this._host.matchPromo == 204)
               {
                  this._host.promoLineA = "That\'s why we\'ll be graciously granting a";
                  this._host.promoLineB = "title shot to the winning team in this match...";
               }
               else
               {
                  this._host.promoLineA = "That\'s why I\'ll be graciously granting a";
                  if (this._host.matchPromo >= 202 && this._host.matchPromo <= 203)
                  {
                     this._host.promoLineB = this._host.fedBeltName[this._host.fed][this._host.matchPromo - 201] + " title shot to whoever wins this match...";
                  }
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchReward = this._host.matchPromo - 195;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 205)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 1, 1, 0);
               this._host.promoLineA = "Things have been a little chaotic around here at" + this._host.fedName[this._host.fed];
               this._host.promoLineB = "But that\'s all about to change.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 2, 1, -16);
               this._host.promoLineA = "Tonight, " + this._host.charName[this._host.fedBooker[this._host.fed]] + "has called me in";
               this._host.promoLineB = "to restore order, and that\'s exactly what I\'m going to do";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -1, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 1, 3, -5);
               this._host.promoLineA = "If you step out of line in MY ring, I\'ll kick";
               this._host.promoLineB = "BOTH of your asses as if I\'m in the damn match!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 206)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = this._host.charName[this._host.promoChar[2]] + ", what the hell are you doing";
               this._host.promoLineB = "in that referee\'s uniform? Get outta here!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage >= 2 && this._host.promoPage <= 3)
            {
               if (this._host.promoChar[1] != this._host.charRelationship[this._host.promoChar[2]][4] && this._host.promoChar[2] != this._host.charRelationship[this._host.promoChar[1]][4])
               {
                  this._host.promoPage = 4;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -16);
               this._host.promoLineA = "Haha, you didn\'t know I was booked to referee";
               this._host.promoLineB = "this match? I wouldn\'t miss it for the world!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "What\'s wrong? Are you afraid my intense hatred";
               this._host.promoLineB = "for you is going to affect my judgement?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -16);
               this._host.promoLineA = "I\'m insulted! You think I\'m so unprofessional that";
               this._host.promoLineB = "I can\'t put my feelings aside and focus on the match?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "Oh, I\'m sure you will - because if you screw with me";
               this._host.promoLineB = "there\'ll be TWO people getting their asses kicked!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 207)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[3];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], 0, 3, 0);
               if (this._host.matchTeams > 0)
               {
                  this._host.promoLineA = "Ladies and gentlemen, welcome to this";
                  this._host.promoLineB = "special inter-promotional contest!";
               }
               else
               {
                  this._host.promoLineA = "Welcome to this special inter-promotional contest";
                  this._host.promoLineB = "between " + this._host.fedName[this._host.charFed[this._host.promoChar[1]]] + " and " + this._host.fedName[this._host.charFed[this._host.promoChar[2]]] + "!";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 14, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], this._host.promoActor[1], 3, 481);
               if (this._host.matchTeams > 0)
               {
                  this._host.promoLineA = "On one side we will have the";
                  this._host.promoLineB = this._host.fedName[this._host.charFed[this._host.promoChar[1]]] + " team!";
               }
               else
               {
                  this._host.promoLineA = "First, representing " + this._host.fedName[this._host.charFed[this._host.promoChar[1]]] + ",";
                  this._host.promoLineB = "please welcome... " + this._host.charName[this._host.promoChar[1]] + "!";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], this._host.promoActor[2], 3, 481);
               if (this._host.matchTeams > 0)
               {
                  this._host.promoLineA = "And on the other side we have the";
                  this._host.promoLineB = this._host.fedName[this._host.charFed[this._host.promoChar[2]]] + " team!";
               }
               else
               {
                  this._host.promoLineA = "And representing " + this._host.fedName[this._host.charFed[this._host.promoChar[2]]] + ",";
                  this._host.promoLineB = "please welcome... " + this._host.charName[this._host.promoChar[2]] + "!";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoActor[1], 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.no_refs == 0)
            {
               this._host.promoPage = 5;
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], 0, 3, -16);
               this._host.promoLineA = "I\'m " + this._host.charName[this._host.promoChar[3]] + " of " + this._host.fedName[this._host.charFed[this._host.promoChar[3]]];
               this._host.promoLineB = "and I promise to be an impartial referee.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoActor[2], 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], this._host.promoActor[1], 2, -8);
               this._host.promoLineA = "I know the stakes are high, but let\'s keep this a";
               this._host.promoLineB = "fair contest so that we know which promotion is best...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 208)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = this._host.charName[this._host.promoChar[2]] + " and I are out here for much";
               this._host.promoLineB = "more than just another wrestling match...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 3, 0);
               this._host.promoLineA = "This is a special charity event that will";
               this._host.promoLineB = "raise money for good causes all over the world!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.gamSchedule[this._host.gamDate] != 5)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, -8);
               this._host.promoLineA = "Those in attendance have already done their bit by";
               this._host.promoLineB = "showing up, so give yourselves a big round of applause!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 3, -8);
               this._host.promoLineA = "But those watching this at home need to get out their";
               this._host.promoLineB = "mobile or jump online and pledge a donation right now!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 3, -8);
               this._host.promoLineA = "Enough talking, " + this._host.charName[this._host.promoChar[2]] + " - let\'s give the";
               this._host.promoLineB = "world a match that\'s worthy of a BIG donation!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 209)
         {
            if (this._host.fedSize[0] > 0)
            {
               this._host.char = this._host.fedRoster[0][this._host.fedSize[0]];
            }
            else
            {
               this._host.char = 0;
               this._host.charName[0] = "somebody";
            }
            this._host.g = this._host.charGender[this._host.char];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "I\'m sure you\'re all aware of " + this._host.charName[this._host.char] + "\'s death?";
               this._host.promoLineB = "Well this entire show is dedicated to " + this._host.His[this._host.g].toLowerCase() + " memory!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.char == 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 3, 0);
               this._host.promoLineA = this._host.charName[this._host.char] + " was a great wrestler and an even";
               this._host.promoLineB = "better human being, and his legacy will live on forever.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = this._host.He[this._host.g] + " lived for " + this._host.His[this._host.g].toLowerCase() + " family, and through them " + this._host.He[this._host.g].toLowerCase() + " lives on.";
               this._host.promoLineB = "We hope the donations from this show bring them comfort.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -8);
               this._host.promoLineA = "OK, enough talking - " + this._host.charName[this._host.char] + " is sitting up";
               this._host.promoLineB = "there waiting for a show so let\'s give " + this._host.Him[this._host.g].toLowerCase() + " one!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 210)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               if (this._host.gamMode == 1)
               {
                  this._host.promoLineA = "When I injured my damn " + this._host.textInjury[this._host.gamPromoVariable[this._host.gamDate]].toLowerCase() + ", I thought my career was over...";
               }
               if (this._host.gamMode != 1)
               {
                  this._host.promoLineA = "When I got injured I thought my career was over... But";
               }
               this._host.promoLineB = "I knew I had to come back for my fans.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 18, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "You believed in me, and I wasn\'t going to let you down";
               this._host.promoLineB = "You can break my bones, but you can\'t fucking break my spirit!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 0, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Ha, do you think any of these people are glad that";
               this._host.promoLineB = "you\'re back or even noticed that you were gone?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.gamMode == 2)
                  {
                     this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                     this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  }
                  this._host.Pop(this._host.promoFoc, 0, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "In any case, don\'t get too comfortable because";
               this._host.promoLineB = "I\'m gonna to send you back to intensive care where you belong!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 211)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -8);
               this._host.g = this._host.charGender[this._host.promoChar[1]];
               this._host.promoLineA = "Lock the medicine cabinet - " + this._host.charName[this._host.promoChar[1]];
               this._host.promoLineB = "is on the prowl looking for " + this._host.His[this._host.g].toLowerCase() + " next fix!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[1], this._host.promoChar[2]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "The cat\'s out of the bag and now everybody";
               this._host.promoLineB = "knows that you\'re a filthy drug addict!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 18, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 186);
               this._host.promoLineA = "You\'ve brought shame on this sport. These";
               this._host.promoLineB = "people came to see athletes - not JUNKIES!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "Watch who you point that finger at, you hypocrite!";
               this._host.promoLineB = "Why don\'t we test YOUR piss, " + this._host.charName[this._host.promoChar[2]] + "?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "The whole world is gonna get a chance to examine it";
               this._host.promoLineB = "because I\'m gonna beat the piss out of you right now!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 212)
         {
            f = this._host.charFed[this._host.promoChar[1]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "As I\'m sure you\'ve all heard by now, my contract";
               this._host.promoLineB = "with " + this._host.fedName[f] + " expires next week.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.charContract[this._host.promoChar[1]] > 2)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "If " + this._host.charName[this._host.fedBooker[f]] + " and I can\'t come to an agreement,";
               this._host.promoLineB = "then this might be my last match!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, -8);
               this._host.promoLineA = "I\'m not sure what the future holds,";
               this._host.promoLineB = "but I\'ll never forget my time wrestling for you guys.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.SwitchAllegiance(this._host.promoChar[1], 0);
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "I\'ve had a lot of ups and downs in this ring,";
               this._host.promoLineB = "but I wouldn\'t trade it for anything.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.Counterpart(this._host.promoActor[1]), 1, 0);
               this._host.promoLineA = "Anyway, I\'m not out of here yet! I\'ve got one last";
               this._host.promoLineB = "ass to kick, i\'m gonna make it a fucking memorable one!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 213)
         {
            f = this._host.charFed[this._host.promoChar[1]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -8);
               this._host.promoLineA = "Those of you that can actually read will be aware that";
               this._host.promoLineB = "my contract with " + this._host.fedName[f] + " expires soon.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.SwitchAllegiance(this._host.promoChar[1], 1);
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.charContract[this._host.promoChar[1]] > 2)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "If " + this._host.charName[this._host.fedBooker[f]] + " doesn\'t give me the respect I deserve";
               this._host.promoLineB = "and beg me to stay, this might very well be my last match!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -8);
               this._host.promoLineA = "Of course, if that happens it\'ll be YOUR";
               this._host.promoLineB = "loss because I\'m the top performer on this show!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "Don\'t worry about me - I\'ll just find more deserving";
               this._host.promoLineB = "fans to entertain and more prestigious titles to claim.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.Counterpart(this._host.promoActor[1]), 1, 481);
               this._host.promoLineA = "But until then, I\'ll have no choice but";
               this._host.promoLineB = "take my anger out on this poor dickface!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 214)
         {
            f = this._host.charFed[this._host.promoChar[1]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "Thanks for that welcome! It feels good to";
               this._host.promoLineB = "have finally made it to " + this._host.fedName[f] + ".";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.charHeel[this._host.promoChar[1]] > 0)
               {
                  this._host.promoPage = 2;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "I\'ve waited a long time for this moment, and";
               this._host.promoLineB = "I can\'t wait to set about achieving my goals.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.g = this._host.charGender[this._host.fedChamp[f][2]];
               this._host.promoLineA = "If " + this._host.charName[this._host.fedChamp[f][2]] + " thinks " + this._host.He[this._host.g].toLowerCase() + "\'s the future of this company,";
               this._host.promoLineB = "maybe I\'ll have to challenge for the " + this._host.fedBeltName[f][2] + " title!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "Hell, maybe I\'ll form my own team and give";
               this._host.promoLineB = this._host.charName[this._host.fedChamp[f][3]] + " and " + this._host.charName[this._host.fedChamp[f][4]] + " something to worry about!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (f == 9)
               {
                  this._host.promoPage = 5;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "But of course, my ultimate aim to win the " + this._host.fedBeltName[f][1] + " title";
               this._host.promoLineB = "and replace " + this._host.charName[this._host.fedChamp[f][1]] + " as the face of this company.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Sorry to interrupt your delusions of grandeur, start worring";
               this._host.promoLineB = "about actually beating who\'s in front of you, you fool!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 215)
         {
            f = this._host.charFed[this._host.promoChar[1]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = this._host.fedName[f] + " will never be the same again";
               this._host.promoLineB = "now that the era of " + this._host.charName[this._host.promoChar[1]] + " has begun!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "This company has been crying out for someone";
               this._host.promoLineB = "like me to save it, so it\'s time for a revolution!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.g = this._host.charGender[this._host.fedBooker[f]];
               this._host.promoLineA = this._host.charName[this._host.fedBooker[f]] + " doesn\'t have any idea what " + this._host.He[this._host.g].toLowerCase() + "\'s unleashed";
               this._host.promoLineB = "by bringing me in! I\'ll rebuild this show in my own image.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 186);
               this._host.promoLineA = "The only thing you\'ve \'changed\' is this crowd";
               this._host.promoLineB = "from being an excited one to being a BORED one!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "They like things just the way they are and all";
               this._host.promoLineB = "they\'re interested in seeing is me kicking your ass!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 216)
         {
            f = this._host.charFed[this._host.promoChar[2]];
            if (this._host.gamMode != 1)
            {
               this._host.gamPromoVariable[this._host.gamDate] = this._host.charOldFed[this._host.promoChar[1]];
            }
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               if (this._host.gamPromoVariable[this._host.gamDate] == f || this._host.gamPromoVariable[this._host.gamDate] == null)
               {
                  this._host.promoLineA = "You\'re a long way from home, " + this._host.charName[this._host.promoChar[1]] + "!";
                  this._host.promoLineB = "You should go back to wherever the hell you came from.";
               }
               else
               {
                  this._host.promoLineA = "You\'re a long way from home, " + this._host.charName[this._host.promoChar[1]] + "! You should go";
                  this._host.promoLineB = "back to \'" + this._host.fedName[this._host.gamPromoVariable[this._host.gamDate]] + "\' or wherever the hell you came from.";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 186);
               this._host.promoLineA = "You may have been a big fish in that small pond, but";
               this._host.promoLineB = this._host.fedName[f] + " is too tough for a loser like you!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "This is MY yard and these are MY fans! Nobody carves";
               this._host.promoLineB = "out a successful career here without MY blessing.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "That\'s strange, because I vividly recall signing";
               this._host.promoLineB = "a contract with " + this._host.charName[this._host.fedBooker[f]] + " and not YOU!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = this._host.charName[this._host.fedBooker[f]] + " can\'t protect you once you step";
               this._host.promoLineB = "in this ring, so you better watch your attitude!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 217)
         {
            f = this._host.charFed[this._host.promoChar[2]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 481);
               this._host.char = this._host.charRelationship[this._host.promoChar[1]][1];
               if (this._host.char == 0)
               {
                  this._host.char = this._host.charRelationship[this._host.promoChar[1]][2];
               }
               this._host.promoLineA = "I\'m pleased to confirm that I will now be wrestling";
               this._host.promoLineB = "under the watchful eye of " + this._host.charName[this._host.char] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.SwitchAllegiance(this._host.promoChar[1], this._host.charHeel[this._host.char]);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.char == 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 0);
               this._host.promoLineA = "My rookie days are over! It\'s time to get serious,";
               this._host.promoLineB = "and I couldn\'t ask for a better person to guide me.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Haha, everybody knows that \'hired help\' is a";
               this._host.promoLineB = "sign that somebody can\'t cope on their own! ";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "All the help in the world can\'t prevent";
               this._host.promoLineB = "you from losing to me right now...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 218)
         {
            f = this._host.charFed[this._host.promoChar[2]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 481);
               this._host.promoLineA = this._host.charName[this._host.promoChar[2]] + " and I have joined forces to";
               this._host.promoLineB = "become even greater than the sum of our parts!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.FormTeam(this._host.promoChar[1], this._host.promoChar[2]);
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.matchTeams <= 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 1, 0);
               this._host.promoLineA = "All the other teams in " + this._host.fedName[f];
               this._host.promoLineB = "better watch out because we just raised the bar!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 0, 0);
               this._host.promoLineA = "No doubt, but actions speak louder than words";
               this._host.promoLineB = "so let\'s show these people what we\'re about!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 219)
         {
            f = this._host.charFed[this._host.promoChar[1]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 0);
               this._host.promoLineA = "They say you have very few real friendships in";
               this._host.promoLineB = "this business, but we intend to prove \'them\' wrong.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.FormTeam(this._host.promoChar[1], this._host.promoChar[2]);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.matchTeams <= 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 0);
               this._host.promoLineA = "I\'ve got an entire FAMILY behind me, and";
               this._host.promoLineB = "together we will rule " + this._host.fedName[f] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 3, 481);
               this._host.char = this._host.charRelationship[this._host.promoChar[1]][1];
               this._host.promoLineA = "I\'ve got " + this._host.charName[this._host.promoChar[2]] + " by my side IN the ring, and";
               this._host.promoLineB = "we\'ve got " + this._host.charName[this._host.char] + " by our side OUT of the ring!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.char == 0)
               {
                  this._host.promoPage = 5;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, -8);
               this._host.char = this._host.charRelationship[this._host.promoChar[1]][3];
               this._host.promoLineA = "Not to mention " + this._host.charName[this._host.char] + " waiting in the";
               this._host.promoLineB = "wings should we ever need a 4th pair of hands!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.charRelationship[this._host.promoChar[1]][3] == this._host.charRelationship[this._host.promoChar[1]][2] || this._host.charRelationship[this._host.promoChar[1]][3] == this._host.charRelationship[this._host.promoChar[1]][1])
               {
                  this._host.promoPage = 5;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "This is nothing less than a revolution, and";
               this._host.promoLineB = "we will ALL rise to the top side by side!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 220)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 481);
               this._host.promoLineA = "Allow me to introduce my special guest";
               this._host.promoLineB = "partner for this match... " + this._host.charName[this._host.promoChar[1]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeFriends(this._host.promoChar[1], this._host.promoChar[2], 0);
                  this._host.Pop(this._host.promoActor[1], 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.matchTeams <= 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[3], 1, -8);
               this._host.promoLineA = "There\'s nobody I\'d rather have by my side";
               this._host.promoLineB = "to teach you a lesson, " + this._host.charName[this._host.promoChar[3]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "Haha, you might as well have picked a child out of";
               this._host.promoLineB = "the audience for all the good it\'s going to do you!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 221)
         {
            f = this._host.charFed[this._host.promoChar[2]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 481);
               this._host.promoLineA = "I can\'t believe that " + this._host.charName[this._host.fedBooker[f]];
               this._host.promoLineB = "lumbered me with YOU as a partner?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 186);
               this._host.promoLineA = "The feeling\'s mutual, " + this._host.charName[this._host.promoChar[2]] + "! Do you";
               this._host.promoLineB = "think I enjoy having to carry YOUR sorry ass?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Just shut up and stay over there! I don\'t";
               this._host.promoLineB = "need any help from you to win this match.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "Haha, you\'re like a married couple! But don\'t";
               this._host.promoLineB = "worry, we\'re going to break you up right now.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 222)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 481);
               this._host.promoLineA = "Where\'s your partner, " + this._host.charName[this._host.promoChar[1]] + "?";
               this._host.promoLineB = "This is the wrong place to wander all alone!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.no_wrestlers >= 4 || this._host.matchTeams <= 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Did you ever have a partner, or is it more accurate";
               this._host.promoLineB = "to say that you don\'t have a friend in this world?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[3], this._host.promoChar[1]);
                  if (this._host.charRelationship[this._host.promoChar[1]][2] > 0)
                  {
                     this._host.BecomeEnemies(this._host.promoChar[1], this._host.charRelationship[this._host.promoChar[1]][2], 0);
                  }
                  else
                  {
                     this._host.BecomeEnemies(this._host.promoChar[3], this._host.promoChar[1], 0);
                  }
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[3], 1, 0);
               this._host.promoLineA = "Make the most of it, you jackals, because this is";
               this._host.promoLineB = "the only way you\'d ever stand a chance against ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 223)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.gamMode != 1 && this._host.promoPage == 1)
            {
               this._host.promoPage = 2;
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.g = this._host.charGender[this._host.gamPromoVariable[this._host.gamDate]];
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.promoChar[1]] + ", where is " + this._host.charName[this._host.gamPromoVariable[this._host.gamDate]] + "?";
               this._host.promoLineB = "Shouldn\'t " + this._host.He[this._host.g].toLowerCase() + " be holding your hand right about now?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "I don\'t need ANYBODY\'s help to get it done inside this";
               this._host.promoLineB = "ring! Birds may travel in groups, but eagles fly alone.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 0, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.gamMode == 2)
               {
                  this._host.charRelationship[this._host.promoChar[1]][1] = 0;
                  this._host.charRelationship[this._host.promoChar[1]][2] = 0;
               }
               if (this._host.charRelationship[this._host.promoChar[1]][1] > 0 || this._host.charRelationship[this._host.promoChar[1]][2] > 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "For too long, I\'ve allowed other people to hold";
               this._host.promoLineB = "me back - but now I\'m free to do what I want!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Well, you picked the wrong time to fly solo because";
               this._host.promoLineB = "you need all the help you can get to defeat ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 224)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", is that really you?";
               this._host.promoLineB = "I didn\'t recognize you standing up!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "The last time we met, you were too busy lying on the mat";
               this._host.promoLineB = "And guess what? This time won\'t be any different";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 225)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "sure, you may have lucked out with a single win against me,";
               this._host.promoLineB = "but ONE victory doesn\'t mean anything in this business!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "All anybody cares about is \'what have you done for";
               this._host.promoLineB = "me lately\' - and what I\'ve been doing is WINNING!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 226)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 481);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.promoChar[1]] + ", can you believe that we\'ve";
               this._host.promoLineB = "been booked to face each other in this match?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeFriends(this._host.promoChar[1], this._host.promoChar[2], 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 3, -6);
               this._host.promoLineA = "Yeah, things could get awkward - but I hope you appreciate";
               this._host.promoLineB = "that I can\'t go easy on you just becaused we\'re friends?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Don\'t worry - I wouldn\'t have it any other way!";
               this._host.promoLineB = "I can\'t afford to lose this match either...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 227)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "I don\'t know how this match got sanctioned?!";
               this._host.promoLineB = "You\'re clearly out of your depth, " + this._host.charName[this._host.promoChar[1]] + ".";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.gamMode == 2)
                  {
                     this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                     this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  }
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               if (this._host.promoTopic == 0)
               {
                  this._host.promoLineA = "You may be better than me on paper, but I have";
                  this._host.promoLineB = "that special something that can\'t be measured!";
               }
               if (this._host.promoTopic == 1)
               {
                  this._host.promoLineA = "I\'m a bigger star than you will ever be, and";
                  this._host.promoLineB = "I feed off the energy these fans give me!";
               }
               if (this._host.promoTopic == 2)
               {
                  this._host.promoLineA = "It\'s plain to see that I\'m stronger than you.";
                  this._host.promoLineB = "I\'ll bounce you around this ring like a basketball!";
               }
               if (this._host.promoTopic == 3)
               {
                  this._host.promoLineA = "Everybody knows that I\'m more skilful than you.";
                  this._host.promoLineB = "I\'ll tie you up in knots before I make you tap!";
               }
               if (this._host.promoTopic == 4)
               {
                  this._host.promoLineA = "I\'m so much more agile that you\'ll swear you\'re";
                  this._host.promoLineB = "being double-teamed when I run rings around you!";
               }
               if (this._host.promoTopic == 5)
               {
                  this._host.promoLineA = "Everybody knows that I\'m fitter than you. You\'ll";
                  this._host.promoLineB = "be gasping for air before I\'ve even warmed up!";
               }
               if (this._host.promoTopic == 6)
               {
                  this._host.promoLineA = "Everybody knows that I\'m tougher than you. I\'ll be";
                  this._host.promoLineB = "walking out of here whereas you\'ll be CRAWLING!";
               }
               if (this._host.promoTopic == 7)
               {
                  this._host.promoLineA = "You haven\'t got the right attitude for this business,";
                  this._host.promoLineB = "but people can rely on me to teach you a lesson!";
               }
               if (this._host.promoTopic == 9)
               {
                  this._host.promoLineA = "I\'ve been wrestling longer than you\'ve been breathing!";
                  this._host.promoLineB = "That\'s the kind of experience that can\'t be taught.";
               }
               if (this._host.promoTopic == 10)
               {
                  this._host.promoLineA = "I\'m at the peak of my youth, whereas you\'re just";
                  this._host.promoLineB = "a broken down has-been who can\'t cut it anymore.";
               }
               if (this._host.promoTopic == 11)
               {
                  this._host.promoLineA = "It\'s plain to see that I\'m BIGGER than you";
                  this._host.promoLineB = "in every conceivable way! I\'ll swat you like a fly.";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               if (this._host.promoTopic == 0)
               {
                  this._host.promoLineA = "You may be better than me on paper, but I have";
                  this._host.promoLineB = "that special something that can\'t be measured!";
               }
               if (this._host.promoTopic == 1)
               {
                  this._host.promoLineA = "Well that hasn\'t made you as popular as me,";
                  this._host.promoLineB = "and the support of these fans is all I need!";
               }
               if (this._host.promoTopic == 2)
               {
                  this._host.promoLineA = "All that matters is that I\'m stronger than you.";
                  this._host.promoLineB = "I\'ll bounce you around this ring like a basketball!";
               }
               if (this._host.promoTopic == 3)
               {
                  this._host.promoLineA = "But unfortunately for you, this is a WRESTLING";
                  this._host.promoLineB = "match and I\'ve got the skills to tie you up in knots!";
               }
               if (this._host.promoTopic == 4)
               {
                  this._host.promoLineA = "You can\'t hit what you can\'t catch, and I\'m";
                  this._host.promoLineB = "agile enough enough to run rings around you!";
               }
               if (this._host.promoTopic == 5)
               {
                  this._host.promoLineA = "This is more of a marathon than a sprint, and you";
                  this._host.promoLineB = "simply don\'t have the stamina to keep up with me!";
               }
               if (this._host.promoTopic == 6)
               {
                  this._host.promoLineA = "The bottom line is that I\'m the better fighter, and";
                  this._host.promoLineB = "you\'re not tough enough to get out here in one piece!";
               }
               if (this._host.promoTopic == 7)
               {
                  this._host.promoLineA = "That\'s precisely why people think you have a bad";
                  this._host.promoLineB = "attitude, but I\'m gonna teach you some respect!";
               }
               if (this._host.promoTopic == 9)
               {
                  this._host.promoLineA = "I\'ve heard it all before, kid! It\'s time for you";
                  this._host.promoLineB = "to learn that there\'s no substitute for experience.";
               }
               if (this._host.promoTopic == 10)
               {
                  this._host.promoLineA = "How long have you been wheeling out that old line,";
                  this._host.promoLineB = this._host.charName[this._host.promoChar[2]] + "? I\'m the future and you\'re HISTORY!";
               }
               if (this._host.promoTopic == 11)
               {
                  this._host.promoLineA = "None of that makes up for the fact that you\'re smaller";
                  this._host.promoLineB = "than me, and I\'m about to prove that sizes matters!";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 228)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               if (this._host.promoTopic == 0)
               {
                  this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", you don\'t deserve to be a champion!";
                  this._host.promoLineB = "It\'s about time somebody like me held that title.";
               }
               if (this._host.promoTopic == 1)
               {
                  this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", you\'re not popular enough to be a champion!";
                  this._host.promoLineB = "It\'s about time that title went to a real star like me.";
               }
               if (this._host.promoTopic == 2)
               {
                  this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", you\'re not strong enough to be a champion!";
                  this._host.promoLineB = "That title belongs with somebody who can lift it!";
               }
               if (this._host.promoTopic == 3)
               {
                  this._host.promoLineA = "What kind of \'champion\' are you, " + this._host.charName[this._host.promoChar[1]] + "?";
                  this._host.promoLineB = "You\'re not talented enough to wrestle a decent match.";
               }
               if (this._host.promoTopic == 4)
               {
                  this._host.promoLineA = "You\'re not agile enough to be a champion, " + this._host.charName[this._host.promoChar[1]] + "!";
                  this._host.promoLineB = "That title should be held by a real athlete like me.";
               }
               if (this._host.promoTopic == 5)
               {
                  this._host.promoLineA = "You\'re not fit enough to be a champion, " + this._host.charName[this._host.promoChar[1]] + "!";
                  this._host.promoLineB = "That title belongs to somebody who can go the distance.";
               }
               if (this._host.promoTopic == 6)
               {
                  this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", you\'re not tough enough to be a champion!";
                  this._host.promoLineB = "That title belongs with a real fighter like me.";
               }
               if (this._host.promoTopic == 7)
               {
                  this._host.promoLineA = "You haven\'t got the right attitude to be a champion!";
                  this._host.promoLineB = "That title belongs to somebody who respects this business.";
               }
               if (this._host.promoTopic == 9)
               {
                  this._host.promoLineA = "You\'re too young to be a champion, " + this._host.charName[this._host.promoChar[1]] + "!";
                  this._host.promoLineB = "You haven\'t got a clue what that responsibility means.";
               }
               if (this._host.promoTopic == 10)
               {
                  this._host.promoLineA = "You\'re too OLD to be a champion, " + this._host.charName[this._host.promoChar[1]] + "!";
                  this._host.promoLineB = "It\'s about time you passed the torch to the next generation.";
               }
               if (this._host.promoTopic == 11)
               {
                  this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", you\'re not big enough to be a champion!";
                  this._host.promoLineB = "That title should be held by someone who\'s larger than life.";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.gamMode == 2)
                  {
                     this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                     this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  }
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               if (this._host.promoTopic == 0)
               {
                  this._host.promoLineA = "You may be better than me on paper, but I\'m not a";
                  this._host.promoLineB = "\'paper\' champion and my achievements can\'t be measured!";
               }
               if (this._host.promoTopic == 1)
               {
                  this._host.promoLineA = "I\'m the PEOPLE\'S champion, and the support";
                  this._host.promoLineB = "of these fans is the only qualification I need!";
               }
               if (this._host.promoTopic == 2)
               {
                  this._host.promoLineA = "Well you\'re not strong enough to carry this title!";
                  this._host.promoLineB = "You\'d buckle under the weight in more ways than one.";
               }
               if (this._host.promoTopic == 3)
               {
                  this._host.promoLineA = "I\'m a better WRESTLER than you, and that\'s";
                  this._host.promoLineB = "the only thing that matters between these ropes!";
               }
               if (this._host.promoTopic == 4)
               {
                  this._host.promoLineA = "Well the good thing about being a high-flying champion is";
                  this._host.promoLineB = "that I\'ve raised the bar so high that you can\'t reach it!";
               }
               if (this._host.promoTopic == 5)
               {
                  this._host.promoLineA = "Wrestling is more of a marathon than a sprint,";
                  this._host.promoLineB = "and that\'s why I\'ve been awarded the gold medal!";
               }
               if (this._host.promoTopic == 6)
               {
                  this._host.promoLineA = "The best fighter will always leave with the gold. You\'ll";
                  this._host.promoLineB = "be lucky if you so much as leave here with your life!";
               }
               if (this._host.promoTopic == 7)
               {
                  this._host.promoLineA = "That\'s precisely why people think you have a bad";
                  this._host.promoLineB = "attitude, but I\'m gonna teach you some respect!";
               }
               if (this._host.promoTopic == 9)
               {
                  this._host.promoLineA = "I\'ve heard it all before, kid! It\'s time for you";
                  this._host.promoLineB = "to learn that there\'s no substitute for experience.";
               }
               if (this._host.promoTopic == 10)
               {
                  this._host.promoLineA = "Just accept that a new generation has come to replace";
                  this._host.promoLineB = "old-timers like you! I\'m the future and you\'re HISTORY!";
               }
               if (this._host.promoTopic == 11)
               {
                  this._host.promoLineA = "This particular title is too big for YOUR little waist!";
                  this._host.promoLineB = "This is wrestling - not Lord Of The Rings, you hobbit!";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.TitleHolder(this._host.promoChar[1]) == 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 229)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, -6);
               this._host.promoLineA = "Listen up, everybody. There\'s something I need";
               this._host.promoLineB = "to get off my chest before we go any further...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "I know I\'ve been a jerk in recent times. I\'ve";
               this._host.promoLineB = "said and done some things that I\'m not proud of.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.SwitchAllegiance(this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, -8);
               this._host.promoLineA = "But I\'ve realized that a wrestler isn\'t anything without the";
               this._host.promoLineB = "support of the fans. You\'re the electricity that gives us life!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "With your help, I know I can be a better wrestler!";
               this._host.promoLineB = "I hope I can repay you by fulfilling my potential.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Hey, are we done with the life-changing crap?";
               this._host.promoLineB = "The only drama that matters is in this ring!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 230)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "If you screaming kids can be quiet for";
               this._host.promoLineB = "one second, I\'ve got something to say...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -8);
               this._host.promoLineA = "I used to pander to you morons, but I\'m not";
               this._host.promoLineB = "interested in winning a popularity contest anymore!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.SwitchAllegiance(this._host.promoChar[1], 1);
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "Whether it\'s the marks in this arena or the puppets";
               this._host.promoLineB = "backstage, I don\'t care if anybody likes me or not!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "From now on, my only priority is to succeed at";
               this._host.promoLineB = "any cost - and nobody is gonna stand in my way...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 231)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 187);
               if (this._host.gamMode == 1)
               {
                  this._host.promoLineA = "I\'ve remained undefeated for the past " + this._host.FindStreak() + " weeks";
                  this._host.promoLineB = "now, and quite frankly it\'s getting a little boring.";
               }
               else
               {
                  this._host.promoLineA = "I\'ve remained undefeated for a long time now,";
                  this._host.promoLineB = "and quite frankly it\'s getting a little boring.";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 0);
               this._host.promoLineA = "It seems that nobody in " + this._host.fedName[this._host.charFed[this._host.promoChar[1]]];
               this._host.promoLineB = "has what it takes to give me a decent challenge!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Be careful what you wish for, " + this._host.charName[this._host.promoChar[1]] + ".";
               this._host.promoLineB = "I\'ll turn your winning streak into a streak of piss!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 232)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "I\'m being forced to defend my title against";
               this._host.promoLineB = this._host.no_wrestlers - 1 + " other opponents - and that\'s just not fair!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.TitleHolder(this._host.promoChar[1]) == 0 || this._host.no_wrestlers <= 2)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "The only logical explanation is that there\'s some kind";
               this._host.promoLineB = "of conspiracy in this company to get the title off me!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "But I didn\'t become champion in the first place by backing";
               this._host.promoLineB = "down from a challenge! This is one more obstacle to overcome.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 233)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 0, 481);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", I\'m sure you\'re very excited to";
               this._host.promoLineB = "be standing in the ring with a champion like me?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.TitleHolder(this._host.promoChar[2]) == 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 0, -8);
               this._host.promoLineA = "But we both know that YOU do not belong here, so";
               this._host.promoLineB = "there\'s no point in making this match for the title!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 0, 0);
               this._host.promoLineA = "Think of yourself as my sparring partner and perhaps";
               this._host.promoLineB = "you\'ll benefit from the experience I\'m offering you...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "Don\'t patronize me, " + this._host.charName[this._host.promoChar[2]] + "! We both know";
               this._host.promoLineB = "why you\'re scared to put the title on the line...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.matchReward = -1;
            }
         }
         if (this._host.matchPromo == 234)
         {
            if (this._host.gamMode == 1)
            {
               this._host.char = this._host.gamPromoVariable[this._host.gamDate];
            }
            else
            {
               this._host.char = this._host.charRelationship[this._host.promoChar[2]][3];
               if (this._host.char == 0)
               {
                  this._host.char = this._host.charRelationship[this._host.promoChar[1]][3];
               }
            }
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Everybody knows that " + this._host.charName[this._host.char] + " was MY friend";
               this._host.promoLineB = "long before YOU came sniffing around, " + this._host.charName[this._host.promoChar[1]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I understand that nobody else likes you, but I suggest";
               this._host.promoLineB = "you find your own friends and stay out of my business!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 186);
               this._host.g = this._host.charGender[this._host.promoChar[2]];
               this._host.promoLineA = "You\'re the insecure cretin that has so few friends";
               this._host.promoLineB = "that " + this._host.He[this._host.g].toLowerCase() + " can\'t bear to be parted from a single one!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = this._host.charName[this._host.char] + " got with the winning team, and";
               this._host.promoLineB = "I\'m about to prove why YOU don\'t belong on it!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 235)
         {
            if (this._host.gamMode == 1)
            {
               this._host.char = this._host.gamPromoVariable[this._host.gamDate];
            }
            else
            {
               this._host.char = this._host.charRelationship[this._host.promoChar[1]][3];
               if (this._host.char == 0)
               {
                  this._host.char = this._host.charRelationship[this._host.promoChar[2]][4];
               }
            }
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.promoChar[1]] + ", why are you hanging";
               this._host.promoLineB = "around with somebody like " + this._host.charName[this._host.char] + "?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.char, 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I thought I was the only friend you needed, but it turns";
               this._host.promoLineB = "out you\'ve been conspiring with others behind my back!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "Grow up, " + this._host.charName[this._host.promoChar[2]] + "! You sound like a little";
               this._host.promoLineB = "girl throwing a tantrum in the school yard!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 2, 0);
               this._host.promoLineA = "I appreciate your friendship, but nobody";
               this._host.promoLineB = "can stop me from working with other people...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Wanna bet? Let\'s see how many \'friends\' come";
               this._host.promoLineB = "to visit you in hospital after I cripple you!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 236)
         {
            if (this._host.gamMode == 1)
            {
               this._host.char = this._host.gamPromoVariable[this._host.gamDate];
            }
            else
            {
               this._host.char = this._host.charRelationship[this._host.promoChar[1]][3];
               if (this._host.char == 0)
               {
                  this._host.char = this._host.charRelationship[this._host.promoChar[2]][4];
               }
            }
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "You should be careful about who";
               this._host.promoLineB = "you associate with, " + this._host.charName[this._host.promoChar[1]] + "...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.g = this._host.charGender[this._host.char];
               this._host.promoLineA = this._host.charName[this._host.char] + " is an asshole, and I\'m inclined to";
               this._host.promoLineB = "believe that " + this._host.His[this._host.g].toLowerCase() + " friends must be assholes too!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "If I can\'t get my hands on the little runt " + this._host.Him[this._host.g].toLowerCase() + "self";
               this._host.promoLineB = "then I\'ll have to settle for hurting those close to " + this._host.Him[this._host.g].toLowerCase() + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 237)
         {
            if (this._host.gamMode == 1)
            {
               this._host.char = this._host.gamPromoVariable[this._host.gamDate];
            }
            else
            {
               this._host.char = this._host.charRelationship[this._host.promoChar[1]][4];
               if (this._host.char == 0)
               {
                  this._host.char = this._host.charRelationship[this._host.promoChar[2]][3];
               }
            }
            this._host.g = this._host.charGender[this._host.char];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.promoChar[1]] + ", when you mess with";
               this._host.promoLineB = "MY friends then you answer to ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               if (this._host.charFed[this._host.char] > 0)
               {
                  this._host.promoLineA = this._host.charName[this._host.char] + " happens to be a good friend of mine,";
               }
               else
               {
                  this._host.promoLineA = this._host.charName[this._host.char] + " happened to be a good friend of mine,";
               }
               this._host.promoLineB = "and I don\'t appreciate what you did to " + this._host.Him[this._host.g].toLowerCase() + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = this._host.charName[this._host.char] + " got what was coming to " + this._host.Him[this._host.g].toLowerCase() + ",";
               this._host.promoLineB = "but don\'t worry - I\'ve got plenty left for you!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 238)
         {
            if (this._host.charProp[this._host.promoChar[1]] > 0)
            {
               this._host.namer = String(this._host.weapName[this._host.charProp[this._host.promoChar[1]]].toLowerCase());
            }
            else
            {
               this._host.namer = "thing";
            }
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "I don\'t normally do this, but I\'ll be damned if I can";
               this._host.promoLineB = "go another day without telling you about this " + this._host.namer + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.charProp[this._host.promoChar[1]] == 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "It\'s no exaggeration to say that this " + this._host.namer;
               this._host.promoLineB = "changed my life. I don\'t know where I\'d be without it!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "And you don\'t have to be a " + this._host.fedName[this._host.fed];
               this._host.promoLineB = "superstar like me to own a " + this._host.namer + " like this!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 18, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, -8);
               this._host.promoLineA = "For just $" + this._host.DisplayFigure(this._host.weapCost[this._host.charProp[this._host.promoChar[1]]]) + ", you can pick up one of your own -";
               this._host.promoLineB = "and I suggest that you do so before stocks run out!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "You\'ve obviously \'sold out\' - but so has this arena,";
               this._host.promoLineB = "and they paid to see me kick your corporate ass!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 239)
         {
            this._host.negPayOff = this._host.charWorth[this._host.promoChar[2]] * 2;
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", we both know that this match would";
               this._host.promoLineB = "be over by now if I really wanted to beat you!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -6);
               this._host.promoLineA = "But fortunately for you, I need money more";
               this._host.promoLineB = "than I need yet another win on my record.";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 3)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 481);
               this._host.promoLineA = "For just $" + this._host.DisplayFigure(this._host.negPayOff) + ", I\'d be willing to lie down and hand";
               this._host.promoLineB = "you a victory that you wouldn\'t otherwise deserve?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 3)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Sure, I\'ll pay you $" + this._host.DisplayFigure(this._host.negPayOff) + " to throw the match!";
            this._host.optionB = "No, I don\'t need to buy a victory over you.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.sCash.play();
               this._host.gamBank -= this._host.negPayOff;
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Thank you for your generous donation! Do what you";
               this._host.promoLineB = "want with me and I promise I won\'t fight back...";
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Hey, I just offered myself up to you on a silver platter!";
               this._host.promoLineB = "$" + this._host.DisplayFigure(this._host.negPayOff) + " will seem cheap after the beating I give you...";
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.gamPromoVariable[this._host.gamDate] = this._host.negVerdict;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 240)
         {
            this._host.negPayOff = this._host.charWorth[this._host.promoChar[2]] * 2;
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", we both know that I wouldn\'t";
               this._host.promoLineB = "normally have any problem kicking your ass!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -6);
               this._host.promoLineA = "But I can\'t leave anything to chance and";
               this._host.promoLineB = "I have to make sure that things go my way.";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 3)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 481);
               this._host.promoLineA = "Would you be willing to throw the match";
               this._host.promoLineB = "if I paid you $" + this._host.DisplayFigure(this._host.negPayOff) + " for your trouble?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 3)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Sure, I\'ll accept $" + this._host.DisplayFigure(this._host.negPayOff) + " to throw the match.";
            this._host.optionB = "No, a victory over me cannot be bought!";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Thanks for doing this! I\'ll pay you when I\'m";
               this._host.promoLineB = "declared the winner, so let\'s get this over with...";
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Hey, I was just trying to do my bit for charity!";
               this._host.promoLineB = "Of course I don\'t need to pay to beat you...";
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.gamPromoVariable[this._host.gamDate] = this._host.negVerdict;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 241)
         {
            this._host.negPayOff = this._host.charWorth[this._host.promoChar[2]] * 2;
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", I\'m sure you think you\'ll win this";
               this._host.promoLineB = "match - and I sure as hell know that I can!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 13, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 481);
               this._host.promoLineA = "So why don\'t you put your money where your mouth";
               this._host.promoLineB = "is and bet on it? $" + this._host.DisplayFigure(this._host.negPayOff) + " says I kick your ass!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 2)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Alright, I bet $" + this._host.DisplayFigure(this._host.negPayOff) + " that I win!";
            this._host.optionB = "No, I don\'t gamble with my career.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 11, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Haha, things just got interesting! Now I";
               this._host.promoLineB = "can take your money as well as your dignity...";
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Haha, that shows how much faith you have in yourself!";
               this._host.promoLineB = "This should be even easier than I thought...";
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.gamPromoVariable[this._host.gamDate] = this._host.negVerdict;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 242)
         {
            this._host.negPayOff = this._host.charWorth[this._host.promoChar[1]] * 2;
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 481);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.promoChar[1]] + ", you have to understand";
               this._host.promoLineB = "that I don\'t really care who \'wins\' or \'loses\'...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -6);
               this._host.promoLineA = "Wrestling is a BUSINESS that has more to";
               this._host.promoLineB = "do with making money than making history!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 3)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 481);
               this._host.promoLineA = "For instance, if you were to pay me $" + this._host.DisplayFigure(this._host.negPayOff);
               this._host.promoLineB = "I could make sure that this match goes your way?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 3)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Sure, I\'ll pay you $" + this._host.DisplayFigure(this._host.negPayOff) + " to help me win!";
            this._host.optionB = "No, I don\'t need any help to win.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.sCash.play();
               this._host.gamBank -= this._host.negPayOff;
               this._host.BecomeFriends(this._host.promoChar[2], this._host.promoChar[1], 0);
               this._host.BecomeEnemies(this._host.promoChar[2], this._host.gamOpponent[this._host.gamDate], 0);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 4, 1);
               this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
               this._host.BecomeFriends(this._host.promoChar[2], this._host.gamOpponent[this._host.gamDate], 0);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 186);
               this._host.promoLineA = "Thank you for your generous donation! I\'ll do";
               this._host.promoLineB = "everything in my power to make sure you win...";
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "In that case, perhaps " + this._host.charName[this._host.gamOpponent[this._host.gamDate]] + " will appreciate";
               this._host.promoLineB = "my assistance! I\'m getting paid no matter what...";
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 243)
         {
            f = this._host.charFed[this._host.promoChar[1]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "I\'m supposed to be out here cutting another \'promo\',";
               this._host.promoLineB = "but screw that! I\'ve got something REAL to say...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               if (f == this._host.fedLeader)
               {
                  this._host.promoLineA = this._host.fedName[f] + " may be number one right now,";
                  this._host.promoLineB = "but what good is that if the wrestling sucks?!";
               }
               else
               {
                  this._host.promoLineA = "The truth is that " + this._host.fedName[f] + " are being";
                  this._host.promoLineB = "killed in the ratings by " + this._host.fedName[this._host.fedLeader] + "!";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               if (this._host.fedChamp[f][1] > 0)
               {
                  if (this._host.promoChar[1] == this._host.fedChamp[f][1])
                  {
                     this._host.promoLineA = "As the " + this._host.fedBeltName[f][1] + " Champion, I\'m supposed to take responsibility";
                     this._host.promoLineB = "for that - but this piece of merchandise doesn\'t mean anything!";
                  }
                  else
                  {
                     this._host.promoLineA = "And you can blame " + this._host.charName[this._host.fedChamp[f][1]] + " for that!";
                     this._host.promoLineB = "Everybody knows I should be the " + this._host.fedBeltName[f][1] + " Champion.";
                  }
               }
               else
               {
                  this._host.promoLineA = "I think we all know why that is. We don\'t";
                  this._host.promoLineB = "even have a " + this._host.fedBeltName[f][1] + " Champion to lead us!";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               if (this._host.fedChamp[f][3] > 0 && this._host.fedChamp[f][4] > 0)
               {
                  if (this._host.fedChamp[f][3] == this._host.promoChar[1] || this._host.fedChamp[f][4] == this._host.promoChar[1])
                  {
                     this._host.promoLineA = "As one half of the Tag Champions,";
                     this._host.promoLineB = "how much power do I really have?";
                  }
                  else
                  {
                     this._host.promoLineA = "Then we\'ve got " + this._host.charName[this._host.fedChamp[f][3]] + " and " + this._host.charName[this._host.fedChamp[f][4]];
                     this._host.promoLineB = "as the Tag Champions? They\'re not even friends!";
                  }
               }
               else
               {
                  this._host.promoLineA = "As for the Tag division, we don\'t even have one!";
                  this._host.promoLineB = "That\'s how little " + this._host.fedName[f] + " cares about it.";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               if (this._host.fedChamp[f][2] > 0)
               {
                  if (this._host.promoChar[1] == this._host.fedChamp[f][2])
                  {
                     this._host.promoLineA = "I was given the " + this._host.fedBeltName[f][2] + " title";
                     this._host.promoLineB = "to shut me up - but it didn\'t work!";
                  }
                  else
                  {
                     this._host.promoLineA = "As for " + this._host.charName[this._host.fedChamp[f][2]] + " as the future of this company?";
                     this._host.promoLineB = "We all know who should be the " + this._host.fedBeltName[f][2] + " Champion!";
                  }
               }
               else
               {
                  this._host.promoLineA = "And there\'s no hope for the future either.";
                  this._host.promoLineB = "We don\'t even have a " + this._host.fedBeltName[f][2] + " Champion!";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "I\'m probably going to be fired for this, but I don\'t care!";
               this._host.promoLineB = "The important thing is that the truth is heard for once.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.promoShoot = this._host.promoFoc;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 244)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "Haha, the whole world is in shock right now and";
               this._host.promoLineB = "everybody wants to know why I did what I did!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.SwitchAllegiance(this._host.promoChar[1], 1);
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "Don\'t you get it yet? THAT is the reason! I\'ve";
               this._host.promoLineB = "made myself the biggest talking point in wrestling.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "Certain people would have preferred me to stay in";
               this._host.promoLineB = "the shadows, but my light is too bright for that!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "From now on, the spotlight stays on ME!";
               this._host.promoLineB = "\'" + this._host.charName[this._host.promoChar[1]] + "\' is the only name that matters...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 245)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "Haha, it was a setup all along! I think";
               this._host.promoLineB = "I deserve an Oscar after that performance.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.SwitchAllegiance(this._host.promoChar[1], 1);
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "All the world\'s a stage. There are";
               this._host.promoLineB = "no small parts - only small actors!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "And I\'m not a \'small actor\' - I\'m directing the show!";
               this._host.promoLineB = "I\'ve been manipulating all of you like puppets.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "You all think what I want you to think and do what";
               this._host.promoLineB = "I want you to do - and that story will never end!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 246)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 0, 0);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", I\'m sure you\'re wondering";
               this._host.promoLineB = "why I interfered in your match last week?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "To be honest, I don\'t care what you\'re up to - I\'m";
               this._host.promoLineB = "just glad that I get to deliver the punishment!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I bring a bit of class to your match by showing";
               this._host.promoLineB = "my face - and that\'s the thanks I get?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I obviously didn\'t make a lasting impression the first";
               this._host.promoLineB = "time - but I\'m going to make a BIG impact right now!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 247)
         {
            f = this._host.charFed[this._host.promoChar[1]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
               if (this._host.gamMode == 0 || this._host.gamCity[this._host.gamDate] == null)
               {
                  this._host.gamCity[this._host.gamDate] = this._host.Rnd(1, 15);
               }
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = this._host.fedName[f] + " has finally come";
               this._host.promoLineB = "to the great city of " + this._host.fedCity[f][this._host.gamCity[this._host.gamDate]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.SwitchAllegiance(this._host.promoChar[1], 0);
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "That\'s very polite of you, " + this._host.charName[this._host.promoChar[1]] + ",";
               this._host.promoLineB = "but the truth is that " + this._host.fedCity[f][this._host.gamCity[this._host.gamDate]] + " is a dump!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.SwitchAllegiance(this._host.promoChar[2], 1);
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 1, 0);
               this._host.promoLineA = "I would normally give the fans a great show,";
               this._host.promoLineB = "but this is one town I can\'t wait to leave!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "Let me handle the entertainment, " + this._host.charName[this._host.promoChar[2]] + ".";
               this._host.promoLineB = "The people of " + this._host.fedCity[f][this._host.gamCity[this._host.gamDate]] + " want to see me kick your ass!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[1], this._host.promoChar[2], 0);
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 248)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 481);
               this._host.promoLineA = "What the hell are you wearing, " + this._host.charName[this._host.promoChar[1]] + "?!";
               this._host.promoLineB = "You look like a reject from a sci-fi convention!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "I like to think I\'m a trend-setter backstage.";
               this._host.promoLineB = "Why didn\'t you come to ME for some advice?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Are things really THAT bad?! Your lousy career has";
               this._host.promoLineB = "reduced you to digging clothes out of the garbage?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "I\'m glad you\'re taking such an interest in my costume,";
               this._host.promoLineB = "because these boots are gonna be up your ass in a minute!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[1], this._host.promoChar[2], 0);
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 249)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Hey, what kind of name is \'" + this._host.charName[this._host.promoChar[1]] + "\'?!";
               this._host.promoLineB = "Were you born with that or did you CHOOSE it?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Do you think I got where I am today with a name";
               this._host.promoLineB = "like \'" + this._host.charName[this._host.promoChar[1]] + "\'? Give yourself a chance!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "I don\'t suppose it matters what your name is anyway,";
               this._host.promoLineB = "since it\'s going to be HISTORY after this match!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "You\'re right, my name IS going down in history - as";
               this._host.promoLineB = "the guy that ended the career of \'" + this._host.charName[this._host.promoChar[2]] + "\'!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 250)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -3);
               this._host.promoLineA = "Look out everybody, it\'s " + this._host.charName[this._host.promoChar[1]] + " -";
               this._host.promoLineB = "the master of the \'" + this._host.textMove[this._host.charMove[this._host.promoChar[1]][15]] + "\'!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Do you seriously think that a pathetic move";
               this._host.promoLineB = "like that worries a real warrior like me!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "You should be worried because when I hit";
               this._host.promoLineB = "the \'" + this._host.textMove[this._host.charMove[this._host.promoChar[1]][15]] + "\' this match is OVER!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "The match will be over? Once I catch you with my";
               this._host.promoLineB = "\'" + this._host.textMove[this._host.charMove[this._host.promoChar[2]][15]] + "\' your entire CAREER will be over!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 251)
         {
            if (this._host.matchType < 2)
            {
               this._host.matchType = 2;
            }
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 0, -8);
               this._host.promoLineA = "I\'m sure you\'d love to score a fluke victory over me,";
               this._host.promoLineB = this._host.charName[this._host.promoChar[1]] + ", but that\'s not going to happen this time!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "This is a \'" + this._host.DescribeMatch() + "\' match, which ensures";
               this._host.promoLineB = "that the only way to win is to deserve it!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "That suits me fine. A \'" + this._host.DescribeMatch() + "\' match just";
               this._host.promoLineB = "means I get to kick your ass more than once!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[1], this._host.promoChar[2]);
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 252)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "I know it\'s depressing for you, " + this._host.charName[this._host.promoChar[1]] + ",";
               this._host.promoLineB = "but we have to talk about business for a minute...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.gamMode == 2)
                  {
                     this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                     this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  }
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               if (this._host.promoTopic == 0)
               {
                  this._host.promoLineA = "I\'m sure you think your deal makes you better";
                  this._host.promoLineB = "than me, but money can\'t help you win this match!";
               }
               if (this._host.promoTopic == 1)
               {
                  this._host.promoLineA = "It must eat you up that I have full control over my";
                  this._host.promoLineB = "career whereas you\'re just a puppet on a string?";
               }
               if (this._host.promoTopic == 2 && this._host.gamMasterMode == 1)
               {
                  this._host.promoLineA = "I\'m getting paid just for showing up, whereas";
                  this._host.promoLineB = "you won\'t be getting paid at all after you lose!";
               }
               if (this._host.promoTopic == 2 && this._host.gamMasterMode == 2)
               {
                  this._host.promoLineA = "I could stay home and still earn more than you!";
                  this._host.promoLineB = "It\'s not about working hard, it\'s about working smart.";
               }
               if (this._host.promoTopic == 3)
               {
                  this._host.promoLineA = "It\'s a shame that you don\'t have health cover like";
                  this._host.promoLineB = "me - cos you\'re gonna need it after this beating!";
               }
               if (this._host.promoTopic == 4)
               {
                  this._host.promoLineA = "It must eat you up that you\'ve got another " + this._host.charContract[this._host.promoChar[1]];
                  this._host.promoLineB = "weeks here whereas I\'ll be a free agent soon?";
               }
               if (this._host.promoTopic == 5)
               {
                  this._host.promoLineA = "It must be hard to survive on as little as $" + this._host.DisplayFigure(this._host.charSalary[this._host.promoChar[1]]);
                  this._host.promoLineB = "per week because stars like me have all the real money?";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               if (this._host.promoTopic == 0)
               {
                  this._host.promoLineA = "Good for you, but all the money in the world";
                  this._host.promoLineB = "can\'t save you from losing to me right now!";
               }
               if (this._host.promoTopic == 1)
               {
                  this._host.promoLineA = "Well, at least I have control over my own career -";
                  this._host.promoLineB = "and I\'m about to assert control over yours as well!";
               }
               if (this._host.promoTopic == 2 && this._host.gamMasterMode == 1)
               {
                  this._host.promoLineA = "Hey, I\'m getting paid just for showing up.";
                  this._host.promoLineB = "Getting to kick your ass is just a bonus!";
               }
               if (this._host.promoTopic == 2 && this._host.gamMasterMode == 2)
               {
                  this._host.promoLineA = "Listen, I get paid whether I\'m here or not - but";
                  this._host.promoLineB = "you\'re about to find out why I love my work!";
               }
               if (this._host.promoTopic == 3)
               {
                  this._host.promoLineA = "Well, it\'s a shame you don\'t have health cover like";
                  this._host.promoLineB = "me - cos you\'re gonna need it after this beating!";
               }
               if (this._host.promoTopic == 4)
               {
                  this._host.promoLineA = "Well, it\'s good that you\'re happy with your contract";
                  this._host.promoLineB = "because you\'ll be chained to it long after I\'m free!";
               }
               if (this._host.promoTopic == 5)
               {
                  this._host.promoLineA = "Hey, I earn $" + this._host.DisplayFigure(this._host.charSalary[this._host.promoChar[1]]) + " per week - and I\'m";
                  this._host.promoLineB = "about to prove why I\'m worth every penny!";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 253)
         {
            this._host.char = this._host.charRelationship[this._host.promoChar[1]][1];
            if (this._host.char == 0)
            {
               this._host.char = this._host.charRelationship[this._host.promoChar[1]][2];
            }
            this._host.g = this._host.charGender[this._host.char];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Do you honestly believe that someone like";
               this._host.promoLineB = this._host.charName[this._host.char] + " can help you win this match?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.char, 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.char == 0 || this._host.char == this._host.promoChar[2])
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = this._host.charName[this._host.char] + " has never been a decent wrestler,";
               this._host.promoLineB = "and " + this._host.He[this._host.g].toLowerCase() + " sure as hell isn\'t a decent manager!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 2, 0);
               this._host.promoLineA = "Oh, you\'ve got it all wrong. " + this._host.charName[this._host.char];
               this._host.promoLineB = "isn\'t here to \'help\' me win this match...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 2, 0);
               this._host.promoLineA = this._host.He[this._host.g] + " just likes to watch me hurt people so";
               this._host.promoLineB = "I thought I\'d gave him a front row seat!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeFriends(this._host.promoChar[1], this._host.char, 0);
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 254)
         {
            this._host.char = this._host.charRelationship[this._host.promoChar[1]][2];
            if (this._host.char == 0)
            {
               this._host.char = this._host.charRelationship[this._host.promoChar[1]][1];
            }
            this._host.g = this._host.charGender[this._host.char];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "It\'s pathetic that you have to hide behind";
               this._host.promoLineB = this._host.charName[this._host.char] + " to even stand a chance of winning!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeFriends(this._host.promoChar[1], this._host.char, 0);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.char, 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.char == 0 || this._host.char == this._host.promoChar[2])
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Everybody knows that you\'re the weakest link,";
               this._host.promoLineB = this._host.charName[this._host.promoChar[1]] + " - and it\'s about time you were BROKEN!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0 && this._host.matchTeams > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 2, 0);
               this._host.promoLineA = "Oh, you\'ve got it all wrong. " + this._host.charName[this._host.char];
               this._host.promoLineB = "doesn\'t take the lead because " + this._host.He[this._host.g].toLowerCase() + " has to...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0 && this._host.matchTeams <= 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "Well, " + this._host.charName[this._host.char] + " isn\'t here now";
               this._host.promoLineB = "so let\'s put that theory to the test!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0 && this._host.matchTeams <= 0)
            {
               this._host.promoPage = 5;
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = this._host.He[this._host.g] + " just likes to show mercy to our opponents";
               this._host.promoLineB = "by sparing them too much of a beating from ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 255)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 0);
               this._host.promoLineA = "I\'m glad that it has finally been acknowledged";
               this._host.promoLineB = "that I\'m TWICE as good as everybody else!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[1], this._host.promoChar[2]);
                  this._host.BecomeEnemies(this._host.promoChar[1], this._host.promoChar[2], 0);
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.matchTeams < 0 || this._host.no_wrestlers > 3)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 187);
               this._host.promoLineA = "Why else would they make this a handicap match?";
               this._host.promoLineB = "It\'s because ONE of me is worth TWO of you!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Your maths are all wrong, " + this._host.charName[this._host.promoChar[1]] + ".";
               this._host.promoLineB = "The two of us are here to multiply your pain!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 256)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[3];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], 0, 2, 0);
               this._host.promoLineA = "All week, we\'ve been asking fans which match";
               this._host.promoLineB = "they would like to see and they voted for...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], 0, 3, 0);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + " vs " + this._host.charName[this._host.promoChar[2]];
               this._host.namer = this._host.DescribeMatch();
               if (this._host.DescribeGimmick() != "")
               {
                  this._host.namer = this._host.DescribeGimmick() + " " + this._host.namer;
               }
               this._host.promoLineB = "in a \'" + this._host.namer + "\' match!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], 0, 2, 0);
               this._host.promoLineA = "Which, conveniently enough, is the";
               this._host.promoLineB = "exact situation we were prepared for.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], 1, 3, 0);
               this._host.promoLineA = "In case you\'ve never seen a match like this before,";
               this._host.promoLineB = "let\'s make sure that we\'re clear about the rules:";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], 2, 2, 4);
               this._host.promoLineA = this._host.DescribeRules(1);
               this._host.promoLineB = this._host.DescribeRules(2);
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Haha, those rules suit me perfectly so it seems";
               this._host.promoLineB = "these fans want to see you suffer, " + this._host.charName[this._host.promoChar[1]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 7 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "No, they just felt they had to do something this";
               this._host.promoLineB = "drastic to make a " + this._host.charName[this._host.promoChar[2]] + " match entertaining!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 7 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 257)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "What business does a woman have in this ring?!";
               this._host.promoLineB = "Why don\'t you go backstage where you belong?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.charGender[this._host.promoChar[1]] != 1)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "You\'d be more use if you got back to work";
               this._host.promoLineB = "cleaning my laundry and cooking my meals!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "You obviously don\'t have much experience with women.";
               this._host.promoLineB = "I\'m sure this is the closest you\'ve ever been to one!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "But here\'s your first lesson. After this match,";
               this._host.promoLineB = "it\'ll be YOU that\'s crying like a little bitch!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 258)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "You look nervous, " + this._host.charName[this._host.promoChar[1]] + "! What\'s wrong?";
               this._host.promoLineB = "Haven\'t you ever seen a woman this close before?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.charGender[this._host.promoChar[2]] != 1)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Well you\'ll see me close enough when";
               this._host.promoLineB = "I slap the taste out of your mouth!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 3, -3);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.promoChar[2]] + ", I\'m really not comfortable";
               this._host.promoLineB = "with the idea of fighting against a woman...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Then don\'t! Just stand there and watch me";
               this._host.promoLineB = "put you on your ass, you voyeur pervert!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 259)
         {
            f = this._host.charFed[this._host.promoChar[2]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -16);
               this._host.promoLineA = "Listen, " + this._host.charName[this._host.promoChar[1]] + ", there can only be one Queen";
               this._host.promoLineB = "of " + this._host.fedName[f] + " - and that\'s ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.charGender[this._host.promoChar[2]] != 1)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "You look more like a man anyway, so wouldn\'t";
               this._host.promoLineB = "you be more comfortable wrestling them?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 0, -8);
               this._host.promoLineA = "Haha, I know the sound of a threatened woman when";
               this._host.promoLineB = "I hear one! It\'s as plain as your fashion sense.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "You may think that you\'re the \'queen\', but";
               this._host.promoLineB = "I\'m about to spank you like a little princess!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 260)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 0, -8);
               this._host.promoLineA = "I suspect that YOU think winning a fight";
               this._host.promoLineB = "involves being on top for 3 precious seconds?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "But when you win a real fight, your";
               this._host.promoLineB = "opponent doesn\'t get up EVER again!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "And you\'re gonna find that out tonight when";
               this._host.promoLineB = "only ONE of us walks out of here in one piece.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "Actually, the 3-count is there as a mercy to my";
               this._host.promoLineB = "opponents - but there\'ll be no mercy for you tonight!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPins = 0;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 261)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "I\'m sure you think you\'re a great wrestler,";
               this._host.promoLineB = "but you\'re not even a \'wrestler\' at all...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "You\'re an animal who can only win matches by";
               this._host.promoLineB = "swinging weapons and smashing through furniture!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "Yeah, when I step into this ring it becomes a";
               this._host.promoLineB = "warzone! I guess that\'s too much for you to handle?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Tonight is too much for YOU to handle because";
               this._host.promoLineB = "you\'re not civilized enough to play by MY rules!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchRules = 2;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 262)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "You\'re not a real fighter, " + this._host.charName[this._host.promoChar[1]] + "!";
               this._host.promoLineB = "The rules in this place are keeping you alive.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "You only ever win when the referee holds";
               this._host.promoLineB = "your hand like a spoilt little brat!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "But NOTHING can save you tonight because we\'re";
               this._host.promoLineB = "going to fight \'no holds barred\' like real men!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 0, 138);
               this._host.promoLineA = "I admit that the referee does tend to \'hold my hand\'";
               this._host.promoLineB = "a lot - especially when I\'m declared the winner!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "The only people holding YOUR hand after this";
               this._host.promoLineB = "match will be the medics checking for your pulse!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchRules = 0;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 263)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 189);
               this._host.promoLineA = "There\'s nowhere to run and nowhere to hide";
               this._host.promoLineB = "now that I\'ve got you locked inside this cage!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.arenaCage == 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Only one of us is getting out of here";
               this._host.promoLineB = "alive - and it won\'t be you, " + this._host.charName[this._host.promoChar[1]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "You\'ve got it twisted, " + this._host.charName[this._host.promoChar[2]] + ". I\'m not locked";
               this._host.promoLineB = "in here with YOU - you\'re locked in here with ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 264)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I know you live for the limelight, " + this._host.charName[this._host.promoChar[1]] + ",";
               this._host.promoLineB = "so I\'m glad that it has finally been switched off!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.arenaCrowd > 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "There\'s nobody here to chant your name or laugh";
               this._host.promoLineB = "at your jokes. Just one person to kick your ass!";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 0, 0);
               this._host.promoLineA = "Oh, I always manage to be the centre of attention.";
               this._host.promoLineB = "I\'ll just have to make you scream louder!";
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 265)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", I\'m tired of being mentioned in the same";
               this._host.promoLineB = "breath as YOU! It\'s time to change the conversation.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Everybody talks about me like I\'m your inferior,";
               this._host.promoLineB = "but we both know that I\'ve always been your superior!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I\'m sure you would prefer me to stay in the";
               this._host.promoLineB = "shadows, but my light is too bright for that!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "If it\'s \'shadows\' you\'re worried about, another way to";
               this._host.promoLineB = "get rid of them would be if I knocked your lights out!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 266)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", I\'ve been carrying your ass for so";
               this._host.promoLineB = "long now that it\'s about time I DROPPED you!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Sure, carrying all that deadweight made me stronger -";
               this._host.promoLineB = "but it also held me back from everything I could be.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I\'m finally free to run as far as I want in any direction";
               this._host.promoLineB = "I choose - and I\'m not running a charity anymore!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "Well, the thing about \'deadweight\' is that it\'s";
               this._host.promoLineB = "better to lean ON it than to be crushed BY it!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 267)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", you\'ve made me look bad for the last";
               this._host.promoLineB = "time! I don\'t see why I should tolerate failure?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "When you cost me a win, you cost me money!";
               this._host.promoLineB = "That\'s something that I simply cannot forgive.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "If I didn\'t know better, I\'d say you were doing it on";
               this._host.promoLineB = "purpose? Betrayal is the only way you could hurt anybody!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "We all make mistakes, " + this._host.charName[this._host.promoChar[2]] + ", and";
               this._host.promoLineB = "agreeing to work with YOU was my biggest!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "But what defines us is what happens next, and you\'ll";
               this._host.promoLineB = "need another excuse after I cost you THIS win!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 268)
         {
            f = this._host.charFed[this._host.promoChar[1]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "You may think it\'s hypocritical for a wrestler";
               this._host.promoLineB = "to come out here and pontificate about \'bullying\'?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "After all, what we do here is organized bullying!";
               this._host.promoLineB = "Every week we find new reasons to bully each other.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "And that\'s to say nothing of what happens backstage.";
               this._host.promoLineB = this._host.charName[this._host.fedBooker[f]] + " is the biggest bully of them all!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "But the fact that I\'m surrounded by bullying means";
               this._host.promoLineB = "that I know it\'s important to do something about it.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "And since I\'m strong enough to stand up for myself,";
               this._host.promoLineB = "what I like to do about it is... BULLY BULLIES!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 269)
         {
            f = this._host.charFed[this._host.promoChar[1]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 0);
               this._host.promoLineA = "Anybody thinks they can do what we do in this";
               this._host.promoLineB = "ring, and it\'s so glamorous that they want to try!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 3, 0);
               this._host.promoLineA = "But the truth is that " + this._host.charName[this._host.promoChar[1]] + " and I are highly";
               this._host.promoLineB = "trained athletes who have been doing this for years.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -8);
               this._host.promoLineA = "So our message to you is DO NOT TRY THIS AT HOME!";
               this._host.promoLineB = "You\'re not capable of it and you never will be.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 1, -8);
               this._host.promoLineA = "Sure, we got our start by trying it at home first.";
               this._host.promoLineB = "But YOU shouldn\'t do what WE did to get here!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "And I\'m going to demonstrate why you definitely";
               this._host.promoLineB = "don\'t want to be in " + this._host.charName[this._host.promoChar[2]] + "\'s shoes right now!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 270)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 186);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", everybody knows how much you";
               this._host.promoLineB = "LOVE that " + this._host.DescribeTitle(this._host.promoChar[1]) + "title of yours...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.TitleHolder(this._host.promoChar[1]) == 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "But as with anything else you \'love\', there";
               this._host.promoLineB = "comes a time when you have to kiss it goodbye!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "And you\'re literally gonna get a chance to do";
               this._host.promoLineB = "that after I win it and shove it in your face!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "To rub it in my face, you\'d have to be holding the";
               this._host.promoLineB = "gold first - and I don\'t intend on letting it go!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "I\'m afraid that means the only heart being";
               this._host.promoLineB = "broken tonight will be YOURS, " + this._host.charName[this._host.promoChar[2]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 271)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "My career has taken me all over the world, but there\'s";
               this._host.promoLineB = "nowhere I\'d rather be than here at " + this._host.fedName[this._host.charFed[this._host.promoChar[1]]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "I\'m sure you\'ve all seen me on TV, but while";
               this._host.promoLineB = "you were watching me I couldn\'t see YOU!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "That\'s why it means so much to me to finally be";
               this._host.promoLineB = "here in person so that the real fun can start!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "There\'s nowhere you\'d rather be? In that case,";
               this._host.promoLineB = "how come we hardly ever see you around here?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Why don\'t you just admit that there are a million places";
               this._host.promoLineB = "you\'d rather be and this is just a stepping stone to them!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "You certainly weren\'t here when me and the rest of";
               this._host.promoLineB = "the guys were busting our asses every single week!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 7 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -12);
               this._host.promoLineA = "And even now, you have so little respect for them that";
               this._host.promoLineB = "you don\'t even get changed in the same locker room!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 8 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "After I run your circus out of town tonight,";
               this._host.promoLineB = "you\'ll be famous for all the wrong reasons...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 8 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 272)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 481);
               this._host.promoLineA = "It\'s an honour to be in the presence of";
               this._host.promoLineB = "a REAL superstar like \'" + this._host.charName[this._host.promoChar[1]] + "\'!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Shouldn\'t you be out making a movie or writing a";
               this._host.promoLineB = "book instead of doing something as lowly as THIS?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I certainly suggest that you stick to that nonsense,";
               this._host.promoLineB = "because you don\'t belong in the ring with ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 3, 0);
               this._host.promoLineA = "Wow, I guess you know you\'ve become a giant";
               this._host.promoLineB = "when you step on people without realizing it!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "Evidently, I am a little out of touch. You\'re so far";
               this._host.promoLineB = "under my radar, I don\'t even know who the hell you are!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "But don\'t worry, I\'m about to make you \'famous\' tonight -";
               this._host.promoLineB = "and you\'ll realize there IS such a thing as bad publicity!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 273)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 3, 0);
               this._host.promoLineA = "I want to dedicate this match to all the loyal fans";
               this._host.promoLineB = "who have been following me at @" + this._host.RemoveSpaces(this._host.charName[this._host.promoChar[1]]) + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Those pathetic \'fans\' of yours aren\'t here. Attending a";
               this._host.promoLineB = "live show would involve leaving their mother\'s basement!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "You think you\'ve made it just because you\'ve got a";
               this._host.promoLineB = "few geeks excited? That means NOTHING in this ring!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "I\'m sure it\'s all a mystery to a dinosaur like you, but";
               this._host.promoLineB = "don\'t worry cos I\'m about to make you trend worldwide!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 274)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, -17);
               this._host.promoLineA = "Last week, I marched into this ring and made";
               this._host.promoLineB = "history by becoming the " + this._host.DescribeTitle(this._host.promoChar[1]) + "champion!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.TitleHolder(this._host.promoChar[1]) == 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "I want to thank the fans that cheered me on that night, as";
               this._host.promoLineB = "well as the ones that are here to celebrate with me right now!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.SwitchAllegiance(this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "A lot of people thought this would never happen - and";
               this._host.promoLineB = "I admit there were times when even I was one of them!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "But the darkness vanished when I won this gold,";
               this._host.promoLineB = "and now I\'m the light of " + this._host.fedName[this._host.charFed[this._host.promoChar[1]]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 275)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, -17);
               this._host.promoLineA = "As the whole world must be aware by now, I am the";
               this._host.promoLineB = "NEW " + this._host.DescribeTitle(this._host.promoChar[1]) + "champion of " + this._host.fedName[this._host.charFed[this._host.promoChar[1]]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.TitleHolder(this._host.promoChar[1]) == 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -8);
               this._host.promoLineA = "A lot of people thought it would never happen - and";
               this._host.promoLineB = "you ignorant fans should admit that you were wrong!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.SwitchAllegiance(this._host.promoChar[1], 1);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "I achieved all of this without anybody\'s support,";
               this._host.promoLineB = "so the only person I have to \'thank\' is MYSELF!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "And you should all thank me too - because the era of";
               this._host.promoLineB = this._host.charName[this._host.promoChar[1]] + " will change " + this._host.fedName[this._host.charFed[this._host.promoChar[1]]] + " forever!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 276)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, -17);
               this._host.promoLineA = "Last week, " + this._host.charName[this._host.promoChar[2]] + " and I became the";
               this._host.promoLineB = "NEW Tag Champions of " + this._host.fedName[this._host.charFed[this._host.promoChar[1]]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.TitleHolder(this._host.promoChar[1]) != 3)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 0, 0);
               this._host.promoLineA = "We told everybody we were the best when we first";
               this._host.promoLineB = "got together, and we\'ve finally made it official!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 0);
               this._host.promoLineA = "Tag wrestling has been neglected for a long time,";
               this._host.promoLineB = "but we\'ve come to bring legitimacy back to it!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 0, 0);
               this._host.promoLineA = "And don\'t expect us to break up any time soon.";
               this._host.promoLineB = "The only teams we \'break up\' are our opponents!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 0);
               this._host.promoLineA = "We got to the top by staying true to one another,";
               this._host.promoLineB = "and that same chemistry will KEEP us at the top!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 277)
         {
            f = this._host.charFed[this._host.promoChar[1]];
            this._host.g = this._host.charGender[this._host.promoChar[1]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[3];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], this._host.promoActor[1], 3, 481);
               if (this._host.TitleHolder(this._host.promoChar[1]) == 3)
               {
                  this._host.promoLineA = "Ladies and gentlemen, please welcome the Tag";
                  this._host.promoLineB = "Champions... " + this._host.charName[this._host.fedChamp[f][3]] + " and " + this._host.charName[this._host.fedChamp[f][4]] + "!";
               }
               else
               {
                  this._host.promoLineA = "Ladies and gentlemen, please welcome the";
                  this._host.promoLineB = this._host.DescribeTitle(this._host.promoChar[1]) + "champion... \'" + this._host.charName[this._host.promoChar[1]] + "\'!";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoActor[1], 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.TitleHolder(this._host.promoChar[1]) == 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[3], 0, 0);
               this._host.promoLineA = "Really? In that case, let\'s also say hello";
               this._host.promoLineB = "to the NEXT champion... \'" + this._host.charName[this._host.promoChar[2]] + "\'!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", you\'ve brought nothing but shame to the";
               this._host.promoLineB = "title picture and it\'s time your reign ended!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 278)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -8);
               this._host.promoLineA = "No matter how many matches I win, you ignorant";
               this._host.promoLineB = "people never give me the respect I deserve!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.SwitchAllegiance(this._host.promoChar[1], 1);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "You look at me as though I\'m a normal human being,";
               this._host.promoLineB = "when you should be fearing me as your MASTER!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "But I\'ll teach you some respect by making";
               this._host.promoLineB = "an example out of this poor son of a bitch!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[1], this._host.promoChar[2], 0);
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "It\'s not about how MANY times you win, it\'s";
               this._host.promoLineB = "HOW you win that defines a great wrestler!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "And if you have trouble understanding that,";
               this._host.promoLineB = "just watch how I beat you right now...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 279)
         {
            this._host.char = this._host.charRelationship[this._host.promoChar[1]][4];
            if (this._host.char == 0)
            {
               this._host.char = this._host.charRelationship[this._host.promoChar[1]][6];
            }
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -8);
               this._host.promoLineA = this._host.charName[this._host.char] + ", I know you\'re watching this";
               this._host.promoLineB = "match behind the scenes like a little bitch!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
                  if (this._host.char == 0 || this._host.char > 0 && this._host.FindInCast(this._host.char))
                  {
                     this._host.promoNonsense = this._host.promoFoc;
                  }
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 186);
               this._host.promoLineA = "You can\'t hide from me forever! You\'ll be";
               this._host.promoLineB = "stood where " + this._host.charName[this._host.promoChar[2]] + " is soon enough.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.g = this._host.charGender[this._host.char];
               this._host.promoLineA = "But until then, I want you to know that the beating I give";
               this._host.promoLineB = this._host.Him[this._host.g].toLowerCase() + " is NOTHING compared to what I have in store for you!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 280)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -16);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", you\'ve only remained the";
               this._host.promoLineB = this._host.DescribeTitle(this._host.promoChar[1]) + "champion this long by ducking ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.TitleHolder(this._host.promoChar[1]) == 0)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Everybody knows that I\'m the biggest threat";
               this._host.promoLineB = "to that title that you\'ve ever been up against.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "But you can\'t put it off any longer, and now";
               this._host.promoLineB = "this is the defining moment of your career.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Unfortunately for you, it\'s also the FINAL moment!";
               this._host.promoLineB = "I\'m gonna prove why you were right to fear me...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo >= 281 && this._host.matchPromo <= 283)
         {
            f = this._host.charFed[this._host.promoChar[1]];
            this._host.char = this._host.fedChamp[f][this._host.matchPromo - 280];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -8);
               if (this._host.matchPromo == 283)
               {
                  this._host.promoLineA = this._host.charName[this._host.fedChamp[f][3]] + " and " + this._host.charName[this._host.fedChamp[f][4]] + ", I know you\'re";
                  this._host.promoLineB = "backstage clinging to those titles of yours...";
               }
               else
               {
                  this._host.promoLineA = this._host.charName[this._host.char] + ", I know you\'re cowering backstage";
                  this._host.promoLineB = "clutching that " + this._host.DescribeTitle(this._host.char) + "title of yours...";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
                  if (this._host.char == 0 || this._host.char > 0 && this._host.FindInCast(this._host.char))
                  {
                     this._host.promoNonsense = this._host.promoFoc;
                  }
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "That may be the safest place for you, but";
               this._host.promoLineB = "that treasure can\'t stay buried forever!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[1], this._host.char);
                  this._host.BecomeEnemies(this._host.promoChar[1], this._host.char, 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -8);
               this._host.promoLineA = "You\'ve got something that I want, and";
               this._host.promoLineB = "I always get what I want eventually!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.Counterpart(this._host.promoActor[1]), 1, 481);
               this._host.promoLineA = "But until then, I\'ll just have to take out";
               this._host.promoLineB = "my frustration on this poor son of a bitch...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 284)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "I can\'t believe that a star like me is here making";
               this._host.promoLineB = "up the numbers in a match with " + (this._host.no_wrestlers - 1) + " other people?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.no_wrestlers == 2)
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -16);
               this._host.promoLineA = "The spotlight should be on ME alone!";
               this._host.promoLineB = "I should be the main event EVERY event!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 0);
               this._host.promoLineA = "But if wiping out " + (this._host.no_wrestlers - 1) + " opponents is what I";
               this._host.promoLineB = "have to do to make that happen, then so be it...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 285)
         {
            f = this._host.charFed[this._host.promoChar[2]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 3, 0);
               this._host.promoLineA = "No, you\'re not seeing things - the booker of";
               this._host.promoLineB = this._host.fedName[f] + " IS in the ring for once!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.promoChar[2] != this._host.fedBooker[f])
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 0, 0);
               this._host.promoLineA = "I didn\'t get where I am today without getting";
               this._host.promoLineB = "my hands dirty! I used to be a wrestler myself.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 0, 0);
               this._host.promoLineA = "But it\'s hard to leave behind, and every now and";
               this._host.promoLineB = "then I like to get as close to the action as I can!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 0, 481);
               this._host.promoLineA = "So give me your best shot, " + this._host.charName[this._host.promoChar[1]] + ".";
               this._host.promoLineB = "Let\'s see if you\'re worth $" + this._host.DisplayFigure(this._host.charSalary[this._host.promoChar[1]]) + " per week...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 286)
         {
            f = this._host.charFed[this._host.promoChar[2]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", don\'t think I won\'t kick your ass";
               this._host.promoLineB = "just because I run " + this._host.fedName[f] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.promoChar[2] != this._host.fedBooker[f])
               {
                  this._host.promoNonsense = this._host.promoFoc;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -16);
               this._host.promoLineA = "I didn\'t get where I am today without getting";
               this._host.promoLineB = "my hands dirty! I used to be a wrestler as well.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "So if one of my animals needs to be kept in line,";
               this._host.promoLineB = "I\'ll step in the ring and discipline them myself!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Every week you cost me $" + this._host.DisplayFigure(this._host.charSalary[this._host.promoChar[1]]) + ", and";
               this._host.promoLineB = "quite frankly I don\'t see what you contribute.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "The reason you don\'t \'get\' me is because I\'m not";
               this._host.promoLineB = "here to entertain YOU - I\'m here to entertain THEM!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.g = this._host.charGender[this._host.promoChar[2]];
               this._host.promoLineA = "And you just made that job even easier by letting them";
               this._host.promoLineB = "see a boss get " + this._host.His[this._host.g].toLowerCase() + " ass kicked by a lowly wage slave!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 287)
         {
            if (this._host.gamMode == 1)
            {
               this._host.char = this._host.gamPromoVariable[this._host.gamDate];
            }
            else
            {
               this._host.char = this._host.charRelationship[this._host.promoChar[1]][4];
            }
            this._host.g = this._host.charGender[this._host.char];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "We\'ve all heard about the beating you gave";
               this._host.promoLineB = this._host.charName[this._host.char] + ", but that means nothing to ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I\'m an entirely different proposition, and";
               this._host.promoLineB = "your winning formula is getting smashed tonight!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 288)
         {
            if (this._host.gamMode == 1)
            {
               this._host.char = this._host.gamPromoVariable[this._host.gamDate];
            }
            else
            {
               this._host.char = this._host.charRelationship[this._host.promoChar[1]][4];
            }
            this._host.g = this._host.charGender[this._host.char];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Somebody who couldn\'t even beat " + this._host.charName[this._host.char];
               this._host.promoLineB = "certainly doesn\'t belong in the same ring as ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = this._host.charName[this._host.char] + " is NOTHING compared to me,";
               this._host.promoLineB = "and that makes you less than nothing!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 289)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 481);
               this._host.promoLineA = "Welcome to the Wrestling Revolution, " + this._host.charName[this._host.promoChar[1]] + "!";
               this._host.promoLineB = "You didn\'t think you\'d be starting at the top did you?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "This is where you\'ll pay your dues before";
               this._host.promoLineB = "hopefully getting called up to the big time.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "But that dream of yours could just as easily";
               this._host.promoLineB = "turn out to be your worst NIGHTMARE!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -12);
               this._host.promoLineA = "I\'ve got people who have been wrestling here for";
               this._host.promoLineB = "YEARS and still haven\'t seen the bright lights!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Others wish they never had, because they came";
               this._host.promoLineB = "crawling back here bruised and battered.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Even the ones that did make it out are";
               this._host.promoLineB = "being taken advantage of with pathetic deals.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 7 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -6);
               this._host.promoLineA = "I don\'t mean to frighten you with horror stories,";
               this._host.promoLineB = "kid - but that\'s the reality of this business!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 8 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 481);
               this._host.promoLineA = "Anyway, let\'s see what you\'ve got and perhaps";
               this._host.promoLineB = "there\'ll be something special about you...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 8 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 290)
         {
            this._host.g = this._host.charGender[this._host.promoChar[1]];
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[3], 1, -12);
               this._host.promoLineA = "Hey, why do I have to babysit the new kid?!";
               this._host.promoLineB = this._host.He[this._host.g] + " doesn\'t belong in the ring with ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.gamMode == 2)
                  {
                     this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  }
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "Don\'t you remember your first time, " + this._host.charName[this._host.promoChar[2]] + "? It took";
               this._host.promoLineB = "months to scrub the mat clean after you pissed your pants!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], this._host.promoActor[1], 3, 481);
               this._host.promoLineA = "We were all here at some point in our";
               this._host.promoLineB = "careers, and now it\'s this kid\'s chance.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -5);
               this._host.promoLineA = "Yeah, well " + this._host.His[this._host.g].toLowerCase() + " first chance is " + this._host.His[this._host.g].toLowerCase() + " LAST chance!";
               this._host.promoLineB = "You never should have signed up for this, kid...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 291)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "I\'ve been living a lie for the past " + this._host.charAge[this._host.promoChar[1]] + " years,";
               this._host.promoLineB = "but it\'s about time I was honest with you all...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "I\'d like to take this opportunity to come out of the";
               this._host.promoLineB = "closet and tell the world that I\'m proud to be GAY!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.gamMode > 0)
                  {
                     this._host.charHeel[this._host.promoChar[1]] = 0;
                     this._host.charBrows[this._host.promoChar[1]] = 3;
                  }
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
                  this._host.promoConsequence = 1;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "You get a round of applause for that?! I\'m much more";
               this._host.promoLineB = "gay than you! I was gay before being gay was cool.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I\'m the gayest wrestler in " + this._host.fedName[this._host.charFed[this._host.promoChar[2]]];
               this._host.promoLineB = "and nobody can take that title away from me!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.no_refs == 0)
            {
               this._host.promoPage = 6;
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], 0, 3, -16);
               this._host.promoLineA = "While we\'re at it, I suppose I should tell you that";
               this._host.promoLineB = "I\'m the gayest referee in " + this._host.fedName[this._host.charFed[this._host.promoChar[3]]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "You only came out because you want the attention, but";
               this._host.promoLineB = "I\'m gonna put you back in the closet where you belong!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
      }

      public function LoadSpeechBubble():void
      {
         this._host.gSpeech = new SpeechBubble();
         this._host.addChild(this._host.gSpeech);
         this._host.gSpeech.gotoAndStop(1);
         this._host.promoX = 0;
         this._host.promoY = 355 * this._host.resY;
         this._host.promoTX = this._host.promoX;
         if (this._host.optTV > 0)
         {
            this._host.promoY = 350 * this._host.resY;
         }
         this._host.gSpeech.x = this._host.screenWidth / 2;
         this._host.gSpeech.y = this._host.promoY;
         this._host.gSpeech.scaleX = this._host.resX;
         this._host.gSpeech.scaleY = this._host.resY;
         if (this._host.optTV > 0)
         {
            this._host.gSpeech.scaleX *= 0.95;
         }
         this._host.gSpeech.visible = false;
      }

      public function ManagePromos():void
      {
         var expression:int = 0;
         var humanResponse:int = 0;
         if (this._host.gamTutorial > 0)
         {
            this._host.TutorialTriggers();
         }
         this._host.promoLineA = "";
         this._host.promoLineB = "";
         this._host.promoColourA = 0;
         this._host.promoColourB = 0;
         if (this._host.matchPromo != 0)
         {
            humanResponse = 0;
            if (this._host.negStage == 1 || this._host.negStage == 3 || this._host.negStage == 4)
            {
               humanResponse = 1;
            }
            this._host.promoTim += 1;
            this._host.randy = int(Math.random() * 100);
            if (this._host.randy <= 1 && humanResponse == 0 || this._host.promoTim == 1)
            {
               this._host.GetNewPromoGesture();
            }
            if (this._host.negStage == 1)
            {
               if (this._host.negVerdict == 0 && this._host.promoTim > 10)
               {
                  if (this._host.cClick > 0 && this._host.Reached(this._host.mouseX, this._host.screenWidth / 2, 200 * this._host.resX))
                  {
                     if (this._host.Reached(this._host.mouseY, this._host.promoY - 16 * this._host.resY, 23 * this._host.resY))
                     {
                        this._host.sBrowse.play();
                        this._host.negVerdict = 1;
                        this._host.promoTim = 1;
                     }
                     if (this._host.Reached(this._host.mouseY, this._host.promoY + 16 * this._host.resY, 23 * this._host.resY))
                     {
                        this._host.sBrowse.play();
                        this._host.negVerdict = -1;
                        this._host.promoTim = 1;
                     }
                  }
                  if (this._host.optGamepad > 0)
                  {
                     if (this._host.screen == 50 && this._host.pGamepad[this._host.promoFoc] > 0)
                     {
                        this._host.port = this._host.pGamepad[this._host.promoFoc];
                     }
                     else
                     {
                        this._host.port = 1;
                     }
                     if (this._host.padUp[this._host.port] > 0 && this._host.foc > 1)
                     {
                        this._host.foc = 1;
                        this._host.sClick.play();
                     }
                     if (this._host.padDown[this._host.port] > 0 && this._host.foc < 2)
                     {
                        this._host.foc = 2;
                        this._host.sClick.play();
                     }
                     if (this._host.ButtonPressed(1) > 0)
                     {
                        if (this._host.foc == 1)
                        {
                           this._host.sBrowse.play();
                           this._host.negVerdict = 1;
                        }
                        if (this._host.foc == 2)
                        {
                           this._host.sBrowse.play();
                           this._host.negVerdict = -1;
                        }
                     }
                  }
                  if (this._host.cExit > 0)
                  {
                     this._host.sBack.play();
                     this._host.negVerdict = -1;
                     this._host.promoTim = 1;
                  }
               }
            }
            if (humanResponse == 0)
            {
               if (this._host.promoTim > 0 && this._host.keytim == 0)
               {
                  if (this._host.cExit > 0 || this._host.cAccess > 0)
                  {
                     this._host.promoTim += 50;
                     this._host.keytim = 5;
                  }
                  if (this._host.cClick < 0)
                  {
                     this._host.promoTim += 50;
                     this._host.keytim = 5;
                  }
                  if (this._host.screen != 50 || this._host.promoTim > 25 || this._host.promoPage > 1)
                  {
                     if (this._host.optGamepad > 0 && this._host.ButtonPressed(1) > 0)
                     {
                        this._host.promoTim += 50;
                        this._host.keytim = 5;
                     }
                     if (this._host.optDevice <= 1 && this._host.optGamepad <= 0 && (this._host.keyA > 0 || this._host.keyS > 0))
                     {
                        this._host.promoTim += 50;
                        this._host.keytim = 5;
                     }
                  }
               }
               if (this._host.promoTim > 100 * (this._host.optFrameRate / 15))
               {
                  this._host.promoPage += 1;
                  this._host.promoTim = -10;
                  if (this._host.screen == 50 && this._host.matchPromo == 227 && this._host.promoPage == 3)
                  {
                     this._host.promoTopic = this._host.FindStrength(this._host.promoChar[1], this._host.promoChar[2]);
                  }
                  if (this._host.screen == 50 && this._host.matchPromo == 228 && this._host.promoPage == 2)
                  {
                     this._host.promoTopic = this._host.FindStrength(this._host.promoChar[1], this._host.promoChar[2]);
                  }
                  if (this._host.screen == 50 && this._host.matchPromo == 252 && this._host.promoPage == 3)
                  {
                     this._host.promoTopic = this._host.FindContractStrength(this._host.promoChar[1], this._host.promoChar[2]);
                  }
               }
            }
            if (this._host.promoTim > -10 && this._host.comTim > 0 && this._host.comTim < 100)
            {
               this._host.comTim = 100;
            }
            if (this._host.screen == 50 && this._host.promoPage == 1 && this._host.promoTim == 0)
            {
               for (var role:int = 1; role <= 4; this._host.promoChar[role] = this._host.pChar[this._host.promoActor[role]], ++role)
               {
               }
            }
            if (this._host.screen == 50)
            {
               if (this._host.matchPromo > 0 && this._host.matchPromo < 100)
               {
                  this._host.ShowPromos();
               }
               if (this._host.gamTutorial > 0 || this._host.matchPromo >= 100 && this._host.matchPromo < 200)
               {
                  this._host.TutorialPromos();
               }
               if (this._host.matchPromo >= 200 && this._host.matchPromo < 300)
               {
                  this._host.CareerPromos();
               }
               if (this._host.matchPromo >= 300 && this._host.matchPromo < 400)
               {
                  this._host.SpontaneousPromos();
               }
            }
            if (this._host.screen == 61)
            {
               this._host.TrainingScripts();
            }
            if (this._host.screen == 70)
            {
               if (this._host.gamMode == 2)
               {
                  this._host.BookingMeetingScripts();
               }
               else
               {
                  this._host.MeetingScripts();
               }
            }
            if (this._host.screen == 71)
            {
               if (this._host.gamMode == 2)
               {
                  this._host.BookingContractScripts();
               }
               else
               {
                  this._host.ContractScripts();
               }
            }
            if (this._host.screen == 72)
            {
               this._host.ArrangeMatchScripts();
            }
            if (this._host.negStage == 1 && this._host.promoTim > 0)
            {
               if (this._host.screen != 50)
               {
                  this._host.promoFoc = this._host.matchPlayer;
               }
               if (this._host.negVerdict != 0 || this._host.optGamepad > 0)
               {
                  expression = 2 + this._host.negVerdict;
                  if (this._host.optGamepad > 0 && this._host.foc == 1)
                  {
                     expression = 3;
                  }
                  if (this._host.optGamepad > 0 && this._host.foc == 2)
                  {
                     expression = 1;
                  }
                  if (this._host.screen == 50)
                  {
                     this._host.MakeSpeech(this._host.promoFoc, this._host.pFoc[this._host.promoFoc], expression, 0);
                  }
                  if (this._host.screen != 50)
                  {
                     this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, expression, 0);
                  }
               }
               this._host.promoLineA = this._host.optionA;
               this._host.promoLineB = this._host.optionB;
               if (this._host.optGamepad > 0)
               {
                  if (this._host.negVerdict < 0 || this._host.foc == 2)
                  {
                     this._host.promoColourA = 10066329;
                  }
                  if (this._host.negVerdict > 0 || this._host.foc == 1)
                  {
                     this._host.promoColourB = 10066329;
                  }
               }
               else
               {
                  if (this._host.negVerdict <= 0)
                  {
                     this._host.promoColourA = 10066329;
                  }
                  if (this._host.negVerdict >= 0)
                  {
                     this._host.promoColourB = 10066329;
                  }
               }
               if (this._host.negVerdict != 0 && this._host.promoTim > 15)
               {
                  this._host.NextStage(2);
               }
            }
            if (this._host.matchPromo != 0 && this._host.promoTim > 0 && (this._host.promoLineA != "" || this._host.promoLineB != ""))
            {
               this._host.DisplayPromo();
            }
            else
            {
               this._host.gSpeech.visible = false;
            }
         }
      }

      public function DisplayPromo():void
      {
         this._host.gSpeech.visible = true;
         this._host.setChildIndex(this._host.gSpeech, this._host.numChildren - 1);
         this._host.promoTX = 0;
         if (this._host.promoFoc > 0)
         {
            this._host.promoTX = this._host.ScreenX(this._host.pModel[this._host.promoFoc]) - this._host.screenWidth / 2;
         }
         this._host.promoX = this._host.promoTX;
         if (this._host.promoX < -245)
         {
            this._host.promoX = -245;
         }
         if (this._host.promoX > 245)
         {
            this._host.promoX = 245;
         }
         this._host.gSpeech.Mouth.x = this._host.promoX;
         if (this._host.promoLineB == "")
         {
            this._host.DisplayText(2, this._host.promoLineA, this._host.screenWidth / 2, this._host.promoY, 1, this._host.fontComic, this._host.SqueezeFont(this._host.promoLineA, 20, 50), 1, this._host.promoColourA, this._host.promoColourA, 100);
         }
         else
         {
            this._host.DisplayText(2, this._host.promoLineA, this._host.screenWidth / 2, this._host.promoY - 16 * this._host.resY, 1, this._host.fontComic, this._host.SqueezeFont(this._host.promoLineA, 20, 50), 1, this._host.promoColourA, this._host.promoColourA, 100);
            this._host.DisplayText(3, this._host.promoLineB, this._host.screenWidth / 2, this._host.promoY + 16 * this._host.resY, 1, this._host.fontComic, this._host.SqueezeFont(this._host.promoLineB, 20, 50), 1, this._host.promoColourB, this._host.promoColourB, 100);
         }
      }

      public function TriggerPromo(promo:int):void
      {
         trace("Triggering promo #" + promo);
         this._host.matchPromo = promo;
         this._host.promoFoc = this._host.camFoc;
         this._host.promoPage = 1;
         this._host.promoTim = -10;
         this._host.promoReact = 0;
         this._host.negStage = 0;
         this._host.negVerdict = 0;
         if (this._host.screen == 50)
         {
            if (promo == this._host.matchStartPromo && this._host.gamTutorial > 1)
            {
               this._host.promoPage += 1;
            }
            if (this._host.matchPromo == 21)
            {
               this._host.promoActor[1] = this._host.matchPlayer;
            }
            else
            {
               this._host.CastActors(promo);
            }
            if (this._host.matchPromo == 227 || this._host.matchPromo == 228)
            {
               this._host.promoTopic = this._host.FindStrength(this._host.promoChar[2], this._host.promoChar[1]);
            }
            if (this._host.matchPromo == 252)
            {
               this._host.promoTopic = this._host.FindContractStrength(this._host.promoChar[2], this._host.promoChar[1]);
            }
            this._host.promoUsed[promo] += 1;
            if (this._host.matchPromo >= 90 && this._host.matchPromo <= 99)
            {
               this._host.adBreak += 1;
            }
         }
      }

      public function CastActors(promo:int):void
      {
         var role:int = 0;
         var v:int = 0;
         var star:int = 0;
         var enemy:int = 0;
         trace("Casting promo " + promo);
         if (this._host.promoRole[promo] == null)
         {
            this._host.promoRole[promo] = new Array();
            this._host.promoRole[promo][1] = 1;
            this._host.promoRole[promo][2] = 2;
            this._host.promoRole[promo][3] = 0;
            this._host.promoRole[promo][4] = 0;
         }
         for (role = 1; role <= 4; this._host.promoActor[role] = 0, role++)
         {
         }
         star = 1;
         enemy = 2;
         if (this._host.matchTeams > 0)
         {
            enemy = int(this._host.no_wrestlers / 2) + 1;
         }
         if (this._host.gamMode == 1)
         {
            for (v = 1; v <= this._host.no_wrestlers; v++)
            {
               if (promo == this._host.gamPromo[this._host.gamDate] && this._host.gamPromoPerspective[this._host.gamDate] < 0)
               {
                  if (this._host.pChar[v] == this._host.gamChar)
                  {
                     enemy = v;
                  }
                  if (this._host.pChar[v] == this._host.gamOpponent[this._host.gamDate])
                  {
                     star = v;
                  }
               }
               else
               {
                  if (this._host.pChar[v] == this._host.gamChar)
                  {
                     star = v;
                  }
                  if (this._host.pChar[v] == this._host.gamOpponent[this._host.gamDate])
                  {
                     enemy = v;
                  }
               }
            }
         }
         for (role = 1; role <= 4; role++)
         {
            if (this._host.promoRole[promo][role] == 1)
            {
               if (this._host.FindActor(star) == 0)
               {
                  this._host.promoActor[role] = star;
               }
            }
            if (this._host.promoRole[promo][role] == 2)
            {
               if (this._host.FindActor(enemy) == 0)
               {
                  this._host.promoActor[role] = enemy;
               }
            }
            if (this._host.promoRole[promo][role] > 0)
            {
               for (v = 1; v <= this._host.no_plays; v++)
               {
                  trace("Considering P" + v + " for role " + role + " current actor = " + this._host.promoActor[role]);
                  if (this._host.FindActor(v) == 0 && this._host.promoActor[role] == 0)
                  {
                     if (this._host.promoRole[promo][role] == 1 && this._host.pTeam[v] == this._host.pTeam[star])
                     {
                        this._host.promoActor[role] = v;
                     }
                     if (this._host.promoRole[promo][role] == 2 && this._host.pTeam[v] == this._host.pTeam[enemy])
                     {
                        this._host.promoActor[role] = v;
                     }
                  }
               }
               if (this._host.promoActor[role] == 0)
               {
                  this._host.promoActor[role] = this._host.promoRole[promo][role];
                  trace("Resorting to P" + this._host.promoRole[promo][role] + " because no team-mates found");
               }
            }
            if (this._host.promoRole[promo][role] < 0)
            {
               for (v = 1; v <= this._host.no_plays; v++)
               {
                  if (this._host.pRole[v] == 3 && this._host.promoActor[role] == 0)
                  {
                     if (this._host.FindActor(v) == 0)
                     {
                        this._host.promoActor[role] = v;
                     }
                  }
               }
               if (this._host.promoActor[role] == 0)
               {
                  this._host.promoActor[role] = this._host.no_wrestlers + this._host.no_refs;
               }
            }
         }
         role = 1;
         while (role <= 4)
         {
            this._host.promoChar[role] = this._host.pChar[this._host.promoActor[role]];
            trace("Casting P" + this._host.promoActor[role] + " for role " + role);
            role++;
         }
      }

      public function FindActor(cyc:int):int
      {
         var present:int = 0;
         var role:int = 0;
         present = 0;
         for (role = 1; role <= 4; role++)
         {
            if (this._host.promoActor[role] == cyc)
            {
               present = role;
               trace("P" + cyc + " found in role " + role);
            }
         }
         return present;
      }

      public function MakeSpeech(cyc:int, v:int, expression:int, gesture:int):*
      {
         if (cyc > this._host.no_plays)
         {
            cyc -= 2;
         }
         if (v > this._host.no_plays)
         {
            v -= 2;
         }
         this._host.promoFoc = cyc;
         this._host.pSpeaking[cyc] = 1;
         if (expression > 0)
         {
            this._host.pBrows[cyc] = expression;
         }
         if (this._host.screen != 50 || this._host.matchPromo >= 200)
         {
            gesture = 0;
         }
         if (this._host.promoGesture < 0 && this._host.pTauntAnim[cyc] == this._host.promoGesture && this._host.pTaunt[cyc] <= 1)
         {
            if (this._host.tauntLoop[Math.abs(this._host.promoGesture)] == 0)
            {
               this._host.promoGesture = 0;
               trace("Ending one-off gesture");
            }
         }
         if (gesture == 0 && this._host.promoGesture != 0 && this._host.pTaunt[cyc] <= 1)
         {
            this._host.TriggerTaunt(cyc, this._host.promoGesture);
         }
         if (gesture != 0 && this._host.pTaunt[cyc] <= 1)
         {
            this._host.TriggerTaunt(cyc, gesture);
         }
         if (v > 0)
         {
            this._host.pFoc[cyc] = v;
            this._host.pFoc[v] = cyc;
         }
         for (v = 1; v <= this._host.no_plays; v++)
         {
            if (cyc != v)
            {
               this._host.pFoc[v] = cyc;
            }
         }
      }

      public function GetNewPromoGesture():void
      {
         this._host.promoGesture = 0;
         if (this._host.Rnd(0, 1) == 0)
         {
            this._host.promoGesture = this._host.GetTaunt(this._host.tauntSpeech);
         }
         trace("Changing promo gesture to " + this._host.promoGesture);
      }

      public function SwitchAllegiance(char:int, newAllegiance:int):void
      {
         if (this._host.gamMode > 0)
         {
            if (newAllegiance < 0)
            {
               if (this._host.charHeel[char] > 0)
               {
                  this._host.charHeel[char] = 0;
                  this._host.charBrows[char] = this._host.Rnd(2, 3);
               }
               else
               {
                  this._host.charHeel[char] = 1;
                  this._host.charBrows[char] = 1;
               }
            }
            if (newAllegiance == 0)
            {
               this._host.charHeel[char] = 0;
               this._host.charBrows[char] = this._host.Rnd(2, 3);
            }
            if (newAllegiance == 1)
            {
               this._host.charHeel[char] = 1;
               this._host.charBrows[char] = 1;
            }
         }
      }

      public function RiskTurn(char:int, v:int):void
      {
         if (this._host.gamMode > 0 && (char != this._host.gamChar || this._host.gamMode == 2))
         {
            if (this._host.charHeel[char] == 1 && this._host.charHeel[v] == 1)
            {
               this._host.charHeel[v] = 0;
               this._host.charBrows[v] = this._host.Rnd(2, 3);
            }
            if (this._host.charHeel[char] == 0 && this._host.charHeel[v] == 0)
            {
               this._host.charHeel[char] = 1;
               this._host.charBrows[char] = 1;
            }
         }
      }

      public function FindStrength(char:int, v:int):int
      {
         var strength:int = 0;
         strength = 0;
         for (this._host.count = 1; this._host.count <= 10; ++this._host.count)
         {
            this._host.randy = this._host.Rnd(1, 12);
            if (this._host.randy >= 1 && this._host.randy <= 7 && this._host.charStat[char][this._host.randy] >= this._host.charStat[v][this._host.randy] + 5)
            {
               strength = this._host.randy;
            }
            if (this._host.randy == 9 && this._host.charAge[char] >= this._host.charAge[v] + 10)
            {
               strength = 9;
            }
            if (this._host.randy == 10 && this._host.charAge[char] <= this._host.charAge[v] - 10)
            {
               strength = 10;
            }
            if (this._host.randy >= 11 && this._host.charHeight[char] >= this._host.charHeight[v] + 5)
            {
               strength = 11;
            }
         }
         return strength;
      }

      public function FindContractStrength(char:int, v:int):int
      {
         var strength:int = 0;
         strength = 0;
         for (this._host.count = 1; this._host.count <= 100; ++this._host.count)
         {
            this._host.randy = this._host.Rnd(1, 6);
            if (this._host.randy <= 3)
            {
               if (this._host.charClause[char][this._host.randy] > this._host.charClause[v][this._host.randy])
               {
                  strength = this._host.randy;
               }
            }
            if (this._host.randy == 4 && this._host.charContract[char] < this._host.charContract[v])
            {
               strength = 4;
            }
            if (this._host.randy >= 5 && this._host.charSalary[char] > this._host.charSalary[v])
            {
               strength = 5;
            }
         }
         return strength;
      }

      public function TutorialTriggers():void
      {
         this._host.cyc = this._host.matchPlayer;
         if (this._host.matchPlayer == 1)
         {
            this._host.v = 2;
         }
         else
         {
            this._host.v = 1;
         }
         if (this._host.matchPromo == 0 && this._host.matchStartPromo == 0)
         {
            if (this._host.gamTutorial < 99 && this._host.matchPlayer != 1 && this._host.Rnd(0, 100) == 0)
            {
               this._host.TriggerPromo(100);
            }
            if (this._host.gamTutorial == 2 && this._host.pY[this._host.cyc] == this._host.ringGround)
            {
               if (this._host.optEntrances == 0 && this._host.pAnim[this._host.cyc] == 10 && this._host.Rnd(0, 100) == 0)
               {
                  this._host.TriggerPromo(100 + this._host.gamTutorial);
               }
               if (this._host.optEntrances > 0 && this._host.GetDistance(this._host.pX[this._host.cyc], this._host.pZ[this._host.cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]) < 30)
               {
                  this._host.TriggerPromo(100 + this._host.gamTutorial);
               }
            }
            if (this._host.gamTutorial == 3 && this._host.pAnim[this._host.cyc] == 15 && this._host.Rnd(0, 20) == 0)
            {
               this._host.TriggerPromo(100 + this._host.gamTutorial);
            }
            if (this._host.gamTutorial == 4 && this._host.pAnim[this._host.cyc] >= 11 && this._host.pAnim[this._host.cyc] <= 14 && this._host.Rnd(0, 30) == 0)
            {
               this._host.TriggerPromo(100 + this._host.gamTutorial);
            }
            if (this._host.gamTutorial == 5 && this._host.pFoc[this._host.cyc] != this._host.v && this._host.Rnd(0, 50) == 0)
            {
               this._host.TriggerPromo(100 + this._host.gamTutorial);
            }
            if (this._host.gamTutorial >= 10 && this._host.gamTutorial <= 11 && this._host.pAnim[this._host.cyc] == 201)
            {
               this._host.TriggerPromo(100 + this._host.gamTutorial);
            }
            if (this._host.gamTutorial == 14 && this._host.pAnim[this._host.cyc] == 301)
            {
               this._host.TriggerPromo(100 + this._host.gamTutorial);
            }
            if (this._host.gamTutorial == 19)
            {
               if ((this._host.pAnim[this._host.cyc] == 201 || this._host.pAnim[this._host.cyc] == 301) && (this._host.pOldAnim[this._host.cyc] == 414 || this._host.pOldAnim[this._host.cyc] == 452))
               {
                  this._host.TriggerPromo(100 + this._host.gamTutorial);
               }
            }
            if (this._host.gamTutorial == 21 && this._host.pTaunt[this._host.cyc] > 0)
            {
               if (this._host.TauntViable(this._host.cyc) > 0 && this._host.Rnd(0, 50) == 0)
               {
                  this._host.TriggerPromo(100 + this._host.gamTutorial);
               }
            }
            if (this._host.gamTutorial == 23 && this._host.Rnd(0, 50) == 0)
            {
               if (this._host.no_items + this._host.no_weaps > 0)
               {
                  this._host.TriggerPromo(100 + this._host.gamTutorial);
               }
               else
               {
                  this._host.TriggerPromo(127);
               }
            }
            if (this._host.gamTutorial == 24)
            {
               if (this._host.pCarrying[this._host.cyc] > 0 || this._host.pHolding[this._host.cyc] > 0)
               {
                  if (this._host.GetDistance(this._host.pX[this._host.cyc], this._host.pZ[this._host.cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]) < 30 && this._host.pGround[this._host.cyc] == this._host.pGround[this._host.v])
                  {
                     this._host.TriggerPromo(100 + this._host.gamTutorial);
                  }
               }
            }
            if (this._host.gamTutorial == 25)
            {
               if (this._host.pPlatform[this._host.cyc] > 100 && this._host.pPlatform[this._host.cyc] < 1000 && this._host.pPlatform[this._host.v] == this._host.pPlatform[this._host.cyc])
               {
                  this._host.TriggerPromo(100 + this._host.gamTutorial);
               }
            }
         }
      }

      public function TutorialPromos():void
      {
         if (this._host.matchPromo == 101 && this._host.optEntrances > 0)
         {
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Welcome to the Wrestling Revolution! Didn\'t you";
               this._host.promoLineB = "know that you have control over your own entrance?";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "Simply use the CURSORS to move in any direction";
               if (this._host.optGamepad > 0)
               {
                  this._host.promoLineA = "Simply use the D-PAD or LEFT STICK to move in any direction";
               }
               this._host.promoLineB = "and see if you can join me over here in the ring.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -12);
               this._host.promoLineA = "Keep walking against any obstacles to climb over them";
               this._host.promoLineB = "- including the ring itself once you get down here!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.stringer = "the CLOCK";
               if (this._host.optDevice <= 1)
               {
                  this._host.stringer = "the [P] key";
               }
               if (this._host.optGamepad > 0)
               {
                  if (this._host.padType[1] == 0 && this._host.optDevice == 5)
                  {
                     this._host.stringer = "the HOME button";
                  }
                  else
                  {
                     this._host.stringer = "the START button";
                  }
               }
               this._host.promoLineA = "If you want a better view, you can change the";
               this._host.promoLineB = "camera angle by hitting " + this._host.stringer + " to pause.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -38);
               this._host.promoLineA = "Or if you feel this is all a mistake, you can";
               this._host.promoLineB = "also take that opportunity to QUIT at any time!";
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 101 && this._host.optEntrances == 0)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Welcome to the Wrestling Revolution! This is wrestling as";
               this._host.promoLineB = "you\'ve never seen it before, so let me talk you through it.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "You have to learn to WALK before you can run! To do that,";
               this._host.promoLineB = "simply use the CURSORS to move in any direction.";
               if (this._host.optGamepad > 0)
               {
                  this._host.promoLineB = "simply use the D-PAD or LEFT STICK to move in any direction.";
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -12);
               this._host.promoLineA = "Why don\'t you take a few steps and see how it feels? Keep";
               this._host.promoLineB = "walking against the sides of the ring to climb in or out.";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "If you want a better view, you can change the";
               this._host.promoLineB = "camera angle by hitting the clock to PAUSE.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -38);
               this._host.promoLineA = "Or if you feel this is all a mistake, you can";
               this._host.promoLineB = "also take that opportunity to QUIT at any time!";
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 102)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "OK, we\'ve established that you can walk - which";
               this._host.promoLineB = "already makes you better than most wrestlers!";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               if (this._host.promoTim > 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.TriggerTaunt(this._host.promoActor[2], -4);
                  this._host.promoReact = this._host.promoPage;
               }
               if (this._host.optControl == 1)
               {
                  this._host.stringer = "(R) button";
                  if (this._host.optDevice <= 1)
                  {
                     this._host.stringer = "[Z] key";
                  }
                  if (this._host.optGamepad > 0)
                  {
                     this._host.stringer = "(A) button";
                     if (this._host.padType[1] == 0 && this._host.optDevice == 5)
                     {
                        this._host.stringer = "(O) button";
                     }
                     if (this._host.padType[1] == 2)
                     {
                        this._host.stringer = "(X) button";
                     }
                  }
                  this._host.promoLineA = "Now let\'s pick up the pace. You can RUN by holding the";
                  this._host.promoLineB = this._host.stringer + " while you move - or on its own to charge ahead.";
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "You may find that a run-up also helps you get";
               this._host.promoLineB = "to and from the ring quicker by rolling!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -38);
               this._host.promoLineA = "But since we\'re inside the ring, why don\'t you try";
               this._host.promoLineB = "running against the ROPES for added momentum?";
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 103)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Good, you\'re starting to look like a real athlete now! But";
               this._host.promoLineB = "there\'s something else you can do to stay light on your feet.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               if (this._host.promoTim > 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.pDashState[this._host.promoFoc] = this._host.Rnd(-1000, -1360);
                  this._host.pDashTim[this._host.promoFoc] = 5;
                  this._host.promoReact = this._host.promoPage;
               }
               this._host.promoLineA = "If you DOUBLE-TAP in any one direction you\'ll";
               this._host.promoLineB = "quickly dart that way instead of moving slowly.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "It\'s great for avoiding your opponent\'s attacks,";
               this._host.promoLineB = "so why don\'t you see if you can do it?";
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 104)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -23);
               this._host.promoLineA = "Good, but I noticed you kept looking at ME";
               this._host.promoLineB = "when you did that! You need to learn to focus.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "If you press the little EYE button, you can change";
               if (this._host.optDevice <= 1)
               {
                  this._host.promoLineA = "If you press the SHIFT or CTRL keys, you can change";
               }
               if (this._host.optGamepad > 0)
               {
                  this._host.promoLineA = "If you press the SHOULDER buttons, you can change";
               }
               this._host.promoLineB = "the focus of your attacks to anybody or nobody.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               if (this._host.optGamepad > 0)
               {
                  this._host.promoLineA = "You can even change which character you control if";
                  this._host.promoLineB = "you press either SHOULDER TRIGGER to cycle through!";
               }
               else if (this._host.optDevice <= 1)
               {
                  this._host.promoLineA = "You can even change which character you";
                  this._host.promoLineB = "control if you press the TAB key!";
               }
               else
               {
                  this._host.promoLineA = "You can even change which character you control";
                  this._host.promoLineB = "if you tap the HEALTH METER in the corner!";
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -38);
               this._host.promoLineA = "As flattered as I am by your attention, why";
               this._host.promoLineB = "don\'t you take your eyes off me for a moment?";
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 100)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -23);
               this._host.promoLineA = "Hey, give me back control over my own body!";
               this._host.promoLineB = "You can\'t teach YOURSELF how to wrestle.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -38);
               if (this._host.optDevice <= 1)
               {
                  if (this._host.optGamepad > 0)
                  {
                     this._host.promoLineA = "Press that SHOULDER TRIGGER again";
                     this._host.promoLineB = "until everything is back the way it was.";
                  }
                  else
                  {
                     this._host.promoLineA = "Press that TAB key again until";
                     this._host.promoLineB = "everything is back the way it was.";
                  }
               }
               else
               {
                  this._host.promoLineA = "Press that HEALTH METER in the corner again";
                  this._host.promoLineB = "until everything is back the way it was before.";
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 105)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -23);
               if (this._host.promoTim > 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.TriggerTaunt(this._host.promoFoc, -2);
                  this._host.promoReact = this._host.promoPage;
               }
               this._host.promoLineA = "Alright, now look at me again because I\'m";
               this._host.promoLineB = "going to teach you how to HIT your target!";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               if (this._host.promoTim > 25 && this._host.promoReact < this._host.promoPage && this._host.pAnim[this._host.promoFoc] <= 10)
               {
                  this._host.ChangeAnim(this._host.promoFoc, 1009);
                  this._host.promoReact = this._host.promoPage;
               }
               this._host.stringer = "(A) button";
               if (this._host.optDevice <= 1)
               {
                  this._host.stringer = "[A] key";
               }
               if (this._host.optGamepad > 0)
               {
                  this._host.stringer = "(X) button";
                  if (this._host.padType[1] == 0 && this._host.optDevice == 5)
                  {
                     this._host.stringer = "(U) button";
                  }
                  if (this._host.padType[1] == 2)
                  {
                     this._host.stringer = "SQUARE button";
                  }
               }
               this._host.promoLineA = "Simply HOLD and then RELEASE the " + this._host.stringer;
               this._host.promoLineB = "to fire off a shot at the right moment.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, this._host.animID[1] + 32);
               this._host.promoLineA = "If you take the time to aim properly, you\'ll find";
               this._host.promoLineB = "your attacks are stronger as well as more accurate!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               if (this._host.promoTim > 25 && this._host.promoReact < this._host.promoPage && this._host.pAnim[this._host.promoFoc] <= 10)
               {
                  this._host.ChangeAnim(this._host.promoFoc, 1035);
                  this._host.promoReact = this._host.promoPage;
               }
               this._host.promoLineA = "Add a DIRECTION to aim high for the head, whereas";
               this._host.promoLineB = "remaining STILL will aim lower at the body.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -23);
               this._host.promoLineA = "Why don\'t you try throwing a few shots at me?";
               this._host.promoLineB = "Don\'t worry - I won\'t hit you back... yet!";
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 106)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -9);
               this._host.promoLineA = "Alright, that\'s enough! I think we get the idea.";
               this._host.promoLineB = "Save your best for an opponent that fights back!";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               if (this._host.promoTim > 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.TriggerTaunt(this._host.promoFoc, -2);
                  this._host.promoReact = this._host.promoPage;
               }
               this._host.promoLineA = "Those jabs will help you take control of a situation,";
               this._host.promoLineB = "but you need to hit harder to really do some damage.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               if (this._host.promoTim > 25 && this._host.promoReact < this._host.promoPage && this._host.pAnim[this._host.promoFoc] <= 10)
               {
                  this._host.ChangeAnim(this._host.promoFoc, 1101);
                  this._host.promoReact = this._host.promoPage;
               }
               this._host.promoLineA = "If you press the RUN and ATTACK commands at the same time,";
               this._host.promoLineB = "you can launch a big attack that\'s TWICE as powerful!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               if (this._host.promoTim > 25 && this._host.promoReact < this._host.promoPage && this._host.pAnim[this._host.promoFoc] <= 10)
               {
                  this._host.ChangeAnim(this._host.promoFoc, 1102);
                  this._host.promoReact = this._host.promoPage;
               }
               this._host.promoLineA = "Or if you simply try any attack with a decent RUN UP, that";
               this._host.promoLineB = "will also result in a powerful attack - with added momentum!";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -23);
               this._host.promoLineA = "Since you think you\'re so tough, why don\'t you see if";
               this._host.promoLineB = "you can catch me with one of those more powerful shots?";
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 107)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Since you\'re so keen to put me on my ass, why don\'t we";
               this._host.promoLineB = "learn some things you can do while I\'m down there?";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "As with standing attacks, simply HOLD and RELEASE";
               this._host.promoLineB = "the attack command to kick an opponent while they\'re down!";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "And again, press RUN and ATTACK at the same time to turn";
               this._host.promoLineB = "a quick stomp into a BIG crush that does even more damage!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Like any other move, doing it with a RUN UP";
               this._host.promoLineB = "will also result in an attack with added momentum.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "The next time you knock me down, it\'ll be worth it";
               this._host.promoLineB = "if I see you using some of these new ground attacks?";
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 108)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Very brutal! The only way that could hurt more is if you";
               this._host.promoLineB = "jumped on me from a great height - so let\'s move on to that.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -15);
               this._host.promoLineA = "You can climb onto any of the turnbuckles or aprons - or even";
               this._host.promoLineB = "furniture such as tables - by repeatedly walking against them.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "Once you\'re up there, simply HOLD and RELEASE the attack";
               this._host.promoLineB = "command to fly off in the direction of your chosen target.";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -38);
               this._host.promoLineA = "Or if you\'re agile enough, you can improvise by";
               this._host.promoLineB = "running and jumping against the ropes as a springboard!";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "Be careful though - they\'re called \'high risk\' manoeuvres for a";
               this._host.promoLineB = "reason! Failing to hit your target will do more harm than good.";
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "I suppose you need to find out for yourself, so climb onto";
               this._host.promoLineB = "the nearest platform you can find and fly towards me.";
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 109)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Nice aim! Landing flying attacks is a pretty advanced skill,";
               this._host.promoLineB = "so you\'re sure to impress a lot of people with that.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "Now it\'s time to move on to the single most important";
               this._host.promoLineB = "aspect of wrestling - locking up with your opponent.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, this._host.animID[7] + 68);
               this._host.stringer = "(G) button";
               if (this._host.optDevice <= 1)
               {
                  this._host.stringer = "[S] key";
               }
               if (this._host.optGamepad > 0)
               {
                  if (this._host.padType[1] == 2)
                  {
                     this._host.stringer = "TRIANGLE button";
                  }
                  else
                  {
                     this._host.stringer = "(Y) button";
                  }
               }
               this._host.promoLineA = "Once you get close to your opponent, simply HOLD";
               this._host.promoLineB = "and RELEASE the " + this._host.stringer + " to attempt to grab them.";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -23);
               this._host.promoLineA = "Why don\'t you come over here and try to catch me?";
               this._host.promoLineB = "Don\'t worry - I won\'t resist your advances... yet!";
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 110)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Good grip! I\'m caught in your trap now and you have";
               this._host.promoLineB = "a short amount of time to dictate what happens next.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "If you attempt to move, you\'ll notice that you drag me around";
               this._host.promoLineB = "with you. But of course, we can\'t dance like this forever!";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "You can release your hold at any time by pressing";
               this._host.promoLineB = "the GRAPPLE command again without a direction.";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Or pressing GRAPPLE with a direction would";
               this._host.promoLineB = "send your opponent running that way.";
               this._host.cyc = this._host.promoActor[1];
               this._host.v = this._host.promoActor[2];
               if (this._host.pGrappling[this._host.cyc] == this._host.v)
               {
                  this._host.ExecuteMove(this._host.v, this._host.cyc, 210, 0);
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -23);
               this._host.promoLineA = "But I can see that\'s not what you came to learn,";
               this._host.promoLineB = "so grab me again and we\'ll get to the good stuff!";
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 111)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "OK, you got me again. But now you want to know how";
               this._host.promoLineB = "to hit a few moves, right? Then listen carefully...";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               if (this._host.optDevice >= 2 || this._host.optGamepad > 0)
               {
                  this._host.stringer = "BUTTON";
               }
               else
               {
                  this._host.stringer = "KEY";
               }
               this._host.promoLineA = "Every wrestler has 12 basic moves that can be triggered";
               this._host.promoLineB = "based on which " + this._host.stringer + " is pressed and which DIRECTION is held.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "You could use either the ATTACK, RUN, or PICK-UP commands";
               this._host.promoLineB = "with either UP, DOWN, to the SIDE, or NO direction.";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -12);
               this._host.promoLineA = "You\'ll find that the direction is quite relevant - such as using";
               this._host.promoLineB = "UP to launch a \'Suplex\' whereas DOWN delivers a \'Piledriver\'.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Furthermore, you can usually continue to DIRECT a move in";
               this._host.promoLineB = "mid-air - which is great for sending somebody over the top!";
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "Some moves may also stall halfway, which means it\'s up to";
               this._host.promoLineB = "you when you press the command again to follow through.";
            }
            if (this._host.promoPage == 7 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -23);
               this._host.promoLineA = "Have fun exploring every possibility and let\'s";
               this._host.promoLineB = "see what kind of moves you can hit on me!";
            }
            if (this._host.promoPage > 7 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 112)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Impressive! It\'s been a long time since anybody";
               this._host.promoLineB = "managed to execute that move properly on me!";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Of course, the most powerful move of them all is your";
               this._host.promoLineB = "unique finisher that you only hit when the time is right.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -6);
               this._host.promoLineA = "Every positive step in a match builds up your momentum,";
               this._host.promoLineB = "and once the adrenaline kicks in you become unstoppable!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "In that state, ANY move you trigger will be your finisher";
               this._host.promoLineB = "- which is especially powerful and cannot be countered.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               if (this._host.optDevice >= 2 || this._host.optGamepad > 0)
               {
                  this._host.stringer = "pressing the TAUNT command";
               }
               else
               {
                  this._host.stringer = "hitting the SPACE BAR";
               }
               this._host.promoLineA = "But if you can\'t wait, you could always attempt a";
               this._host.promoLineB = "\'premature\' finisher by " + this._host.stringer + ".";
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "But without that adrenaline, it will be difficult to";
               this._host.promoLineB = "pull off - and even if you succeed it will exhaust you!";
            }
            if (this._host.promoPage == 7 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -23);
               this._host.promoLineA = "In any case, let\'s see if you can hit your finisher";
               this._host.promoLineB = "on me one way or the other. It must be worth seeing!";
            }
            if (this._host.promoPage > 7 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 113)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Wow, I can honestly say I\'ve never seen that one before!";
               this._host.promoLineB = "It\'s good to have some moves that are unique to you.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -61);
               this._host.promoLineA = "Everything we\'ve talked about so far is at the front,";
               this._host.promoLineB = "but there are yet more grappling possibilities from behind!";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.stringer = "EYE button";
               if (this._host.optDevice <= 1)
               {
                  this._host.stringer = "SHIFT or CTRL keys";
               }
               if (this._host.optGamepad > 0)
               {
                  this._host.stringer = "SHOULDER buttons";
               }
               this._host.promoLineA = "You can either grab somebody from behind directly or";
               this._host.promoLineB = "put yourself there by pressing the " + this._host.stringer + ".";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "You can either press it on its own to turn them on";
               this._host.promoLineB = "the spot or add a direction to nip behind them.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -23);
               this._host.promoLineA = "Just think of it as changing your \'view\' of your opponent!";
               this._host.promoLineB = "Come and see if you can catch me in that position...";
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 114)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "OK, you\'ve got me from behind this time - but";
               this._host.promoLineB = "there aren\'t quite so many options back there.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "You just need to choose the ATTACK, RUN, or PICK-UP option.";
               this._host.promoLineB = "Or you could always try your finisher from behind, I suppose!";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "The only thing a direction is good for is the whip from";
               this._host.promoLineB = "behind, which you can still do with the GRAPPLE command.";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Of course, you could also switch things back to";
               this._host.promoLineB = "the front by using the FOCUS command again.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "But don\'t taunt your prey for too long because";
               this._host.promoLineB = "they could switch things up on YOU at any moment!";
               this._host.cyc = this._host.promoActor[1];
               this._host.v = this._host.promoActor[2];
               if (this._host.pGrappling[this._host.cyc] == this._host.v && this._host.pAnim[this._host.cyc] == 301)
               {
                  this._host.ExecuteMove(this._host.v, this._host.cyc, 304, 0);
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "Grab me from behind again and see if you";
               this._host.promoLineB = "can hit one of those moves this time...";
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 115)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Good, you\'re getting dangerous from all angles now!";
               this._host.promoLineB = "But let\'s look at even more move possibilities...";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -38);
               this._host.promoLineA = "If you grab an opponent while they\'re RUNNING";
               this._host.promoLineB = "you\'ll quickly execute a move with added momentum.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -37);
               this._host.promoLineA = "Alternatively, you could execute a whole other move";
               this._host.promoLineB = "by reaching out while YOU are running at THEM!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -61);
               this._host.promoLineA = "And if you hold the GRAPPLE command while you do that,";
               this._host.promoLineB = "you could end up behind them again as we just discussed.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -37);
               this._host.promoLineA = "Why don\'t you add a little more momentum to";
               this._host.promoLineB = "your moves and see what you can hit on me?";
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 116)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Yep, I can confirm that the added momentum";
               this._host.promoLineB = "does indeed increase the pain! That one hurt.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "The only way to get more momentum than that would";
               this._host.promoLineB = "be to do it while FLYING - so let\'s try that!";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "If you press GRAPPLE instead of ATTACK while";
               this._host.promoLineB = "you\'re up high, you\'ll launch a flying move attempt!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -38);
               this._host.promoLineA = "That even goes for springboard attacks if you";
               this._host.promoLineB = "press GRAPPLE when you\'re next to the ropes.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "But be careful - your victim is just as likely to have";
               this._host.promoLineB = "an answer for YOU if come down at them from a height!";
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -23);
               this._host.promoLineA = "There\'s only one way to find out, so go up top";
               this._host.promoLineB = "and see if you can hit a flying grapple on me...";
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 117)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Wow, that was one of the most incredible moves";
               this._host.promoLineB = "I\'ve ever seen! One of the most painful too.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "The only way a move could hurt more than that is";
               this._host.promoLineB = "if the OPPONENT was as high as you were just now!";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -38);
               this._host.promoLineA = "You can perform moves from the tope rope if you";
               this._host.promoLineB = "put your opponent in the CORNER and grab them there.";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "Your main corner move may not always go high, but";
               this._host.promoLineB = "you can hoist them up by holding TOWARDS the corner.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Or you could hold AWAY from the corner to forget any";
               this._host.promoLineB = "such move and whip them from one side to the other!";
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -23);
               this._host.promoLineA = "Why don\'t you try putting me in the corner";
               this._host.promoLineB = "and see what kind of things you can do?";
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 118)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Well done! Moves from that height are so lethal that";
               this._host.promoLineB = "they hurt YOU almost as much as your opponent!";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -12);
               this._host.promoLineA = "Now I should probably tell you something about";
               this._host.promoLineB = "what happens when you grab somebody on the ground.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "As with grapples from the rear, you only have 3";
               this._host.promoLineB = "basic options with either ATTACK, RUN, or PICK-UP.";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Or you could use GRAPPLE to either let them go";
               this._host.promoLineB = "or drag them up to their feet with a direction.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -12);
               this._host.promoLineA = "Inversely, you could break a standing grapple down";
               this._host.promoLineB = "to the ground by pressing the FOCUS command and DOWN.";
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -23);
               this._host.promoLineA = "Before we move on, let\'s see if you can at least";
               this._host.promoLineB = "put me down and then drag me back up to my feet?";
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 119)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Very smooth! It\'s important to be able to take control";
               this._host.promoLineB = "of the fight and have your opponent where you want them.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "Now let\'s talk about the holds you could";
               this._host.promoLineB = "have applied to me while I was down there.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "As I said, you have 3 different options at the head or legs";
               this._host.promoLineB = "depending on whether you press ATTACK, RUN, or PICK-UP.";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "Most ground moves tend to be submission holds that";
               this._host.promoLineB = "gradually hurt your opponent over a longer period of time.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "And if you lock them in tightly, you might even";
               this._host.promoLineB = "score a victory when they can\'t take it anymore!";
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "To increase the chances of that, you can sway in any";
               this._host.promoLineB = "direction to either yank on their limbs or loosen off.";
            }
            if (this._host.promoPage == 7 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Synching back may do more damage, but it\'s also more";
               this._host.promoLineB = "likely to fail so you have to loosen off now and again!";
            }
            if (this._host.promoPage == 8 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "The direction of your hold versus their resistance may";
               this._host.promoLineB = "also help to stop them crawling to the ropes to escape.";
            }
            if (this._host.promoPage == 9 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -23);
               this._host.promoLineA = "Get a feel for it by applying a hold on me now.";
               this._host.promoLineB = "Let\'s see if you can make me tap out!";
            }
            if (this._host.promoPage > 9 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 120)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Alright, that\'s enough! When you make someone tap out, it";
               this._host.promoLineB = "still does a lot of damage even if you don\'t win that way.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "OK, I want to tell you some other things about how";
               this._host.promoLineB = "a wrestler should conduct himself in the ring.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -27);
               this._host.promoLineA = "Taunting your opponent and playing up to the crowd";
               this._host.promoLineB = "can help you to win the psychological battle!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               if (this._host.optDevice >= 2)
               {
                  this._host.stringer = "button (T)";
               }
               else
               {
                  this._host.stringer = "SPACE BAR";
               }
               this._host.promoLineA = "You can do this at any time by pressing " + this._host.stringer;
               this._host.promoLineB = "when there\'s nothing more important to do.";
               if (this._host.optGamepad > 0)
               {
                  this._host.promoLineA = "You can do this at any time by moving the RIGHT";
                  this._host.promoLineB = "STICK when there\'s nothing more important to do.";
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Why don\'t you give it a try and show us";
               this._host.promoLineB = "a little bit more of your personality?";
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 121)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "That seems suitably obnoxious! But perhaps we";
               this._host.promoLineB = "should give you something to celebrate first.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "That same taunting command can be used to PIN";
               this._host.promoLineB = "if you\'re close enough to a grounded opponent.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "You may also come across plenty of moves that can be";
               this._host.promoLineB = "turned into pins if you keep pressing the PIN command!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "Here, I\'ll lie down for you if you want to";
               this._host.promoLineB = "come and see how long you can pin me for?";
               if (this._host.CollapseViable(this._host.promoFoc))
               {
                  this._host.pHP[this._host.promoFoc] = 0;
                  this._host.pDT[this._host.promoFoc] = 500;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 122)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Very good! You almost had me there. If you can";
               this._host.promoLineB = "pin someone for a 3 count then you score a fall.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Sometimes you may even be the one doing the counting!";
               this._host.promoLineB = "If you\'re the referee, just use the exact same command.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "Whenever a referee uses the TAUNT command,";
               this._host.promoLineB = "he will turn his attention to any urgent duties.";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "I\'m afraid we can\'t try that when it\'s just the two of us,";
               this._host.promoLineB = "but maybe you\'ll be called up as a guest referee some time!";
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 123)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "OK, the last thing I need to teach you is how";
               this._host.promoLineB = "to interact with the various items in the arena.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.stringer = "The (P) button is for PICK-UP";
               if (this._host.optDevice <= 1)
               {
                  this._host.stringer = "[X] is your dedicated PICK-UP key";
               }
               if (this._host.optGamepad > 0)
               {
                  this._host.stringer = "The (B) button is for PICK-UP";
                  if (this._host.padType[1] == 0 && this._host.optDevice == 5)
                  {
                     this._host.stringer = "The (A) button is for PICK-UP";
                  }
                  if (this._host.padType[1] == 2)
                  {
                     this._host.stringer = "The (O) button is for PICK-UP";
                  }
               }
               this._host.promoLineA = this._host.stringer + ", which you can use to take";
               this._host.promoLineB = "hold of the closest item to you - whether big or small.";
               if (this._host.promoTim == 25 && (this._host.pAnim[this._host.promoFoc] == 0 || this._host.pAnim[this._host.promoFoc] == 10))
               {
                  this._host.ChangeAnim(this._host.promoFoc, 140);
                  this._host.pPickUp[this._host.promoFoc] = 0;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, this._host.animID[9] + 45);
               this._host.promoLineA = "If you get your priorities right, it\'s even possible to";
               this._host.promoLineB = "carry a small weapon AND a larger item at the same time!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, this._host.animID[9] + 45);
               this._host.promoLineA = "If you don\'t want a piece of furniture to turn as you move";
               this._host.promoLineB = "it, you could always hold the RUN command to keep it level.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -38);
               this._host.promoLineA = "Why don\'t you go away and bring me something";
               this._host.promoLineB = "back so that I know you\'ve got the hang of it?";
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 124)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "That\'s a nice find! But of course, you\'re";
               this._host.promoLineB = "a wrestler and not a removal man.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "When you want to drop an item, all you have";
               this._host.promoLineB = "to do is press the PICK-UP command again.";
               if (this._host.promoTim == 50 && (this._host.pAnim[this._host.promoFoc] == 0 || this._host.pAnim[this._host.promoFoc] == 10))
               {
                  this._host.ChangeAnim(this._host.promoFoc, 152);
                  this._host.pPickUp[this._host.promoFoc] = 0;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "If you place one piece of furniture over another, you";
               this._host.promoLineB = "should find that you can STACK them as high as you want!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "This is quite significant because you can climb onto any";
               this._host.promoLineB = "furniture by walking against it like any other platform.";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -23);
               this._host.promoLineA = "In fact, you can do anything you would normally do on top";
               this._host.promoLineB = "of a table - so why don\'t you drag me onto one with you?";
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 125)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Hmmm, I\'m not sure I thought this through!";
               this._host.promoLineB = "It\'s a bit scary now that we\'re up here.";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "But theoretically you could execute any move you want";
               this._host.promoLineB = "up here and score some bonus damage through the table.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Maybe the table will break and maybe it won\'t. Or maybe";
               this._host.promoLineB = "I\'ll fly off the side before we get a chance to find out!";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "In any case, let\'s see if you can smash me through";
               this._host.promoLineB = "a table? Hopefully it\'s not as painful as it looks!";
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 126)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Well the bad news is that it DOES hurt, but the";
               this._host.promoLineB = "good news is that it\'s worth it because it\'s so cool!";
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -23);
               this._host.promoLineA = "Alright, while I\'m feeling hardcore perhaps I";
               this._host.promoLineB = "should let you hit me with a few weapon shots too.";
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Whenever you\'re holding a weapon in your hand, most of";
               this._host.promoLineB = "your attacks will change to make the best use of it.";
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "If you can keep hold of them, you can even use weapons";
               this._host.promoLineB = "in moves or for extra leverage in submission holds!";
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               if (this._host.promoTim == 50 && (this._host.pAnim[this._host.promoFoc] == 0 || this._host.pAnim[this._host.promoFoc] == 10))
               {
                  this._host.ChangeAnim(this._host.promoFoc, 153);
               }
               this._host.promoLineA = "Or if you don\'t want to keep hold of a weapon, you";
               this._host.promoLineB = "can THROW it by holding a direction when you drop it!";
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, -38);
               this._host.promoLineA = "Why don\'t you just go and grab a weapon and";
               this._host.promoLineB = "see what kind of damage you can do with it?";
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.gamTutorial += 1;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 127)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Alright, I think that concludes our training session...";
               this._host.promoLineB = "Not least because I can\'t even stand up straight anymore!";
               this._host.pHP[this._host.promoFoc] = 0;
               this._host.pDT[this._host.promoFoc] = 100;
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -38);
               this._host.promoLineA = "Congratulations, kid - you\'re going to be a great wrestler. Now";
               this._host.promoLineB = "PLEASE leave me alone and step into the ring with somebody else!";
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.gamTutorial = 99;
               this._host.matchState = -1;
               this._host.gotim = 0;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 190)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "OK, this is the real deal now. I\'m going to";
               this._host.promoLineB = "be coming at you with everything I have.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -1, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I took a lot of abuse at your hands, and I\'m looking";
               this._host.promoLineB = "forward to dishing some out on YOU for a change!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -1, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "But if you remember everything I taught you,";
               this._host.promoLineB = "you should be able to give me a decent contest...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -1, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 191)
         {
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Hey, I\'m proud of how far you\'ve come, kid.";
               this._host.promoLineB = "You showed me a lot of great stuff in that match.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -1, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "I\'m happy to have been involved in your training";
               this._host.promoLineB = "and I hope you go on to become a great wrestler.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -1, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
      }

      public function TrainingScripts():void
      {
         if (this._host.matchPromo == 1 && this._host.charHealth[this._host.editChar] >= 25)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = 2;
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charHealth[this._host.editChar] > 75)
               {
                  this._host.MakeSpeech(2, 1, 3, 0);
                  this._host.promoLineA = "You\'re in good shape so we can go nuts today,";
                  this._host.promoLineB = this._host.charName[this._host.editChar] + "! What would you like to start with?";
               }
               if (this._host.charHealth[this._host.editChar] >= 50 && this._host.charHealth[this._host.editChar] <= 75)
               {
                  this._host.MakeSpeech(2, 1, 2, 0);
                  this._host.promoLineA = "I suppose you could fit in some light training,";
                  this._host.promoLineB = this._host.charName[this._host.editChar] + ". What would you like to work on?";
               }
               if (this._host.charHealth[this._host.editChar] < 50)
               {
                  this._host.MakeSpeech(2, 1, 1, 0);
                  this._host.promoLineA = "You don\'t have much energy to spare for a workout,";
                  this._host.promoLineB = this._host.charName[this._host.editChar] + "! What are you hoping to achieve?";
               }
               if (this._host.charPeaked[this._host.editChar] > 0)
               {
                  this._host.MakeSpeech(2, 1, 1, 0);
                  this._host.promoLineA = "At " + this._host.CareerAge(this._host.editChar) + " years old, you\'re too old for this!";
                  this._host.promoLineB = "What are you hoping to achieve, " + this._host.charName[this._host.editChar] + "?";
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.screenPage = 1;
            }
         }
         if (this._host.matchPromo == 1 && this._host.charHealth[this._host.editChar] < 25)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = 2;
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(2, 1, 1, 0);
               this._host.promoLineA = "You\'re in no condition to train today,";
               this._host.promoLineB = this._host.charName[this._host.editChar] + "! Take it easy until next week...";
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.go = -1;
            }
         }
         if (this._host.matchPromo >= 12 && this._host.matchPromo <= 16)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = 2;
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.charStat[this._host.editChar][this._host.matchPromo - 10] > this._host.trainOldStat)
               {
                  this._host.MakeSpeech(2, 1, 3, 0);
                  this._host.promoLineA = "Well done, " + this._host.charName[this._host.editChar] + "! You managed to";
                  this._host.promoLineB = "increase your " + this._host.textStat[this._host.matchPromo - 10] + " to " + this._host.charStat[this._host.editChar][this._host.matchPromo - 10] + "%.";
               }
               else if (this._host.trainProgress >= 1125)
               {
                  this._host.MakeSpeech(2, 1, 2, 0);
                  this._host.promoLineA = "Good effort, " + this._host.charName[this._host.editChar] + ", but I\'m afraid it";
                  this._host.promoLineB = "hasn\'t had much of an effect on your " + this._host.textStat[this._host.matchPromo - 10] + ".";
               }
               else
               {
                  this._host.MakeSpeech(2, 1, 1, 0);
                  this._host.promoLineA = "That was pathetic, " + this._host.charName[this._host.editChar] + "! You\'ll";
                  this._host.promoLineB = "never improve your " + this._host.textStat[this._host.matchPromo - 10] + " that way.";
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               if (this._host.pAnim[1] != 0)
               {
                  this._host.ChangeAnim(1, 0);
               }
               if (this._host.charHealth[this._host.editChar] >= 25)
               {
                  if (this._host.gamMode == 1 && this._host.gamSchedule[this._host.gamDate] > 0 && this._host.gamSchedule[this._host.gamDate] < 10)
                  {
                     this._host.MakeSpeech(2, 1, 2, 0);
                     this._host.promoLineA = "Remember you\'ve still got a match today!";
                     this._host.promoLineB = "We should probably wrap this up...";
                  }
                  else
                  {
                     this._host.MakeSpeech(2, 1, 3, 0);
                     this._host.promoLineA = "You don\'t have anything else to do today,";
                     this._host.promoLineB = "so we can keep going if you want?";
                  }
                  if (this._host.gamMode == 2)
                  {
                     if (this._host.charWorked[this._host.editChar] == 0 && this._host.gamSchedule[this._host.gamDate] > 0 && this._host.gamSchedule[this._host.gamDate] != 4 && this._host.CountSegments() < this._host.no_segments - 1)
                     {
                        this._host.MakeSpeech(2, 1, 2, 0);
                        this._host.promoLineA = "You may still have to perform tonight,";
                        this._host.promoLineB = "so we should probably wrap this up!";
                     }
                     if (this._host.charHealth[this._host.editChar] < 50 && this._host.gamSchedule[this._host.gamDate + 1] > 0)
                     {
                        this._host.MakeSpeech(2, 1, 1, 0);
                        this._host.promoLineA = "You need to save your energy for next";
                        this._host.promoLineB = "week, so we should probably wrap this up!";
                     }
                  }
               }
               else
               {
                  this._host.MakeSpeech(2, 1, 1, 0);
                  this._host.promoLineA = "Alright, that\'s enough for one day!";
                  this._host.promoLineB = "We can pick this up next week...";
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               if (this._host.charHealth[this._host.editChar] >= 25)
               {
                  this._host.screenPage = 1;
               }
               else
               {
                  this._host.go = 1;
               }
            }
         }
      }

      public function TrainingEffects(char:int):void
      {
         this._host.charHealth[char] -= 25;
         if (this._host.charHealth[char] < 0)
         {
            this._host.charHealth[char] = 0;
         }
         if (this._host.charHealth[char] < 25)
         {
            this._host.pHealth[1] = 0;
         }
         if (this._host.charPeaked[char] == 0)
         {
            if (this._host.trainProgress >= 1125)
            {
               this._host.charStat[char][this._host.screenPage] += this._host.Rnd(0, 1);
            }
            if (this._host.trainProgress >= 2250)
            {
               this._host.charStat[char][this._host.screenPage] += this._host.Rnd(0, 2);
            }
            if (this._host.trainProgress >= 3375)
            {
               this._host.charStat[char][this._host.screenPage] += this._host.Rnd(0, 3);
            }
         }
         if (this._host.charStat[char][this._host.screenPage] > this._host.trainOldStat)
         {
            this._host.TrainingSideEffects(char, this._host.screenPage);
            this._host.charStat[char][7] += this._host.Rnd(0, 1);
            this._host.charStat[char][8] += this._host.Rnd(-1, 1);
         }
         else
         {
            this._host.charStat[char][7] -= this._host.Rnd(0, 1);
            this._host.charStat[char][8] -= this._host.Rnd(0, 1);
         }
         this._host.CheckStatLimits(char);
      }

      public function TrainingSideEffects(char:int, stat:int):void
      {
         if (stat == 2)
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.charStat[char][4] -= this._host.Rnd(0, 1);
            }
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.charStat[char][5] -= this._host.Rnd(0, 1);
            }
         }
         if (stat == 3)
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.charStat[char][2] -= this._host.Rnd(0, 1);
            }
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.charStat[char][6] -= this._host.Rnd(0, 1);
            }
         }
         if (stat == 4)
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.charStat[char][2] -= this._host.Rnd(0, 1);
            }
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.charStat[char][6] -= this._host.Rnd(0, 1);
            }
         }
         if (stat == 5)
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.charStat[char][2] -= this._host.Rnd(0, 1);
            }
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.charStat[char][8] -= this._host.Rnd(0, 1);
            }
         }
         if (stat == 6)
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.charStat[char][3] -= this._host.Rnd(0, 1);
            }
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.charStat[char][4] -= this._host.Rnd(0, 1);
            }
         }
      }

      public function SpontaneousPromos():void
      {
         var f:int = 0;
         if (this._host.matchPromo == 301)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "Since the referee has obviously lost control";
               this._host.promoLineB = "of this match, allow me to restore order!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 302)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.promoChar[1]] + ", that decision";
               this._host.promoLineB = "was bogus and you know it!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -12);
               this._host.promoLineA = "If you had any guts, you would agree to restart";
               this._host.promoLineB = "this match and prove that you can beat me properly!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 2)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Alright, restart the match!";
            this._host.optionB = "No, the match is over.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "I guess you\'re not the coward I thought you were.";
               this._host.promoLineB = "But we both know the result will be different this time...";
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1 && this._host.negVerdict > 0)
            {
               this._host.RestartMatch();
               this._host.matchPromo = 0;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I should have known you\'d be too much of a coward!";
               this._host.promoLineB = "You can\'t run forever. I\'ll get justice one day...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1 && this._host.negVerdict < 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 303)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.promoChar[1]] + ", I may have won this match but I";
               this._host.promoLineB = "know it could have easily been the other way around.";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 481);
               this._host.promoLineA = "That\'s why I\'d like to give you another shot right here,";
               this._host.promoLineB = "right now! And I\'m sure that\'s what the fans want to see too.";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 2)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Alright, restart the match!";
            this._host.optionB = "No, the match is over.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Thank you for doing me the honour of facing me again.";
               this._host.promoLineB = "A win doesn\'t mean anything unless you win the right way...";
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1 && this._host.negVerdict > 0)
            {
               this._host.RestartMatch();
               this._host.matchPromo = 0;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "In that case, I was wrong and you really did deserve";
               this._host.promoLineB = "to lose! You\'ve only ever failed when you give up...";
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1 && this._host.negVerdict < 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 304)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.promoChar[1]] + ", I don\'t think anybody in";
               this._host.promoLineB = "this arena paid to see us wrestle to a tie!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, -12);
               this._host.promoLineA = "So how would you feel about clocking up a few more";
               this._host.promoLineB = "minutes to give them a definite winner of this match?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 2)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Yes, continue the match!";
            this._host.optionB = "No, the match is over.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "I\'m glad you agree! There should always be a winner";
               this._host.promoLineB = "and a loser - and I know which one I intend to be...";
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1 && this._host.negVerdict > 0)
            {
               this._host.RestartMatch();
               this._host.matchPromo = 0;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Well that says it all! You may have been saved by";
               this._host.promoLineB = "the bell this time, but you can\'t hide forever...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1 && this._host.negVerdict < 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 305 || this._host.matchPromo == 327)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               if (this._host.matchPromo == 327)
               {
                  this._host.promoLineA = "Whose side are you on, " + this._host.charName[this._host.promoChar[1]] + "?!";
                  this._host.promoLineB = "Since you don\'t want me on yours, I\'ll switch!";
               }
               else
               {
                  this._host.promoLineA = "Sorry, " + this._host.charName[this._host.promoChar[1]] + ", but I\'m getting with the winning team!";
                  this._host.promoLineB = "It\'s about time you paid for the way you\'ve treated me...";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.matchPromo == 305)
                  {
                     this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  }
                  if (this._host.matchPromo == 327)
                  {
                     this._host.RiskTurn(this._host.promoChar[1], this._host.promoChar[2]);
                  }
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  if (this._host.matchTeams == 2 && this._host.teamLegal[this._host.pTeam[this._host.promoFoc]] == this._host.promoFoc)
                  {
                     this._host.GetNewLegal(this._host.promoFoc, 0);
                  }
                  if (this._host.pTeam[this._host.promoFoc] <= 2)
                  {
                     this._host.pTeam[this._host.promoFoc] = 3 - this._host.pTeam[this._host.promoFoc];
                  }
                  else
                  {
                     this._host.pTeam[this._host.promoFoc] += 1;
                  }
                  this._host.pManager[this._host.pClient[this._host.promoFoc]] = 0;
                  this._host.pClient[this._host.promoFoc] = 0;
                  this._host.Pop(this._host.promoFoc, 3, 1);
                  this._host.promoReact = this._host.promoPage;
                  this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 1);
                  if (this._host.gamOpponent[this._host.gamNextDate] == this._host.promoChar[2] && this._host.Rnd(0, 1) == 0)
                  {
                     this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(244, 245);
                     this._host.gamPromoPerspective[this._host.gamNextDate] = -1;
                  }
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.pChaosTim[this._host.promoFoc] = 100;
               this._host.pAnger[this._host.promoFoc] = 100;
            }
         }
         if (this._host.matchPromo == 306 || this._host.matchPromo == 328)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               if (this._host.matchPromo == 328)
               {
                  this._host.promoLineA = "I\'m not taking any more abuse from you, " + this._host.charName[this._host.promoChar[1]] + "!";
                  this._host.promoLineB = "Since you obviously don\'t want me here, I\'ll leave...";
               }
               else
               {
                  this._host.promoLineA = "Sorry, " + this._host.charName[this._host.promoChar[1]] + ", but I\'m outta here! Since you\'re";
                  this._host.promoLineB = "such a big shot, you can take care of this on your own...";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.matchPromo == 306)
                  {
                     this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  }
                  if (this._host.matchPromo == 328)
                  {
                     this._host.RiskTurn(this._host.promoChar[1], this._host.promoChar[2]);
                  }
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  if (this._host.matchTeams == 2 && this._host.teamLegal[this._host.pTeam[this._host.promoFoc]] == this._host.promoFoc)
                  {
                     this._host.GetNewLegal(this._host.promoFoc, 0);
                  }
                  this._host.pManager[this._host.pClient[this._host.promoFoc]] = 0;
                  this._host.pClient[this._host.promoFoc] = 0;
                  this._host.pTeam[this._host.promoFoc] = 0;
                  this._host.Pop(this._host.promoFoc, 3, 1);
                  this._host.promoReact = this._host.promoPage;
                  this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 1);
                  if (this._host.gamOpponent[this._host.gamNextDate] == this._host.promoChar[2] && this._host.Rnd(0, 1) == 0)
                  {
                     this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(244, 245);
                     this._host.gamPromoPerspective[this._host.gamNextDate] = -1;
                  }
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.pEliminated[this._host.promoFoc] = 1;
               this._host.pAgenda[this._host.promoFoc] = 0;
               this._host.pOldAgenda[this._host.promoFoc] = -1;
            }
         }
         if (this._host.matchPromo == 307 && this._host.promoActor[2] == 0)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -12);
               this._host.promoLineA = "I\'ve had enough of people interfering at ringside, so";
               this._host.promoLineB = "anybody not competing in this match must leave right now!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 0, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               for (this._host.v = 1; this._host.v <= this._host.no_plays; ++this._host.v)
               {
                  if (this._host.pRole[this._host.v] == 2)
                  {
                     this._host.pEliminated[this._host.v] = 1;
                     this._host.pAgenda[this._host.v] = 0;
                     this._host.pOldAgenda[this._host.v] = -1;
                     this._host.pChaosTim[this._host.v] = 0;
                     this._host.pAnger[this._host.v] = 0;
                  }
               }
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 307 && this._host.promoActor[2] > 0)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -12);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.promoChar[2]] + ", I\'ve had enough of you interfering!";
               this._host.promoLineB = "Go backstage where you belong and stay there...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 0, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.v = this._host.promoActor[2];
               if (this._host.pControl[this._host.v] == 0)
               {
                  this._host.pEliminated[this._host.v] = 1;
                  this._host.pAgenda[this._host.v] = 0;
                  this._host.pOldAgenda[this._host.v] = -1;
                  this._host.pChaosTim[this._host.v] = 0;
                  this._host.pAnger[this._host.v] = 0;
               }
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 308 || this._host.matchPromo == 329)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.matchPromo == 329)
               {
                  this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
                  this._host.promoLineA = "I don\'t have to take this abuse, " + this._host.charName[this._host.promoChar[1]] + "!";
                  this._host.promoLineB = "Since you obviously don\'t want me here, I\'ll leave...";
                  if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
                  {
                     this._host.charRelationship[this._host.promoChar[2]][4] = this._host.promoChar[1];
                     this._host.Pop(0, 7, 1);
                     this._host.promoReact = this._host.promoPage;
                  }
               }
               else
               {
                  this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
                  this._host.promoLineA = "Sorry, but I can\'t be bothered to babysit you animals anymore!";
                  this._host.promoLineB = "Do what you want. Kill each other for all I care...";
                  if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
                  {
                     this._host.Pop(0, 7, 1);
                     this._host.promoReact = this._host.promoPage;
                  }
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.pEliminated[this._host.promoFoc] = 1;
               this._host.pAgenda[this._host.promoFoc] = 0;
               this._host.pOldAgenda[this._host.promoFoc] = -1;
               if (this._host.gamMode > 0)
               {
                  this._host.charVacant[this._host.pChar[this._host.promoFoc]] = 2;
                  this._host.charWorked[this._host.pChar[this._host.promoFoc]] = 0;
                  this._host.ChangeAttitude(this._host.pChar[this._host.promoFoc], -this._host.Rnd(1, 5), -this._host.Rnd(1, 5));
               }
               this._host.pRole[this._host.promoFoc] = 2;
               --this._host.no_refs;
               this._host.matchRules = 0;
               if (this._host.matchCountOuts >= 1 && this._host.matchCountOuts <= 2)
               {
                  this._host.matchCountOuts = 0;
               }
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 309 || this._host.matchPromo == 310)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               if (this._host.matchPromo == 310 && this._host.fedBooker[this._host.charFed[this._host.promoChar[1]]] > 0)
               {
                  this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 153);
                  this._host.promoLineA = "I\'ve just received word from " + this._host.charName[this._host.fedBooker[this._host.charFed[this._host.promoChar[1]]]];
                  this._host.promoLineB = "that this match must be restarted immediately!";
               }
               else
               {
                  this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
                  this._host.promoLineA = "Sorry guys, but I\'m having second thoughts about that finish.";
                  this._host.promoLineB = "I think the only fair thing to do is restart this match!";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 0, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.RestartMatch();
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 311)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Thanks for helping me win that match, " + this._host.charName[this._host.promoChar[1]] + "!";
               this._host.promoLineB = "Here\'s your $" + this._host.DisplayFigure(this._host.negPayOff) + " reward as promised.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 0, 1);
                  this._host.promoReact = this._host.promoPage;
                  if (this._host.gamMode > 0)
                  {
                     this._host.sCash.play();
                     this._host.gamBank += this._host.negPayOff;
                     this._host.charStat[this._host.gamChar][8] += 1;
                  }
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 312)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "You were no help at all, " + this._host.charName[this._host.promoChar[1]] + "!";
               this._host.promoLineB = "You can forget about that $" + this._host.DisplayFigure(this._host.negPayOff) + " reward.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 0, 1);
                  this._host.promoReact = this._host.promoPage;
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.pTeam[this._host.promoFoc] = 0;
                  this._host.pAnger[this._host.promoFoc] = 100;
                  if (this._host.gamMode > 0)
                  {
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  }
                  this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 2);
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 313)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 481);
               this._host.promoLineA = "Congratulations, " + this._host.charName[this._host.promoChar[1]] + ", you\'ve earned";
               if (this._host.matchReward >= 7 && this._host.matchReward <= 8)
               {
                  this._host.promoLineB = "a shot at my " + this._host.fedBeltName[this._host.fed][this._host.matchReward - 6] + " title!";
               }
               if (this._host.matchReward == 9)
               {
                  this._host.promoLineB = "a shot at our Tag Team titles!";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoActor[1], 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "But you should be careful what you wish for";
               this._host.promoLineB = "because I\'ll turn your dream into a nightmare!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 314)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", I don\'t know how you came to";
               this._host.promoLineB = "referee this match?! You\'re obviously not qualified!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -16);
               this._host.promoLineA = "You just made the biggest mistake of your life!";
               this._host.promoLineB = "If you screw with MY career, I\'ll end YOURS...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 0, 1);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.pAnger[this._host.promoFoc] = 100;
               this._host.matchPromo = 0;
               this._host.gotim = 50;
               this._host.RiskMatch(this._host.promoChar[2], this._host.promoChar[1], this._host.gamNextDate, 1);
               if (this._host.gamOpponent[this._host.gamNextDate] == this._host.promoChar[2] && this._host.Rnd(0, 2 - this._host.charHeel[this._host.gamChar]) == 0)
               {
                  this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(244, 245);
                  this._host.gamPromoPerspective[this._host.gamNextDate] = 1;
               }
               if (this._host.gamOpponent[this._host.gamNextDate] == this._host.promoChar[1] && this._host.Rnd(0, 1) == 0)
               {
                  this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(244, 245);
                  this._host.gamPromoPerspective[this._host.gamNextDate] = -1;
               }
            }
         }
         if (this._host.matchPromo == 315)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "We got the win, " + this._host.charName[this._host.promoChar[1]] + "!";
               this._host.promoLineB = "It was a pleasure to work with you.";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "In fact, I think we make a pretty good team";
               this._host.promoLineB = "so why don\'t we make it a permanent thing?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 2)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Yes, let\'s form a team!";
            this._host.optionB = "No, this was just a one-off.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 4, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 5, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "I\'m glad you feel the same way! This";
               this._host.promoLineB = "could be the start of something special...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.FormTeam(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I was just being polite, you self-important";
               this._host.promoLineB = "ingrate! You should try it some time...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.pTeam[this._host.promoFoc] = 0;
                  this._host.pAnger[this._host.promoFoc] = 1000;
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 316)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               if (this._host.promoActor[2] == this._host.matchLoser)
               {
                  this._host.promoLineA = "You were no help at all, " + this._host.charName[this._host.promoChar[1]] + "?!";
                  this._host.promoLineB = "There\'s no point in us even being a team...";
               }
               else
               {
                  this._host.promoLineA = "What the hell was that, " + this._host.charName[this._host.promoChar[1]] + "?!";
                  this._host.promoLineB = "I haven\'t got time for losers like you...";
               }
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -2, 1);
                  this._host.promoReact = this._host.promoPage;
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.pTeam[this._host.promoFoc] = 0;
                  this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 1);
                  if (this._host.gamOpponent[this._host.gamNextDate] == this._host.promoChar[2] && this._host.Rnd(0, 1) == 0)
                  {
                     this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(244, 245);
                     this._host.gamPromoPerspective[this._host.gamNextDate] = -1;
                  }
                  if (this._host.gamMode > 0)
                  {
                     this._host.charStat[this._host.promoChar[1]][8] = this._host.charStat[this._host.promoChar[1]][8] - 1;
                  }
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
               this._host.pAnger[this._host.promoFoc] = 100;
            }
         }
         if (this._host.matchPromo == 317)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "I\'m sorry I cost us that match, " + this._host.charName[this._host.promoChar[1]] + "!";
               this._host.promoLineB = "Can you find it in your heart to forgive me?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Sure, don\'t worry about it.";
            this._host.optionB = "No, I\'m done with you!";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 4, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Thanks for understanding, " + this._host.charName[this._host.promoChar[1]] + "!";
               this._host.promoLineB = "I promise I won\'t let you down again...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I was just sparing your feelings, you ingrate!";
               this._host.promoLineB = "Of course it wasn\'t MY fault that we lost...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.RiskTurn(this._host.promoChar[1], this._host.promoChar[2]);
                  this._host.pTeam[this._host.promoFoc] = 0;
                  this._host.pAnger[this._host.promoFoc] = 1000;
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 318)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.promoChar[1]] + ", I\'m glad I";
               this._host.promoLineB = "could help you win that match!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "I\'ve got your back if you want";
               this._host.promoLineB = "to make this a permanent thing?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 2)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Yes, I appreciate your support!";
            this._host.optionB = "No, I don\'t need anybody\'s help.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 5, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "I\'m glad you appreciate what I did for you!";
               this._host.promoLineB = "I\'ll make sure you never lose another match...";
               if (this._host.promoReact < this._host.promoPage && this._host.gamMode > 0)
               {
                  this._host.BecomeFriends(this._host.promoChar[1], this._host.promoChar[2], 0);
                  this._host.charRelationship[this._host.promoChar[1]][1] = this._host.promoChar[2];
                  this._host.gamManagerCut = 10;
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Hey, I can either be your best friend or your";
               this._host.promoLineB = "worst enemy! Evidently, you prefer the latter...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.pTeam[this._host.promoFoc] = 0;
                  this._host.pAnger[this._host.promoFoc] = 1000;
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 319)
         {
            this._host.g = this._host.charGender[this._host.promoChar[3]];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -12);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.promoChar[1]] + ", you only won that match";
               this._host.promoLineB = "because " + this._host.charName[this._host.promoChar[3]] + " handed it to you!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 12, 1);
                  this._host.promoReact = this._host.promoPage;
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[3], 0);
                  this._host.BecomeFriends(this._host.promoChar[1], this._host.promoChar[3], 0);
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "But " + this._host.charName[this._host.promoChar[3]] + " won\'t always be there to protect you.";
               this._host.promoLineB = "We\'ll see what happens when I catch you on your own...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
               this._host.pAnger[this._host.promoFoc] = 100;
               this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 2);
               this._host.RiskMatch(this._host.promoChar[3], this._host.promoChar[2], this._host.gamNextDate, 2);
               if ((this._host.gamOpponent[this._host.gamNextDate] == this._host.promoChar[1] || this._host.gamOpponent[this._host.gamNextDate] == this._host.promoChar[3]) && this._host.Rnd(0, 1) == 0)
               {
                  this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(244, 245);
                  this._host.gamPromoPerspective[this._host.gamNextDate] = -1;
               }
               if (this._host.gamOpponent[this._host.gamNextDate] == this._host.promoChar[2] && this._host.Rnd(0, 2 - this._host.charHeel[this._host.gamChar]) == 0)
               {
                  this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(244, 245);
                  this._host.gamPromoPerspective[this._host.gamNextDate] = 1;
               }
            }
         }
         if (this._host.matchPromo == 320)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.promoChar[1]] + ", you just cost me that match!";
               this._host.promoLineB = "If you mess with MY career, I\'ll end YOURS...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[1], this._host.promoChar[2]);
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
               this._host.pAnger[this._host.promoFoc] = 100;
               this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 1);
               if (this._host.gamOpponent[this._host.gamNextDate] == this._host.promoChar[1] && this._host.Rnd(0, 1) == 0)
               {
                  this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(244, 245);
                  this._host.gamPromoPerspective[this._host.gamNextDate] = -1;
               }
               if (this._host.gamOpponent[this._host.gamNextDate] == this._host.promoChar[2] && this._host.Rnd(0, 2 - this._host.charHeel[this._host.gamChar]) == 0)
               {
                  this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(244, 245);
                  this._host.gamPromoPerspective[this._host.gamNextDate] = 1;
               }
            }
         }
         if (this._host.matchPromo == 321)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "How does it feel to know that I cost you that match,";
               this._host.promoLineB = this._host.charName[this._host.promoChar[1]] + "? I\'m God as far as you\'re concerned!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.Pop(this._host.promoFoc, -2, 1);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "It\'s ME who gets to decide who wins and who loses,";
               this._host.promoLineB = "and I\'ve come to the conclusion that you\'re a loser!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 1);
               if (this._host.gamOpponent[this._host.gamNextDate] == this._host.promoChar[2] && this._host.Rnd(0, 1) == 0)
               {
                  this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(244, 245);
                  this._host.gamPromoPerspective[this._host.gamNextDate] = -1;
               }
               this._host.matchPromo = 0;
               this._host.gotim = 50;
               this._host.pAnger[this._host.promoFoc] = 100;
            }
         }
         if (this._host.matchPromo == 322)
         {
            this._host.date = this._host.gamDate + 4;
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 186);
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", I\'m here to challenge you";
               this._host.promoLineB = "to a match on the " + this._host.DescribeDate(this._host.date, -1) + "!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "If you\'ve got any guts, you\'ll agree to take me";
               this._host.promoLineB = "on in a real match so that we can see who\'s best!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 2)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Yes, I\'ll fight you on the " + this._host.DescribeDate(this._host.date, -1) + "!";
            this._host.optionB = "No, I can\'t fit you into my busy schedule.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I guess you\'re not the coward I thought you were!";
               this._host.promoLineB = "At least you\'ll put up a fight before you lose...";
               if (this._host.promoReact < this._host.promoPage && this._host.gamMode > 0)
               {
                  if (this._host.gamMode == 1)
                  {
                     if (this._host.gamSchedule[this._host.date] == 0)
                     {
                        this._host.gamSchedule[this._host.date] = 1;
                     }
                     this._host.gamOpponent[this._host.date] = this._host.promoChar[2];
                     this._host.BookDate(this._host.date);
                  }
                  if (this._host.gamMode == 2)
                  {
                     this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  }
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Haha, I should have known you\'d be too scared!";
               this._host.promoLineB = "Run all you like and I\'ll keep hunting you down...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.ResetDate(this._host.gamNextDate);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 323)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "You were saved by the bell, " + this._host.charName[this._host.promoChar[1]] + "!";
               this._host.promoLineB = "Everybody knows I was just about to beat you.";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 0, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "If you\'ve got any guts, you\'ll agree to take";
               this._host.promoLineB = "me on in a rematch so that I can prove it!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 2)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Yes, I agree to a rematch!";
            this._host.optionB = "No, there won\'t be a rematch.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "That\'s right, sacrifice yourself to me!";
               this._host.promoLineB = "I won\'t take so long to destroy you next time...";
               if (this._host.promoReact < this._host.promoPage && this._host.gamMode == 1)
               {
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.promoChar[2];
                  this._host.BookDate(this._host.gamNextDate);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "You just proved my point, you coward!";
               this._host.promoLineB = "You know that you won\'t survive next time...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.ResetDate(this._host.gamNextDate);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               if (this._host.gamMode != 1 && this._host.negVerdict > 0)
               {
                  this._host.RestartMatch();
               }
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 324)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "You\'re a lucky son of a bitch, " + this._host.charName[this._host.promoChar[1]] + "!";
               this._host.promoLineB = "Everybody knows that could have gone either way.";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "If you\'ve got any guts, you\'ll agree to take";
               this._host.promoLineB = "me on in a rematch so that I can prove it!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 2)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Yes, I agree to a rematch!";
            this._host.optionB = "No, there won\'t be a rematch.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "That\'s right, give me what I deserve!";
               this._host.promoLineB = "I won\'t go so easy on you next time...";
               if (this._host.promoReact < this._host.promoPage && this._host.gamMode == 1)
               {
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.promoChar[2];
                  this._host.BookDate(this._host.gamNextDate);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "You just proved my point, you charlatan!";
               this._host.promoLineB = "You know that you won\'t survive next time...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.ResetDate(this._host.gamNextDate);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               if (this._host.gamMode != 1 && this._host.negVerdict > 0)
               {
                  this._host.RestartMatch();
               }
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 325)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Don\'t try to hide your face, " + this._host.charName[this._host.promoChar[1]] + "!";
               this._host.promoLineB = "The world wants to see the monster I created.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 92);
               this._host.promoLineA = "What have you done to my beautiful hair?!";
               this._host.promoLineB = "I\'ll make you pay for this, " + this._host.charName[this._host.promoChar[2]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
               this._host.pAnger[this._host.promoFoc] = 1000;
            }
         }
         if (this._host.matchPromo == 326)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Well I guess this is goodbye, " + this._host.charName[this._host.promoChar[1]] + "?";
               this._host.promoLineB = "You\'ll NEVER get to stink this ring up again!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 330)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -16);
               this._host.promoLineA = "Don\'t you dare touch me, " + this._host.charName[this._host.promoChar[1]] + "!";
               this._host.promoLineB = "I have the power to make you lose this match!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.charRelationship[this._host.promoChar[2]][4] = this._host.promoChar[1];
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 331)
         {
            f = this._host.charFed[this._host.promoChar[1]];
            this._host.g = this._host.charGender[this._host.fedChamp[f][1]];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -16);
               this._host.promoLineA = "I just defeated " + (this._host.no_wrestlers - 1) + " other people and proved that";
               this._host.promoLineB = "I am THE best wrestler in " + this._host.fedName[f] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 0, 1);
                  this._host.promoReact = this._host.promoPage;
                  this._host.BecomeEnemies(this._host.promoChar[1], this._host.fedChamp[f][1], 0);
                  this._host.RiskMatch(this._host.promoChar[1], this._host.fedChamp[f][1], this._host.gamNextDate, 1);
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "And yet I\'m not the " + this._host.fedBeltName[f][1] + " Champion?";
               this._host.promoLineB = "I\'ll leave you to figure that one out...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = this._host.charName[this._host.fedChamp[f][1]] + " has always been scared of me,";
               this._host.promoLineB = "and I\'ve just proved why " + this._host.He[this._host.g].toLowerCase() + " should be!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 3 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 332)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Hey, just so you know, I LET you win that match!";
               this._host.promoLineB = "Your career is so pathetic that I felt sorry for you.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.Pop(0, 7, 1);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 1, 0);
               this._host.promoLineA = "A lot of people complain that wrestling is fake, but";
               this._host.promoLineB = "that\'s the only way to have a good match with a broomstick!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
               this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 2);
            }
         }
         if (this._host.matchPromo == 333)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               f = this._host.charFed[this._host.promoChar[2]];
               this._host.promoLineA = this._host.charName[this._host.promoChar[1]] + ", you can\'t seriously expect to be";
               this._host.promoLineB = "the " + this._host.fedBeltName[f][this._host.matchReward] + " Champion of " + this._host.fedName[f] + "?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "I\'ll die before I let a loser like YOU";
               this._host.promoLineB = "destroy the reputation of the company I built!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
               this._host.pAnger[this._host.promoFoc] = 1000;
               this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 1);
            }
         }
         if (this._host.matchPromo == 334)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 187);
               this._host.promoLineA = "For those that have been keeping count, that";
               this._host.promoLineB = "extends my undefeated streak to " + (this._host.FindStreak() + 1) + " weeks!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 0, 186);
               this._host.promoLineA = this._host.charName[this._host.promoChar[2]] + " couldn\'t do it and nor can anyone else!";
               this._host.promoLineB = "My reign on top will continue until I choose to retire...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 335)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -8);
               this._host.promoLineA = "I just defeated the " + this._host.fedBeltName[this._host.charFed[this._host.promoChar[2]]][this._host.TitleHolder(this._host.promoChar[2])] + " Champion";
               this._host.promoLineB = "and proved that the title belongs to ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 186);
               this._host.promoLineA = "You may have escaped this time, " + this._host.charName[this._host.promoChar[2]] + ",";
               this._host.promoLineB = "but that treasure can\'t stay buried forever!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 1);
               this._host.matchPromo = 0;
               this._host.gotim = 50;
               this._host.pAnger[this._host.promoFoc] = 100;
            }
         }
         if (this._host.matchPromo == 336)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 0, 0);
               this._host.promoLineA = this._host.FindStreak() + " weeks without losing was an impressive";
               this._host.promoLineB = "run, " + this._host.charName[this._host.promoChar[1]] + " - but it ends with ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 0, -16);
               this._host.promoLineA = "Now it\'s time for MY winning streak to begin.";
               this._host.promoLineB = "But the difference is that mine will never end!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 1);
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 337)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -12);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.promoChar[1]] + ", don\'t forget to take the " + this._host.weapName[this._host.weapType[this._host.pWeaponVictim[this._host.promoFoc]]].toLowerCase();
               this._host.promoLineB = "that you shoved up my ass to win that match!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.pAgenda[this._host.promoFoc] = 4;
                  this._host.pPickUp[this._host.promoFoc] = 100 + this._host.pWeaponVictim[this._host.promoFoc];
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 0, -8);
               this._host.promoLineA = "We all know that you could never beat me without it, but";
               this._host.promoLineB = "your lucky charm won\'t always be there to protect you!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.pAgenda[this._host.promoFoc] = 4;
               this._host.pPickUp[this._host.promoFoc] = 100 + this._host.pWeaponVictim[this._host.promoFoc];
               this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 1);
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 338)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -12);
               this._host.promoLineA = "Hey, " + this._host.charName[this._host.promoChar[1]] + ", don\'t forget to take the " + this._host.iName[this._host.iType[this._host.pItemVictim[this._host.promoFoc]]].toLowerCase();
               this._host.promoLineB = "that you sent me to hell through to win that match!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.pAgenda[this._host.promoFoc] = 3;
                  this._host.pPickUp[this._host.promoFoc] = this._host.pItemVictim[this._host.promoFoc];
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.Pop(this._host.promoFoc, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 0, -8);
               this._host.promoLineA = "We all know that you couldn\'t have beaten me otherwise.";
               this._host.promoLineB = "We\'ll see what happens when I do the same thing to YOU!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.pAgenda[this._host.promoFoc] = 3;
               this._host.pPickUp[this._host.promoFoc] = this._host.pItemVictim[this._host.promoFoc];
               this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 1);
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 339)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Thanks for giving me the win, " + this._host.charName[this._host.promoChar[1]] + "!";
               this._host.promoLineB = "Here\'s your $" + this._host.DisplayFigure(this._host.negPayOff) + " as promised.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 0, 1);
                  this._host.promoReact = this._host.promoPage;
                  if (this._host.gamMode > 0)
                  {
                     this._host.sCash.play();
                     this._host.gamBank += this._host.negPayOff;
                     this._host.charStat[this._host.gamChar][8] += 1;
                  }
                  this._host.BecomeFriends(this._host.promoChar[2], this._host.promoChar[1], 0);
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 340)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Too bad your ego got in the way, " + this._host.charName[this._host.promoChar[1]] + "! That";
               this._host.promoLineB = "could have been the easiest $" + this._host.DisplayFigure(this._host.negPayOff) + " you ever earned.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 0, 1);
                  this._host.promoReact = this._host.promoPage;
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.pTeam[this._host.promoFoc] = 0;
                  this._host.pAnger[this._host.promoFoc] = 100;
                  if (this._host.gamMode > 0)
                  {
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  }
                  this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 2);
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 341)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 481);
               this._host.promoLineA = "Enjoy this $" + this._host.DisplayFigure(this._host.negPayOff) + " while it lasts, " + this._host.charName[this._host.promoChar[1]] + ".";
               this._host.promoLineB = "I\'ll take something more valuable from you one day!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 0, 1);
                  this._host.promoReact = this._host.promoPage;
                  if (this._host.gamMode > 0)
                  {
                     this._host.sCash.play();
                     this._host.gamBank += this._host.negPayOff;
                     this._host.charStat[this._host.gamChar][8] += 1;
                  }
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 342)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "I beat you as predicted, " + this._host.charName[this._host.promoChar[1]] + ", so pay up!";
               this._host.promoLineB = "That was the easiest $" + this._host.DisplayFigure(this._host.negPayOff) + " I\'ve ever earned.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 0, 1);
                  this._host.promoReact = this._host.promoPage;
                  this._host.pTeam[this._host.promoFoc] = 0;
                  this._host.pAnger[this._host.promoFoc] = 100;
                  if (this._host.gamMode > 0)
                  {
                     this._host.sCash.play();
                     this._host.gamBank -= this._host.negPayOff;
                     this._host.charStat[this._host.gamChar][8] = this._host.charStat[this._host.gamChar][8] - 1;
                  }
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 343)
         {
            this._host.date = this._host.gamDate + 4;
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "I\'m here from " + this._host.fedName[this._host.charFed[this._host.promoChar[2]]] + " to challenge";
               this._host.promoLineB = this._host.fedName[this._host.charFed[this._host.promoChar[1]]] + " to an inter-promotional showdown!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "If you\'ve got any guts, YOUR best will agree";
               this._host.promoLineB = "to face OUR best on the " + this._host.DescribeDate(this._host.date, -1) + "?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 2)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Sure, we\'ll take on " + this._host.fedName[this._host.charFed[this._host.promoChar[2]]] + "!";
            this._host.optionB = "No, you\'re not welcome in this arena.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I guess you\'re not the cowards we thought you were!";
               this._host.promoLineB = "At least you\'ll put up a fight before you lose...";
               if (this._host.promoReact < this._host.promoPage && this._host.gamMode > 0)
               {
                  this._host.gamSchedule[this._host.date] = 4;
                  this._host.gamOpponent[this._host.date] = -this._host.charFed[this._host.promoChar[2]];
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Haha, I should have known you\'d be too scared!";
               this._host.promoLineB = "I guess " + this._host.fedName[this._host.charFed[this._host.promoChar[2]]] + " win by default...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.fedPop[this._host.charFed[this._host.promoChar[1]]] = this._host.fedPop[this._host.charFed[this._host.promoChar[1]]] - 1;
                  this._host.fedPop[this._host.charFed[this._host.promoChar[2]]] += 1;
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 1);
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 344)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "Screw this, I\'m outta here!";
               this._host.promoLineB = "I don\'t have to put up with this...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 0)
            {
               this._host.pEliminated[this._host.promoFoc] = 1;
               this._host.matchWinStyle = 6;
               this._host.pAgenda[this._host.promoFoc] = 0;
               this._host.pOldAgenda[this._host.promoFoc] = -1;
               if (this._host.matchTeams == 2 && this._host.teamLegal[this._host.pTeam[this._host.promoFoc]] == this._host.promoFoc)
               {
                  this._host.GetNewLegal(this._host.promoFoc, 0);
               }
               if (this._host.gamMode > 0)
               {
                  this._host.charVacant[this._host.pChar[this._host.promoFoc]] = 2;
                  this._host.ChangeAttitude(this._host.pChar[this._host.promoFoc], -this._host.Rnd(1, 5), -this._host.Rnd(1, 5));
               }
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 345)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "It\'s obvious that I\'m going to win, " + this._host.charName[this._host.promoChar[1]] + "! Why";
               this._host.promoLineB = "don\'t you just give up and save yourself more punishment?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Yes, I concede defeat to you.";
            this._host.optionB = "No, this match isn\'t over yet!";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 2, 0);
               this._host.promoLineA = "A wise decision. It\'s better to leave here";
               this._host.promoLineB = "with hurt pride rather than a hurt body!";
            }
            if (this._host.negStage == 2 && this._host.promoPage > 1 && this._host.negVerdict > 0)
            {
               this._host.matchLoser = this._host.promoActor[1];
               this._host.matchWinStyle = 1;
               this._host.EndMatch(this._host.promoActor[2]);
               this._host.matchPromo = 0;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -5);
               this._host.promoLineA = "Very well, then I will stop toying with";
               this._host.promoLineB = "my prey and put you out of your misery!";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1 && this._host.negVerdict < 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 346)
         {
            f = this._host.charFed[this._host.promoChar[2]];
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "To BE the man you have to BEAT the man - but";
               this._host.promoLineB = "that\'s not how you took my title, " + this._host.charName[this._host.promoChar[1]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -16);
               this._host.promoLineA = "You\'re not the real " + this._host.fedBeltName[f][this._host.matchReward] + " champion,";
               this._host.promoLineB = "and you never will be until you defeat ME!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
               this._host.pAnger[this._host.promoFoc] = 1000;
               this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 1);
            }
         }
         if (this._host.matchPromo == 347)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -8);
               this._host.promoLineA = "Congratulations, " + this._host.charName[this._host.promoChar[1]] + ", you must be proud";
               this._host.promoLineB = "that you had me beat for all of 3 precious seconds?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.RiskTurn(this._host.promoChar[2], this._host.promoChar[1]);
                  this._host.Pop(0, 8, 1);
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 0);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -5);
               this._host.promoLineA = "But when you really defeat an opponent, they don\'t";
               this._host.promoLineB = "get up EVER AGAIN! I\'ll teach you that one day...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
               this._host.pAnger[this._host.promoFoc] = 1000;
               this._host.RiskMatch(this._host.promoChar[1], this._host.promoChar[2], this._host.gamNextDate, 1);
            }
         }
         if (this._host.matchPromo == 348)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 0, -12);
               this._host.promoLineA = "Don\'t worry, this isn\'t an \'invasion\'. It\'s more like an";
               this._host.promoLineB = "exodus because I\'ve LEFT " + this._host.fedName[this._host.charFed[this._host.promoChar[2]]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 0, -5);
               this._host.promoLineA = "I work for " + this._host.fedName[this._host.charFed[this._host.gamChar]] + " now,";
               this._host.promoLineB = "and the era of " + this._host.charName[this._host.promoChar[2]] + " has begun!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.MoveChar(this._host.promoChar[2], this._host.charFed[this._host.gamChar]);
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 349)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 0, -12);
               this._host.promoLineA = "Don\'t worry, this isn\'t an \'invasion\'. It\'s more like an";
               this._host.promoLineB = "exodus because I\'m leaving " + this._host.fedName[this._host.charFed[this._host.promoChar[2]]] + "!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 2)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "I\'m here because I want to make " + this._host.fedName[this._host.charFed[this._host.gamChar]];
               this._host.promoLineB = "my new home if you guys will have me?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 2)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Sure, welcome aboard!";
            this._host.optionB = "No, get out of here.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Thanks for welcoming me into " + this._host.fedName[this._host.charFed[this._host.gamChar]] + "!";
               this._host.promoLineB = "What you just saw is nothing compared to what I have in store...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.MoveChar(this._host.promoChar[2], this._host.charFed[this._host.gamChar]);
                  this._host.BecomeFriends(this._host.promoChar[2], this._host.promoChar[1], 1);
                  this._host.pAnger[this._host.promoFoc] = 0;
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -5);
               this._host.promoLineA = "Well if you don\'t want peace then it will have to be war!";
               this._host.promoLineB = "I would never leave " + this._host.fedName[this._host.charFed[this._host.promoChar[2]]] + " for this dump...";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.BecomeEnemies(this._host.promoChar[2], this._host.promoChar[1], 1);
                  this._host.pAnger[this._host.promoFoc] = 1000;
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
         if (this._host.matchPromo == 350)
         {
            if (this._host.negStage == 0 && this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage == 1)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -13);
               this._host.promoLineA = "Everybody stop where you are! There\'s been a power cut!";
               this._host.promoLineB = this._host.charName[this._host.promoChar[1]] + ", do you want to continue in these conditions?";
               if (this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 0 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.NextStage(1);
               this._host.promoFoc = this._host.promoActor[1];
            }
            this._host.optionA = "Yes, let the match continue!";
            this._host.optionB = "No, cancel the match.";
            if (this._host.negStage == 1 && this._host.negVerdict > 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 6, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 1 && this._host.negVerdict < 0 && this._host.promoReact == 0)
            {
               this._host.Pop(0, 3, 1);
               this._host.promoReact = 1;
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Alright, we\'ll attempt to finish the match.";
               this._host.promoLineB = "Just don\'t try any funny business in the dark!";
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage == 1 && this._host.negVerdict < 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 3, -12);
               this._host.g = this._host.charGender[this._host.promoChar[1]];
               this._host.promoLineA = "Nothing to see here. " + this._host.charName[this._host.promoChar[1]] + " has forfeited";
               this._host.promoLineB = "the match because " + this._host.He[this._host.g].toLowerCase() + "\'s afraid of the dark!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  if (this._host.gamMode == 2)
                  {
                     this._host.EndMatch(0);
                     this._host.gamSchedule[this._host.gamDate] = 0;
                  }
                  else
                  {
                     this._host.EndMatch(this._host.Counterpart(this._host.promoActor[1]));
                  }
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.negStage == 2 && this._host.promoTim > 0 && this._host.promoPage > 1)
            {
               this._host.matchPromo = 0;
               this._host.gotim = 50;
            }
         }
      }

      public function PostMatchAngles():void
      {
         var f:int = 0;
         var cyc:int = 0;
         var opponent:int = 0;
         var corrupt:int = 0;
         var ref:int = 0;
         cyc = 0;
         opponent = 0;
         if (this._host.matchPlayer == 2)
         {
            opponent = 1;
         }
         else
         {
            opponent = 2;
         }
         if (this._host.matchTeams > 0)
         {
            if (this._host.pTeam[this._host.matchPlayer] == 1)
            {
               opponent = int(this._host.no_wrestlers / 2) + 1;
            }
            else
            {
               opponent = 1;
            }
         }
         if (this._host.gamMode > 0 && this._host.matchLegit > 0)
         {
            opponent = this._host.FindCharacter(this._host.gamOpponent[this._host.gamDate]);
         }
         if (this._host.gamCard > 0 && this._host.optPromos > 0 && this._host.matchPromo == 0)
         {
            if (this._host.gamCard == 1 && this._host.gamSegment == 7)
            {
               this._host.TriggerPromo(191);
               this._host.promoTim = -50;
            }
         }
         corrupt = 0;
         if (this._host.matchWinStyle == 1 && this._host.no_refs == 1)
         {
            if (this._host.pChar[this._host.no_wrestlers + 1] == this._host.charRelationship[this._host.pChar[this._host.matchWinner]][1] || this._host.pChar[this._host.no_wrestlers + 1] == this._host.charRelationship[this._host.pChar[this._host.matchWinner]][2] || this._host.pChar[this._host.no_wrestlers + 1] == this._host.charRelationship[this._host.pChar[this._host.matchWinner]][3])
            {
               corrupt = 1;
            }
            if (this._host.pChar[this._host.no_wrestlers + 1] == this._host.charRelationship[this._host.pChar[this._host.matchLoser]][4])
            {
               corrupt = 1;
            }
            if (this._host.gamMode == 1 && this._host.pChar[this._host.no_wrestlers + 1] == this._host.gamChar)
            {
               corrupt = 1;
            }
         }
         if (this._host.matchWinStyle >= 1 && this._host.matchWinStyle <= 2 && this._host.no_refs > 1)
         {
            corrupt = 1;
         }
         if (this._host.matchMins == 0)
         {
            corrupt = 1;
         }
         if (this._host.matchWinner > 0 && this._host.matchLoser > 0 && this._host.pTeam[this._host.matchWinner] != this._host.pTeam[this._host.matchLoser] && this._host.pActive[this._host.matchLoser] > 0 && this._host.matchWinStyle > 0 && this._host.matchWinStyle != 2 && this._host.matchWinStyle <= 4)
         {
            if (this._host.matchRules >= 2)
            {
               this._host.chance = 10;
            }
            else
            {
               this._host.chance = 20;
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (this._host.randy == 0 && this._host.pWeaponVictim[this._host.matchLoser] > 0)
            {
               this._host.TriggerPromo(337);
               this._host.promoTim = -30;
               this._host.promoActor[1] = this._host.matchWinner;
               this._host.promoActor[2] = this._host.matchLoser;
            }
            if (this._host.randy == 1 && this._host.pItemVictim[this._host.matchLoser] > 0)
            {
               this._host.TriggerPromo(338);
               this._host.promoTim = -30;
               this._host.promoActor[1] = this._host.matchWinner;
               this._host.promoActor[2] = this._host.matchLoser;
            }
         }
         if (this._host.gamMode == 1 && this._host.matchPlayer > 0 && this._host.matchLoser > 0 && this._host.pActive[this._host.matchLoser] > 0)
         {
            if (this._host.FindStreak() >= 4)
            {
               if (this._host.Rnd(0, 10) <= 1 && this._host.pChar[this._host.matchWinner] == this._host.gamChar)
               {
                  this._host.TriggerPromo(334);
                  this._host.promoTim = -30;
                  this._host.promoActor[1] = this._host.matchWinner;
                  this._host.promoActor[2] = this._host.matchLoser;
               }
               if (this._host.Rnd(0, 1) == 0 && this._host.pChar[this._host.matchLoser] == this._host.gamChar)
               {
                  this._host.TriggerPromo(336);
                  this._host.promoTim = -30;
                  this._host.promoActor[1] = this._host.matchLoser;
                  this._host.promoActor[2] = this._host.matchWinner;
               }
            }
         }
         if (this._host.no_refs > 0 && this._host.matchLoser > 0 && this._host.pActive[this._host.matchLoser] > 0 && this._host.matchWinStyle > 0 && this._host.matchWinStyle != 5 && this._host.matchPromo == 0)
         {
            ref = int(this._host.pChar[this._host.no_wrestlers + 1]);
            if (this._host.charRole[ref] == 1 && ref != this._host.fedBooker[this._host.charFed[ref]] && this._host.matchReward < 7)
            {
               this._host.chance = 40;
               if (corrupt > 0)
               {
                  this._host.chance /= 4;
               }
               this._host.randy = this._host.Rnd(0, this._host.chance);
               if (this._host.randy <= 1)
               {
                  this._host.TriggerPromo(314);
                  this._host.promoTim = -50;
                  this._host.promoActor[1] = this._host.no_wrestlers + 1;
                  this._host.promoActor[2] = this._host.matchLoser;
               }
               if (this._host.Rnd(0, this._host.chance) <= 1 && this._host.matchLoser == this._host.matchPlayer && this._host.gamNextDate > 0 && this._host.charFed[this._host.pChar[this._host.no_wrestlers + 1]] == this._host.charFed[this._host.gamChar])
               {
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.pChar[this._host.no_wrestlers + 1];
                  this._host.BookDate(this._host.gamNextDate);
               }
            }
         }
         if (this._host.matchPlayer > 0 && this._host.matchTeams > 0 && this._host.no_wrestlers == 4 && this._host.matchWinner > 0 && this._host.matchWinStyle > 0)
         {
            for (cyc = 1; cyc <= this._host.no_wrestlers; cyc++)
            {
               if (this._host.pActive[cyc] > 0 && this._host.pChar[cyc] != this._host.gamChar && (this._host.pTeam[cyc] == this._host.pTeam[this._host.matchPlayer] || this._host.pTeam[cyc] != this._host.pTeam[this._host.matchWinner]))
               {
                  this._host.randy = this._host.Rnd(0, 15);
                  if (this._host.randy == 0 || this._host.randy <= 2 && this._host.pTeam[cyc] == this._host.pTeam[this._host.matchPlayer] && this._host.gamMode == 1)
                  {
                     if (this._host.gamMode == 1 && this._host.pTeam[cyc] == this._host.pTeam[this._host.matchWinner] && this._host.charRelationship[this._host.pChar[cyc]][2] == 0 && this._host.charRelationship[this._host.gamChar][2] == 0 && this._host.TitleHolder(this._host.pChar[cyc]) == 0 && this._host.TitleHolder(this._host.gamChar) == 0 && this._host.charFed[this._host.pChar[cyc]] == this._host.charFed[this._host.gamChar])
                     {
                        this._host.TriggerPromo(315);
                        this._host.promoTim = -50;
                        this._host.promoActor[1] = cyc;
                        this._host.promoActor[2] = cyc;
                     }
                     if (this._host.gamMode == 2 && this._host.pTeam[cyc] == this._host.pTeam[this._host.matchWinner] && this._host.charRelationship[this._host.pChar[cyc]][2] == 0)
                     {
                        this._host.TriggerPromo(315);
                        this._host.promoTim = -50;
                        this._host.promoActor[1] = cyc;
                        this._host.promoActor[2] = cyc;
                     }
                     if (this._host.pTeam[cyc] != this._host.pTeam[this._host.matchWinner])
                     {
                        if (this._host.Rnd(0, 1) == 0 && this._host.matchLoser != cyc)
                        {
                           this._host.TriggerPromo(316);
                           this._host.promoTim = -50;
                           this._host.promoActor[1] = cyc;
                           this._host.promoActor[2] = cyc;
                        }
                        if (this._host.Rnd(0, 1) == 0 && this._host.pTeam[cyc] == this._host.pTeam[this._host.matchPlayer] && this._host.matchLoser == cyc)
                        {
                           this._host.matchPromo = 317;
                        }
                     }
                     if (this._host.matchPromo >= 315 && this._host.matchPromo <= 317)
                     {
                        for (this._host.v = 1; this._host.v <= this._host.no_wrestlers; ++this._host.v)
                        {
                           if (this._host.pTeam[this._host.v] == this._host.pTeam[cyc] && cyc != this._host.v && this._host.pActive[this._host.v] > 0)
                           {
                              this._host.promoActor[1] = this._host.v;
                           }
                        }
                        if (this._host.promoActor[1] == this._host.promoActor[2])
                        {
                           this._host.matchPromo = 0;
                        }
                     }
                  }
               }
            }
         }
         if (this._host.matchLoser > 0 && this._host.pActive[this._host.matchLoser] > 0 && this._host.pManager[this._host.matchLoser] > 0 && this._host.pActive[this._host.pManager[this._host.matchLoser]] > 0 && this._host.matchWinStyle > 0)
         {
            this._host.randy = this._host.Rnd(0, 20);
            if (this._host.randy == 0 || this._host.randy <= 1 && this._host.matchLoser == this._host.matchPlayer && this._host.gamMode == 1)
            {
               this._host.TriggerPromo(316);
               this._host.promoTim = -50;
               this._host.promoActor[1] = this._host.matchLoser;
               this._host.promoActor[2] = this._host.pManager[this._host.matchLoser];
            }
         }
         if (this._host.gamNextDate == this._host.gamDate + 1 && this._host.TitleHolder(this._host.gamChar) == 0)
         {
            if (this._host.charRelationship[this._host.gamChar][1] > 0)
            {
               this._host.randy = this._host.Rnd(0, 40);
               if (this._host.randy == 2 && this._host.matchWinner > 0 && this._host.pChar[this._host.matchWinner] == this._host.gamChar)
               {
                  this._host.gamPromo[this._host.gamNextDate] = 265;
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.charRelationship[this._host.gamChar][1];
                  this._host.gamMatch[this._host.gamNextDate] = this._host.Rnd(1, 2);
               }
               if (this._host.randy <= 1 && this._host.matchLoser > 0 && this._host.pChar[this._host.matchLoser] == this._host.gamChar)
               {
                  this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(266, 267);
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.charRelationship[this._host.gamChar][1];
                  this._host.gamMatch[this._host.gamNextDate] = this._host.Rnd(1, 2);
               }
            }
            if (this._host.matchTeams > 0 && this._host.charRelationship[this._host.gamChar][2] > 0)
            {
               this._host.randy = this._host.Rnd(0, 20);
               if (this._host.randy == 2 && this._host.matchWinner > 0 && this._host.pChar[this._host.matchWinner] == this._host.gamChar)
               {
                  this._host.gamPromo[this._host.gamNextDate] = 265;
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.charRelationship[this._host.gamChar][2];
                  this._host.gamMatch[this._host.gamNextDate] = this._host.Rnd(1, 2);
               }
               if (this._host.randy <= 1 && this._host.matchLoser > 0 && this._host.pChar[this._host.matchLoser] == this._host.gamChar)
               {
                  this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(266, 267);
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.charRelationship[this._host.gamChar][2];
                  this._host.gamMatch[this._host.gamNextDate] = this._host.Rnd(1, 2);
               }
            }
         }
         for (cyc = 1; cyc <= this._host.no_plays; cyc++)
         {
            if (this._host.pRole[cyc] == 2 && this._host.pActive[cyc] > 0)
            {
               this._host.chance = 40;
               if (this._host.pClient[cyc] == 0 || cyc == this._host.matchPlayer && this._host.gamMode == 1)
               {
                  this._host.chance /= 4;
               }
               this._host.randy = this._host.Rnd(0, this._host.chance);
               if (this._host.pTeam[cyc] == this._host.pTeam[this._host.matchWinner] && this._host.matchLoser > 0 && this._host.pActive[this._host.matchLoser] > 0)
               {
                  if (this._host.randy == 0 && this._host.pClient[cyc] == 0 && this._host.pTeam[cyc] == this._host.pTeam[this._host.matchPlayer] && this._host.charFed[this._host.pChar[cyc]] == this._host.charFed[this._host.gamChar] && this._host.charRelationship[this._host.pChar[this._host.matchPlayer]][1] == 0)
                  {
                     this._host.TriggerPromo(318);
                     this._host.promoTim = -50;
                     this._host.promoActor[1] = this._host.matchPlayer;
                     this._host.promoActor[2] = cyc;
                  }
                  if (this._host.randy == 1)
                  {
                     this._host.TriggerPromo(319);
                     this._host.promoTim = -50;
                     this._host.promoActor[1] = this._host.matchWinner;
                     this._host.promoActor[2] = this._host.matchLoser;
                     this._host.promoActor[3] = cyc;
                  }
                  if (this._host.randy == 2)
                  {
                     this._host.TriggerPromo(320);
                     this._host.promoTim = -50;
                     this._host.promoActor[1] = cyc;
                     this._host.promoActor[2] = this._host.matchLoser;
                  }
                  if (this._host.randy == 3 && this._host.pTeam[cyc] != this._host.pTeam[this._host.matchPlayer])
                  {
                     this._host.TriggerPromo(321);
                     this._host.promoTim = -50;
                     this._host.promoActor[1] = this._host.matchLoser;
                     this._host.promoActor[2] = cyc;
                  }
               }
               if (this._host.gamMode > 0 && this._host.pClient[cyc] == 0)
               {
                  if (this._host.gamMode == 1 && this._host.gamSchedule[this._host.gamDate] <= 2)
                  {
                     if (this._host.randy == 4 || this._host.randy == 5 && this._host.charFed[this._host.pChar[cyc]] != this._host.charFed[this._host.pChar[this._host.matchPlayer]])
                     {
                        if (this._host.gamDate <= 44)
                        {
                           this._host.TriggerPromo(322);
                           this._host.promoTim = -50;
                           this._host.promoActor[1] = this._host.matchPlayer;
                           this._host.promoActor[2] = cyc;
                        }
                     }
                     if (this._host.randy >= 6 && this._host.randy <= 7 && this._host.charFed[this._host.pChar[cyc]] != this._host.charFed[this._host.gamChar])
                     {
                        this._host.TriggerPromo(348);
                        this._host.promoTim = -50;
                        this._host.promoActor[1] = this._host.matchPlayer;
                        this._host.promoActor[2] = cyc;
                     }
                  }
                  if (this._host.gamMode == 2 && this._host.gamSchedule[this._host.gamDate] != 4)
                  {
                     if (this._host.randy > 6)
                     {
                        this._host.randy = this._host.Rnd(5, 6);
                     }
                     if (this._host.randy == 4 && this._host.charFed[this._host.pChar[cyc]] == this._host.charFed[this._host.gamChar] && this._host.gamDate <= 44)
                     {
                        this._host.TriggerPromo(322);
                        this._host.promoTim = -50;
                        this._host.promoActor[1] = this._host.matchPlayer;
                        this._host.promoActor[2] = cyc;
                     }
                     if (this._host.randy == 5 && this._host.charFed[this._host.pChar[cyc]] != this._host.charFed[this._host.gamChar] && this._host.gamDate <= 44)
                     {
                        this._host.TriggerPromo(343);
                        this._host.promoTim = -50;
                        this._host.promoActor[1] = this._host.matchPlayer;
                        this._host.promoActor[2] = cyc;
                     }
                     if (this._host.randy == 6 && this._host.charFed[this._host.pChar[cyc]] != this._host.charFed[this._host.gamChar])
                     {
                        this._host.TriggerPromo(349);
                        this._host.promoTim = -50;
                        this._host.promoActor[1] = this._host.matchPlayer;
                        this._host.promoActor[2] = cyc;
                     }
                     if (this._host.matchPromo == 322 || this._host.matchPromo == 343)
                     {
                        this._host.its = 0;
                        while (this._host.its < 10 && (this._host.pTeam[this._host.promoActor[1]] == this._host.pTeam[cyc] || this._host.pRole[this._host.promoActor[1]] != 1 || this._host.pActive[this._host.promoActor[1]] <= 0))
                        {
                           this._host.promoActor[1] = this._host.Rnd(1, this._host.no_wrestlers);
                           this._host.its += 1;
                        }
                     }
                  }
               }
               if (this._host.Rnd(0, this._host.chance) <= 1 && this._host.pTeam[cyc] != this._host.pTeam[this._host.matchPlayer] && this._host.charFed[this._host.pChar[cyc]] == this._host.charFed[this._host.gamChar] && this._host.gamNextDate > 0)
               {
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.pChar[cyc];
                  this._host.BookDate(this._host.gamNextDate);
                  if (this._host.matchPromo == 0)
                  {
                     this._host.randy = this._host.Rnd(0, 3);
                     if (this._host.randy == 0)
                     {
                        this._host.gamPromo[this._host.gamNextDate] = 246;
                        this._host.gamPromoPerspective[this._host.gamNextDate] = 0;
                     }
                     if (this._host.randy == 1)
                     {
                        this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(244, 245);
                        this._host.gamPromoPerspective[this._host.gamNextDate] = -1;
                     }
                  }
               }
            }
         }
         if (this._host.matchReward == 6 && this._host.matchWinner > 0)
         {
            if (this._host.Rnd(0, 1) == 0 && this._host.pTeam[this._host.matchWinner] != this._host.pTeam[this._host.matchLoser])
            {
               this._host.TriggerPromo(326);
               this._host.promoTim = -50;
               this._host.promoActor[1] = this._host.matchLoser;
               this._host.promoActor[2] = this._host.matchWinner;
            }
         }
         if (this._host.matchWinner > 0 && this._host.matchLoser > 0 && this._host.pActive[this._host.matchLoser] > 0 && this._host.pTeam[this._host.matchWinner] != this._host.pTeam[this._host.matchLoser] && this._host.pHealth[this._host.matchWinner] < 500 * this._host.optLength && this._host.pHealth[this._host.matchLoser] < 500 * this._host.optLength && this._host.pFalls[this._host.matchLoser] >= this._host.pFalls[this._host.matchWinner] - 1)
         {
            if (this._host.matchWinner == this._host.matchPlayer || this._host.gamMode == 2)
            {
               this._host.randy = this._host.Rnd(0, 8);
               if (this._host.randy == 0)
               {
                  this._host.TriggerPromo(324);
                  this._host.promoTim = -50;
                  this._host.promoActor[1] = this._host.matchWinner;
                  this._host.promoActor[2] = this._host.matchLoser;
               }
               if (this._host.randy == 1 && this._host.gamNextDate > 0 && this._host.charFed[this._host.pChar[this._host.matchWinner]] == this._host.charFed[this._host.pChar[this._host.matchLoser]])
               {
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.pChar[this._host.matchLoser];
                  this._host.BookDate(this._host.gamNextDate);
               }
            }
         }
         if (this._host.no_wrestlers >= 4 && this._host.matchTeams <= 0 && this._host.matchWinner > 0)
         {
            f = this._host.charFed[this._host.pChar[this._host.matchWinner]];
            if (this._host.TitleHolder(this._host.pChar[this._host.matchWinner]) == 0 && f == this._host.charFed[this._host.pChar[this._host.matchLoser]] && f != 7 && f != 8)
            {
               if (this._host.gamMode == 2)
               {
                  this._host.chance = 10;
               }
               else
               {
                  this._host.chance = 4;
               }
               this._host.randy = this._host.Rnd(0, this._host.chance);
               if (this._host.randy == 0 || this._host.randy <= 1 && this._host.matchWinner == this._host.matchPlayer && this._host.gamMode == 1)
               {
                  this._host.TriggerPromo(331);
                  this._host.promoTim = -50;
                  this._host.promoActor[1] = this._host.matchWinner;
               }
            }
         }
         if (this._host.fed > 0 && this._host.matchWinner > 0 && this._host.matchLoser > 0 && this._host.pActive[this._host.matchLoser] > 0 && this._host.TitleHolder(this._host.pChar[this._host.matchWinner]) == 0)
         {
            if (this._host.TitleHolder(this._host.pChar[this._host.matchLoser]) >= 1 && this._host.TitleHolder(this._host.pChar[this._host.matchLoser]) <= 2 && this._host.fedChamp[this._host.fed][1] == this._host.fedOldChamp[this._host.fed][1] && this._host.fedChamp[this._host.fed][2] == this._host.fedOldChamp[this._host.fed][2])
            {
               if (this._host.gamMode == 0)
               {
                  this._host.chance = 6;
               }
               else
               {
                  this._host.chance = this._host.gamMode;
               }
               if (this._host.Rnd(0, this._host.chance) == 0)
               {
                  this._host.TriggerPromo(335);
                  this._host.promoTim = -30;
                  this._host.promoActor[1] = this._host.matchWinner;
                  this._host.promoActor[2] = this._host.matchLoser;
               }
            }
         }
         if (this._host.matchPlayer > 0 && this._host.matchWinner > 0 && this._host.matchLoser > 0 && this._host.pActive[this._host.matchLoser] > 0 && this._host.matchWinStyle > 0 && this._host.matchWinStyle != 5)
         {
            this._host.chance = 40;
            if (this._host.matchWinStyle == 6 || corrupt > 0)
            {
               this._host.chance /= 2;
            }
            this._host.randy = this._host.Rnd(0, this._host.chance);
            if (corrupt > 0)
            {
               this._host.randy = this._host.Rnd(-1, this._host.chance);
            }
            if (this._host.randy <= 0 && this._host.matchWinner == this._host.matchPlayer)
            {
               this._host.TriggerPromo(302);
               this._host.promoTim = -30;
               this._host.promoActor[1] = this._host.matchWinner;
               this._host.promoActor[2] = this._host.matchLoser;
            }
            if (this._host.randy <= 0 && this._host.matchLoser == this._host.matchPlayer && this._host.charHeel[this._host.pChar[this._host.matchWinner]] == 0)
            {
               this._host.TriggerPromo(303);
               this._host.promoTim = -50;
               this._host.promoActor[1] = this._host.matchLoser;
               this._host.promoActor[2] = this._host.matchWinner;
            }
            if (this._host.randy == 1 && this._host.no_refs > 0)
            {
               this._host.TriggerPromo(this._host.Rnd(309, 310));
               this._host.promoTim = -50;
               this._host.promoActor[1] = this._host.no_wrestlers + 1;
            }
            if (this._host.randy == 2 && this._host.matchWinner == this._host.matchPlayer && this._host.Rnd(0, 1) == 0)
            {
               this._host.TriggerPromo(332);
               this._host.promoTim = -30;
               this._host.promoActor[1] = this._host.matchWinner;
               this._host.promoActor[2] = this._host.matchLoser;
            }
            if (this._host.randy == 3 && this._host.matchWinStyle == 1 && this._host.matchPins > 0)
            {
               this._host.TriggerPromo(347);
               this._host.promoTim = -30;
               this._host.promoActor[1] = this._host.matchWinner;
               this._host.promoActor[2] = this._host.matchLoser;
            }
            this._host.randy = this._host.Rnd(0, 10);
            if (this._host.fed > 0 && this._host.matchReward >= 1 && this._host.matchReward <= 2 && this._host.fedChamp[this._host.fed][this._host.matchReward] != this._host.fedOldChamp[this._host.fed][this._host.matchReward])
            {
               if (this._host.randy == 0 || this._host.randy <= 1 && this._host.matchWinner == this._host.matchPlayer && this._host.gamMode == 1)
               {
                  this._host.TriggerPromo(333);
                  this._host.promoTim = -30;
                  this._host.promoActor[1] = this._host.matchWinner;
                  this._host.promoActor[2] = this._host.FindCharacter(this._host.fedOldChamp[this._host.fed][this._host.matchReward]);
                  if (this._host.promoActor[2] == 0)
                  {
                     this._host.promoActor[2] = this._host.matchLoser;
                  }
               }
               if (this._host.matchType == 1 && this._host.pChar[this._host.matchLoser] != this._host.fedOldChamp[this._host.fed][this._host.matchReward])
               {
                  this._host.TriggerPromo(346);
                  this._host.promoTim = -30;
                  this._host.promoActor[1] = this._host.matchWinner;
                  this._host.promoActor[2] = this._host.FindCharacter(this._host.fedOldChamp[this._host.fed][this._host.matchReward]);
               }
               this._host.chance = 3;
            }
            if (this._host.fed > 0 && this._host.matchReward == 3 && this._host.fedChamp[this._host.fed][3] != this._host.fedOldChamp[this._host.fed][3] && this._host.fedChamp[this._host.fed][4] != this._host.fedOldChamp[this._host.fed][4])
            {
               this._host.chance = 3;
            }
            if (this._host.Rnd(0, this._host.chance) <= 1 && this._host.gamNextDate > 0 && this._host.charFed[this._host.pChar[this._host.matchWinner]] == this._host.charFed[this._host.pChar[this._host.matchLoser]])
            {
               if (this._host.matchWinner == this._host.matchPlayer)
               {
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.pChar[this._host.matchLoser];
               }
               else
               {
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.pChar[this._host.matchWinner];
               }
               this._host.BookDate(this._host.gamNextDate);
            }
         }
         if (this._host.matchWinner == 0 && this._host.matchTeams >= 0 && this._host.matchTimeLim > 0 && this._host.matchMins >= this._host.matchTimeLim)
         {
            if (this._host.matchPlayer > 0 && this._host.pEliminated[this._host.matchPlayer] == 0 && opponent > 0 && this._host.pEliminated[opponent] == 0)
            {
               this._host.randy = this._host.Rnd(0, 8);
               if (this._host.randy == 0)
               {
                  this._host.TriggerPromo(304);
                  this._host.promoTim = -50;
                  this._host.promoActor[1] = this._host.matchPlayer;
                  this._host.promoActor[2] = opponent;
               }
               if (this._host.randy == 1 && this._host.no_refs > 0)
               {
                  this._host.TriggerPromo(309 + this._host.Rnd(0, 1));
                  this._host.promoTim = -50;
                  this._host.promoActor[1] = this._host.no_wrestlers + 1;
               }
               if (this._host.randy == 2)
               {
                  this._host.TriggerPromo(323);
                  this._host.promoTim = -50;
                  this._host.promoActor[1] = this._host.matchPlayer;
                  this._host.promoActor[2] = opponent;
               }
               if (this._host.Rnd(0, 1) == 0 && this._host.gamNextDate > 0 && this._host.charFed[this._host.pChar[opponent]] == this._host.charFed[this._host.gamChar])
               {
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.pChar[opponent];
                  this._host.BookDate(this._host.gamNextDate);
               }
            }
         }
         if (this._host.matchReward >= 7 && this._host.matchReward <= 9 && this._host.matchWinner > 0)
         {
            if (this._host.Rnd(0, 1) <= 1)
            {
               this._host.TriggerPromo(313);
               this._host.promoTim = -50;
               this._host.promoActor[1] = this._host.matchWinner;
               this._host.promoActor[2] = this._host.no_wrestlers + 1;
            }
            if (this._host.gamMode == 1 && this._host.pTeam[this._host.matchWinner] == this._host.pTeam[this._host.matchPlayer] && this._host.gamNextDate > 0)
            {
               this._host.gamOpponent[this._host.gamNextDate] = this._host.pChar[this._host.no_wrestlers + 1];
               this._host.gamMatch[this._host.gamNextDate] = 2;
               if (this._host.fed == 9)
               {
                  this._host.gamMatch[this._host.gamNextDate] = 11;
               }
               if (this._host.matchReward == 9)
               {
                  this._host.gamMatch[this._host.gamNextDate] = 14;
               }
            }
         }
         if (this._host.gamMode == 1 && this._host.gamPromo[this._host.gamDate] == 240 && this._host.gamPromoVariable[this._host.gamDate] > 0)
         {
            if (this._host.pChar[this._host.matchWinner] == this._host.gamOpponent[this._host.gamDate])
            {
               this._host.TriggerPromo(339);
            }
            else
            {
               this._host.TriggerPromo(340);
            }
            this._host.promoTim = -50;
            this._host.promoActor[1] = this._host.matchPlayer;
            this._host.promoActor[2] = this._host.Counterpart(this._host.matchPlayer);
         }
         if (this._host.gamMode == 1 && this._host.gamPromo[this._host.gamDate] == 241 && this._host.gamPromoVariable[this._host.gamDate] > 0)
         {
            if (this._host.matchWinner == this._host.matchPlayer)
            {
               this._host.TriggerPromo(341);
            }
            else
            {
               this._host.TriggerPromo(342);
            }
            this._host.promoTim = -50;
            this._host.promoActor[1] = this._host.matchPlayer;
            this._host.promoActor[2] = this._host.Counterpart(this._host.matchPlayer);
         }
         if (this._host.gamMode > 0 && this._host.matchGimmick == 24 && this._host.matchPlayer > 0)
         {
            if (this._host.matchWinner > 0 && this._host.pTeam[this._host.matchWinner] == this._host.pTeam[this._host.matchPlayer])
            {
               this._host.TriggerPromo(311);
            }
            else
            {
               this._host.TriggerPromo(312);
            }
            this._host.promoTim = -50;
            this._host.promoActor[1] = this._host.matchPlayer;
            this._host.promoActor[2] = this._host.pClient[this._host.matchPlayer];
         }
         if (this._host.gamMode == 1 && this._host.gamNextDate > 0 && this._host.fed == this._host.charFed[this._host.gamChar])
         {
            if (this._host.fedChamp[this._host.fed][1] != this._host.fedOldChamp[this._host.fed][1])
            {
               if (this._host.fedChamp[this._host.fed][1] == this._host.gamChar && this._host.Rnd(0, 1) == 0)
               {
                  this._host.gamPromo[this._host.gamNextDate] = 274 + this._host.charHeel[this._host.fedChamp[this._host.fed][1]];
               }
               if (this._host.fedChamp[this._host.fed][1] != this._host.gamChar && this._host.Rnd(0, 3) == 0)
               {
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.fedChamp[this._host.fed][1];
                  this._host.gamPromo[this._host.gamNextDate] = 274 + this._host.charHeel[this._host.fedChamp[this._host.fed][1]];
                  this._host.gamPromoPerspective[this._host.gamNextDate] = -1;
               }
            }
            if (this._host.fedChamp[this._host.fed][2] != this._host.fedOldChamp[this._host.fed][2])
            {
               if (this._host.fedChamp[this._host.fed][2] == this._host.gamChar && this._host.Rnd(0, 1) == 0)
               {
                  this._host.gamPromo[this._host.gamNextDate] = 274 + this._host.charHeel[this._host.fedChamp[this._host.fed][2]];
               }
               if (this._host.fedChamp[this._host.fed][2] != this._host.gamChar && this._host.Rnd(0, 3) == 0)
               {
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.fedChamp[this._host.fed][2];
                  this._host.gamPromo[this._host.gamNextDate] = 274 + this._host.charHeel[this._host.fedChamp[this._host.fed][2]];
                  this._host.gamPromoPerspective[this._host.gamNextDate] = -1;
               }
            }
            if (this._host.fedChamp[this._host.fed][3] != this._host.fedOldChamp[this._host.fed][3] && this._host.fedChamp[this._host.fed][3] != this._host.fedOldChamp[this._host.fed][4] && this._host.fedChamp[this._host.fed][4] != this._host.fedOldChamp[this._host.fed][3] && this._host.fedChamp[this._host.fed][4] != this._host.fedOldChamp[this._host.fed][4])
            {
               if (this._host.fedChamp[this._host.fed][3] == this._host.gamChar || this._host.fedChamp[this._host.fed][4] == this._host.gamChar)
               {
                  if (this._host.Rnd(0, 1) == 0)
                  {
                     this._host.gamPromo[this._host.gamNextDate] = 276;
                  }
               }
               else if (this._host.Rnd(0, 3) == 0)
               {
                  this._host.gamOpponent[this._host.gamNextDate] = this._host.fedChamp[this._host.fed][3];
                  this._host.gamPromo[this._host.gamNextDate] = 276;
                  this._host.gamPromoPerspective[this._host.gamNextDate] = -1;
               }
            }
         }
      }

      public function ShowPromos():void
      {
         if (this._host.matchPromo == 1)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "Whether you were a fan of what we did in 2D or 3D is your";
               this._host.promoLineB = "first time, you\'re here because you believe in CHANGE!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "For too long now, wrestling games have suffered the";
               this._host.promoLineB = "same problem as wrestling on TV - complacency.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 1, 0);
               this._host.promoLineA = "But we\'re not here to play card games. This is";
               this._host.promoLineB = "a REAL \'super card\' full of REAL wrestling!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 14, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 1, 0);
               this._host.promoLineA = "You might say we\'re going to show them \'No Mercy\'.";
               this._host.promoLineB = "Some may even think of it as FIRE pro wrestling!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 15, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "But as much as we respect the past, it\'s";
               this._host.promoLineB = "also our intention to crown a NEW champion.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "To set a NEW standard for the NEXT decade!";
               this._host.promoLineB = "With your support, we know we can do just that.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 13, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 2)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "Wrestling fans have come to expect an experience";
               this._host.promoLineB = "like this to cost $60. Some may say $9.99 per month.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "But thanks to the support of our sponsors,";
               this._host.promoLineB = "we can give you these regular shows for FREE!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.Pop(0, 14, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 2, -23);
               this._host.promoLineA = "Our priority here is to get the word out about the";
               this._host.promoLineB = "\'Wrestling Revolution\' and show you what we can do.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 3, 0);
               this._host.promoLineA = "The exciting thing is that this is all a work-in-";
               this._host.promoLineB = "progress that\'s only going to keep getting better!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "Every time you see us, there\'ll be new moves,";
               this._host.promoLineB = "new weapons - and new talent putting them to use!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "And eventually it\'ll evolve to the point";
               this._host.promoLineB = "where this entire business is in YOUR hands!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 13, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 3)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "Some other wrestling promotions wished they could be";
               this._host.promoLineB = "with you tonight, but they\'ve been delayed until next month!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -23);
               this._host.promoLineA = "But we\'re here - and we\'ll always show up whenever and";
               this._host.promoLineB = "wherever wrestling fans are being fed a poor diet!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 2, 0);
               this._host.promoLineA = "Oh, you\'ve never heard a \'shoot\' promo in a game";
               this._host.promoLineB = "before? We\'re not here to insult your intelligence.";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 1, 0);
               this._host.promoLineA = "The \'Monday Night Wars\' may be over on television,";
               this._host.promoLineB = "but they\'re only just getting started on mobiles!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 16, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "And the one good thing about war is that somebody";
               this._host.promoLineB = "fighting for their life always give their best!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 4)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -38);
               this._host.promoLineA = "If you upstarts really knew anything about this";
               this._host.promoLineB = "business, you\'d know it\'s time for you to LEAVE!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -23);
               this._host.promoLineA = "We\'re the ONLY show in town - and we got there";
               this._host.promoLineB = "by putting every single competitor out of business.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "That\'s a shame because a wrestler is only as good as the";
               this._host.promoLineB = "opponents they\'ve faced - which makes you good for NOTHING!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "We had a good thing going! We had these idiots believing";
               this._host.promoLineB = "that a little card game was all they needed on their mobile.";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Now you\'ve taught them to expect 3D? For FREE?! We";
               this._host.promoLineB = "had them queuing up to spend $25 on content like that.";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "But this nonsense ends tonight! Once we bury you inside this";
               this._host.promoLineB = "cage, your little \'revolution\' will be over before it begins.";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 13, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 7 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "I wouldn\'t be so sure about that. After all, if it wasn\'t for";
               this._host.promoLineB = "US you\'d never even be involved in a match of this size!";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 14, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 7 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 5)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "Before we get on with this match, we have to thank you";
               this._host.promoLineB = "that we\'re even able to be back here again tonight.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "Thanks to your support, our debut show entertained";
               this._host.promoLineB = "over 100,000 wrestling fans in its first week alone!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 3, 0);
               this._host.promoLineA = "We could fill a stadium every night of the week with those";
               this._host.promoLineB = "kinds of numbers! And that\'s exactly what we intend to do.";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 3, 0);
               this._host.promoLineA = "We\'re the #1 brand of wrestling on mobiles right now, and";
               this._host.promoLineB = "all that remains is to become the #1 sport of ANY kind!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 6)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "In wrestling we like to talk about a 5-star match, but";
               this._host.promoLineB = "we really need to thank you for making this a 5-star app!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "We have thousands of 5-star reviews already,";
               this._host.promoLineB = "but it\'s important that we keep it up.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 2, 0);
               this._host.promoLineA = "If you enjoyed anything about tonight\'s show, please";
               this._host.promoLineB = "consider leaving us a positive review on the way out.";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 13, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 3, 0);
               this._host.promoLineA = "The more 5-star ratings we get, the quicker we\'ll be";
               this._host.promoLineB = "back at you with yet MORE free updates to enjoy!";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "And even if you DON\'T like what we\'re offering,";
               this._host.promoLineB = "please consider 2 or 3 stars instead of just 1!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "It takes 5 sensible reviews to restore balance every";
               this._host.promoLineB = "time there\'s 1 of those hysterical protest votes.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 7)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "We\'ve had a lot of great feedback this week, and";
               this._host.promoLineB = "we\'ve heard from people who want to have more control.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "Rest assured that we will hand this show over to YOU";
               this._host.promoLineB = "soon enough! But every option needs to be in place first.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 3, 0);
               this._host.promoLineA = "Eventually, this universe will even evolve into one";
               this._host.promoLineB = "where you can have your own CAREER in this business!";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 2, 0);
               this._host.promoLineA = "And if you don\'t believe us, you can look up the";
               this._host.promoLineB = "original 2D that gives you a taste of all of that.";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 14, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "We just want to thank you for your patience at this";
               this._host.promoLineB = "early stage, and we hope you enjoy the process unfolding.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 8)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "Listen, kid, I need to tell you from bitter experience";
               this._host.promoLineB = "what happens when you take your ball and go home...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -62);
               this._host.promoLineA = "I can already SEE what happens, because ever since you";
               this._host.promoLineB = "took YOUR ball home you turned into a ball yourself!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "I could say the same about YOU! When you had a pizza";
               this._host.promoLineB = "named after you, it was because they used you as the dough!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Well YOU\'RE so fat the only reason your \'Stunner\' knocks";
               this._host.promoLineB = "anybody out is because your armpits knock them out first!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "YOU so fat the only way you could ever put anybody";
               this._host.promoLineB = "to \'sleep\' is when you roll on top of them in bed!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "YOU so fat you\'ve been wearing the same black trunks";
               this._host.promoLineB = "for 20 years because nobody can get them off your ass!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 7 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "YOU so fat they had to get rid of the ramp so that they";
               this._host.promoLineB = "can ROLL your ass out of here after I knock you out!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 2, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 7 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 9)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[2];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Ever since you got injured, the whole world has felt";
               this._host.promoLineB = "sorry for you - but I don\'t buy it for a second!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "The only reason you\'ve been hiding at home is so";
               this._host.promoLineB = "that people don\'t notice that you\'re half my size!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "Well the only reason YOU\'VE been pretending to be injured";
               this._host.promoLineB = "is so that nobody realizes you can\'t actually wrestle!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.Pop(0, 19, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "It\'s a shame you didn\'t break your jaw at the same time";
               this._host.promoLineB = "so that you could hide the fact you can\'t talk either!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "I don\'t know whether you\'re really injured or not right";
               this._host.promoLineB = "now, but I do know that you WILL be after this match!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 10)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "Thank you for sticking with us up to this point,";
               this._host.promoLineB = "because we\'re here to celebrate 5 MILLION downloads!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], 0, 3, 0);
               this._host.promoLineA = "5 million viewers means that Wrestling Revolution is the";
               this._host.promoLineB = "2nd biggest brand of wrestling in the world right now?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 9, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[3], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "A few million FREE downloads? We\'ll let you sit at the";
               this._host.promoLineB = "big boys table when you have that many paying customers!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[3], 1, 0);
               this._host.promoLineA = "Hey, if you guys don\'t get another TV deal soon,";
               this._host.promoLineB = "maybe you\'ll be glad of exposure like this!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[3], 1, 0);
               this._host.promoLineA = "Wrestling on TV is dead and a revolution";
               this._host.promoLineB = "in the palm of your hand is the future...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 5 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 11)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -23);
               this._host.promoLineA = "When you people voted for a 6-sided ring,";
               this._host.promoLineB = "did you give any thought to the wrestlers?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -12);
               this._host.promoLineA = "This thing has less give and hurts more. My safety should";
               this._host.promoLineB = "not be in the hands of morons who don\'t understand that!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Relax, in a game the only thing that 6 sides";
               this._host.promoLineB = "hurts is your THUMBS from playing too much!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Although I may have to make an exception in your case,";
               this._host.promoLineB = "because you\'re going to feel every pixel of THIS beating!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 12)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, -47);
               this._host.promoLineA = "Well you know something, brothers, when I heard there was a";
               this._host.promoLineB = "\'XXX taping\' I knew it was something I wanted to be part of!";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -56);
               this._host.promoLineA = "Er... when I wrote \'XXX taping\' in that e-mail I meant";
               this._host.promoLineB = "that this would be a SECRET taping to surprise the fans!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, this._host.animID[0] + 49);
               this._host.promoLineA = "Damn, every time I get naked it always blows up in my face!";
               this._host.promoLineB = "But that e-mail had my name right there next to \'Dickie\'?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, -23);
               this._host.promoLineA = "That\'s MY name! I\'m the booker here and I didn\'t want to miss";
               this._host.promoLineB = "this for the world... although now I\'m starting to wish I did!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, this._host.animID[0] + 49);
               this._host.promoLineA = "I\'m tired of you promoters trying to take advantage of";
               this._host.promoLineB = "me and I\'m going to put a stop to it once and for all!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -47);
               this._host.promoLineA = "Since you asked for it, whatcha gonna do";
               this._host.promoLineB = "when my 2.4 inch python runs wild on YOU?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 13)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "The Network may be the Not-work here in the UK,";
               this._host.promoLineB = "but you don\'t have to be so miserable about it!";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "Are you people so illiterate that you don\'t even";
               this._host.promoLineB = "know how to enter a fake address and use a VPN?";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "When they called this \'Broken Britain\', I assumed it was";
               this._host.promoLineB = "because of all the crime, unemployment, and drug abuse!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "But it turns out you have so many rats nibbling cables";
               this._host.promoLineB = "that nobody can even broadcast in this 3rd world country!";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "All those immigrants and you still can\'t get the job done? How";
               this._host.promoLineB = "many of you even speak English well enough to understand me?!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "The UK may not be part of YOUR universe, but they";
               this._host.promoLineB = "have always been part of the Wrestling Revolution!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 2, 1);
                  this._host.Pop(0, 12, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 7 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "In fact, the revolution BEGAN here in England.";
               this._host.promoLineB = "But for you, I\'m afraid this is where it ENDS!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.Pop(0, 14, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 7 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 14)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "As a Scotsman myself, I\'ve been paying attention";
               this._host.promoLineB = "to Scottish independents... and ICW gets my vote!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "But seriously, I know how important Scottish independence is.";
               this._host.promoLineB = "I\'m so independent from Scotland that I live in Canada!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 8, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "And as a Canadian, I know what it\'s like to live north";
               this._host.promoLineB = "of a morally bankrupt hive of scum and villainy.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "Like many of you, I can\'t read so well - so I get";
               this._host.promoLineB = "all of my politics from documentaries like Braveheart!";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "This may be a joke to you, but it\'s an issue that";
               this._host.promoLineB = "REAL Scots like me are prepared to fight for!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "If you\'re so keen on independence, come here and";
               this._host.promoLineB = "I\'ll make your head \'independent\' from your body!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 6 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 15)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "I\'m tired of seeing the same old faces on";
               this._host.promoLineB = "this promotional tour, but it ends tonight!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, -38);
               this._host.promoLineA = "I challenge ANYBODY hiding in the back to";
               this._host.promoLineB = "come out and face me in a surprise match...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.Pop(0, 14, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 16)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, -23);
               this._host.promoLineA = "I\'m the best in the world... if we don\'t consider Japan part";
               this._host.promoLineB = "part of the world... so you better listen to my demands!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Of course, you\'ve always had a direct line to me.";
               this._host.promoLineB = "What would it take to make you happy with your role?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "SHUT UP! I should get to say more words than you!";
               this._host.promoLineB = "The first thing I want is a tour bus to travel on?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "OK, I\'ll make sure you travel in comfort at all times...";
               this._host.promoTim += 1;
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 5 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "That\'s a start, I suppose. Next I want to be free to";
               this._host.promoLineB = "cut a candid promo that disses you and your family?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 6 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "Sounds a little hurtful, but we\'ll hear you out...";
               this._host.promoTim += 1;
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 7 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "Hear me out NOW! To go with that, I want music by";
               this._host.promoLineB = "REAL artists such as Killswitch and Living Colour?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 8 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 3, 0);
               this._host.promoLineA = "That\'s very costly, but could be arranged...";
               this._host.promoTim += 1;
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 9 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "Agree faster without explanations! Of course, I also want";
               this._host.promoLineB = "the longest title reign of anybody in recent memory?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 10 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "If it means you won\'t hurt any hostages, then fine...";
               this._host.promoTim += 1;
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 4, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 11 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 3, 0);
               this._host.promoLineA = "Actually, this is going better than I thought! Oh,";
               this._host.promoLineB = "and could I main event your biggest show as well?";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 12 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[2], this._host.promoActor[1], 1, 0);
               this._host.promoLineA = "Sorry, we already have plans for that involving the";
               this._host.promoLineB = "biggest movie star in the world vs our biggest name.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 13 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], this._host.promoActor[2], 1, 0);
               this._host.promoLineA = "That\'s not fair! I\'m going to kick your face in";
               this._host.promoLineB = "until you learn to agree to ALL of my demands!";
               if (this._host.promoTim >= 25 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 6, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 13 && this._host.promoTim > 0)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 80)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "Ladies and gentlemen, it seems we\'re having some technical";
               this._host.promoLineB = "difficulties tonight and we lost our internet connection!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 7, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "I\'m afraid that means this match cannot be";
               this._host.promoLineB = "broadcast and will no longer be taking place.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 3, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 3 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 2, 0);
               this._host.promoLineA = "I\'m sure you\'re disappointed, but we hope we";
               this._host.promoLineB = "can get back online in time to finish the show!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 20, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 4 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "In the meantime, there are always free";
               this._host.promoLineB = "training sessions available backstage.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(0, 5, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 4 && this._host.promoTim > 0)
            {
               this._host.matchState = -1;
               this._host.gotim = 0;
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 93)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "Before we go any further, take a look at";
               this._host.promoLineB = "this special offer from one of our partners...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -1, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoReact < this._host.promoPage)
            {
               this._host.DisplayVideoAd();
               this._host.promoReact = this._host.promoPage;
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 94)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "Every good match needs a video package, so";
               this._host.promoLineB = "take a look at this one and see what you think...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -1, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoReact < this._host.promoPage)
            {
               this._host.DisplayVideoAd();
               this._host.promoReact = this._host.promoPage;
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 95)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "We\'re bringing you the most free content in wrestling,";
               this._host.promoLineB = "so please support the sponsors that make it possible...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -1, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoReact < this._host.promoPage)
            {
               this._host.DisplayVideoAd();
               this._host.promoReact = this._host.promoPage;
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 96)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 0);
               this._host.promoLineA = "It costs a lot of money to see a star like me,";
               this._host.promoLineB = "so allow my sponsors to help pay the bills...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -1, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoReact < this._host.promoPage)
            {
               this._host.DisplayVideoAd();
               this._host.promoReact = this._host.promoPage;
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 97)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.namer = this._host.charName[this._host.pChar[this._host.Counterpart(this._host.promoFoc)]];
               this._host.promoLineA = "Join us after the commercial break";
               this._host.promoLineB = "if you want to see " + this._host.namer + " break!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -1, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoReact < this._host.promoPage)
            {
               this._host.DisplayVideoAd();
               this._host.promoReact = this._host.promoPage;
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 98)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 0, 0);
               this._host.namer = this._host.DescribeMatch();
               if (this._host.DescribeGimmick() != "")
               {
                  this._host.namer = this._host.DescribeGimmick() + " " + this._host.namer;
               }
               this._host.promoLineA = "If you want to see me win this \'" + this._host.namer + "\'";
               this._host.promoLineB = "match, stay tuned after the commercial break!";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -1, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 1 && this._host.promoReact < this._host.promoPage)
            {
               this._host.DisplayVideoAd();
               this._host.promoReact = this._host.promoPage;
            }
            if (this._host.promoPage > 1 && this._host.promoTim > 10)
            {
               this._host.matchPromo = 0;
            }
         }
         if (this._host.matchPromo == 99)
         {
            if (this._host.promoPage == 1 && this._host.promoTim <= 0)
            {
               this._host.promoFoc = this._host.promoActor[1];
            }
            if (this._host.promoPage == 1 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 3, 0);
               this._host.promoLineA = "This match wouldn\'t be taking place without our";
               this._host.promoLineB = "sponsors, so join us after the commercial break...";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, -1, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage == 2 && this._host.promoTim == 0 && this._host.Rnd(0, 1) == 0)
            {
               this._host.promoPage = 3;
            }
            if (this._host.promoPage == 2 && this._host.promoTim > 0)
            {
               this._host.MakeSpeech(this._host.promoActor[1], 0, 1, 0);
               this._host.promoLineA = "Hey, at least we don\'t show ads DURING a match!";
               this._host.promoLineB = "This is the only \'app\' you need to see everything.";
               if (this._host.promoTim >= 50 && this._host.promoReact < this._host.promoPage)
               {
                  this._host.Pop(this._host.promoFoc, 0, 1);
                  this._host.promoReact = this._host.promoPage;
               }
            }
            if (this._host.promoPage > 2 && this._host.promoReact < this._host.promoPage)
            {
               this._host.DisplayVideoAd();
               this._host.promoReact = this._host.promoPage;
            }
            if (this._host.promoPage > 2 && this._host.promoTim > 10)
            {
               this._host.matchPromo = 0;
            }
         }
      }
   }
}
