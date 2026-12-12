package wr3d.assets
{
   /**
    * Procedural character, gimmick, moveset, and costume generator for WR3D.
    *
    * Delegates host state access and cross-subsystem calls through an injected host reference
    * so MainTimeline remains thin while preserving exact generation behavior.
    */
   public class CharacterGenerator
   {
      private var _host:Object;

      public function CharacterGenerator(host:Object)
      {
         this._host = host;
      }

      public function GenerateCharacter(char:int):void
      {
         if (this._host.Rnd(0, 10) == 0)
         {
            this._host.charGender[char] = 1;
         }
         else
         {
            this._host.charGender[char] = 0;
         }
         this._host.charName[char] = this._host.GenerateName(char);
         this._host.charTeamName[char] = "Team " + this._host.ShortName(this._host.charName[char], 1);
         if (this._host.Rnd(0, 1) == 0)
         {
            this._host.charAge[char] = this._host.Rnd(21, 45);
         }
         else
         {
            this._host.charAge[char] = this._host.Rnd(16, 60);
         }
         this._host.charRole[char] = 1;
         this._host.charHeel[char] = this._host.Rnd(0, 1);
         this._host.charLimb[char] = new Array();
         this._host.charR[char] = new Array();
         this._host.charG[char] = new Array();
         this._host.charB[char] = new Array();
         this._host.charFlesh[char] = new Array();
         this._host.charPads[char] = new Array();
         this._host.charBaggy[char] = new Array();
         for (this._host.coz = 1; this._host.coz <= 3; ++this._host.coz)
         {
            this._host.charLimb[char][this._host.coz] = new Array();
            this._host.charR[char][this._host.coz] = new Array();
            this._host.charG[char][this._host.coz] = new Array();
            this._host.charB[char][this._host.coz] = new Array();
            this._host.charFlesh[char][this._host.coz] = new Array();
            this._host.charPads[char][this._host.coz] = new Array();
            this._host.charBaggy[char][this._host.coz] = new Array();
         }
         this.GenerateFace(char);
         this.GenerateHairStyle(char);
         this.GenerateHairColour(char);
         this.GenerateBeard(char);
         for (this._host.coz = 1; this._host.coz <= 3; this.GenerateCostume(char, this._host.coz), ++this._host.coz)
         {
         }
         this.WearReferee(char, 3);
         this._host.charBuild[char] = this._host.Rnd(3, this._host.no_builds);
         if (this._host.Rnd(0, 1) == 0)
         {
            this._host.charBuild[char] = 5;
         }
         if (this._host.charGender[char] == 1)
         {
            this._host.charBuild[char] = this._host.Rnd(1, 2);
         }
         this._host.idol = 0;
         if (this._host.Rnd(0, 1) == 0)
         {
            do
            {
               this._host.idol = this._host.Rnd(1, this._host.no_chars);
            }
            while (this._host.charGender[this._host.idol] != this._host.charGender[char] || char == this._host.idol);

         }
         if (this._host.idol > 0)
         {
            this._host.charHeight[char] = this._host.charHeight[this._host.idol];
         }
         else
         {
            this._host.charHeight[char] = this._host.Rnd(95, 105);
            if (this._host.charAge[char] < 18)
            {
               this._host.charHeight[char] = this._host.Rnd(70, 80) + this._host.charAge[char];
            }
            if (this._host.charGender[char] == 1)
            {
               this._host.charHeight[char] -= this._host.Rnd(5, 10);
            }
            this._host.randy = this._host.Rnd(0, 10);
            if (this._host.randy <= 2)
            {
               this._host.charHeight[char] += this._host.Rnd(-5, 5);
            }
            if (this._host.randy == 3 && this._host.charGender[char] == 0)
            {
               this._host.charHeight[char] += this._host.Rnd(-5, 10);
            }
            if (this._host.randy == 4)
            {
               this._host.charHeight[char] = this._host.Rnd(86, 110);
            }
            if (this._host.charHeight[char] < 86)
            {
               this._host.charHeight[char] = 86;
            }
            if (this._host.charHeight[char] > 110)
            {
               this._host.charHeight[char] = 110;
            }
         }
         this.GenerateStats(char);
         this.GenerateGimmick(char, 0);
         this.GenerateAttacks(char, 0);
         this.GenerateMoves(char, 0);
         this._host.charContract[char] = 0;
         this._host.charSalary[char] = 0;
         this._host.charClause[char] = new Array();
         for (this._host.count = 1; this._host.count <= 3; this._host.charClause[char][this._host.count] = 0, ++this._host.count)
         {
         }
         this._host.charWorth[char] = this._host.CalculateWorth(char);
         if (this._host.charFed[char] > 0)
         {
            this._host.GenerateContract(char);
         }
         this._host.charVacant[char] = 0;
         this._host.charOldVacant[char] = 0;
         this._host.charInjured[char] = 0;
         this._host.charOldInjured[char] = 0;
         this._host.charHealth[char] = 100;
         this._host.charOldHealth[char] = this._host.charHealth[char];
         this._host.charTraining[char] = 0;
         this._host.charArrived[char] = 1;
         this._host.charWorked[char] = 0;
         this.GenerateRelationships(char);
         trace("Generated character #" + char);
      }

      public function GenerateStats(char:int):void
      {
         this._host.charStat[char] = new Array();
         this._host.charOldStat[char] = new Array();
         this._host.charNewStat[char] = new Array();
         for (this._host.count = 1; this._host.count <= 8; ++this._host.count)
         {
            this._host.charStat[char][this._host.count] = this._host.Rnd(10, 19);
            if (this._host.charFed[char] == 7)
            {
               if (this._host.count == 1)
               {
                  this._host.charStat[char][this._host.count] = this._host.Rnd(10, 14);
               }
               if (this._host.count >= 2 && this._host.count <= 6)
               {
                  this._host.charStat[char][this._host.count] = this._host.Rnd(10, 16);
               }
               if (this._host.count == 8)
               {
                  this._host.charStat[char][this._host.count] = this._host.Rnd(10, 17);
               }
            }
            else
            {
               if (this._host.count == 1)
               {
                  this._host.charStat[char][this._host.count] = this._host.Rnd(12, 19);
               }
               if (this._host.count >= 2 && this._host.count <= 6 && this._host.charStat[char][this._host.count] <= 13)
               {
                  this._host.charStat[char][this._host.count] = this._host.Rnd(this._host.charStat[char][this._host.count], 16);
               }
            }
            this._host.charStat[char][this._host.count] *= 5;
            if (this._host.Rnd(0, 2) == 0 && this._host.count >= 2 && this._host.count <= 8)
            {
               this._host.charStat[char][this._host.count] = this._host.charStat[this._host.Rnd(1, this._host.no_chars)][this._host.count];
            }
         }
         this._host.charPeaked[char] = 0;
         this._host.ResetOldStats(char);
         this._host.ResetNewStats(char);
      }

      public function GenerateRelationships(char:int):void
      {
         var f:int = 0;
         f = this._host.charFed[char];
         this._host.charRelationship[char] = new Array();
         for (this._host.count = 1; this._host.count <= 6; ++this._host.count)
         {
            this._host.charRelationship[char][this._host.count] = 0;
            if (f > 0)
            {
               if (this._host.count <= 2 && this._host.Rnd(0, 10) == 0)
               {
                  this._host.charRelationship[char][this._host.count] = this._host.fedRoster[f][this._host.Rnd(1, this._host.fedSize[f])];
               }
               if (this._host.count >= 3 && this._host.count <= 4 && this._host.Rnd(0, 2) == 0)
               {
                  this._host.charRelationship[char][this._host.count] = this._host.fedRoster[f][this._host.Rnd(1, this._host.fedSize[f])];
               }
            }
            if (this._host.count >= 5 && this._host.Rnd(0, 2) == 0)
            {
               this._host.charRelationship[char][this._host.count] = this._host.Rnd(1, this._host.no_chars);
            }
         }
      }

      public function GenerateGimmick(char:int, idol:int):void
      {
         if (idol > 0)
         {
            this._host.charStance[char] = this._host.charStance[idol];
            this._host.charWalk[char] = this._host.charWalk[idol];
            this._host.charTaunt[char] = new Array();
            for (this._host.count = 1; this._host.count <= 4; this._host.charTaunt[char][this._host.count] = this._host.charTaunt[idol][this._host.count], ++this._host.count)
            {
            }
            this._host.charTheme[char] = this._host.charTheme[idol];
            this._host.charLight[char] = this._host.charLight[idol];
            this._host.charProp[char] = this._host.charProp[idol];
         }
         else
         {
            this._host.charStance[char] = this._host.Rnd(1, this._host.no_stances);
            if (this._host.charGender[char] == 1)
            {
               if (this._host.Rnd(0, 1) == 0)
               {
                  this._host.charStance[char] = 7;
               }
            }
            else if (this._host.charStance[char] == 7 && this._host.Rnd(0, 2) > 0)
            {
               this._host.charStance[char] = 1;
            }
            if (this._host.charStance[char] >= 2 && this._host.charStance[char] <= 5 && this._host.Rnd(0, 2) > 0)
            {
               this._host.charStance[char] = 1;
            }
            this._host.charWalk[char] = 1;
            this._host.charTaunt[char] = new Array();
            for (this._host.count = 1; this._host.count <= 4; this._host.charTaunt[char][this._host.count] = this._host.Rnd(0, this._host.tauntStandard.length - 1), ++this._host.count)
            {
            }
            this._host.charTheme[char] = this._host.Rnd(1, this._host.no_themes);
            this._host.charLight[char] = this._host.Rnd(0, this._host.no_lights);
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.charLight[char] = 4;
            }
            this._host.charProp[char] = 0;
            if (this._host.Rnd(0, 10) == 0)
            {
               this._host.charProp[char] = this._host.Rnd(4, this._host.no_weaptypes);
            }
         }
         this._host.charDeviceTheme[char] = "";
         this._host.charThemeName[char] = "None";
         this._host.charThemeStart[char] = 0;
      }

      public function GenerateAttacks(char:int, idolize:int):void
      {
         this._host.charAttack[char] = new Array();
         for (this._host.count = 1; this._host.count <= 8; ++this._host.count)
         {
            do
            {
               this._host.idol = this._host.Rnd(1, this._host.no_chars);
            }
            while (this._host.idol == char);

            if (idolize > 0)
            {
               this._host.idol = idolize;
            }
            this._host.charAttack[char][this._host.count] = this._host.charAttack[this._host.idol][this._host.count];
            if (idolize == 0 && this._host.Rnd(0, 1) == 0)
            {
               this._host.charAttack[char][this._host.count] = this._host.RndArray(this._host.libAttack[this._host.count], 1);
            }
         }
         this._host.charCrush[char] = new Array();
         do
         {
            this._host.idol = this._host.Rnd(1, this._host.no_chars);
         }
         while (this._host.idol == char);

         if (idolize > 0)
         {
            this._host.idol = idolize;
         }
         for (this._host.count = 1; this._host.count <= 8; ++this._host.count)
         {
            do
            {
               this._host.idol = this._host.Rnd(1, this._host.no_chars);
            }
            while (this._host.idol == char);

            if (idolize > 0)
            {
               this._host.idol = idolize;
            }
            this._host.charCrush[char][this._host.count] = this._host.charCrush[this._host.idol][this._host.count];
            if (idolize == 0 && this._host.Rnd(0, 1) == 0)
            {
               this._host.charCrush[char][this._host.count] = this._host.RndArray(this._host.libCrush[this._host.count], 1);
            }
         }
      }

      public function GenerateMoves(char:int, idolize:int):void
      {
         var bodyPart:int = 0;
         this._host.charMove[char] = new Array();
         do
         {
            this._host.idol = this._host.Rnd(1, this._host.no_chars);
         }
         while (this._host.idol == char);

         if (idolize > 0)
         {
            this._host.idol = idolize;
         }
         for (this._host.count = 1; this._host.count <= 20; this._host.charMove[char][this._host.count] = this._host.charMove[this._host.idol][this._host.count], ++this._host.count)
         {
         }
         if (idolize == 0)
         {
            for (this._host.count = 13; this._host.count <= 20; ++this._host.count)
            {
               do
               {
                  this._host.idol = this._host.Rnd(1, this._host.no_chars);
               }
               while (this._host.idol == char);

               this._host.charMove[char][this._host.count] = this._host.charMove[this._host.idol][this._host.count];
            }
         }
         this._host.charBackMove[char] = new Array();
         do
         {
            this._host.idol = this._host.Rnd(1, this._host.no_chars);
         }
         while (this._host.idol == char);

         if (idolize > 0)
         {
            this._host.idol = idolize;
         }
         for (this._host.count = 1; this._host.count <= 7; this._host.charBackMove[char][this._host.count] = this._host.charBackMove[this._host.idol][this._host.count], ++this._host.count)
         {
         }
         this._host.charGroundMove[char] = new Array();
         for (bodyPart = 1; bodyPart <= 2; bodyPart++)
         {
            this._host.charGroundMove[char][bodyPart] = new Array();
            this._host.charGroundMove[char][bodyPart][0] = this._host.libGroundMove[bodyPart][1];
            do
            {
               this._host.idol = this._host.Rnd(1, this._host.no_chars);
            }
            while (this._host.idol == char);

            if (idolize > 0)
            {
               this._host.idol = idolize;
            }
            for (this._host.count = 1; this._host.count <= 3; this._host.charGroundMove[char][bodyPart][this._host.count] = this._host.charGroundMove[this._host.idol][bodyPart][this._host.count], ++this._host.count)
            {
            }
         }
      }

      public function CopyCharacter(sourceChar:int, targetChar:int):void
      {
         this._host.charName[targetChar] = this._host.charName[sourceChar];
         this._host.charTeamName[targetChar] = this._host.charTeamName[sourceChar];
         this._host.charGender[targetChar] = this._host.charGender[sourceChar];
         this._host.charAge[targetChar] = this._host.charAge[sourceChar];
         this._host.charRole[targetChar] = this._host.charRole[sourceChar];
         this._host.charHeel[targetChar] = this._host.charHeel[sourceChar];
         this._host.charTheme[targetChar] = this._host.charTheme[sourceChar];
         this._host.charDeviceTheme[targetChar] = this._host.charDeviceTheme[sourceChar];
         this._host.charThemeName[targetChar] = this._host.charThemeName[sourceChar];
         this._host.charThemeStart[targetChar] = this._host.charThemeStart[sourceChar];
         this._host.charLight[targetChar] = this._host.charLight[sourceChar];
         this._host.charTitan[targetChar] = this._host.charTitan[sourceChar];
         this._host.charPyro[targetChar] = this._host.charPyro[sourceChar];
         this._host.charGear[targetChar] = this._host.charGear[sourceChar];
         this._host.charProp[targetChar] = this._host.charProp[sourceChar];
         for (this._host.count = 1; this._host.count <= 6; this._host.charRelationship[targetChar][this._host.count] = this._host.charRelationship[sourceChar][this._host.count], ++this._host.count)
         {
         }
         for (this._host.count = 1; this._host.count <= 8; this._host.charStat[targetChar][this._host.count] = this._host.charStat[sourceChar][this._host.count], ++this._host.count)
         {
         }
         this._host.charBuild[targetChar] = this._host.charBuild[sourceChar];
         this._host.charHeight[targetChar] = this._host.charHeight[sourceChar];
         for (this._host.coz = 1; this._host.coz <= 3; this.CopyCostume(sourceChar, this._host.coz, targetChar, this._host.coz, 1), ++this._host.coz)
         {
         }
         this._host.charStance[targetChar] = this._host.charStance[sourceChar];
         this._host.charWalk[targetChar] = this._host.charWalk[sourceChar];
         for (this._host.count = 1; this._host.count <= 4; this._host.charTaunt[targetChar][this._host.count] = this._host.charTaunt[sourceChar][this._host.count], ++this._host.count)
         {
         }
         this.CopyMoves(sourceChar, targetChar);
      }

      public function CopyMoves(sourceChar:int, targetChar:int):void
      {
         for (this._host.count = 1; this._host.count <= 8; this._host.charAttack[targetChar][this._host.count] = this._host.charAttack[sourceChar][this._host.count], ++this._host.count)
         {
         }
         for (this._host.count = 1; this._host.count <= 8; this._host.charCrush[targetChar][this._host.count] = this._host.charCrush[sourceChar][this._host.count], ++this._host.count)
         {
         }
         for (this._host.count = 1; this._host.count <= 20; this._host.charMove[targetChar][this._host.count] = this._host.charMove[sourceChar][this._host.count], ++this._host.count)
         {
         }
         for (this._host.count = 1; this._host.count <= 7; this._host.charBackMove[targetChar][this._host.count] = this._host.charBackMove[sourceChar][this._host.count], ++this._host.count)
         {
         }
         for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
         {
            this._host.charGroundMove[targetChar][1][this._host.count] = this._host.charGroundMove[sourceChar][1][this._host.count];
            this._host.charGroundMove[targetChar][2][this._host.count] = this._host.charGroundMove[sourceChar][2][this._host.count];
         }
      }

      public function GenerateCostume(char:int, coz:int):void
      {
         if (coz == 1 || this._host.idol == 0)
         {
            do
            {
               this._host.idol = this._host.Rnd(1, this._host.no_chars);
               this._host.satisfied = 1;
               if (this._host.charGender[this._host.idol] != this._host.charGender[char] && this._host.Rnd(0, 2) > 0)
               {
                  this._host.satisfied = 0;
               }
               if (this._host.idol == char)
               {
                  this._host.satisfied = 0;
               }
            }
            while (this._host.satisfied == 0);

         }
         this.CopyCostume(this._host.idol, coz, char, coz, 0);
         if (this._host.charLimb[char][coz][22] == 0 || this._host.Rnd(0, 1) == 0)
         {
            this.GenerateHeadwear(char, coz);
         }
      }

      public function GenerateHairStyle(char:int):void
      {
         this._host.idol = 0;
         if (this._host.Rnd(0, 2) == 0)
         {
            do
            {
               trace("Finding idol hair style for char " + char + " (" + this._host.charGender[char] + ")");
               this._host.idol = this._host.Rnd(0, this._host.no_chars);
               this._host.satisfied = 1;
               if (this._host.charGender[this._host.idol] != this._host.charGender[char] && this._host.Rnd(0, 3) > 0)
               {
                  this._host.satisfied = 0;
               }
               if (this._host.charGender[char] == 1 && this._host.charHairStyle[this._host.idol] <= 2)
               {
                  this._host.satisfied = 0;
               }
            }
            while (this._host.idol > 0 && this._host.satisfied == 0);

         }
         if (this._host.idol > 0)
         {
            this._host.charShave[char] = this._host.charShave[this._host.idol];
            this._host.charHairStyle[char] = this._host.charHairStyle[this._host.idol];
            this._host.charHairLength[char] = this._host.charHairLength[this._host.idol];
         }
         else
         {
            do
            {
               trace("Generating hair style for char " + char + " (" + this._host.charGender[char] + ")");
               this._host.charHairStyle[char] = this._host.Rnd(1, this._host.no_hairstyles);
               if (this._host.Rnd(0, 10) == 0)
               {
                  this._host.charHairStyle[char] = 0;
               }
               this._host.charHairLength[char] = 0;
               if (this._host.charHairStyle[char] > 0 && this._host.charHairStyle[char] != 16 && this._host.charHairStyle[char] != 17 && this._host.charHairStyle[char] != 20)
               {
                  if (this._host.charGender[char] == 1)
                  {
                     this._host.chance = 2;
                  }
                  else
                  {
                     this._host.chance = 7;
                  }
                  this._host.randy = this._host.Rnd(0, this._host.chance);
                  if (this._host.randy == 1)
                  {
                     this._host.charHairLength[char] = 1;
                  }
                  if (this._host.randy == 2)
                  {
                     this._host.charHairLength[char] = 3;
                  }
               }
               this._host.charShave[char] = 0;
               if (this._host.charGender[char] == 0 && this._host.Rnd(0, 5) == 0)
               {
                  this._host.charShave[char] = this._host.Rnd(1, 7);
                  if (this._host.Rnd(0, 10) == 0)
                  {
                     this._host.charShave[char] = this._host.Rnd(8, 9);
                  }
                  if (this._host.charHairStyle[char] < 16 || this._host.charHairStyle[char] > 20)
                  {
                     this._host.charHairStyle[char] = 0;
                     this._host.charHairLength[char] = 0;
                  }
               }
               if (this._host.charHairStyle[char] == 19)
               {
                  this._host.charShave[char] = 3;
               }
               this._host.satisfied = 1;
               if (this._host.charGender[char] == 1 || this._host.charAge[char] < 18)
               {
                  if (this._host.charHairStyle[char] <= 2 && this._host.charShave[char] <= 2)
                  {
                     this._host.satisfied = 0;
                  }
                  if (this._host.charShave[char] >= 1 && this._host.charShave[char] <= 2)
                  {
                     this._host.satisfied = 0;
                  }
               }
            }
            while (this._host.satisfied == 0);

         }
         for (this._host.coz = 2; this._host.coz <= 3; this.CopyLimb(char, 1, 18, this._host.coz, 18), ++this._host.coz)
         {
         }
      }

      public function GenerateHairColour(char:int):void
      {
         trace("Generating hair colour for char " + char);
         this._host.limb = 18;
         this._host.coz = 1;
         this._host.charLimb[char][this._host.coz][this._host.limb] = this._host.Rnd(1, this._host.no_hairs + this._host.no_alpha_hairs - 2);
         if (this._host.Rnd(0, 1) == 0)
         {
            this._host.charLimb[char][this._host.coz][this._host.limb] = this._host.Rnd(5, 8);
         }
         this._host.r = 1;
         this._host.g = 1;
         this._host.b = 1;
         this._host.randy = this._host.Rnd(1, 6);
         if (this._host.randy >= 4 && this._host.Rnd(0, 1) == 0)
         {
            this._host.randy = this._host.Rnd(1, 3);
         }
         if (this._host.GetRace(char) == 1 && this._host.randy >= 3 && this._host.randy <= 4)
         {
            this._host.randy = this._host.Rnd(1, 2);
         }
         if (this._host.GetRace(char) == 2 && this._host.randy >= 2 && this._host.randy <= 4)
         {
            this._host.randy = 1;
         }
         if (this._host.randy == 5 && this._host.charAge[char] <= 18)
         {
            this._host.randy = this._host.Rnd(1, 4);
         }
         if (this._host.randy == 1)
         {
            this._host.r = this._host.RndDec(0.5, 1);
            this._host.g = this._host.r * 0.9;
            this._host.b = this._host.g * 0.9;
         }
         if (this._host.randy == 2)
         {
            this._host.r = this._host.RndDec(0.5, 1);
            this._host.g = this._host.RndDec(this._host.r * 0.6, this._host.r * 0.8);
            this._host.b = this._host.RndDec(this._host.r * 0.4, this._host.r * 0.8);
         }
         if (this._host.randy == 3)
         {
            this._host.r = this._host.RndDec(1, 1.5);
            this._host.g = this._host.RndDec(this._host.r * 0.75, this._host.r * 0.95);
            this._host.b = this._host.RndDec(this._host.g * 0.3, this._host.g * 0.9);
         }
         if (this._host.randy == 4)
         {
            this._host.r = this._host.RndDec(1, 1.5);
            this._host.g = this._host.RndDec(this._host.r * 0.35, this._host.r * 0.65);
            this._host.b = this._host.RndDec(this._host.g * 0.1, this._host.g * 0.5);
         }
         if (this._host.randy == 5)
         {
            this._host.r = this._host.RndDec(0.5, 1.5);
            this._host.g = this._host.r;
            this._host.b = this._host.r;
         }
         if (this._host.randy == 6)
         {
            this._host.r = 0.1 * this._host.Rnd(1, 15);
            this._host.g = 0.1 * this._host.Rnd(1, 15);
            this._host.b = 0.1 * this._host.Rnd(1, 15);
         }
         if (this._host.HairShade(this._host.charLimb[char][this._host.coz][this._host.limb]) == 0)
         {
            this._host.mag = this._host.RndDec(1, 2);
         }
         else
         {
            this._host.mag = 1;
         }
         this._host.charR[char][this._host.coz][this._host.limb] = this._host.r * this._host.mag;
         this._host.charG[char][this._host.coz][this._host.limb] = this._host.g * this._host.mag;
         this._host.charB[char][this._host.coz][this._host.limb] = this._host.b * this._host.mag;
         if (this._host.Rnd(0, 2) == 0)
         {
            do
            {
               this._host.idol = this._host.Rnd(1, this._host.no_chars);
            }
            while (this._host.idol == char);

            if (this._host.charHairStyle[this._host.idol] > 0)
            {
               this._host.charLimb[char][this._host.coz][this._host.limb] = this._host.charLimb[this._host.idol][this._host.coz][this._host.limb];
               this._host.charR[char][this._host.coz][this._host.limb] = this._host.charR[this._host.idol][this._host.coz][this._host.limb];
               this._host.charG[char][this._host.coz][this._host.limb] = this._host.charG[this._host.idol][this._host.coz][this._host.limb];
               this._host.charB[char][this._host.coz][this._host.limb] = this._host.charB[this._host.idol][this._host.coz][this._host.limb];
            }
         }
         for (this._host.coz = 2; this._host.coz <= 3; this.CopyLimb(char, 1, 18, this._host.coz, 18), ++this._host.coz)
         {
         }
      }

      public function GenerateBeard(char:int):void
      {
         trace("Generating beard for char " + char);
         this._host.limb = 21;
         this._host.coz = 1;
         this._host.charLimb[char][this._host.coz][this._host.limb] = 0;
         this._host.charBeard[char] = 0;
         if (this._host.charGender[char] == 0)
         {
            if (this._host.Rnd(0, 3) == 0)
            {
               this._host.charBeard[char] = this._host.Rnd(1, this._host.no_beards);
            }
            if (this._host.charBeard[char] == 0 && this._host.Rnd(0, 3) == 0)
            {
               this._host.charLimb[char][this._host.coz][this._host.limb] = this._host.Rnd(1, this._host.no_alpha_beards);
            }
         }
         if (this._host.HairShade(this._host.charLimb[char][this._host.coz][18]) == 0)
         {
            this._host.mag = 0.5;
         }
         else
         {
            this._host.mag = 0.9;
         }
         this._host.charR[char][this._host.coz][this._host.limb] = this._host.charR[char][this._host.coz][18] * this._host.mag;
         this._host.charG[char][this._host.coz][this._host.limb] = this._host.charG[char][this._host.coz][18] * this._host.mag;
         this._host.charB[char][this._host.coz][this._host.limb] = this._host.charB[char][this._host.coz][18] * this._host.mag;
         for (this._host.coz = 2; this._host.coz <= 3; this.CopyLimb(char, 1, 21, this._host.coz, 21), ++this._host.coz)
         {
         }
      }

      public function GenerateFace(char:int):void
      {
         trace("Generating face for char " + char);
         this._host.limb = 3;
         this._host.coz = 1;
         do
         {
            this._host.charLimb[char][this._host.coz][this._host.limb] = this._host.Rnd(1, this._host.no_faces);
            if (this._host.charGender[char] == 1)
            {
               trace("Considering face " + this._host.charLimb[char][this._host.coz][this._host.limb] + " for female...");
            }
         }
         while (this.GenderCompatible(char, this._host.coz, this._host.limb) == 0 || this.GenderCompatible(char, this._host.coz, this._host.limb) < 2 && this._host.Rnd(0, 1) > 0 || this.MaskedFace(this._host.charLimb[char][this._host.coz][this._host.limb]) && this._host.Rnd(0, 3) > 0);

         this._host.charR[char][this._host.coz][this._host.limb] = 1;
         this._host.charG[char][this._host.coz][this._host.limb] = 1;
         this._host.charB[char][this._host.coz][this._host.limb] = 1;
         if (this._host.Rnd(0, 1) == 0)
         {
            this._host.charR[char][this._host.coz][this._host.limb] = this._host.RndDec(0.9, 1.1);
            this._host.charG[char][this._host.coz][this._host.limb] = this._host.charR[char][this._host.coz][this._host.limb] + this._host.RndDec(-0.1, 0.1);
            this._host.charB[char][this._host.coz][this._host.limb] = this._host.charG[char][this._host.coz][this._host.limb] + this._host.RndDec(0, this._host.charG[char][this._host.coz][this._host.limb] - this._host.charR[char][this._host.coz][this._host.limb]);
         }
         if (this._host.charHeel[char] > 0)
         {
            this._host.charBrows[char] = 1;
         }
         else
         {
            this._host.charBrows[char] = this._host.Rnd(2, 3);
         }
         this._host.charEyes[char] = this._host.Rnd(1, this._host.no_eyes);
         if (this._host.charGender[char] == 1)
         {
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.charEyes[char] = 10;
            }
         }
         else if (this._host.charEyes[char] == 10 && this.MaskedFace(this._host.charLimb[char][this._host.coz][this._host.limb]) == 0 && this._host.Rnd(0, 2) > 0)
         {
            this._host.charEyes[char] = 1;
         }
         for (this._host.coz = 2; this._host.coz <= 3; this.CopyLimb(char, 1, 3, this._host.coz, 3), ++this._host.coz)
         {
         }
      }

      public function GenerateHeadwear(char:int, coz:int):void
      {
         trace("Generating headwear");
         this._host.limb = 22;
         this._host.charLimb[char][coz][this._host.limb] = 0;
         this._host.r = 1;
         this._host.g = 1;
         this._host.b = 1;
         this._host.randy = this._host.Rnd(0, 20);
         if (this._host.randy == 1)
         {
            this._host.charLimb[char][coz][this._host.limb] = 1;
            this._host.r = this._host.RndDec(0.5, 1.5);
            this._host.g = this._host.RndDec(0.5, 1.5);
            this._host.b = this._host.RndDec(0.5, 1.5);
            if (this._host.Rnd(0, 2) == 0)
            {
               this._host.r = this._host.RndDec(0.25, 1);
               this._host.g = this._host.r;
               this._host.b = this._host.r;
            }
            if (this._host.Rnd(0, 2) == 0)
            {
               this._host.r = 1;
               this._host.g = 0.9;
               this._host.b = 0.7;
            }
         }
         if (this._host.randy == 2)
         {
            this._host.charLimb[char][coz][this._host.limb] = 2;
            this._host.r = this._host.RndDec(0.25, 1.5);
            this._host.g = this._host.RndDec(0.25, 1.5);
            this._host.b = this._host.RndDec(0.25, 1.5);
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.r = this._host.RndDec(0.25, 0.45);
               this._host.g = this._host.RndDec(0.25, 0.45);
               this._host.b = this._host.RndDec(0.25, 0.45);
            }
            if (this._host.Rnd(0, 1) == 0)
            {
               this._host.r = 0.25;
               this._host.g = 0.25;
               this._host.b = 0.25;
            }
         }
         if (this._host.randy == 3 && this._host.Rnd(0, 1) == 0 || this._host.randy == 8 && this._host.Rnd(0, 1) == 0 || this._host.randy == 9 && this._host.Rnd(0, 3) == 0)
         {
            this._host.charLimb[char][coz][this._host.limb] = this._host.randy;
            this.GenerateColour(char, coz, this._host.limb);
            this._host.r = this._host.charR[char][coz][this._host.limb];
            this._host.g = this._host.charG[char][coz][this._host.limb];
            this._host.b = this._host.charB[char][coz][this._host.limb];
         }
         if (this._host.randy >= 6 && this._host.randy <= 7 && this._host.Rnd(0, 1) == 0 || this._host.randy >= 4 && this._host.randy <= 5 && this._host.Rnd(0, 3) == 0)
         {
            this._host.charLimb[char][coz][this._host.limb] = this._host.randy;
            this.GenerateColour(char, coz, this._host.limb);
            this._host.mag = this._host.RndDec(1, 2);
            this._host.r = this._host.charR[char][coz][this._host.limb] * this._host.mag;
            this._host.g = this._host.charG[char][coz][this._host.limb] * this._host.mag;
            this._host.b = this._host.charB[char][coz][this._host.limb] * this._host.mag;
         }
         this._host.charR[char][coz][this._host.limb] = this._host.r;
         this._host.charG[char][coz][this._host.limb] = this._host.g;
         this._host.charB[char][coz][this._host.limb] = this._host.b;
         if (this._host.randy >= 10 && this._host.randy <= 11 && this._host.Rnd(0, 3) == 0 && this._host.charShave[char] == 0)
         {
            this._host.charShave[char] = this._host.randy;
         }
         if (coz < 3)
         {
            for (this._host.count = coz + 1; this._host.count <= 3; this.CopyLimb(char, coz, 22, this._host.count, 22), ++this._host.count)
            {
            }
         }
      }

      public function GenerateColour(char:int, coz:int, limb:int):void
      {
         var randy:int = 0;
         trace("Generating colour");
         randy = this._host.Rnd(0, 8);
         if (randy == 0)
         {
            this._host.r = this._host.RndDec(0.1, 1);
            this._host.g = this._host.RndDec(0.1, 1);
            this._host.b = this._host.RndDec(0.1, 1);
         }
         if (randy == 1)
         {
            this._host.r = this._host.RndDec(0.1, 1);
            this._host.g = this._host.r;
            this._host.b = this._host.r;
         }
         if (randy == 2)
         {
            this._host.r = 0.1;
            this._host.g = 0.1;
            this._host.b = 0.1;
         }
         if (randy == 3)
         {
            this._host.r = 1;
            this._host.g = 1;
            this._host.b = 1;
         }
         if (this._host.Rnd(0, 1) == 0)
         {
            if (randy == 4)
            {
               this._host.r = this._host.RndDec(0.5, 1);
               this._host.g = 0;
               this._host.b = 0;
            }
            if (randy == 5)
            {
               this._host.g = this._host.RndDec(0.5, 1);
               this._host.r = 0;
               this._host.b = 0;
            }
            if (randy == 6)
            {
               this._host.b = this._host.RndDec(0.5, 1);
               this._host.r = 0;
               this._host.g = 0;
            }
         }
         else
         {
            if (randy == 4)
            {
               this._host.r = this._host.RndDec(0.5, 1);
               this._host.g = this._host.RndDec(0, this._host.r);
               this._host.b = this._host.RndDec(0, this._host.r);
            }
            if (randy == 5)
            {
               this._host.g = this._host.RndDec(0.5, 1);
               this._host.r = this._host.RndDec(0, this._host.g);
               this._host.b = this._host.RndDec(0, this._host.g);
            }
            if (randy == 6)
            {
               this._host.b = this._host.RndDec(0.5, 1);
               this._host.r = this._host.RndDec(0, this._host.b);
               this._host.g = this._host.RndDec(0, this._host.b);
            }
         }
         if (randy == 7)
         {
            this._host.r = 1;
            this._host.g = this._host.RndDec(this._host.r * 0.5, this._host.r);
            this._host.b = this._host.RndDec(0, this._host.g);
         }
         if (randy == 8)
         {
            this._host.g = this._host.RndDec(0, 1);
            this._host.r = this._host.Rnd(this._host.g, 1);
            this._host.b = this._host.RndDec(this._host.g, 1);
         }
         this._host.charR[char][coz][limb] = this._host.r;
         this._host.charG[char][coz][limb] = this._host.g;
         this._host.charB[char][coz][limb] = this._host.b;
      }

      public function GenderCompatible(char:int, coz:int, limb:int):int
      {
         var viable:int = 0;
         var c:int = 0;
         viable = 1;
         c = int(this._host.charLimb[char][coz][limb]);
         if (limb == 3)
         {
            if (c >= 39 && c <= 41 || c == 47 || c == 48 || c >= 69 && c <= 72)
            {
               if (this._host.charGender[char] == 1)
               {
                  viable = 2;
                  trace("Face " + c + " considered perfect for female");
               }
               else
               {
                  viable = 0;
               }
            }
            else if (this._host.charGender[char] == 0)
            {
               viable = 2;
            }
            else
            {
               viable = 0;
            }
            if (this._host.charGender[char] == 1 && viable == 0)
            {
               if (c == 6 || c == 11 || c == 13 || c == 15 || c == 16 || c == 32 || c == 35)
               {
                  viable = 1;
                  trace("Face " + c + " considered acceptable for female");
               }
               if (this.MaskedFace(c) == 2)
               {
                  viable = 1;
                  trace("Mask " + c + " considered acceptable for female");
               }
            }
         }
         return viable;
      }

      public function MaskedFace(c:int):int
      {
         var masked:int = 0;
         masked = 0;
         if (c == 14 || c >= 18 && c <= 30 || c >= 44 && c <= 46 || c >= 50 && c <= 52 || c == 59)
         {
            masked = 1;
            if (c == 14 || c >= 18 && c <= 26 || c >= 28 && c <= 30 || c == 46 || c == 51 || c == 52 || c == 59)
            {
               masked = 2;
            }
         }
         return masked;
      }

      public function WearReferee(char:int, coz:int):void
      {
         this._host.charLimb[char][coz][20] = 2;
         this._host.charFlesh[char][coz][20] = 4;
         this._host.charLimb[char][coz][2] = 21;
         this._host.charFlesh[char][coz][2] = 21;
         this._host.charBaggy[char][coz][2] = 0;
         this._host.charLimb[char][coz][8] = 11;
         this._host.charFlesh[char][coz][8] = 11;
         this._host.charPads[char][coz][8] = 0;
         this._host.charLimb[char][coz][9] = 11;
         this._host.charFlesh[char][coz][9] = 1;
         this._host.charBaggy[char][coz][5] = 0;
         this._host.charLimb[char][coz][11] = 11;
         this._host.charFlesh[char][coz][11] = 11;
         this._host.charPads[char][coz][11] = 0;
         this._host.charLimb[char][coz][12] = 11;
         this._host.charFlesh[char][coz][12] = 1;
         this._host.charBaggy[char][coz][12] = 0;
         this._host.charLimb[char][coz][1] = 7;
         this._host.charLimb[char][coz][4] = 7;
         this._host.charLimb[char][coz][5] = 7;
         this._host.charLimb[char][coz][14] = 7;
         this._host.charFlesh[char][coz][4] = 0;
         this._host.charFlesh[char][coz][5] = 0;
         this._host.charPads[char][coz][4] = 0;
         this._host.charBaggy[char][coz][4] = 0;
         this._host.charBaggy[char][coz][5] = 1;
      }

      public function StripCostume(char:int, coz:int):void
      {
         if (this._host.charFlesh[char][coz][20] == 0 || this._host.charFlesh[char][coz][20] > 2)
         {
            this._host.charFlesh[char][coz][20] = 2;
         }
         if (this._host.charFlesh[char][coz][2] == 0 || this._host.charFlesh[char][coz][2] > 6)
         {
            this._host.charFlesh[char][coz][2] = 2;
         }
         for (this._host.limb = 8; this._host.limb <= 13; ++this._host.limb)
         {
            if (this._host.charFlesh[char][coz][this._host.limb] == 0 || this._host.charFlesh[char][coz][this._host.limb] > 2)
            {
               this._host.charFlesh[char][coz][this._host.limb] = 2;
            }
         }
         this._host.charFlesh[char][coz][10] = 1;
         this._host.charFlesh[char][coz][13] = 1;
         this._host.charLimb[char][coz][1] = 76;
         this._host.charFlesh[char][coz][1] = 1;
         this._host.limb = 4;
         while (this._host.limb <= 7)
         {
            this._host.charLimb[char][coz][this._host.limb] = 76;
            this._host.charFlesh[char][coz][this._host.limb] = 1;
            ++this._host.limb;
         }
         this._host.charLimb[char][coz][14] = 0;
         this._host.charLimb[char][coz][22] = 0;
         this._host.limb = 1;
         while (this._host.limb <= this._host.no_limbs)
         {
            this._host.charPads[char][coz][this._host.limb] = 0;
            this._host.charBaggy[char][coz][this._host.limb] = 0;
            ++this._host.limb;
         }
         this.ConformToGender(char, coz);
      }

      public function CopyCostume(sourceChar:int, sourceCoz:int, targetChar:int, targetCoz:int, appearance:int):void
      {
         for (this._host.limb = 1; this._host.limb <= this._host.no_limbs; ++this._host.limb)
         {
            if (this._host.limb != 3 && this._host.limb != 16 && this._host.limb != 17 && this._host.limb != 18 && this._host.limb != 19 && this._host.limb != 21 || appearance > 0)
            {
               this._host.charLimb[targetChar][targetCoz][this._host.limb] = this._host.charLimb[sourceChar][sourceCoz][this._host.limb];
               this._host.charR[targetChar][targetCoz][this._host.limb] = this._host.charR[sourceChar][sourceCoz][this._host.limb];
               this._host.charG[targetChar][targetCoz][this._host.limb] = this._host.charG[sourceChar][sourceCoz][this._host.limb];
               this._host.charB[targetChar][targetCoz][this._host.limb] = this._host.charB[sourceChar][sourceCoz][this._host.limb];
               this._host.charFlesh[targetChar][targetCoz][this._host.limb] = this._host.charFlesh[sourceChar][sourceCoz][this._host.limb];
               this._host.charPads[targetChar][targetCoz][this._host.limb] = this._host.charPads[sourceChar][sourceCoz][this._host.limb];
               this._host.charBaggy[targetChar][targetCoz][this._host.limb] = this._host.charBaggy[sourceChar][sourceCoz][this._host.limb];
            }
         }
         if (appearance > 0)
         {
            this._host.charHeight[targetChar] = this._host.charHeight[sourceChar];
            this._host.charBuild[targetChar] = this._host.charBuild[sourceChar];
            this._host.charBrows[targetChar] = this._host.charBrows[sourceChar];
            this._host.charEyes[targetChar] = this._host.charEyes[sourceChar];
            this._host.charBeard[targetChar] = this._host.charBeard[sourceChar];
            this._host.charShave[targetChar] = this._host.charShave[sourceChar];
            this._host.charHairStyle[targetChar] = this._host.charHairStyle[sourceChar];
            this._host.charHairLength[targetChar] = this._host.charHairLength[sourceChar];
         }
         if (sourceChar > 0 && appearance == 0)
         {
            this.ConformToGender(targetChar, targetCoz);
         }
      }

      public function CopyCostumes(sourceChar:int, targetChar:int):void
      {
         var count:int = 0;
         for (count = 1; count <= 3; count++)
         {
            this.CopyCostume(sourceChar, count, targetChar, count, 0);
         }
      }

      public function CopyLimb(char:int, sourceCoz:int, sourceLimb:int, targetCoz:int, targetLimb:int):void
      {
         this._host.charLimb[char][targetCoz][targetLimb] = this._host.charLimb[char][sourceCoz][sourceLimb];
         this._host.charR[char][targetCoz][targetLimb] = this._host.charR[char][sourceCoz][sourceLimb];
         this._host.charG[char][targetCoz][targetLimb] = this._host.charG[char][sourceCoz][sourceLimb];
         this._host.charB[char][targetCoz][targetLimb] = this._host.charB[char][sourceCoz][sourceLimb];
      }

      public function CopyColour(char:int, coz:int, sourceLimb:int, targetLimb:int):void
      {
         this._host.charR[char][coz][targetLimb] = this._host.charR[char][coz][sourceLimb];
         this._host.charG[char][coz][targetLimb] = this._host.charG[char][coz][sourceLimb];
         this._host.charB[char][coz][targetLimb] = this._host.charB[char][coz][sourceLimb];
      }

      public function ResetColour(char:int, coz:int, limb:int):void
      {
         this._host.charR[char][coz][limb] = 1;
         this._host.charG[char][coz][limb] = 1;
         this._host.charB[char][coz][limb] = 1;
      }

      public function ConformToGender(char:int, coz:int):void
      {
         var c:int = 0;
         var f:int = 0;
         c = int(this._host.charLimb[char][coz][2]);
         f = int(this._host.charFlesh[char][coz][2]);
         trace("Conforming to gender");
         if (this._host.charGender[char] == 1)
         {
            if (this._host.charFlesh[char][coz][20] == 2)
            {
               this._host.charFlesh[char][coz][20] = 1;
            }
            if (c == 1 || c == 3)
            {
               this._host.charLimb[char][coz][2] = 5;
            }
            if (c == 2 || c == 4)
            {
               this._host.charLimb[char][coz][2] = 6;
            }
            if (f >= 1 && f <= 8)
            {
               this._host.charFlesh[char][coz][2] = 17;
               this._host.charLimb[char][coz][2] = this._host.Rnd(6, 7);
               if (this._host.charLimb[char][coz][2] == 5 || this._host.charLimb[char][coz][2] == 7)
               {
                  this.GenerateColour(char, coz, 2);
               }
            }
            if (f >= 9 && f <= 16)
            {
               this._host.charFlesh[char][coz][2] = 12;
            }
            if (this._host.charFlesh[char][coz][8] == 2)
            {
               this._host.charFlesh[char][coz][8] = 1;
            }
            if (this._host.charFlesh[char][coz][8] == 7)
            {
               this._host.charFlesh[char][coz][8] = 9;
            }
            if (this._host.charFlesh[char][coz][11] == 2)
            {
               this._host.charFlesh[char][coz][11] = 1;
            }
            if (this._host.charFlesh[char][coz][11] == 7)
            {
               this._host.charFlesh[char][coz][11] = 9;
            }
            if (this._host.charFlesh[char][coz][10] == 1)
            {
               this._host.charFlesh[char][coz][10] = 2;
            }
            if (this._host.charFlesh[char][coz][13] == 1)
            {
               this._host.charFlesh[char][coz][13] = 2;
            }
         }
         else
         {
            if (this._host.charFlesh[char][coz][20] == 1)
            {
               this._host.charFlesh[char][coz][20] = 2;
            }
            if (c == 5 || c == 7)
            {
               this._host.charLimb[char][coz][2] = 1;
            }
            if (c == 6)
            {
               this._host.charLimb[char][coz][2] = 2;
            }
            if (f == 17)
            {
               this._host.charFlesh[char][coz][2] = 3;
            }
            if (f == 12)
            {
               this._host.charFlesh[char][coz][2] = 9;
            }
            if (this._host.charFlesh[char][coz][8] == 1)
            {
               this._host.charFlesh[char][coz][8] = 2;
            }
            if (this._host.charFlesh[char][coz][8] == 9)
            {
               this._host.charFlesh[char][coz][8] = 7;
            }
            if (this._host.charFlesh[char][coz][11] == 1)
            {
               this._host.charFlesh[char][coz][11] = 2;
            }
            if (this._host.charFlesh[char][coz][11] == 9)
            {
               this._host.charFlesh[char][coz][11] = 7;
            }
            if (this._host.charFlesh[char][coz][10] == 2)
            {
               this._host.charFlesh[char][coz][10] = 1;
            }
            if (this._host.charFlesh[char][coz][13] == 2)
            {
               this._host.charFlesh[char][coz][13] = 1;
            }
         }
      }

      public function FindCostumeChanges(char:int, old:int):int
      {
         var changes:int = 0;
         var coz:int = 0;
         var limb:int = 0;
         var viable:int = 0;
         changes = 0;
         for (coz = 1; coz <= 3; coz++)
         {
            for (limb = 1; limb <= this._host.no_limbs; limb++)
            {
               viable = 1;
               if (limb == 3 || limb == 18 || limb == 19 || limb == 21)
               {
                  if (coz > 1)
                  {
                     viable = 0;
                  }
               }
               if (limb == 6 || limb == 7 || limb == 15 || limb == 17 || limb == 19)
               {
                  viable = 0;
               }
               if (viable > 0)
               {
                  if (this._host.charLimb[char][coz][limb] > 0 && this._host.charLimb[char][coz][limb] != this._host.charLimb[old][coz][limb])
                  {
                     changes += 25;
                  }
               }
            }
         }
         if (this._host.charHairStyle[char] > 0 && this._host.charHairStyle[char] != this._host.charHairStyle[old])
         {
            changes += 25;
         }
         if (this._host.charHairLength[char] > 0 && this._host.charHairLength[char] != this._host.charHairLength[old])
         {
            changes += 25;
         }
         if (this._host.charShave[char] > 0 && this._host.charShave[char] != this._host.charShave[old])
         {
            changes += 25;
         }
         if (this._host.charBeard[char] > 0 && this._host.charBeard[char] != this._host.charBeard[old])
         {
            changes += 25;
         }
         if (this._host.charTheme[char] > 0 && this._host.charTheme[old] != this._host.charTheme[char] || this._host.charDeviceTheme[char] > 0 && this._host.charDeviceTheme[old] != this._host.charDeviceTheme[char])
         {
            changes += 1000;
         }
         if (this._host.charLight[char] > 0 && this._host.charLight[old] != this._host.charLight[char])
         {
            changes += 250;
         }
         return changes;
      }

      public function GetMeetingCostume(cyc:int):void
      {
         this._host.pCostume[cyc] = 2;
         if (this._host.gamMode == 1 && this._host.screen == 70)
         {
            if (this._host.pChar[cyc] == this._host.gamChar)
            {
               if (this._host.negTopic >= 5 && this._host.negTopic <= 6 || this._host.negTopic == 39 || this._host.negTopic == 107 || this._host.negTopic == 117)
               {
                  this._host.pCostume[cyc] = 1;
               }
            }
            if (this._host.negTopic == 117 && this._host.pChar[cyc] == this._host.negChar)
            {
               this._host.pCostume[cyc] = 1;
            }
         }
         if (this._host.gamMode == 2 && this._host.screen == 70)
         {
            if (this._host.pChar[cyc] == this._host.negChar)
            {
               if (this._host.negTopic >= 5 && this._host.negTopic <= 6 || this._host.negTopic == 107 || this._host.negTopic == 117 || this._host.negTopic == 22 || this._host.negTopic == 23)
               {
                  this._host.pCostume[cyc] = 1;
               }
            }
            if (this._host.negTopic == 117 && cyc == this._host.negVisitor + 2)
            {
               this._host.pCostume[cyc] = 1;
            }
         }
      }

      public function GetEntranceGearCount(gearType:String):int
      {
         var count:int = 0;
         for each (var item:XML in this._host.xmlData.entrancegears.item)
         {
            if (item.@type == gearType)
            {
               count++;
            }
         }
         return count;
      }
   }
}
