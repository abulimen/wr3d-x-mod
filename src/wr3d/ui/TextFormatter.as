package wr3d.ui
{
   import flash.text.AntiAliasType;
   import flash.text.TextField;
   import flash.text.TextFormat;

   /**
    * Concrete implementation of ITextFormatter backed by the MainTimeline host
    * for display-list, commentary, and roster state while keeping pure string
    * helpers free of shared scratchpad state.
    */
   public class TextFormatter implements ITextFormatter
   {
      private var _host:Object;

      public function TextFormatter(host:Object)
      {
         this._host = host;
      }

      public function ChangeFont(textfield:TextField, font:TextFormat, size:int, bold:int, alignment:int):void
      {
         font.size = Math.round(size * this._host.resX);
         if (bold > 0)
         {
            font.bold = true;
         }
         else
         {
            font.bold = false;
         }
         if (alignment < 0)
         {
            font.align = "left";
         }
         if (alignment == 0)
         {
            font.align = "center";
         }
         if (alignment > 0)
         {
            font.align = "right";
         }
         textfield.setTextFormat(font);
      }

      public function LoadTextFields(newTextFields:int):void
      {
         var cyc:int = 0;
         for (cyc = 0; cyc <= this._host.no_textfields; cyc++)
         {
            if (this._host.textOutline[cyc] != null)
            {
               this._host.removeChild(this._host.textOutline[cyc]);
            }
            if (this._host.textMessage[cyc] != null)
            {
               this._host.removeChild(this._host.textMessage[cyc]);
            }
         }
         this._host.no_textfields = newTextFields;
         this._host.textMessage = new Array();
         this._host.textOutline = new Array();
         if (this._host.no_textfields > 0)
         {
            for (cyc = 0; cyc <= this._host.no_textfields; cyc++)
            {
               this._host.textOutline[cyc] = new TextField();
               this._host.addChild(this._host.textOutline[cyc]);
               this._host.textOutline[cyc].visible = false;
               this._host.textOutline[cyc].selectable = false;
               this._host.textOutline[cyc].embedFonts = true;
               this._host.textOutline[cyc].antiAliasType = AntiAliasType.ADVANCED;
               this._host.textMessage[cyc] = new TextField();
               this._host.addChild(this._host.textMessage[cyc]);
               this._host.textMessage[cyc].visible = false;
               this._host.textMessage[cyc].selectable = false;
               this._host.textMessage[cyc].embedFonts = true;
               this._host.textMessage[cyc].antiAliasType = AntiAliasType.ADVANCED;
            }
         }
         this._host.menuTextCount = 0;
      }

      public function DisplayText(id:int, script:String, textX:int, textY:int, centred:int, font:TextFormat, size:int, bold:int, colour:*, outline:*, transparency:int):void
      {
         var tempMessage:TextField = null;
         var tempOutline:TextField = null;
         if (this._host.no_textfields > 0)
         {
            size = Math.round(size * this._host.resX);
            if (centred > 0)
            {
               font.align = "center";
            }
            else
            {
               font.align = "left";
            }
            font.size = size;
            if (bold > 0)
            {
               font.bold = true;
            }
            else
            {
               font.bold = false;
            }
            if (this._host.optOutline > 0)
            {
               tempOutline = this._host.textOutline[id];
               if (outline != colour)
               {
                  tempOutline.visible = true;
                  this._host.setChildIndex(tempOutline, this._host.numChildren - 1);
                  tempOutline.width = this._host.screenWidth;
                  tempOutline.height = 100;
                  tempOutline.x = textX + 1;
                  tempOutline.y = textY - size / 2 + 1;
                  if (size >= 30 * this._host.resX)
                  {
                     tempOutline.x += 1;
                     tempOutline.y += 1;
                  }
                  if (centred == 1)
                  {
                     tempOutline.x -= tempOutline.width / 2;
                  }
                  tempOutline.text = script;
                  tempOutline.textColor = outline;
                  tempOutline.alpha = transparency / 100;
                  tempOutline.setTextFormat(font);
               }
            }
            tempMessage = this._host.textMessage[id];
            tempMessage.visible = true;
            this._host.setChildIndex(tempMessage, this._host.numChildren - 1);
            tempMessage.width = this._host.screenWidth;
            tempMessage.height = 100;
            tempMessage.x = textX;
            tempMessage.y = textY - size / 2;
            if (centred == 1)
            {
               tempMessage.x -= tempMessage.width / 2;
            }
            tempMessage.text = script;
            tempMessage.textColor = colour;
            tempMessage.alpha = transparency / 100;
            tempMessage.setTextFormat(font);
         }
      }

      public function ResetText():void
      {
         var cyc:int = 0;
         if (this._host.no_textfields > 0)
         {
            for (cyc = 0; cyc <= this._host.no_textfields; cyc++)
            {
               this._host.textMessage[cyc].visible = false;
               this._host.textOutline[cyc].visible = false;
            }
         }
      }

      public function SqueezeFont(string:String, defaultSize:int, maxSize:int):int
      {
         var factor:Number = maxSize / string.length;
         if (factor > 1)
         {
            factor = 1;
         }
         return Math.round(defaultSize * factor);
      }

      public function SqueezeText(string:String, maxSize:int):Number
      {
         var factor:Number = maxSize / string.length;
         if (factor > 1)
         {
            factor = 1;
         }
         return factor;
      }

      public function ResizeTextfield(textfield:TextField, offsetX:Number, offsetY:Number, maxSize:Number):void
      {
         if (maxSize >= 2)
         {
            textfield.scaleX = this.SqueezeText(textfield.text, int(maxSize));
         }
         else
         {
            textfield.scaleX *= maxSize;
            trace("Multiplying textfield size by " + maxSize);
         }
         textfield.scaleY = textfield.scaleX;
         textfield.x = -(textfield.width / 2);
         if (offsetX > 900)
         {
            textfield.x = 0;
            offsetX -= 1000;
         }
         if (offsetX < -900)
         {
            textfield.x = -textfield.width;
            offsetX += 1000;
         }
         textfield.x += offsetX;
         textfield.y = -(textfield.height / 2);
         textfield.y += offsetY;
      }

      public function OutlineTextfield(sourceField:TextField, outlineField:TextField, colour:*):void
      {
         if (this._host.optOutline > 0)
         {
            outlineField.text = sourceField.text;
            outlineField.scaleX = sourceField.scaleX;
            outlineField.scaleY = sourceField.scaleY;
            outlineField.x = sourceField.x + 1 * this._host.resX;
            outlineField.y = sourceField.y + 1 * this._host.resY;
            outlineField.textColor = colour;
         }
         else
         {
            outlineField.visible = false;
         }
      }

      public function PostMessage(script:String):void
      {
         this._host.comText = script;
         this._host.comSubText = "";
         this._host.comColour = 16777215;
         this._host.comSubColour = 16745750;
         this._host.comTextX = 300;
         this._host.comTextY = 390;
         this._host.comIconX = 300;
         this._host.comIconY = 360;
         this._host.gNameplate[this._host.GetNoNameplate()].visible = true;
         this._host.comTim = 1;
      }

      public function AddTagline(char:int):void
      {
      }

      public function DisplayCommentary():void
      {
         if (this._host.matchState == 0 && this._host.gotim == 1)
         {
            this.PostMessage(this._host.DescribeMatch());
            this._host.comSubText = this._host.DescribeGimmick();
            this._host.comTim = 60;
         }
         if (this._host.comTim > 0)
         {
            this._host.comTim += 1;
            if (this._host.optTV > 0)
            {
               this._host.offsetY = -30;
            }
            else
            {
               this._host.offsetY = 0;
            }
            if (this._host.comTim > 100)
            {
               if (this._host.comTextY < 450)
               {
                  this._host.comTextY += 10;
               }
               if (this._host.comIconY < 450)
               {
                  this._host.comIconY += 10;
               }
            }
            else
            {
               if (this._host.comIconY > 390)
               {
                  this._host.comIconY -= 10;
               }
               if (this._host.comTextY > 330)
               {
                  this._host.comTextY -= 10;
               }
            }
            this.DisplayText(2, this._host.comText, this._host.comTextX * this._host.resX, (this._host.comTextY + this._host.offsetY) * this._host.resY, 1, this._host.fontRevolution, this.SqueezeFont(this._host.comText, 45, 26), 1, this._host.comColour, 0, 100);
            if (this._host.optText > 0)
            {
               this.DisplayText(2, this._host.comSubText, this._host.comTextX * this._host.resX, (this._host.comTextY + this._host.offsetY - 22) * this._host.resY, 1, this._host.fontRevolution, 15, 1, this._host.comSubColour, 0, 100);
            }
            else
            {
               this.DisplayText(3, this._host.comSubText, this._host.comTextX * this._host.resX, (this._host.comTextY + this._host.offsetY - 32) * this._host.resY, 1, this._host.fontRevolution, 20, 1, this._host.comSubColour, 0, 100);
            }
            if (this._host.optTV > 0)
            {
               this._host.offsetX = 10;
            }
            else
            {
               this._host.offsetX = 0;
            }
            this._host.gNameplate[this._host.GetNoNameplate()].x = (this._host.comIconX + this._host.offsetX) * this._host.resX;
            this._host.gNameplate[this._host.GetNoNameplate()].y = (this._host.comIconY + this._host.offsetY) * this._host.resY;
            if (this._host.comTim > 110)
            {
               this._host.gNameplate[this._host.GetNoNameplate()].visible = false;
               this._host.comTim = 0;
            }
         }
      }

      public function DescribeNumber(num:int):String
      {
         var returner:String = num + "th";
         var count:int = 0;
         if (num < 10 || num > 20)
         {
            for (count = 0; count <= num / 10; ++count)
            {
               if (num == count * 10 + 1)
               {
                  returner = num + "st";
               }
               if (num == count * 10 + 2)
               {
                  returner = num + "nd";
               }
               if (num == count * 10 + 3)
               {
                  returner = num + "rd";
               }
            }
         }
         return returner;
      }

      public function DescribeHeight(scale:int):String
      {
         var feet:int = int((scale - 26) / 12);
         var returner:String = feet + "ft";
         var inches:int = scale - (feet * 12 + 26);
         if (inches > 0)
         {
            returner += " " + inches + "in";
         }
         return returner;
      }

      public function Dig(num:int):String
      {
         if (num < 10)
         {
            return "0" + num;
         }
         return String(num);
      }

      public function DisplayFigure(num:int):String
      {
         var hundredsText:String = null;
         var thousandsText:String = null;
         var millionsText:String = null;
         var minus:int = 0;
         if (num < 0)
         {
            minus = 1;
            num = -num;
         }
         var hundreds:int = 0;
         var thousands:int = 0;
         var millions:int = 0;
         millions = int(num / 1000000);
         if (millions < 0)
         {
            millions = 0;
         }
         thousands = int((num - millions * 1000000) / 1000);
         if (thousands < 0)
         {
            thousands = 0;
         }
         hundreds = int(num - (millions * 1000000 + thousands * 1000));
         if (hundreds < 0)
         {
            hundreds = 0;
         }
         hundredsText = String(hundreds);
         if (thousands > 0)
         {
            thousandsText = String(thousands);
         }
         else
         {
            thousandsText = "";
         }
         if (millions > 0)
         {
            millionsText = String(millions);
         }
         else
         {
            millionsText = "";
         }
         if (thousands > 0 || millions > 0)
         {
            hundredsText = "," + hundreds;
         }
         if ((thousands > 0 || millions > 0) && hundreds < 100)
         {
            hundredsText = ",0" + hundreds;
         }
         if ((thousands > 0 || millions > 0) && hundreds < 10)
         {
            hundredsText = ",00" + hundreds;
         }
         if (millions > 0)
         {
            thousandsText = "," + thousands;
         }
         if (millions > 0 && thousands < 100)
         {
            thousandsText = ",0" + thousands;
         }
         if (millions > 0 && thousands < 10)
         {
            thousandsText = ",00" + thousands;
         }
         if (minus == 0)
         {
            return millionsText + thousandsText + hundredsText;
         }
         return "-" + millionsText + thousandsText + hundredsText;
      }

      public function RemoveSpaces(string:String):String
      {
         var words:Array = string.split(" ");
         return words.join("");
      }

      public function FirstLetter(string:String):String
      {
         return string.substr(0, 1);
      }

      public function LastLetter(string:String):String
      {
         return string.substr(string.length - 1, string.length);
      }

      public function FirstWord(namer:String):String
      {
         var words:Array = namer.split(" ");
         return words[0];
      }

      public function LastWord(namer:String):String
      {
         var words:Array = namer.split(" ");
         if (words.length > 0)
         {
            return words[words.length - 1];
         }
         return namer;
      }

      public function Pluralize(string:String):String
      {
         var newString:String = string + "s";
         if (this.LastLetter(string) == "s")
         {
            newString = string;
         }
         if (this.LastLetter(string) == "x" || this.LastLetter(string) == "h")
         {
            newString = string + "es";
         }
         if (this.LastLetter(string) == "y")
         {
            newString = string.slice(0, -1) + "ies";
         }
         if (string.toLowerCase() == "cash" || string.toLowerCase() == "money" || string.toLowerCase() == "gold")
         {
            newString = string;
         }
         if (string.toLowerCase() == "bag of coins")
         {
            newString = "coins";
         }
         return newString;
      }

      public function DescribeA(string:String):String
      {
         var returnString:String = "a";
         var firstLetter:String = this.FirstLetter(string).toLowerCase();
         if (firstLetter == "a" || firstLetter == "e" || firstLetter == "u" || firstLetter == "o" || firstLetter == "i")
         {
            returnString = "an";
         }
         return returnString;
      }

      public function ShortName(namer:String, detail:int):String
      {
         var words:Array = namer.split(" ");
         if (detail > 0)
         {
            return words[words.length - 1];
         }
         return words[0];
      }

      public function GenerateName(char:int):String
      {
         var namer:String = "";
         var randy:int = this._host.Rnd(0, 3);
         this._host.randy = randy;
         if (randy == 0)
         {
            namer = this._host.textNickName[this._host.Rnd(0, this._host.textNickName.length - 1)];
         }
         if (randy > 0 && this._host.charGender[char] == 0)
         {
            namer = this._host.textFirstName[this._host.Rnd(0, this._host.textFirstName.length - 1)] + " " + this._host.textSurname[this._host.Rnd(0, this._host.textSurname.length - 1)];
         }
         if (randy > 0 && this._host.charGender[char] == 1)
         {
            namer = this._host.textFemaleName[this._host.Rnd(0, this._host.textFemaleName.length - 1)] + " " + this._host.textSurname[this._host.Rnd(0, this._host.textSurname.length - 1)];
         }
         return namer;
      }

      public function FindTeamName(cyc:int):String
      {
         var namer:String = this._host.charTeamName[this._host.pChar[cyc]];
         var v:int = 0;
         for (v = 1; v <= this._host.no_wrestlers; v++)
         {
            if (this._host.pTeam[v] == this._host.pTeam[cyc])
            {
               if (this.FirstWord(namer) == "Team" && this.FirstWord(this._host.charTeamName[this._host.pChar[v]]) != "Team")
               {
                  namer = this._host.charTeamName[this._host.pChar[v]];
                  trace("Getting team name from " + this._host.charName[this._host.pChar[v]]);
               }
            }
         }
         if (this._host.no_wrestlers == 4 || this._host.no_wrestlers == 3 && this._host.pTeam[cyc] == 2)
         {
            if (this.FirstWord(namer) == "Team")
            {
               trace("Describing tandem");
               namer = this.ShortName(this._host.charName[this._host.pChar[cyc]], 1);
               for (v = 1; v <= this._host.no_wrestlers; v++)
               {
                  if (this._host.pTeam[v] == this._host.pTeam[cyc] && cyc != v)
                  {
                     namer += " and " + this.ShortName(this._host.charName[this._host.pChar[v]], 1);
                     trace("Identifying P" + v + " as other half of P" + cyc + "'s team");
                  }
               }
            }
         }
         if (this._host.screen == 50 && this._host.gamMode > 0 && this._host.gamSchedule[this._host.gamDate] == 4)
         {
            namer = this._host.fedName[this._host.charFed[this._host.pChar[cyc]]];
         }
         if (this._host.no_wrestlers == 2 || this._host.no_wrestlers == 3 && this._host.pTeam[cyc] == 1 || this._host.matchTeams <= 0)
         {
            namer = this._host.charName[this._host.pChar[cyc]];
            trace("Resorting to individual");
         }
         return namer;
      }

      public function TranslateText():void
      {
      }

      public function TranslateMenus():void
      {
      }
   }
}
