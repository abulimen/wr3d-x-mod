package wr3d.ui
{
   import flare.basic.Scene3D;
   import flash.desktop.NativeApplication;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.StageDisplayState;
   import flash.display.StageScaleMode;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.StageText;
   import flash.text.TextField;
   import flash.text.TextFormat;

   /**
    * Concrete UI, menus, profiles, and *Screen(Event) handler subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving exact UI and screen behavior.
    */
   public class ScreenService implements IScreenService
   {
      private var _host:Object;

      public function ScreenService(host:Object)
      {
         this._host = host;
      }

      public function LoadMenuBoxes(newMenuBoxes:int):void
      {
         trace("Removing " + this._host.no_boxes + " existing boxes");
         for (var cyc:int = 1; cyc <= this._host.no_boxes; cyc++)
         {
            if (this._host.menuBox[cyc] != null)
            {
               this._host.removeChild(this._host.menuBox[cyc]);
            }
         }
         this._host.no_boxes = newMenuBoxes;
         this._host.menuTextCount = 0;
         this._host.menuBox = new Array();
         trace("Generating " + this._host.no_boxes + " new boxes");
         if (this._host.no_boxes > 0)
         {
            for (cyc = 1; cyc <= this._host.no_boxes; cyc++)
            {
               this._host.menuBox[cyc] = new MenuBox();
               this._host.addChild(this._host.menuBox[cyc]);
               this._host.menuBox[cyc].gotoAndStop(this._host.menuType[cyc]);
               if (this._host.menuBox[cyc].IDText != null)
               {
                  if ((this._host.screen == 50 || this._host.screen == 31 || this._host.screen == 32) && cyc <= 10)
                  {
                     this._host.menuBox[cyc].IDText.text = cyc + ".";
                  }
                  else
                  {
                     this._host.menuBox[cyc].IDText.visible = false;
                  }
               }
               if (this._host.menuBox[cyc].TitleText != null)
               {
                  if (this._host.menuTitle[cyc] == null)
                  {
                     this._host.menuTitle[cyc] = "";
                  }
                  this._host.menuOldTitle[cyc] = "";
                  this._host.menuBox[cyc].TitleText.text = this._host.menuTitle[cyc];
               }
               if (this._host.menuBox[cyc].ValueText != null)
               {
                  if (this._host.menuVariable[cyc] == null)
                  {
                     this._host.menuVariable[cyc] = "";
                  }
                  this._host.menuOldVariable[cyc] = "";
                  this._host.menuBox[cyc].ValueText.text = this._host.menuVariable[cyc];
               }
               if (this._host.menuType[cyc] == 4)
               {
                  this._host.menuEntry[cyc] = 1;
               }
               else
               {
                  this._host.menuEntry[cyc] = 0;
               }
               this._host.menuBox[cyc].scaleX = this._host.resX;
               this._host.menuBox[cyc].scaleY = this._host.resY;
               if (this._host.screen == 60 && this._host.menuType[cyc] >= 3 && this._host.menuType[cyc] <= 4)
               {
                  this._host.menuBox[cyc].scaleX *= 0.9;
               }
               if (this._host.screen == 60 && this._host.screenPage == 141 && cyc >= 4 && cyc <= 7)
               {
                  this._host.menuBox[cyc].scaleX *= 0.8;
               }
               this._host.menuX[cyc] *= this._host.resX;
               this._host.menuY[cyc] *= this._host.resY;
               this._host.menuBox[cyc].x = this._host.menuX[cyc];
               this._host.menuBox[cyc].y = this._host.menuY[cyc];
               this._host.menuActive[cyc] = 1;
               this._host.menuColoured[cyc] = 1;
               this._host.menuClicked[cyc] = 0;
               if (this._host.menuBox[cyc].Highlight != null)
               {
                  this._host.ChangeColour(this._host.menuBox[cyc].Highlight, 1, 0.7, 0.4);
                  this._host.menuBox[cyc].Highlight.alpha = 0;
               }
               if (this._host.menuBox[cyc].Tick != null)
               {
                  this._host.menuBox[cyc].Tick.visible = false;
               }
            }
         }
         if (this._host.optLanguage > 0)
         {
            this._host.TranslateMenus();
         }
         this._host.MenuCycle();
      }

      public function MenuCycle():void
      {
         var cyc:int = 0;
         var tempX:Number = NaN;
         var tempY:Number = NaN;
         var tempWidth:Number = NaN;
         var tempHeight:Number = NaN;
         var oldClick:int = 0;
         var speeder:Number = NaN;
         if (this._host.no_boxes > 0)
         {
            for (cyc = 1; cyc <= this._host.no_boxes; cyc++)
            {
               tempX = Number(this._host.menuX[cyc]);
               tempY = Number(this._host.menuY[cyc]);
               tempWidth = 196 * this._host.menuBox[cyc].scaleX / 2;
               tempHeight = 26 * this._host.menuBox[cyc].scaleY / 2;
               if (this._host.menuType[cyc] >= 3 && this._host.menuType[cyc] <= 4)
               {
                  tempWidth = 300 * this._host.menuBox[cyc].scaleX / 2;
               }
               if (this._host.menuType[cyc] == 5)
               {
                  tempWidth = 230 * this._host.menuBox[cyc].scaleX / 2;
               }
               if (this._host.menuType[cyc] == 6)
               {
                  tempWidth = (String(this._host.menuVariable[cyc]).length + 3) * 10;
                  if (tempWidth > 100)
                  {
                     tempWidth = 100;
                  }
                  tempWidth = tempWidth * this._host.menuBox[cyc].scaleX / 2;
               }
               if (this._host.menuType[cyc] == 7)
               {
                  tempWidth = 60 * this._host.menuBox[cyc].scaleX / 2;
               }
               if (this._host.menuType[cyc] >= 5)
               {
                  tempHeight = 24 * this._host.menuBox[cyc].scaleY / 2;
               }
               oldClick = int(this._host.menuClicked[cyc]);
               this._host.menuClicked[cyc] = 0;
               if (this._host.menuActive[cyc] >= 0)
               {
                  if (this._host.menuBox[cyc].TitleText != null)
                  {
                     this._host.menuBox[cyc].TitleText.selectable = false;
                  }
                  if (this._host.menuBox[cyc].ValueText != null)
                  {
                     this._host.menuBox[cyc].ValueText.selectable = false;
                  }
                  if (this._host.ps5MatchSetup == null && this._host.gotim > 5)
                  {
                     this._host.rangeX = 0;
                     this._host.rangeY = 4 * this._host.resY;
                     if (this._host.menuType[cyc] >= 3 && this._host.menuType[cyc] <= 4)
                     {
                        this._host.rangeX = 10 * this._host.resX;
                     }
                     if (this._host.menuType[cyc] >= 5)
                     {
                        this._host.rangeY = 2 * this._host.resY;
                     }
                     if (Math.abs(this._host.cMouseSX - tempX) <= tempWidth + this._host.rangeX && Math.abs(this._host.cMouseSY - tempY) <= tempHeight + this._host.rangeY)
                     {
                        if (Math.abs(this._host.mouseX - tempX) <= tempWidth + this._host.rangeX && Math.abs(this._host.mouseY - tempY) <= tempHeight + this._host.rangeY)
                        {
                           if (this._host.menuEntry[cyc] > 0 && this._host.menuActive[cyc] > 0)
                           {
                              if (this._host.menuBox[cyc].ValueText != null)
                              {
                                 this._host.menuBox[cyc].ValueText.selectable = true;
                              }
                              else
                              {
                                 this._host.menuBox[cyc].TitleText.selectable = true;
                              }
                           }
                           this._host.viable = 1;
                           if (this._host.screen == 2 && cyc >= 6 && cyc <= 9)
                           {
                              if (this._host.Reached(this._host.mouseX, this._host.screenWidth / 2, 7 * this._host.resX))
                              {
                                 this._host.viable = 0;
                              }
                           }
                           if (this._host.cClick > 0 && this._host.viable > 0)
                           {
                              if (this._host.mouseX >= tempX)
                              {
                                 this._host.menuClicked[cyc] = 1;
                              }
                              else
                              {
                                 this._host.menuClicked[cyc] = -1;
                              }
                              this._host.foc = cyc;
                           }
                        }
                     }
                     if (this._host.optGamepad > 0 && this._host.foc == cyc && this._host.menuClicked[cyc] == 0)
                     {
                        if (this._host.menuType[cyc] > 1)
                        {
                           this._host.menuClicked[cyc] = this._host.ButtonBrowse(1, 1);
                        }
                        else
                        {
                           this._host.menuClicked[cyc] = this._host.ButtonBrowse(1, 0);
                        }
                     }
                     if (this._host.menuClicked[cyc] != 0)
                     {
                        if (this._host.menuBox[cyc].TitleText != null && this._host.menuBox[cyc].ValueText != null && this._host.menuBox[cyc].Highlight != null)
                        {
                           this._host.menuBox[cyc].Highlight.scaleX = this._host.menuClicked[cyc];
                           this._host.menuBox[cyc].Highlight.x = this._host.menuClicked[cyc] * 73;
                        }
                        if (this._host.menuType[cyc] <= 4)
                        {
                           this._host.menuBox[cyc].rotation = this._host.menuClicked[cyc] * 2;
                           if (this._host.menuBox[cyc].ValueText != null)
                           {
                              this._host.menuBox[cyc].rotation /= 2;
                           }
                        }
                        if (this._host.menuBox[cyc].Highlight != null)
                        {
                           this._host.menuBox[cyc].Highlight.alpha = 0.4;
                        }
                        if (this._host.menuEntry[cyc] > 0 && this._host.menuActive[cyc] > 0)
                        {
                           if (this._host.menuBox[cyc].ValueText != null)
                           {
                              this._host.stage.focus = this._host.menuBox[cyc].ValueText;
                              if (this._host.optDevice <= 1)
                              {
                                 this._host.menuBox[cyc].ValueText.text = "";
                              }
                           }
                        }
                     }
                  }
                  if (this._host.optGamepad > 0)
                  {
                     if (this._host.menuActive[cyc] > 0)
                     {
                        if (this._host.foc == cyc)
                        {
                           if (this._host.menuType[cyc] <= 4 && this._host.menuColoured[cyc] != 1)
                           {
                              this._host.ChangeColour(this._host.menuBox[cyc], 1, 1, 1);
                              this._host.menuColoured[cyc] = 1;
                           }
                           if (this._host.menuType[cyc] >= 5 && this._host.menuColoured[cyc] != 1)
                           {
                              this._host.menuBox[cyc].alpha = 1;
                              this._host.menuColoured[cyc] = 1;
                           }
                        }
                        else
                        {
                           if (this._host.menuType[cyc] <= 4 && this._host.menuColoured[cyc] != -1)
                           {
                              this._host.ChangeColour(this._host.menuBox[cyc], 0.5, 0.5, 0.5);
                              this._host.menuColoured[cyc] = -1;
                           }
                           if (this._host.menuType[cyc] >= 5 && this._host.menuColoured[cyc] != -1)
                           {
                              this._host.menuBox[cyc].alpha = 0.3;
                              this._host.menuColoured[cyc] = -1;
                           }
                        }
                     }
                     else if (this._host.foc == cyc)
                     {
                        if (this._host.menuType[cyc] <= 4 && this._host.menuColoured[cyc] != 2)
                        {
                           // PS5 / WWE 2K26 Broadcast Crimson focus highlight across all remaining menus
                           this._host.ChangeColour(this._host.menuBox[cyc], 1.45, 0.22, 0.28);
                           this._host.menuColoured[cyc] = 2;
                        }
                        if (this._host.menuType[cyc] >= 5 && this._host.menuColoured[cyc] != 2)
                        {
                           this._host.menuBox[cyc].alpha = 1;
                           this._host.menuColoured[cyc] = 2;
                        }
                     }
                     else
                     {
                        if (this._host.menuType[cyc] <= 4 && this._host.menuColoured[cyc] != -2)
                        {
                           // PS5 Obsidian Slate unfocused state
                           this._host.ChangeColour(this._host.menuBox[cyc], 0.42, 0.46, 0.56);
                           this._host.menuColoured[cyc] = -2;
                        }
                        if (this._host.menuType[cyc] >= 5 && this._host.menuColoured[cyc] != -2)
                        {
                           this._host.menuBox[cyc].alpha = 0.3;
                           this._host.menuColoured[cyc] = -2;
                        }
                     }
                  }
                  else if (this._host.menuActive[cyc] > 0)
                  {
                     if (this._host.menuType[cyc] <= 4 && this._host.menuColoured[cyc] != 1)
                     {
                        this._host.ChangeColour(this._host.menuBox[cyc], 0.62, 0.66, 0.78);
                        this._host.menuColoured[cyc] = 1;
                     }
                     if (this._host.menuType[cyc] >= 5 && this._host.menuColoured[cyc] != 1)
                     {
                        this._host.menuBox[cyc].alpha = 1;
                        this._host.menuColoured[cyc] = 1;
                     }
                  }
                  else
                  {
                     if (this._host.menuType[cyc] <= 4 && this._host.menuColoured[cyc] != -1)
                     {
                        this._host.ChangeColour(this._host.menuBox[cyc], 0.5, 0.5, 0.5);
                        this._host.menuColoured[cyc] = -1;
                     }
                     if (this._host.menuType[cyc] >= 5 && this._host.menuColoured[cyc] != -1)
                     {
                        this._host.menuBox[cyc].alpha = 0.3;
                        this._host.menuColoured[cyc] = -1;
                     }
                  }
                  if (this._host.menuBox[cyc].Highlight != null)
                  {
                     if (this._host.menuBox[cyc].Highlight.alpha > 0)
                     {
                        this._host.menuBox[cyc].Highlight.alpha -= 0.05;
                     }
                  }
                  if (this._host.menuType[cyc] <= 4)
                  {
                     speeder = 0.4;
                     if (this._host.menuBox[cyc].ValueText != null)
                     {
                        speeder = 0.2;
                     }
                     if (this._host.menuBox[cyc].rotation > 0)
                     {
                        this._host.menuBox[cyc].rotation -= speeder;
                     }
                     if (this._host.menuBox[cyc].rotation < 0)
                     {
                        this._host.menuBox[cyc].rotation += speeder;
                     }
                  }
                  if (this._host.menuType[cyc] >= 3 && this._host.menuType[cyc] <= 5)
                  {
                     this._host.max = 12;
                  }
                  else
                  {
                     this._host.max = 14;
                  }
                  if (this._host.screen == 14 && this._host.screenPage == 5 && cyc >= 15)
                  {
                     this._host.max = 10;
                  }
                  if (this._host.menuBox[cyc].TitleText != null)
                  {
                     if (this._host.menuEntry[cyc] > 0 && this._host.menuBox[cyc].ValueText == null)
                     {
                        this._host.menuTitle[cyc] = this._host.menuBox[cyc].TitleText.text;
                     }
                     if (this._host.menuEntry[cyc] == 0 || this._host.menuBox[cyc].ValueText != null || this._host.foc != cyc)
                     {
                        this._host.menuBox[cyc].TitleText.text = this._host.menuTitle[cyc];
                     }
                     if (this._host.menuBox[cyc].ValueText != null)
                     {
                        this._host.offsetX = -73;
                     }
                     else
                     {
                        this._host.offsetX = 0;
                     }
                     if (this._host.menuType[cyc] == 5 || this._host.menuType[cyc] == 7)
                     {
                        this._host.offsetX = -1001;
                     }
                     if (this._host.menuTitle[cyc] != this._host.menuOldTitle[cyc])
                     {
                        this._host.ResizeTextfield(this._host.menuBox[cyc].TitleText, this._host.offsetX, 0, this._host.max);
                     }
                     if (this._host.menuBox[cyc].TitleOutline != null)
                     {
                        this._host.OutlineTextfield(this._host.menuBox[cyc].TitleText, this._host.menuBox[cyc].TitleOutline, 0);
                     }
                     this._host.menuOldTitle[cyc] = this._host.menuTitle[cyc];
                  }
                  if (this._host.menuBox[cyc].ValueText != null)
                  {
                     if (this._host.menuEntry[cyc] > 0)
                     {
                        this._host.menuVariable[cyc] = this._host.menuBox[cyc].ValueText.text;
                     }
                     if (this._host.menuEntry[cyc] == 0 || this._host.foc != cyc)
                     {
                        this._host.menuBox[cyc].ValueText.text = this._host.menuVariable[cyc];
                     }
                     if (this._host.menuBox[cyc].TitleText != null)
                     {
                        this._host.offsetX = 73;
                     }
                     else
                     {
                        this._host.offsetX = 0;
                     }
                     if (this._host.menuType[cyc] == 5)
                     {
                        this._host.offsetX = 1001;
                     }
                     if (this._host.menuVariable[cyc] != this._host.menuOldVariable[cyc])
                     {
                        this._host.ResizeTextfield(this._host.menuBox[cyc].ValueText, this._host.offsetX, 0, this._host.max);
                     }
                     if (this._host.menuBox[cyc].ValueOutline != null)
                     {
                        this._host.OutlineTextfield(this._host.menuBox[cyc].ValueText, this._host.menuBox[cyc].ValueOutline, 0);
                     }
                     this._host.menuOldVariable[cyc] = this._host.menuVariable[cyc];
                     if (this._host.menuType[cyc] >= 5 && this._host.menuClicked[cyc] != 0)
                     {
                        this._host.ResizeTextfield(this._host.menuBox[cyc].ValueText, this._host.offsetX, 0, this._host.max);
                        this._host.ResizeTextfield(this._host.menuBox[cyc].ValueText, this._host.offsetX, 0, 1 + 0.1 * this._host.menuClicked[cyc]);
                        this._host.menuOldVariable[cyc] = null;
                     }
                  }
                  if (this._host.menuBox[cyc].Tick != null)
                  {
                     if (this._host.menuVariable[cyc] > 0)
                     {
                        this._host.menuBox[cyc].Tick.visible = true;
                     }
                     else
                     {
                        this._host.menuBox[cyc].Tick.visible = false;
                     }
                  }
               }
            }
         }
      }

      public function BrowseOption(startValue:Number, menuID:int, increment:Number, delay:int, min:Number, max:Number, cycle:int):Number
      {
         var returnValue:Number = startValue;
         if (this._host.menuClicked[menuID] != 0)
         {
            if (this._host.menuActive[menuID] > 0)
            {
               this._host.sound = this._host.sClick;
               if (this._host.menuType[menuID] == 5)
               {
                  this._host.sound = this._host.sScribble;
               }
               if (this._host.menuType[menuID] == 6 || this._host.menuType[menuID] == 7)
               {
                  this._host.sound = this._host.sTick;
               }
               if (this._host.menuClicked[menuID] < 0 && this._host.keytim == 0)
               {
                  returnValue -= increment;
                  this._host.sound.play();
                  this._host.keytim = delay;
               }
               if (this._host.menuClicked[menuID] > 0 && this._host.keytim == 0)
               {
                  returnValue += increment;
                  this._host.sound.play();
                  this._host.keytim = delay;
               }
            }
            else if (this._host.keytim == 0)
            {
               this._host.sBlock.play();
               this._host.keytim = 10;
            }
         }
         if (cycle > 0)
         {
            if (returnValue < min)
            {
               returnValue = max;
            }
            if (returnValue > max)
            {
               returnValue = min;
            }
         }
         else
         {
            if (returnValue < min)
            {
               returnValue = min;
            }
            if (returnValue > max)
            {
               returnValue = max;
            }
         }
         this._host.menuVariable[menuID] = returnValue + " / " + max;
         if (returnValue == 0)
         {
            this._host.menuVariable[menuID] = "None";
         }
         return returnValue;
      }

      public function PauseProcess():void
      {
         var pauser:int = 0;
         if (this._host.gotim > 10 && this._host.keytim <= 0)
         {
            pauser = 0;
            if (this._host.keyP > 0 || this._host.cPause > 0)
            {
               pauser = 1;
               this._host.cPause = 0;
            }
            if (this._host.cClick > 0 && this._host.negStage != 1 && this._host.matchPaused == 0)
            {
               this._host.tX = this._host.screenWidth / 2;
               this._host.tY = 380 * this._host.resY;
               if (this._host.Reached(this._host.cMouseSX, this._host.tX, 30) && this._host.Reached(this._host.cMouseSY, this._host.tY, 20))
               {
                  pauser = 1;
               }
            }
            if (pauser > 0)
            {
               this._host.sClick.play();
               this._host.keytim = 5;
               if (this._host.matchPaused > 0)
               {
                  this._host.matchPaused = 0;
               }
               else
               {
                  this._host.matchPaused = 1;
               }
               this._host.TogglePauseMenu();
            }
         }
         if (this._host.matchPaused > 0)
         {
            if (this._host.optGamepad > 0 && this._host.screenPage != 3)
            {
               this._host.NavigateMenu();
            }
            if (this._host.screenPage == 1)
            {
               if (this._host.matchState == 0)
               {
                  this._host.menuActive[this._host.no_boxes - 1] = 0;
               }
               if (this._host.matchState < 0)
               {
                  if (this._host.gamMode == 1 || this._host.gamMode == 2 && this._host.gamSchedule[this._host.gamDate] == 4)
                  {
                     this._host.menuActive[3] = 0;
                  }
               }
               if ((this._host.menuClicked[1] != 0 || this._host.cExit > 0) && this._host.keytim <= 0)
               {
                  this._host.sClick.play();
                  this._host.keytim = 5;
                  this._host.matchPaused = 0;
                  this._host.TogglePauseMenu();
                  this._host.cExit = 0;
               }
               if (this._host.menuClicked[2] != 0 && this._host.keytim <= 0)
               {
                  this._host.sBrowse.play();
                  this._host.keytim = 10;
                  this._host.screenPage = 2;
                  this._host.ChangeMenu();
                  this._host.foc = 1;
               }
               if (this._host.no_boxes == 5 && this._host.menuClicked[3] != 0 && this._host.keytim <= 0)
               {
                  this._host.sBrowse.play();
                  this._host.keytim = 10;
                  this._host.screenPage = 3;
                  this._host.ChangeMenu();
                  this._host.foc = 1;
                  this._host.cClick = 0;
                  this._host.menuClicked[3] = 0;
                  this._host.LoadControlDiagram(2);
               }
               if (this._host.menuClicked[this._host.no_boxes - 1] != 0 && this._host.keytim <= 0)
               {
                  if (this._host.menuActive[this._host.no_boxes - 1] > 0)
                  {
                     this._host.matchPaused = 0;
                     this._host.TogglePauseMenu();
                     this._host.keytim = 10;
                     if (this._host.matchState < 0)
                     {
                        this._host.RestartMatch();
                        this._host.entScore /= 2;
                     }
                     else
                     {
                        this._host.SimulateResult();
                     }
                  }
                  else if (this._host.keytim <= 0)
                  {
                     this._host.sBlock.play();
                     this._host.keytim = 10;
                  }
               }
               if (this._host.menuClicked[this._host.no_boxes] != 0 && this._host.keytim <= 0)
               {
                  this._host.sBack.play();
                  this._host.go = -1;
                  this._host.matchPaused = 0;
                  this._host.keytim = 10;
                  if (this._host.gamMode == 2 && this._host.matchState > 0)
                  {
                     this._host.EndMatch(0);
                     this._host.entScore /= 2;
                  }
               }
            }
            if (this._host.screenPage == 2)
            {
               this._host.n = 1;
               this._host.camDefaultFoc = this._host.BrowseOption(this._host.camDefaultFoc, this._host.n, 1, 3, -1, this._host.no_plays, 1);
               if (this._host.camDefaultFoc > 0)
               {
                  this._host.its = 0;
                  while (this._host.its < this._host.no_plays && this._host.camDefaultFoc > 0 && this._host.matchEnter != this._host.camDefaultFoc && (this._host.pActive[this._host.camDefaultFoc] <= 0 || this._host.pEliminated[this._host.camDefaultFoc] > 0))
                  {
                     trace("Changing camFoc from " + this._host.camDefaultFoc + " because not valid");
                     if (this._host.menuClicked[this._host.n] > 0)
                     {
                        this._host.camDefaultFoc += 1;
                     }
                     if (this._host.menuClicked[this._host.n] < 0)
                     {
                        --this._host.camDefaultFoc;
                     }
                     if (this._host.camDefaultFoc < -1)
                     {
                        this._host.camDefaultFoc = this._host.no_plays;
                     }
                     if (this._host.camDefaultFoc > this._host.no_plays)
                     {
                        this._host.camDefaultFoc = -1;
                     }
                     this._host.its += 1;
                  }
                  this._host.menuVariable[this._host.n] = "P" + this._host.camDefaultFoc + ": " + this._host.charName[this._host.pChar[this._host.camDefaultFoc]];
               }
               if (this._host.camDefaultFoc == 0)
               {
                  this._host.menuVariable[this._host.n] = "Contain All";
               }
               if (this._host.camDefaultFoc < 0)
               {
                  this._host.menuVariable[this._host.n] = "Relevant To Player";
               }
               this._host.n = 2;
               this._host.camDefaultType = this._host.BrowseOption(this._host.camDefaultType, this._host.n, 1, 3, 1, this._host.no_cameras, 1);
               this._host.menuVariable[this._host.n] = this._host.textCamType[this._host.camDefaultType];
               this._host.menuActive[3] = 1;
               this._host.n = 3;
               this._host.camMagnify = this._host.BrowseOption(this._host.camMagnify, this._host.n, 1, 3, 0, 5, 0);
               this._host.menuVariable[this._host.n] = this._host.textCamZoom[this._host.camMagnify];
               this._host.n = 4;
               this._host.camLevel = this._host.BrowseOption(this._host.camLevel, this._host.n, 1, 3, 0, 5, 0);
               this._host.menuVariable[this._host.n] = this._host.textCamLevel[this._host.camLevel];
               this._host.n = 5;
               this._host.camCageLogic = this._host.BrowseOption(this._host.camCageLogic, this._host.n, 1, 3, 0, 2, 1);
               this._host.menuVariable[this._host.n] = this._host.textCageLogic[this._host.camCageLogic];
               if ((this._host.menuClicked[6] != 0 || this._host.cExit > 0) && this._host.keytim <= 0)
               {
                  this._host.sClick.play();
                  this._host.keytim = 5;
                  this._host.matchPaused = 0;
                  this._host.TogglePauseMenu();
                  this._host.cExit = 0;
               }
               this._host.ManageCamera();
            }
            if (this._host.screenPage == 3)
            {
               if ((this._host.cClick != 0 || this._host.cExit > 0 || this._host.ButtonPressed(1)) && this._host.keytim <= 0)
               {
                  this._host.ProduceSound(this._host.sPage, 0, 0, 1);
                  this._host.keytim = 10;
                  this._host.removeChild(this._host.gControlDiagram);
                  this._host.gControlDiagram = null;
                  this._host.screenPage = 1;
                  this._host.ChangeMenu();
                  this._host.foc = 3;
               }
            }
            this._host.MenuCycle();
            if (this._host.ps5Editor != null)
            {
               this._host.ps5Editor.applyPendingActions();
            }
         }
      }

      public function TogglePauseMenu():void
      {
         var cyc:int = 0;
         if (this._host.matchPaused > 0)
         {
            this._host.screenPage = 1;
            this._host.ChangeMenu();
            this._host.foc = 1;
            this._host.gBlackout.visible = true;
            this._host.gBlackout.alpha = 0.5;
            this._host.setChildIndex(this._host.gBlackout, this._host.numChildren - 1);
            for (cyc = 1; cyc <= this._host.no_boxes; cyc++)
            {
               this._host.menuActive[cyc] = 1;
               this._host.menuBox[cyc].visible = true;
               this._host.menuBox[cyc].rotation = 0;
               this._host.menuBox[cyc].Highlight.alpha = 0;
               this._host.setChildIndex(this._host.menuBox[cyc], this._host.numChildren - 1);
            }
            this._host.stage.frameRate = 15;
         }
         else
         {
            this._host.gBlackout.visible = false;
            cyc = 1;
            while (cyc <= this._host.no_boxes)
            {
               this._host.menuActive[cyc] = -1;
               this._host.menuBox[cyc].visible = false;
               cyc++;
            }
            if (this._host.optFrameRate != 15)
            {
               this._host.stage.frameRate = this._host.optFrameRate;
            }
         }
      }

      public function ChangeMenu():void
      {
         this._host.n = 0;
         if (this._host.screen == 1)
         {
            if (this._host.screenPage == 1)
            {
               this._host.listX = 300;
               this._host.listY = 60;
               this._host.spacing = 45;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Play";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Options";
               this._host.listY += this._host.spacing;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "More Games";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 2)
            {
               this._host.listX = 300;
               this._host.listY = 60;
               this._host.spacing = 45;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Edit Trainee";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Training";
               this._host.listY += this._host.spacing;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Matches";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 11)
            {
               this._host.listX = 100;
               this._host.listY = 50;
               this._host.spacing = 40;
               if (this._host.gamPaid[1] > 0 && this._host.gamPaid[2] > 0)
               {
                  this._host.listY = 150;
                  this._host.spacing = 55;
               }
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Play";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Universe";
               this._host.listY += this._host.spacing;
               if (this._host.gamPaid[1] == 0 || this._host.gamPaid[2] == 0)
               {
                  if (this._host.optPurchases > 0 || this._host.optDevice != 5)
                  {
                     this._host.n += 1;
                     this._host.menuType[this._host.n] = 1;
                     this._host.menuX[this._host.n] = this._host.listX;
                     this._host.menuY[this._host.n] = this._host.listY;
                     this._host.menuTitle[this._host.n] = "Upgrade";
                     this._host.listY += this._host.spacing;
                  }
               }
               this._host.n += 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Options";
               this._host.listY += this._host.spacing;
               this._host.n += 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "2K26";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 12)
            {
               this._host.listX = 125;
               this._host.listY = 80;
               this._host.spacing = 135;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Training";
               this._host.n = 2;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 260;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Shows";
               this._host.n = 3;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 425;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Exhibition";
               this._host.listY += this._host.spacing;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 150;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Career Mode";
               this._host.n = 5;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 270;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "GM Mode";
            }
            if (this._host.screenPage == 13)
            {
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = 200;
               this._host.menuTitle[this._host.n] = "Continue";
               this._host.n = 2;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = 250;
               this._host.menuTitle[this._host.n] = "Start New";
            }
            if (this._host.screenPage == 14)
            {
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = 120;
               this._host.menuTitle[this._host.n] = "Restart";
            }
            if (this._host.screenPage == 15)
            {
               this._host.listX = 200;
               this._host.listY = 100;
               this._host.spacing = 40;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Edit Rosters";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Generate Rosters";
               this._host.listY += this._host.spacing;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Backup Rosters";
               this._host.listY += this._host.spacing;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Restore Backup";
               this._host.listY += this._host.spacing;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Restore Defaults";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 16)
            {
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = 120;
               this._host.menuTitle[this._host.n] = "Reset";
               if (this._host.screenAgenda == -4)
               {
                  this._host.menuTitle[this._host.n] = "Backup";
               }
            }
            if (this._host.screenPage == 17)
            {
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = 130;
               this._host.menuTitle[this._host.n] = "Buy License";
               this._host.n = 2;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = 180;
               this._host.menuTitle[this._host.n] = "Restore License";
            }
         }
         if (this._host.screen == 14)
         {
            if (this._host.screenPage == 3)
            {
               this._host.listY = 80;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Category:";
               this._host.listY += 40;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Promo:";
               this._host.listY += 40;
               if (this._host.optIntruders > 0)
               {
                  this._host.listY = 265;
                  this._host.n = 3;
                  this._host.menuType[this._host.n] = 6;
                  this._host.menuX[this._host.n] = 300 - 90;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Intruder 1:";
                  this._host.n = 4;
                  this._host.menuType[this._host.n] = 6;
                  this._host.menuX[this._host.n] = 300 + 75;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Time 1:";
                  this._host.listY += 40;
                  this._host.n = 5;
                  this._host.menuType[this._host.n] = 6;
                  this._host.menuX[this._host.n] = 300 - 90;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Intruder 2:";
                  this._host.n = 6;
                  this._host.menuType[this._host.n] = 6;
                  this._host.menuX[this._host.n] = 300 + 75;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Time 2:";
                  this._host.listY += 40;
                  this._host.n = 7;
                  this._host.menuType[this._host.n] = 6;
                  this._host.menuX[this._host.n] = 300 - 90;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Intruder 3:";
                  this._host.n = 8;
                  this._host.menuType[this._host.n] = 6;
                  this._host.menuX[this._host.n] = 300 + 75;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Time 3:";
                  this._host.listY += 40;
               }
            }
            if (this._host.screenPage == 4)
            {
               this._host.listY = 80;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Preset:";
               this._host.listY += 40;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 - 135;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Format:";
               this._host.n = 3;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 + 135;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Wrestlers:";
               this._host.listY += 30;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 - 135;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Rules:";
               this._host.n = 5;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 + 135;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Referees:";
               this._host.listY += 30;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 - 135;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Aim:";
               this._host.n = 7;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 + 135;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Time:";
               this._host.listY += 40;
               this._host.n = 8;
               this._host.menuType[this._host.n] = 7;
               this._host.menuX[this._host.n] = 300 - 135;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Pins:";
               this._host.n = 9;
               this._host.menuType[this._host.n] = 7;
               this._host.menuX[this._host.n] = 300 + 135;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Submissions:";
               this._host.listY += 30;
               this._host.n = 10;
               this._host.menuType[this._host.n] = 7;
               this._host.menuX[this._host.n] = 300 - 135;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Smashes:";
               this._host.n = 11;
               this._host.menuType[this._host.n] = 7;
               this._host.menuX[this._host.n] = 300 + 135;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Blood:";
               this._host.listY += 30;
               this._host.n = 12;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 - 135;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Count Outs:";
               this._host.n = 13;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 + 135;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Knock Outs:";
               this._host.listY += 40;
               this._host.n = 14;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Reward:";
               this._host.listY += 30;
            }
            if (this._host.screenPage == 5)
            {
               this._host.listY = 80;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 - 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Venue:";
               this._host.n = 2;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 + 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Decor:";
               this._host.listY += 30;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 - 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Ring:";
               this._host.n = 4;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 + 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Size:";
               this._host.listY += 30;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 - 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Ropes:";
               this._host.n = 6;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 + 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Cage:";
               this._host.listY += 30;
               this._host.n = 7;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 - 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Posts:";
               this._host.n = 8;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 + 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Pads:";
               this._host.listY += 30;
               this._host.n = 9;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 - 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Apron:";
               this._host.n = 10;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 + 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "WM Logo:";
               this._host.listY += 30;
               this._host.n = 11;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 - 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Trim:";
               this._host.n = 12;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 + 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Canvas:";
               this._host.listY += 30;
               this._host.n = 13;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 - 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Matting:";
               this._host.n = 14;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300 + 115;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Arena:";
               this._host.listY += 30;
               this._host.n = 15;
               this._host.menuType[this._host.n] = 5;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Attendance:";
               this._host.listY += 40;
               this._host.n = 16;
               this._host.menuType[this._host.n] = 6;
               this._host.menuX[this._host.n] = 300 - 95 - 40;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Furniture";
               this._host.n = 17;
               this._host.menuType[this._host.n] = 6;
               this._host.menuX[this._host.n] = 300 - 40;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Selection";
               this._host.n = 18;
               this._host.menuType[this._host.n] = 6;
               this._host.menuX[this._host.n] = 300 + 130 - 40;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Layout";
               this._host.listY += 30;
               this._host.n = 19;
               this._host.menuType[this._host.n] = 6;
               this._host.menuX[this._host.n] = 300 - 95 - 40;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Weapons";
               this._host.n = 20;
               this._host.menuType[this._host.n] = 6;
               this._host.menuX[this._host.n] = 300 - 40;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Selection";
               this._host.n = 21;
               this._host.menuType[this._host.n] = 6;
               this._host.menuX[this._host.n] = 300 + 130 - 40;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Layout";
               this._host.listY += 30;
            }
         }
         if (this._host.screen == 50)
         {
            if (this._host.screenPage == 1)
            {
               this._host.listY = 135;
               this._host.spacing = 45;
               if (this._host.optGamepad > 0)
               {
                  this._host.listY -= 20;
               }
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Resume";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Camera";
               this._host.listY += this._host.spacing;
               if (this._host.optGamepad > 0)
               {
                  this._host.n += 1;
                  this._host.menuType[this._host.n] = 1;
                  this._host.menuX[this._host.n] = 300;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Controls";
                  this._host.listY += this._host.spacing;
               }
               this._host.n += 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Simulate Result";
               this._host.listY += this._host.spacing;
               if (this._host.matchState < 0)
               {
                  this._host.menuTitle[this._host.n] = "Restart Match";
               }
               this._host.listY += 10;
               this._host.n += 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "<<< Quit <<<";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 2)
            {
               this._host.n = 1;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = 85;
               this._host.menuTitle[this._host.n] = "Focus";
               this._host.n = 2;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = 130;
               this._host.menuTitle[this._host.n] = "Angle";
               this._host.n = 3;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = 175;
               this._host.menuTitle[this._host.n] = "Distance";
               this._host.n = 4;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = 220;
               this._host.menuTitle[this._host.n] = "Level";
               this._host.n = 5;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = 265;
               this._host.menuTitle[this._host.n] = "Cage Logic";
               this._host.n = 6;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = 300;
               this._host.menuY[this._host.n] = 315;
               this._host.menuTitle[this._host.n] = "Resume";
            }
         }
         if (this._host.screen == 60)
         {
            this._host.listX = 430;
            if (this._host.optTV > 0)
            {
               this._host.listX -= 10;
            }
            if (this._host.screenPage == 0)
            {
               this._host.listY = 60;
               this._host.spacing = 40;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Profile";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Attributes";
               this._host.listY += this._host.spacing;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Gestures";
               this._host.listY += this._host.spacing;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Costumes";
               this._host.listY += this._host.spacing;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Moves";
               this._host.listY += this._host.spacing;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Relationships";
               this._host.listY += this._host.spacing;
               this._host.n = 7;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Entrance";
               this._host.listY += this._host.spacing + 10;
               this._host.n = 8;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "<<< Save <<<";
               if (this._host.screenAgenda == 3)
               {
                  this._host.menuTitle[this._host.n] = ">>> Start >>>";
               }
            }
            if (this._host.screenPage == 110)
            {
               this._host.listY = 45;
               this._host.spacing = 43;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Name";
               this._host.menuVariable[this._host.n] = "";
               this._host.listY += this._host.spacing + 3;
               if (this._host.menuType[this._host.n] == 4)
               {
                  this._host.menuVariable[this._host.n] = this._host.charName[this._host.editChar];
               }
               this._host.NameBox.text = this._host.charName[this._host.editChar];
               this._host.textInput = this._host.charName[this._host.editChar];
               this._host.n = 2;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Age";
               this._host.listY += this._host.spacing;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Gender";
               this._host.listY += this._host.spacing;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Height";
               this._host.listY += this._host.spacing;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Build";
               this._host.listY += this._host.spacing;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Update";
               this._host.listY += this._host.spacing + 5;
               this._host.n = 7;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Role";
               this._host.listY += this._host.spacing;
               this._host.n = 8;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Allegiance";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 120)
            {
               this._host.listY = 55;
               this._host.spacing = 42;
               this._host.n = 1;
               while (this._host.n <= 8)
               {
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = this._host.textStat[this._host.n];
                  this._host.listY += this._host.spacing;
                  ++this._host.n;
               }
               --this._host.n;
            }
            if (this._host.screenPage == 130)
            {
               this._host.listY = 75;
               this._host.spacing = 45;
               if (this._host.optDeviceMusic > 0)
               {
                  this._host.listY -= 15;
               }
               this._host.n = 1;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Stance";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Walk";
               this._host.listY += this._host.spacing + 10;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Entrance";
               this._host.listY += this._host.spacing;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Taunt";
               this._host.listY += this._host.spacing;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Special";
               this._host.listY += this._host.spacing;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Celebration";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 140)
            {
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = 115;
               this._host.menuTitle[this._host.n] = "Wrestling Costume";
               this._host.n = 2;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = 200;
               this._host.menuTitle[this._host.n] = "Casual Costume";
               this._host.n = 3;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = 310;
               this._host.menuTitle[this._host.n] = "Referee Costume";
            }
            if (this._host.screenPage == 141)
            {
               this._host.listY = 60;
               this._host.spacing = 45;
               this._host.offsetX = 80;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Hair";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Face";
               this._host.listY += this._host.spacing + 5;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Body";
               this._host.listY += this._host.spacing + 5;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX - this._host.offsetX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Right Shoulder";
               this._host.n = 5;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX + this._host.offsetX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Left Shoulder";
               this._host.listY += this._host.spacing;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX - this._host.offsetX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Right Forearm";
               this._host.n = 7;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX + this._host.offsetX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Left Forearm";
               this._host.listY += this._host.spacing + 5;
               this._host.n = 8;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Upper Legs";
               this._host.listY += this._host.spacing;
               this._host.n = 9;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Lower Legs";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage >= 1 && this._host.screenPage < 100)
            {
               this._host.listY = 185;
               this._host.spacing = 40;
               if (this._host.screenPage == 18)
               {
                  this._host.n = 1;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Hairstyle";
                  this._host.listY += this._host.spacing;
                  this._host.n = 2;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Length";
                  this._host.listY += this._host.spacing;
                  this._host.n = 3;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Texture";
                  this._host.listY += this._host.spacing;
                  this._host.n = 4;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Shave";
                  this._host.listY += this._host.spacing;
                  this._host.n = 5;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Accessory";
                  this._host.listY += this._host.spacing;
               }
               if (this._host.screenPage == 3)
               {
                  this._host.n = 1;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Face";
                  this._host.listY += this._host.spacing;
                  this._host.n = 2;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Eyes";
                  this._host.listY += this._host.spacing;
                  this._host.n = 3;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Brows";
                  this._host.listY += this._host.spacing;
                  this._host.n = 4;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Shave";
                  this._host.listY += this._host.spacing;
                  this._host.n = 5;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Beard";
                  this._host.listY += this._host.spacing;
               }
               if (this._host.screenPage == 2)
               {
                  this._host.n = 1;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Flesh";
                  this._host.listY += this._host.spacing;
                  this._host.n = 2;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Shirt";
                  this._host.listY += this._host.spacing;
                  this._host.n = 3;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Baggy";
                  this._host.listY += this._host.spacing;
                  this._host.n = 4;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Collar";
                  this._host.listY += this._host.spacing;
                  this._host.n = 5;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Neck";
                  this._host.listY += this._host.spacing;
                  this._host.menuActive[this._host.n] = 0;
               }
               if (this._host.screenPage == 8 || this._host.screenPage == 11)
               {
                  this._host.n = 1;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Shoulder";
                  this._host.listY += this._host.spacing;
                  this._host.n = 2;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Flesh";
                  this._host.listY += this._host.spacing;
                  this._host.n = 3;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Pad";
                  this._host.listY += this._host.spacing;
               }
               if (this._host.screenPage == 9 || this._host.screenPage == 12)
               {
                  this._host.n = 1;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Forearm";
                  this._host.listY += this._host.spacing;
                  this._host.n = 2;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Flesh";
                  this._host.listY += this._host.spacing;
                  this._host.n = 3;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Cuffs";
                  this._host.listY += this._host.spacing;
                  this._host.n = 4;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Glove";
                  this._host.listY += this._host.spacing;
                  this._host.n = 5;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Hand";
                  this._host.listY += this._host.spacing;
               }
               if (this._host.screenPage == 1 || this._host.screenPage == 4 || this._host.screenPage == 16)
               {
                  this._host.n = 1;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Hips";
                  this._host.listY += this._host.spacing;
                  this._host.n = 2;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Shorts";
                  this._host.listY += this._host.spacing;
                  this._host.n = 3;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Thighs";
                  this._host.listY += this._host.spacing;
                  this._host.n = 4;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Flesh";
                  this._host.listY += this._host.spacing;
                  this._host.n = 5;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Pads";
                  this._host.listY += this._host.spacing;
               }
               if (this._host.screenPage == 5 || this._host.screenPage == 14)
               {
                  this._host.n = 1;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Pads";
                  this._host.listY += this._host.spacing;
                  this._host.n = 2;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Flesh";
                  this._host.listY += this._host.spacing;
                  this._host.n = 3;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Shins";
                  this._host.listY += this._host.spacing;
                  this._host.n = 4;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Feet";
                  this._host.listY += this._host.spacing;
                  this._host.n = 5;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "Baggy";
                  this._host.listY += this._host.spacing;
               }
            }
            if (this._host.screenPage == 150)
            {
               this._host.listY = 48;
               this._host.spacing = 40;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Attacks";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Crushes";
               this._host.listY += this._host.spacing;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Front Basics";
               this._host.listY += this._host.spacing;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Front Specials";
               this._host.listY += this._host.spacing;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Rear Moves";
               this._host.listY += this._host.spacing;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "High Moves";
               this._host.listY += this._host.spacing;
               this._host.n = 7;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Ground Moves";
               this._host.listY += this._host.spacing;
               this._host.n = 8;
               this._host.menuType[this._host.n] = 1;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Signature & Finisher";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 158)
            {
               this._host.listY = 70;
               this._host.spacing = 55;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 2;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Signature Type";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 2;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Signature Move";
               this._host.listY += this._host.spacing + 10;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 2;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Finisher Type";
               this._host.listY += this._host.spacing;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 2;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Finisher Move";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 151)
            {
               this._host.listY = 50;
               this._host.spacing = 40;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Favoured Upper";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Favoured Lower";
               this._host.listY += this._host.spacing + 10;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Big Attack";
               this._host.listY += this._host.spacing;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Running Attack";
               this._host.listY += this._host.spacing + 10;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Flying Attack";
               this._host.listY += this._host.spacing;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "2nd Rope Attack";
               this._host.listY += this._host.spacing;
               this._host.n = 7;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Springboard Attack";
               this._host.listY += this._host.spacing;
               this._host.n = 8;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Diving Attack";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 152)
            {
               this._host.listY = 50;
               this._host.spacing = 45;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Stomp";
               this._host.listY += this._host.spacing + 10;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Crush";
               this._host.listY += this._host.spacing;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Running Crush";
               this._host.listY += this._host.spacing + 10;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Flying Crush";
               this._host.listY += this._host.spacing;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "2nd Rope Crush";
               this._host.listY += this._host.spacing;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Springboard Crush";
               this._host.listY += this._host.spacing;
               this._host.n = 7;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Diving Crush";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 153)
            {
               this._host.listY = 50;
               this._host.spacing = 40;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Attack + Up";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Attack + Centre";
               this._host.listY += this._host.spacing;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Attack + Side";
               this._host.listY += this._host.spacing;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Attack + Down";
               this._host.listY += this._host.spacing + 10;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Run + Up";
               this._host.listY += this._host.spacing;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Run + Centre";
               this._host.listY += this._host.spacing;
               this._host.n = 7;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Run + Side";
               this._host.listY += this._host.spacing;
               this._host.n = 8;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Run + Down";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 154)
            {
               this._host.listY = 50;
               this._host.spacing = 42;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Pick + Up";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Pick + Centre";
               this._host.listY += this._host.spacing;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Pick + Side";
               this._host.listY += this._host.spacing;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Pick + Down";
               this._host.listY += this._host.spacing + 10;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Momentum";
               this._host.listY += this._host.spacing;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Running";
               this._host.listY += this._host.spacing + 10;
               this._host.n = 7;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Special";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 155)
            {
               this._host.listY = 60;
               this._host.spacing = 45;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Attack + Centre";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Attack + Direction";
               this._host.listY += this._host.spacing + 5;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Run + Centre";
               this._host.listY += this._host.spacing;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Run + Direction";
               this._host.listY += this._host.spacing + 5;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Pick + Centre";
               this._host.listY += this._host.spacing;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Pick + Direction";
               this._host.listY += this._host.spacing + 5;
               this._host.n = 7;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Special";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 156)
            {
               this._host.listY = 90;
               this._host.spacing = 50;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Flying Move";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Flying Counter";
               this._host.listY += this._host.spacing + 10;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Front Drag";
               this._host.listY += this._host.spacing;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Rear Drag";
               this._host.listY += this._host.spacing + 10;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Corner Move";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 157)
            {
               this._host.listY = 75;
               this._host.spacing = 45;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Head Attack";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Head Run";
               this._host.listY += this._host.spacing;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Head Pick";
               this._host.listY += this._host.spacing + 10;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Leg Attack";
               this._host.listY += this._host.spacing;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Leg Run";
               this._host.listY += this._host.spacing;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Leg Pick";
               this._host.listY += this._host.spacing;
            }
            if (this._host.screenPage == 160)
            {
               this._host.listY = 60;
               this._host.spacing = 40;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Team Name";
               this._host.menuVariable[this._host.n] = "";
               this._host.listY += this._host.spacing + 8;
               this._host.NameBox.text = this._host.charTeamName[this._host.editChar];
               this._host.textInput = this._host.charTeamName[this._host.editChar];
               this._host.n = 2;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Manager";
               this._host.listY += this._host.spacing;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Partner";
               this._host.listY += this._host.spacing + 8;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Story Friend";
               this._host.listY += this._host.spacing;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Story Enemy";
               this._host.listY += this._host.spacing + 8;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Real Friend";
               this._host.listY += this._host.spacing;
               this._host.n = 7;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Real Enemy";
               this._host.listY += this._host.spacing + 8;
            }
            if (this._host.screenPage == 170)
            {
               this._host.listY = 50;
               this._host.spacing = 35;
               this._host.n = 1;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Prop";
               this._host.listY += this._host.spacing;
               this._host.n = 2;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Lighting";
               this._host.listY += this._host.spacing + 5;
               this._host.n = 3;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Theme";
               this._host.listY += this._host.spacing;
               this._host.n = 4;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Titantron";
               this._host.listY += this._host.spacing;
               this._host.n = 5;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Pyro";
               this._host.listY += this._host.spacing;
               this._host.n = 6;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Entrance Gear";
               this._host.listY += this._host.spacing;
               if (this._host.optDeviceMusic > 0)
               {
                  this._host.n += 1;
                  this._host.menuType[this._host.n] = 3;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = this._host.listY;
                  this._host.menuTitle[this._host.n] = "MP3 Theme";
                  this._host.listY += this._host.spacing;
               }
               this._host.n += 1;
               this._host.menuType[this._host.n] = 3;
               this._host.menuX[this._host.n] = this._host.listX;
               this._host.menuY[this._host.n] = this._host.listY;
               this._host.menuTitle[this._host.n] = "Timing";
               if (this._host.gamMode == 0 && this._host.screenAgenda != 3)
               {
                  this._host.n += 1;
                  this._host.menuType[this._host.n] = 1;
                  this._host.menuX[this._host.n] = this._host.listX;
                  this._host.menuY[this._host.n] = 330;
                  this._host.menuTitle[this._host.n] = ">>> Test >>>";
               }
            }
            if (this._host.screenPage == -1)
            {
               if (this._host.no_options > this._host.no_textfields)
               {
                  this._host.LoadTextFields(this._host.no_options);
               }
               this._host.n = 0;
            }
         }
         this._host.cClick = 0;
         this._host.LoadMenuBoxes(this._host.n);
      }

      public function CreateAlphabet():void
      {
         var cyc:int = 0;
         var v:int = 0;
         var char:int = 0;
         var count:int = 0;
         this._host.listReturnPage = this._host.screenPage;
         this._host.listReturnFoc = this._host.foc;
         if (this._host.listReturnPage == 151)
         {
            this._host.libAlphabetSource = this._host.libAttack[this._host.listReturnFoc].concat();
         }
         if (this._host.listReturnPage == 152)
         {
            this._host.libAlphabetSource = this._host.libCrush[this._host.listReturnFoc + 1].concat();
         }
         if (this._host.listReturnPage == 153)
         {
            this._host.libAlphabetSource = this._host.libMove.concat();
         }
         if (this._host.listReturnPage == 154)
         {
            if (this._host.listReturnFoc == 6)
            {
               this._host.libAlphabetSource = this._host.libRunMove.concat();
            }
            else
            {
               this._host.libAlphabetSource = this._host.libMove.concat();
            }
         }
         if (this._host.listReturnPage == 155)
         {
            this._host.libAlphabetSource = this._host.libBackMove.concat();
         }
         if (this._host.listReturnPage == 156)
         {
            if (this._host.listReturnFoc == 1)
            {
               this._host.libAlphabetSource = this._host.libFlyMove.concat();
            }
            if (this._host.listReturnFoc == 2)
            {
               this._host.libAlphabetSource = this._host.libFlyCounter.concat();
            }
            if (this._host.listReturnFoc == 3)
            {
               this._host.libAlphabetSource = this._host.libFrontDrag.concat();
            }
            if (this._host.listReturnFoc == 4)
            {
               this._host.libAlphabetSource = this._host.libRearDrag.concat();
            }
            if (this._host.listReturnFoc == 5)
            {
               this._host.libAlphabetSource = this._host.libCornerMove.concat();
            }
         }
         if (this._host.listReturnPage == 157 && this._host.listReturnFoc <= 3)
         {
            this._host.libAlphabetSource = this._host.libGroundMove[1].concat();
         }
         if (this._host.listReturnPage == 157 && this._host.listReturnFoc >= 4)
         {
            this._host.libAlphabetSource = this._host.libGroundMove[2].concat();
         }
         if (this._host.listReturnPage == 160)
         {
            this._host.libAlphabetSource = new Array();
            for (char = 0; char <= this._host.no_chars; char++)
            {
               if (char != this._host.editChar)
               {
                  if (this._host.charFed[char] == this._host.charFed[this._host.editChar] || char == 0 || this._host.listReturnFoc >= 4)
                  {
                     this._host.libAlphabetSource.push(char);
                  }
               }
            }
         }
         this._host.no_options = this._host.libAlphabetSource.length - 1;
         this._host.libAlphabet = this._host.libAlphabetSource.concat();
         this._host.libAlphabetStrings = new Array();
         for (cyc = 0; cyc <= this._host.no_options; this._host.libAlphabetStrings[cyc] = this._host.GetListName(cyc), cyc++)
         {
         }
         this._host.libAlphabetStrings.sort();
         for (cyc = 0; cyc <= this._host.no_options; cyc++)
         {
            for (v = 0; v <= this._host.no_options; v++)
            {
               if (this._host.GetListName(v) == this._host.libAlphabetStrings[cyc])
               {
                  this._host.libAlphabetSource[cyc] = this._host.libAlphabet[v];
               }
            }
         }
         this._host.libAlphabet = this._host.libAlphabetSource.concat();
         this._host.FindAlphabetMatch(this._host.editChar);
         this._host.scrollY = 0;
         this._host.scrollSpeedY = 0;
         if (this._host.no_options > 16 && this._host.foc > 16)
         {
            this._host.scrollY = (8 - this._host.foc) * 20;
         }
      }

      public function GetListName(cyc:int):String
      {
         var namer:String = "";
         if (this._host.listReturnPage >= 151 && this._host.listReturnPage <= 157)
         {
            namer = this._host.textMove[this._host.libAlphabet[cyc]];
         }
         if (this._host.listReturnPage == 160)
         {
            if (this._host.libAlphabet[cyc] > 0)
            {
               namer = this._host.charName[this._host.libAlphabet[cyc]];
            }
            else
            {
               namer = "[NONE]";
            }
         }
         return namer;
      }

      public function FindAlphabetMatch(char:int):void
      {
         this._host.foc = 0;
         for (var cyc:int = 0; cyc <= this._host.no_options; cyc++)
         {
            if (this._host.listReturnPage == 151)
            {
               if (this._host.charAttack[char][this._host.listReturnFoc] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
            }
            if (this._host.listReturnPage == 152)
            {
               if (this._host.charCrush[char][this._host.listReturnFoc + 1] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
            }
            if (this._host.listReturnPage == 153)
            {
               if (this._host.charMove[char][this._host.listReturnFoc] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
            }
            if (this._host.listReturnPage == 154)
            {
               if (this._host.listReturnFoc <= 4 && this._host.charMove[char][8 + this._host.listReturnFoc] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
               if (this._host.listReturnFoc == 5 && this._host.charMove[char][14] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
               if (this._host.listReturnFoc == 6 && this._host.charMove[char][13] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
               if (this._host.listReturnFoc == 7 && this._host.charMove[char][15] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
            }
            if (this._host.listReturnPage == 155)
            {
               if (this._host.listReturnFoc == 1 && this._host.charBackMove[char][1] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
               if (this._host.listReturnFoc == 2 && this._host.charBackMove[char][5] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
               if (this._host.listReturnFoc == 3 && this._host.charBackMove[char][2] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
               if (this._host.listReturnFoc == 4 && this._host.charBackMove[char][6] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
               if (this._host.listReturnFoc == 5 && this._host.charBackMove[char][3] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
               if (this._host.listReturnFoc == 6 && this._host.charBackMove[char][7] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
               if (this._host.listReturnFoc == 7 && this._host.charBackMove[char][4] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
            }
            if (this._host.listReturnPage == 156)
            {
               if (this._host.charMove[char][15 + this._host.listReturnFoc] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
            }
            if (this._host.listReturnPage == 157 && this._host.listReturnFoc <= 3)
            {
               if (this._host.charGroundMove[char][1][this._host.listReturnFoc] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
            }
            if (this._host.listReturnPage == 157 && this._host.listReturnFoc >= 4)
            {
               if (this._host.charGroundMove[char][2][this._host.listReturnFoc - 3] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
            }
            if (this._host.listReturnPage == 160)
            {
               if (this._host.charRelationship[char][this._host.listReturnFoc - 1] == this._host.libAlphabet[cyc])
               {
                  this._host.foc = cyc;
               }
            }
         }
      }

      public function ApplyListSelection(char:int):void
      {
         if (this._host.listReturnPage == 151)
         {
            this._host.charAttack[char][this._host.listReturnFoc] = this._host.libAlphabet[this._host.foc];
         }
         if (this._host.listReturnPage == 152)
         {
            this._host.charCrush[char][this._host.listReturnFoc + 1] = this._host.libAlphabet[this._host.foc];
         }
         if (this._host.listReturnPage == 153)
         {
            this._host.charMove[char][this._host.listReturnFoc] = this._host.libAlphabet[this._host.foc];
         }
         if (this._host.listReturnPage == 154)
         {
            if (this._host.listReturnFoc <= 4)
            {
               this._host.charMove[char][8 + this._host.listReturnFoc] = this._host.libAlphabet[this._host.foc];
            }
            if (this._host.listReturnFoc == 5)
            {
               this._host.charMove[char][14] = this._host.libAlphabet[this._host.foc];
            }
            if (this._host.listReturnFoc == 6)
            {
               this._host.charMove[char][13] = this._host.libAlphabet[this._host.foc];
            }
            if (this._host.listReturnFoc == 7)
            {
               this._host.charMove[char][15] = this._host.libAlphabet[this._host.foc];
            }
         }
         if (this._host.listReturnPage == 155)
         {
            if (this._host.listReturnFoc == 1)
            {
               this._host.charBackMove[char][1] = this._host.libAlphabet[this._host.foc];
            }
            if (this._host.listReturnFoc == 2)
            {
               this._host.charBackMove[char][5] = this._host.libAlphabet[this._host.foc];
            }
            if (this._host.listReturnFoc == 3)
            {
               this._host.charBackMove[char][2] = this._host.libAlphabet[this._host.foc];
            }
            if (this._host.listReturnFoc == 4)
            {
               this._host.charBackMove[char][6] = this._host.libAlphabet[this._host.foc];
            }
            if (this._host.listReturnFoc == 5)
            {
               this._host.charBackMove[char][3] = this._host.libAlphabet[this._host.foc];
            }
            if (this._host.listReturnFoc == 6)
            {
               this._host.charBackMove[char][7] = this._host.libAlphabet[this._host.foc];
            }
            if (this._host.listReturnFoc == 7)
            {
               this._host.charBackMove[char][4] = this._host.libAlphabet[this._host.foc];
            }
         }
         if (this._host.listReturnPage == 156)
         {
            this._host.charMove[char][15 + this._host.listReturnFoc] = this._host.libAlphabet[this._host.foc];
         }
         if (this._host.listReturnPage == 157)
         {
            if (this._host.listReturnFoc <= 3)
            {
               this._host.charGroundMove[char][1][this._host.listReturnFoc] = this._host.libAlphabet[this._host.foc];
            }
            if (this._host.listReturnFoc >= 4)
            {
               this._host.charGroundMove[char][2][this._host.listReturnFoc - 3] = this._host.libAlphabet[this._host.foc];
            }
         }
         if (this._host.listReturnPage == 160)
         {
            this._host.charRelationship[char][this._host.listReturnFoc - 1] = this._host.libAlphabet[this._host.foc];
         }
      }

      public function LoadProfile(char:int, displayX:int, displayY:int, includeFed:int, includePortrait:int, includeContract:int):void
      {
         if (includeFed == 2)
         {
            if (this._host.optTV > 0)
            {
               this._host.gProfile = new FedProfileTV();
            }
            else
            {
               this._host.gProfile = new FedProfile();
            }
         }
         else
         {
            this._host.gProfile = new ProfileClip();
         }
         this._host.addChild(this._host.gProfile);
         this._host.gProfile.scaleX = this._host.resX;
         this._host.gProfile.scaleY = this._host.resY;
         this._host.gProfile.x = (displayX - 40) * this._host.resX;
         this._host.gProfile.y = (displayY + 0) * this._host.resY;
         if (includeContract > 0)
         {
            this._host.gContract = new ContractIcon();
            this._host.addChild(this._host.gContract);
            this._host.gContract.scaleX = 0.5;
            this._host.gContract.scaleY = 0.6;
            this._host.gContract.x = (displayX + 100) * this._host.resX;
            this._host.gContract.y = (displayY + 30) * this._host.resY;
            if (this._host.optTV > 0)
            {
               this._host.gContract.x -= 5;
            }
         }
         if (includeFed != 0)
         {
            this._host.gFed[0] = new FedClip();
            this._host.addChild(this._host.gFed[0]);
            if (this._host.charFed[char] > 0)
            {
               this._host.gFed[0].gotoAndStop(this._host.charFed[char]);
            }
            else
            {
               this._host.gFed[0].gotoAndStop(this._host.no_feds + 1);
            }
            if (includeFed == -1)
            {
               this._host.gFed[0].scaleX = 0.15 * this._host.resX;
               this._host.gFed[0].scaleY = 0.15 * this._host.resY;
               this._host.gFed[0].x = (displayX + 130) * this._host.resX;
               this._host.gFed[0].y = (displayY + 15) * this._host.resY;
               if (this._host.optTV > 0)
               {
                  this._host.gFed[0].x -= 5;
               }
            }
            else
            {
               this._host.gFed[0].scaleX = 0.25 * this._host.resX;
               this._host.gFed[0].scaleY = 0.25 * this._host.resY;
               this._host.gFed[0].x = (displayX - 250) * this._host.resX;
               this._host.gFed[0].y = (displayY + 10) * this._host.resY;
            }
         }
         if (includePortrait > 0)
         {
            this._host.no_portraits = 1;
            this._host.pChar[1] = char;
            this._host.pChar[2] = this._host.pChar[1];
            if (this._host.screen == 21)
            {
               this._host.no_portraits = 2;
            }
            for (this._host.cyc = 0; this._host.cyc <= this._host.no_builds; this._host.pMould[this._host.cyc] = 0, ++this._host.cyc)
            {
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_portraits; this._host.LoadPlayer(this._host.cyc), ++this._host.cyc)
            {
            }
         }
         if (includeFed == 2)
         {
            this._host.UpdateFedProfile(this._host.charFed[char]);
         }
         else
         {
            this._host.UpdateProfile(char);
         }
      }

      public function UpdateProfile(char:int):void
      {
         var statClip:MovieClip = null;
         var cyc:int = 0;
         if (char > 0)
         {
            if (this._host.screen != 11 && this._host.gFed[0] != null)
            {
               if (this._host.charFed[char] > 0)
               {
                  this._host.gFed[0].gotoAndStop(this._host.charFed[char]);
               }
               else
               {
                  this._host.gFed[0].gotoAndStop(this._host.no_feds + 1);
               }
            }
            this._host.gProfile.Name.text = this._host.charName[char];
            this._host.gProfile.NameOutline.text = this._host.charName[char];
            if (this._host.charHeel[char] > 0)
            {
               this._host.gProfile.Name.textColor = 10281707;
            }
            else
            {
               this._host.gProfile.Name.textColor = 10281707;
            }
            if (this._host.gamMode > 0)
            {
               this._host.gProfile.HealthMeter.scaleX = this._host.charHealth[char] / 100;
            }
            else
            {
               this._host.gProfile.HealthMeter.scaleX = 1;
            }
            this._host.gProfile.HealthMeter.gotoAndStop(1);
            this._host.gProfile.Allegiance.gotoAndStop(1 + this._host.charHeel[char]);
            for (cyc = 1; cyc <= 8; cyc++)
            {
               if (cyc == 1)
               {
                  statClip = this._host.gProfile.Stat01;
               }
               if (cyc == 2)
               {
                  statClip = this._host.gProfile.Stat02;
               }
               if (cyc == 3)
               {
                  statClip = this._host.gProfile.Stat03;
               }
               if (cyc == 4)
               {
                  statClip = this._host.gProfile.Stat04;
               }
               if (cyc == 5)
               {
                  statClip = this._host.gProfile.Stat05;
               }
               if (cyc == 6)
               {
                  statClip = this._host.gProfile.Stat06;
               }
               if (cyc == 7)
               {
                  statClip = this._host.gProfile.Stat07;
               }
               if (cyc == 8)
               {
                  statClip = this._host.gProfile.Stat08;
               }
               statClip.Name.text = this._host.textStat[cyc] + ":";
               statClip.NameOutline.text = this._host.textStat[cyc] + ":";
               if (this._host.charHeel[char] > 0)
               {
                  statClip.Name.textColor = 10281707;
               }
               else
               {
                  statClip.Name.textColor = 10281707;
               }
               statClip.Meter.scaleX = this._host.charStat[char][cyc] / 100;
               statClip.Stat.text = this._host.charStat[char][cyc] + "%";
               statClip.Stat.textColor = 16777215;
               if (this._host.charStat[char][cyc] > this._host.charOldStat[char][cyc])
               {
                  statClip.Stat.textColor = 60928;
               }
               if (this._host.charStat[char][cyc] < this._host.charOldStat[char][cyc])
               {
                  statClip.Stat.textColor = 16711680;
               }
               statClip.StatOutline.text = this._host.charStat[char][cyc] + "%";
               statClip.Meter.gotoAndStop(1);
               if (this._host.gamMode == 2 && this._host.charFed[char] == this._host.charFed[this._host.gamChar])
               {
                  if (this._host.charTraining[char] == cyc)
                  {
                     statClip.Name.textColor = 56831;
                     statClip.Meter.gotoAndStop(2);
                  }
               }
               if (this._host.screen == 21 || this._host.screen == 26)
               {
                  statClip.Stat.scaleX = 1;
                  statClip.Stat.scaleY = 1;
                  if (this._host.eStatChange[cyc] > 0)
                  {
                     statClip.Stat.scaleX = 1.25;
                     statClip.Stat.scaleY = 1.25;
                  }
                  statClip.StatOutline.scaleX = statClip.Stat.scaleX;
                  statClip.StatOutline.scaleY = statClip.Stat.scaleY;
                  statClip.Stat.y = -(statClip.Stat.height / 2);
                  statClip.StatOutline.y = -(statClip.StatOutline.height / 2);
               }
            }
            if (this._host.gContract != null)
            {
               this._host.gContract.Salary.text = "$" + this._host.DisplayFigure(this._host.charSalary[char]);
               this._host.gContract.Contract.text = this._host.charContract[char] + " weeks";
               if (this._host.charContract[char] <= 0)
               {
                  this._host.gContract.Contract.text = "Unsigned";
               }
               if (this._host.charClause[char][1] > 0)
               {
                  this._host.gContract.Creative.textColor = 43520;
               }
               else
               {
                  this._host.gContract.Creative.textColor = 14483456;
               }
               if (this._host.charClause[char][2] > 0)
               {
                  this._host.gContract.Perform.textColor = 43520;
               }
               else
               {
                  this._host.gContract.Perform.textColor = 14483456;
               }
               if (this._host.charClause[char][3] > 0)
               {
                  this._host.gContract.Health.textColor = 43520;
               }
               else
               {
                  this._host.gContract.Health.textColor = 14483456;
               }
            }
         }
      }

      public function UpdateProfilePortrait(cyc:int, newChar:int):void
      {
         if (this._host.screenLoaded > 100 && this._host.pModel[cyc] != null)
         {
            trace("Updating profile portrait " + cyc + " (" + newChar + ")");
            this._host.char = newChar;
            this._host.pChar[cyc] = this._host.char;
            this._host.pCostume[cyc] = this._host.charRole[this._host.char];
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
            if (cyc == 2 && this._host.char == this._host.charRelationship[this._host.pChar[1]][1])
            {
               this._host.pCostume[cyc] = 2;
            }
            if (cyc == 2 && this._host.char == this._host.charRelationship[this._host.pChar[1]][2])
            {
               this._host.pCostume[cyc] = 1;
            }
            if (this._host.screen == 21)
            {
               this._host.pCostume[cyc] = this._host.eCostume[this._host.foc][cyc];
            }
            this._host.coz = this._host.pCostume[cyc];
            for (this._host.limb = 1; this._host.limb <= this._host.no_limbs; this._host.UpdateLimb(cyc, this._host.char, this._host.coz, this._host.limb), ++this._host.limb)
            {
            }
            if (this._host.screen != 21)
            {
               this._host.pScale[cyc] = this._host.charHeight[this._host.char] / 100;
               this._host.scaler = 0.09 * this._host.pScale[cyc];
               this._host.pModel[cyc].setScale(this._host.scaler, this._host.scaler, this._host.scaler);
            }
            this._host.pHealth[cyc] = this._host.optLength * 5000;
            if (this._host.gamMode > 0)
            {
               this._host.pHealth[cyc] = this._host.PercentOf(this._host.pHealth[cyc], this._host.charHealth[this._host.char]);
            }
            if (this._host.gamMode > 0)
            {
               this._host.pInjured[cyc] = this._host.charInjured[this._host.char];
            }
            else
            {
               this._host.pInjured[cyc] = 0;
            }
         }
      }

      public function DisplayContractVariable(id:int, clip:TextField, offsetY:Number):void
      {
         clip.scaleX = 1;
         clip.scaleY = 1;
         if (this._host.foc == id && this._host.negChangeTim < 0)
         {
            clip.scaleX = 0.9;
            clip.scaleY = 0.9;
         }
         if (this._host.foc == id && this._host.negChangeTim > 0)
         {
            clip.scaleX = 1.1;
            clip.scaleY = 1.1;
         }
         clip.y = offsetY - clip.height / 2;
         if (this._host.optGamepad > 0)
         {
            if (this._host.foc == id)
            {
               clip.textColor = 0;
            }
            else
            {
               clip.textColor = 10066329;
            }
         }
      }

      public function LoaderScreen(event:Event):*
      {
         var loadSpeed:int = 0;
         var loaded:int = 0;
         var buildProgress:int = 0;
         if (this._host.gotim == 1)
         {
            this._host.stage.scaleMode = StageScaleMode.EXACT_FIT;
            this._host.gBackground.visible = true;
            this._host.gLoader.visible = true;
            if (this._host.optGamepad <= 0)
            {
               this._host.gRingLoader.visible = true;
            }
            if (this._host.optDevice == 5)
            {
               this._host.gRingLoader.Text01.visible = false;
               this._host.gRingLoader.Text02.visible = false;
               this._host.gRingLoader.Outline02.visible = false;
            }
            if (this._host.optDevice != 5)
            {
               this._host.gSkip.alpha = 0.5;
            }
         }
         loadSpeed = 3;
         if (this._host.optDevice == 1)
         {
            loadSpeed = 2;
         }
         loaded = this._host.GetPercent(this._host.loaderInfo.bytesLoaded, this._host.loaderInfo.bytesTotal);
         this._host.gotim += 1;
         if (loaded > this._host.gotim * loadSpeed)
         {
            loaded = this._host.gotim * loadSpeed;
         }
         if (this._host.optEmbed == 0 && loaded > this._host.screenLoaded)
         {
            loaded = this._host.screenLoaded;
         }
         this._host.gLoader.Meter.scaleX = loaded / 100 * this._host.resX;
         buildProgress = loaded / 8;
         if (buildProgress < 1)
         {
            buildProgress = 1;
         }
         if (buildProgress > 11)
         {
            buildProgress = 11;
         }
         this._host.gRingLoader.gotoAndStop(buildProgress);
         if (this._host.gotim >= 2 && this._host.optGamepad > 0 && this._host.gControlDiagram == null)
         {
            this._host.LoadControlDiagram(1);
         }
         if (this._host.gControlDiagram != null)
         {
            this._host.setChildIndex(this._host.gLoader, this._host.numChildren - 1);
            this._host.gRingLoader.visible = false;
         }
         if (this._host.gotim > 5)
         {
            if (this._host.cClick > 0 && this._host.ReachedCord(this._host.mouseX, this._host.mouseY, this._host.gSkip.x, this._host.gSkip.y, 30) || this._host.cExit > 0 || this._host.cAccess > 0)
            {
               this._host.sProceed.play();
               loaded = 100;
               this._host.gotim = 100;
               this._host.gSkip.alpha = 0;
            }
         }
         if (this._host.gotim > 100 / loadSpeed && (loaded >= 99 || this._host.gotim > 100))
         {
            this._host.removeChild(this._host.gBackground);
            this._host.removeChild(this._host.gLoader);
            this._host.removeChild(this._host.gRingLoader);
            this._host.removeChild(this._host.gSkip);
            if (this._host.gControlDiagram != null)
            {
               this._host.removeChild(this._host.gControlDiagram);
               this._host.gControlDiagram = null;
            }
            if (loaded < 100)
            {
               trace("Proceeding prematurely at " + loaded + "%");
            }
            this._host.fed = this._host.Rnd(1, this._host.no_feds);
            this._host.GenerateArena(this._host.fed);
            this._host.GenerateExhibition(this._host.fed);
            this._host.screen = 1;
            this._host.adRequest = 0;
            this._host.PlayTheme(1, 0, this._host.optMusicVol / 100);
            trace("optDevice=" + this._host.optDevice + " onlineData[3]=" + this._host.onlineData[3] + " Offered=" + this._host.gamCrossoverOffered + " Paid=" + (this._host.gamPaid[1] + this._host.gamPaid[2]) + " gamBootCount=" + this._host.gamBootCount);
            if (this._host.Rnd(0, 10) == 0 && this._host.gamPaid[1] + this._host.gamPaid[2] == 0)
            {
               this._host.gamCrossoverOffered = 0;
            }
            if (this._host.optDevice >= 2 && this._host.optDevice <= 3)
            {
               if (this._host.gamBootCount > 1 || this._host.onlineData[3] == 1)
               {
                  if (this._host.gamPaid[1] + this._host.gamPaid[2] == 0 || this._host.onlineData[3] == 1 || this._host.Rnd(0, 10) == 0)
                  {
                     if (this._host.onlineData[3] > 0 && this._host.gamCrossoverOffered != this._host.onlineData[3])
                     {
                        this._host.screen = 6;
                     }
                  }
               }
            }
            this._host.removeEventListener(Event.ENTER_FRAME, this._host.LoaderScreen);
            this._host._router.go("Redirect");
         }
      }

      public function TitleScreen(event:Event):void
      {
         if (this._host.screenPaused == 0)
         {
            if (this._host.ps5Menu != null)
            {
               if (this._host.gLoader != null)
               {
                  this._host.gLoader.Meter.scaleX = this._host.screenLoaded / 100 * this._host.resX;
                  if (this._host.screenLoaded >= 100)
                  {
                     this._host.removeChild(this._host.gLoader);
                     this._host.gLoader = null;
                  }
               }
               this._host.ps5Menu.tick();
               if (this._host.screen != 1)
               {
                  this._host.ps5Menu.destroy();
                  this._host.ps5Menu = null;
                  if (this._host.gLoader != null)
                  {
                     this._host.removeChild(this._host.gLoader);
                     this._host.gLoader = null;
                  }
                  this._host.removeEventListener(Event.ENTER_FRAME, this._host.TitleScreen);
                  this._host._router.go("Redirect");
               }
               return;
            }
            if (this._host.gLoader != null)
            {
               this._host.gLoader.Meter.scaleX = this._host.screenLoaded / 100 * this._host.resX;
               if (this._host.screenLoaded >= 100)
               {
                  this._host.removeChild(this._host.gLoader);
                  this._host.gLoader = null;
               }
            }
            this._host.ResetText();
            if (this._host.optGamepad > 0)
            {
               this._host.NavigateMenu();
            }
            if (this._host.screenPage != 1 && this._host.screenPage != 11 || this._host.optDevice == 0 || this._host.optDevice == 2 || this._host.optDevice == 4)
            {
               if (this._host.menuArrow[0].alpha < 0.75)
               {
                  this._host.menuArrow[0].alpha += 0.1;
               }
               if ((this._host.cClick > 0 || this._host.cExit > 0) && (this._host.gotim > 10 || this._host.screenPage == 5) && this._host.keytim <= 0)
               {
                  if (this._host.ReachedCord(this._host.mouseX, this._host.mouseY, this._host.menuArrow[0].x, this._host.menuArrow[0].y, 40 * this._host.resX) || this._host.cExit > 0)
                  {
                     this._host.sBack.play();
                     this._host.gotim = 0;
                     this._host.keytim = 10;
                     this._host.menuArrow[0].alpha = 0.05;
                     if (this._host.screenPage == 1 || this._host.screenPage == 11)
                     {
                        NativeApplication.nativeApplication.exit(0);
                     }
                     if (this._host.screenPage == 2)
                     {
                        this._host.screenPage = 1;
                        this._host.ChangeMenu();
                     }
                     if (this._host.screenPage == 3)
                     {
                        this._host.screenPage = 2;
                        this._host.ChangeMenu();
                     }
                     if (this._host.screenPage == 12)
                     {
                        this._host.screenPage = 11;
                        this._host.ChangeMenu();
                     }
                     if (this._host.screenPage == 13)
                     {
                        this._host.screenPage = 12;
                        this._host.ChangeMenu();
                     }
                     if (this._host.screenPage == 14)
                     {
                        this._host.screenPage = 13;
                        this._host.ChangeMenu();
                     }
                     if (this._host.screenPage == 15)
                     {
                        this._host.screenPage = 11;
                        this._host.ChangeMenu();
                     }
                     if (this._host.screenPage == 16)
                     {
                        this._host.screenPage = 15;
                        this._host.ChangeMenu();
                     }
                     if (this._host.screenPage == 17)
                     {
                        this._host.screenPage = 11;
                        this._host.ChangeMenu();
                     }
                     this._host.foc = 1;
                  }
               }
            }
            else
            {
               this._host.menuArrow[0].alpha = 0;
            }
            if (this._host.gPurchase[0] != null)
            {
               if (this._host.gamPaid[0] != this._host.gamPaid[1] + this._host.gamPaid[2])
               {
                  this._host.UpdatePurchaseDisplay();
               }
               if (this._host.cClick > 0 && this._host.gotim > 10 && this._host.keytim <= 0)
               {
                  if (this._host.ReachedCord(this._host.mouseX, this._host.mouseY, this._host.gPurchase[0].x, this._host.gPurchase[0].y, this._host.gPurchase[0].width))
                  {
                     if (this._host.gamPaid[1] == 0 || this._host.gamPaid[2] == 0)
                     {
                        this._host.sProceed.play();
                        this._host.screen = 5;
                     }
                  }
               }
            }
            if (this._host.screenPage == 1)
            {
               if (this._host.menuClicked[1] != 0 && this._host.keytim <= 0)
               {
                  this._host.sBrowse.play();
                  this._host.gotim = 0;
                  this._host.keytim = 10;
                  this._host.screenPage = 2;
                  this._host.ChangeMenu();
               }
               if (this._host.menuClicked[2] != 0 && this._host.keytim <= 0)
               {
                  this._host.sProceed.play();
                  this._host.screen = 2;
               }
               if (this._host.menuClicked[3] != 0 && this._host.keytim <= 0)
               {
                  this._host.VisitStore();
                  this._host.sProceed.play();
                  this._host.keytim = 10;
               }
               if (this._host.keyF > 0)
               {
                  this._host.screen = -1;
               }
            }
            if (this._host.screenPage == 2)
            {
               if (this._host.menuClicked[1] != 0 && this._host.keytim <= 0)
               {
                  this._host.sProceed.play();
                  this._host.editChar = 100;
                  this._host.screen = 60;
                  this._host.screenAgenda = 3;
                  this._host.gamMode = 0;
               }
               if (this._host.menuClicked[2] != 0 && this._host.keytim <= 0)
               {
                  this._host.sProceed.play();
                  this._host.screen = 13;
                  this._host.gamCard = -1;
                  this._host.gamMode = 0;
                  this._host.screenAgenda = 0;
               }
               if (this._host.menuClicked[3] != 0 && this._host.keytim <= 0)
               {
                  this._host.sProceed.play();
                  this._host.screen = 12;
                  this._host.gamMode = 0;
                  this._host.screenAgenda = 0;
               }
            }
            if (this._host.screenPage == 11)
            {
               if (this._host.menuClicked[1] != 0 && this._host.keytim <= 0)
               {
                  this._host.sBrowse.play();
                  this._host.screenPage = 12;
                  this._host.ChangeMenu();
                  this._host.foc = 1;
                  this._host.gotim = 0;
                  this._host.keytim = 10;
               }
               if (this._host.menuClicked[2] != 0 && this._host.keytim <= 0)
               {
                  this._host.sBrowse.play();
                  this._host.screenPage = 15;
                  this._host.ChangeMenu();
                  this._host.foc = 1;
                  this._host.gotim = 0;
                  this._host.keytim = 10;
               }
               if (this._host.menuClicked[3] != 0 && this._host.no_boxes >= 5 && this._host.keytim <= 0)
               {
                  if (this._host.optDevice == 5)
                  {
                     this._host.sBrowse.play();
                     this._host.screenPage = 17;
                     this._host.ChangeMenu();
                     this._host.foc = 1;
                     this._host.gotim = 0;
                     this._host.keytim = 10;
                  }
                  else
                  {
                     this._host.sProceed.play();
                     this._host.screen = 5;
                  }
               }
               if (this._host.menuClicked[this._host.no_boxes - 1] != 0 && this._host.keytim <= 0)
               {
                  this._host.sProceed.play();
                  this._host.screen = 2;
               }
               if (this._host.menuClicked[this._host.no_boxes] != 0 && this._host.keytim <= 0)
               {
                  this._host.sProceed.play();
                  this._host.keytim = 10;
                  this._host.url = "https://wr3darenagarage.blogspot.com/";
                  navigateToURL(new URLRequest(this._host.url), "_blank");
               }
               if (this._host.keyF > 0)
               {
                  this._host.screen = -1;
               }
            }
            if (this._host.screenPage == 12)
            {
               this._host.menuActive[3] = this._host.gamPaid[2];
               if (this._host.optDevice == 5)
               {
                  this._host.menuActive[4] = this._host.gamPaid[1];
                  this._host.menuActive[5] = this._host.gamPaid[1];
               }
               if (this._host.menuClicked[1] != 0 && this._host.keytim <= 0)
               {
                  this._host.sProceed.play();
                  this._host.screen = 13;
                  this._host.gamCard = -1;
                  this._host.gamMode = 0;
                  this._host.screenAgenda = 0;
               }
               if (this._host.menuClicked[2] != 0 && this._host.keytim <= 0)
               {
                  this._host.sProceed.play();
                  this._host.screen = 12;
                  this._host.gamMode = 0;
                  this._host.screenAgenda = 0;
               }
               if (this._host.menuClicked[3] != 0 && this._host.gotim > 5 && this._host.keytim <= 0)
               {
                  if (this._host.menuActive[3] > 0)
                  {
                     this._host.sProceed.play();
                     this._host.gamMode = 0;
                     this._host.gamCard = 0;
                     this._host.gamTutorial = 0;
                     this._host.screen = 14;
                     this._host.screenAgenda = 2;
                  }
                  else if (this._host.keytim == 0)
                  {
                     this._host.sBlock.play();
                     this._host.keytim = 10;
                  }
               }
               this._host.count = 1;
               while (this._host.count <= 2)
               {
                  if (this._host.menuClicked[3 + this._host.count] != 0 && this._host.gotim > 5 && this._host.keytim <= 0)
                  {
                     if (this._host.menuActive[3 + this._host.count] > 0)
                     {
                        this._host.gamMode = this._host.count;
                        this._host.gamCard = 0;
                        this._host.gamMeetings = 4;
                        if (this._host.gamMode == 1)
                        {
                           this._host.gamChar = this._host.gamWrestler;
                        }
                        if (this._host.gamMode == 2)
                        {
                           this._host.gamChar = this._host.gamBooker;
                        }
                        this._host.LoadProgress();
                        if (this._host.gamChar > 0)
                        {
                           this._host.sBrowse.play();
                           this._host.screenPage = 13;
                           this._host.ChangeMenu();
                           this._host.foc = 1;
                           this._host.gotim = 0;
                           this._host.keytim = 10;
                        }
                        else
                        {
                           this._host.sProceed.play();
                           this._host.screen = 10;
                           this._host.screenAgenda = 3;
                        }
                     }
                     else if (this._host.keytim == 0)
                     {
                        this._host.sBlock.play();
                        this._host.keytim = 10;
                     }
                  }
                  ++this._host.count;
               }
            }
            if (this._host.screenPage == 13)
            {
               if (this._host.gotim > 5 && this._host.keytim <= 0)
               {
                  if (this._host.menuClicked[1] != 0)
                  {
                     this._host.sProceed.play();
                     this._host.screen = 20;
                  }
                  if (this._host.menuClicked[2] != 0)
                  {
                     this._host.sBrowse.play();
                     this._host.screenPage = 14;
                     this._host.ChangeMenu();
                     this._host.foc = 1;
                     this._host.gotim = 0;
                     this._host.keytim = 10;
                  }
               }
            }
            if (this._host.screenPage == 14)
            {
               this._host.DisplayText(2, "Are you sure?", 300 * this._host.resX, 60 * this._host.resY, 1, this._host.fontComic, 30, 1, 16777215, 0, 100);
               if (this._host.menuClicked[1] != 0 && this._host.gotim > 5 && this._host.keytim <= 0)
               {
                  this._host.sTrash.play();
                  this._host.screen = 10;
                  this._host.screenAgenda = 3;
               }
            }
            if (this._host.screenPage == 15)
            {
               this._host.menuActive[1] = this._host.gamPaid[2];
               this._host.menuActive[3] = this._host.gamPaid[2];
               this._host.menuActive[4] = this._host.gamPaid[2];
               if (this._host.optRestore != 1)
               {
                  this._host.menuActive[3] = 0;
                  this._host.menuActive[4] = 0;
               }
               if (this._host.gotim > 5 && this._host.keytim <= 0)
               {
                  if (this._host.menuClicked[1] != 0 && this._host.menuActive[1] > 0)
                  {
                     this._host.sProceed.play();
                     this._host.screen = 10;
                     this._host.screenAgenda = 1;
                     this._host.gamMode = 0;
                  }
                  if (this._host.menuClicked[2] != 0 && this._host.menuActive[2] > 0)
                  {
                     this._host.sBrowse.play();
                     this._host.screenAgenda = -1;
                     this._host.screenPage = 16;
                     this._host.ChangeMenu();
                     this._host.foc = 1;
                     this._host.gotim = 0;
                     this._host.keytim = 10;
                  }
                  if (this._host.menuClicked[3] != 0 && this._host.menuActive[3] > 0)
                  {
                     this._host.sBrowse.play();
                     this._host.screenAgenda = -4;
                     this._host.screenPage = 16;
                     this._host.ChangeMenu();
                     this._host.foc = 1;
                     this._host.gotim = 0;
                     this._host.keytim = 10;
                  }
                  if (this._host.menuClicked[4] != 0 && this._host.menuActive[4] > 0)
                  {
                     this._host.sBrowse.play();
                     this._host.screenAgenda = -3;
                     this._host.screenPage = 16;
                     this._host.ChangeMenu();
                     this._host.foc = 1;
                     this._host.gotim = 0;
                     this._host.keytim = 10;
                  }
                  if (this._host.menuClicked[5] != 0)
                  {
                     this._host.sBrowse.play();
                     this._host.screenAgenda = -2;
                     this._host.screenPage = 16;
                     this._host.ChangeMenu();
                     this._host.foc = 1;
                     this._host.gotim = 0;
                     this._host.keytim = 10;
                  }
                  this._host.count = 1;
                  while (this._host.count <= this._host.no_boxes)
                  {
                     if (this._host.menuClicked[this._host.count] != 0 && this._host.menuActive[this._host.count] == 0 && this._host.keytim <= 0)
                     {
                        this._host.sBlock.play();
                        this._host.keytim = 10;
                     }
                     ++this._host.count;
                  }
               }
            }
            if (this._host.screenPage == 16)
            {
               if (this._host.menuClicked[1] != 0 && this._host.gotim > 5 && this._host.keytim <= 0)
               {
                  this._host.sTrash.play();
                  this._host.gotim = -1;
                  this._host.linkFoc = 0;
                  if (this._host.screenAgenda == -3)
                  {
                     this._host.loadedDeviceChars = 0;
                     this._host.loadedDeviceRosters = 0;
                  }
                  if (this._host.screenAgenda == -4)
                  {
                     this._host.SaveDeviceChars(0);
                     this._host.SaveDeviceRosters();
                  }
                  else
                  {
                     this._host.LoadDefaultChars();
                  }
               }
               this._host.stringer = "Lose all changes?";
               if (this._host.screenAgenda == -4)
               {
                  this._host.stringer = "Replace existing backup?";
               }
               if (this._host.gotim < 0)
               {
                  this._host.stringer = "Restoring Rosters...";
                  if (this._host.screenAgenda == -1)
                  {
                     this._host.stringer = "Generating Rosters...";
                  }
                  if (this._host.screenAgenda == -4)
                  {
                     this._host.stringer = "Backing Up Rosters...";
                  }
               }
               this._host.DisplayText(2, this._host.stringer, 300 * this._host.resX, 60 * this._host.resY, 1, this._host.fontComic, 30, 1, 16777215, 0, 100);
               if (this._host.gotim < 0)
               {
                  if (this._host.loadedDefaultChars > 0 && this._host.loadedDefaultRosters > 0)
                  {
                     if (this._host.loadedDeviceChars > 0 && this._host.loadedDeviceRosters > 0 || this._host.screenAgenda != 3 || this._host.optRestore != 1)
                     {
                        if (this._host.screenAgenda == -1)
                        {
                           this._host.GenerateRosters();
                        }
                        if (this._host.screenAgenda == -4)
                        {
                           this._host.screenAgenda = 1;
                        }
                        if (this._host.optRestore > 0)
                        {
                           this._host.SaveDeviceChars(0);
                           this._host.SaveDeviceRosters();
                        }
                        if (this._host.gamPaid[2] > 0)
                        {
                           this._host.screen = 10;
                           this._host.screenAgenda = 1;
                           this._host.gamMode = 0;
                        }
                        else
                        {
                           this._host.screenPage = 15;
                           this._host.ChangeMenu();
                           this._host.foc = 1;
                           this._host.gotim = 0;
                        }
                     }
                  }
               }
            }
            if (this._host.screenPage == 17)
            {
               if (this._host.optPurchases < 1)
               {
                  this._host.menuActive[1] = 0;
                  this._host.menuActive[2] = 0;
               }
               if (this._host.menuClicked[1] != 0 && this._host.menuActive[1] > 0 && this._host.gotim > 10)
               {
                  this._host.sProceed.play();
                  this._host.foc = 0;
                  this._host.gotim = -1;
                  this._host.BuyProduct(this._host.productUpgrade);
               }
               if (this._host.menuClicked[2] != 0 && this._host.menuActive[2] > 0 && this._host.gotim > 10)
               {
                  this._host.sProceed.play();
                  this._host.foc = 0;
                  this._host.gotim = -1;
                  this._host.RestorePurchases();
               }
               this._host.lineA = "Unlock all game modes";
               this._host.lineB = "for $9.99?";
               if (this._host.gamPaid[1] + this._host.gamPaid[2] > 0 && this._host.gotim >= 0)
               {
                  this._host.gotim = -1;
                  this._host.foc = 0;
               }
               if (this._host.gotim < 0 && this._host.foc == 0)
               {
                  this._host.menuActive[1] = -1;
                  this._host.menuBox[1].visible = false;
                  this._host.menuActive[2] = -1;
                  this._host.menuBox[2].visible = false;
                  this._host.lineA = "Please wait while your";
                  this._host.lineB = "request is processed...";
                  if (this._host.gotim < -100 || this._host.gamPaid[1] + this._host.gamPaid[2] > 0)
                  {
                     if (this._host.gamPaid[1] + this._host.gamPaid[2] > 0)
                     {
                        this._host.screenPage = 12;
                     }
                     else
                     {
                        this._host.screenPage = 11;
                     }
                     this._host.ChangeMenu();
                     this._host.foc = 1;
                     this._host.gotim = 0;
                     this._host.keytim = 10;
                  }
               }
               this._host.DisplayText(2, this._host.lineA, 300 * this._host.resX, 50 * this._host.resY, 1, this._host.fontComic, 25, 1, 16777215, 0, 100);
               this._host.DisplayText(3, this._host.lineB, 300 * this._host.resX, 85 * this._host.resY, 1, this._host.fontComic, 25, 1, 16777215, 0, 100);
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            this._host.MenuCycle();
            if (this._host.ps5Editor != null)
            {
               this._host.ps5Editor.applyPendingActions();
            }
            this._host.cyc = 1;
            while (this._host.cyc <= 3)
            {
               if (this._host.gotim > (this._host.cyc - 1) * 10 || this._host.screenPage != 1)
               {
                  if (this._host.gLinkLogo[this._host.cyc].alpha < 0.75)
                  {
                     this._host.gLinkLogo[this._host.cyc].alpha += 0.05;
                  }
               }
               ++this._host.cyc;
            }
            if (this._host.gotim > 10 && this._host.cClick > 0)
            {
               this._host.linkFoc = 0;
               if (this._host.mouseX >= 435 * this._host.resX && this._host.mouseX <= 545 * this._host.resX && this._host.mouseY >= 354 * this._host.resY && this._host.mouseY <= 381 * this._host.resY)
               {
                  this._host.linkFoc = 1;
               }
               if (this._host.mouseX >= 460 * this._host.resX && this._host.mouseX <= 565 * this._host.resX && this._host.mouseY >= 335 * this._host.resY && this._host.mouseY <= 355 * this._host.resY)
               {
                  this._host.linkFoc = 2;
               }
               if (this._host.mouseX >= 480 * this._host.resX && this._host.mouseX <= 580 * this._host.resX && this._host.mouseY >= 319 * this._host.resY && this._host.mouseY <= 335 * this._host.resY)
               {
                  this._host.linkFoc = 3;
               }
               if (this._host.linkFoc > 0)
               {
                  this._host.sProceed.play();
                  this._host.gLinkLogo[this._host.linkFoc].alpha = 0;
                  this._host.gotim = -1;
               }
            }
            if (this._host.gotim < -3 && this._host.linkFoc >= 1 && this._host.linkFoc <= 3)
            {
               if (this._host.linkFoc == 1)
               {
                  this._host.url = "http://www.facebook.com/MDickieFans";
               }
               if (this._host.linkFoc == 2)
               {
                  this._host.url = "http://www.twitter.com/MDickieDotcom";
               }
               if (this._host.linkFoc == 3)
               {
                  this._host.url = "http://www.youtube.com/MDickieDotcom";
               }
               navigateToURL(new URLRequest(this._host.url), "_blank");
               this._host.linkFoc = 0;
               this._host.gotim = 0;
            }
            this._host.DisplayText(1, "v" + this._host.gamVersion, 568 * this._host.resX, 267 * this._host.resY, 1, this._host.fontComic, 14, 1, 11184810, 3355443, 75);
            this._host.gameVer = new GameVer();
            var defaultVer:String = String(this._host.gameVer.getVer());
            this._host.DisplayText(1, defaultVer, 510 * this._host.resX, 30 * this._host.resY, 1, this._host.fontComic, 14, 1, 11184810, 3355443, 75);
            if (this._host.gotim < 0)
            {
               --this._host.gotim;
            }
            else
            {
               this._host.gotim += 1;
            }
            if (this._host.screen != 1)
            {
               this._host.removeChild(this._host.gBackground);
               if (this._host.gLoader != null)
               {
                  this._host.removeChild(this._host.gLoader);
               }
               this._host.cyc = 1;
               while (this._host.cyc <= 3)
               {
                  this._host.removeChild(this._host.gLinkLogo[this._host.cyc]);
                  ++this._host.cyc;
               }
               this._host.removeChild(this._host.menuArrow[0]);
               this._host.cyc = 1;
               while (this._host.cyc <= this._host.no_boxes)
               {
                  this._host.removeChild(this._host.menuBox[this._host.cyc]);
                  this._host.menuBox[this._host.cyc] = null;
                  ++this._host.cyc;
               }
               if (this._host.gPurchase[0] != null)
               {
                  this._host.removeChild(this._host.gPurchase[0]);
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.TitleScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function OptionsScreen(event:Event):void
      {
         var no_controls:int = 0;
         if (this._host.screenPaused == 0)
         {
            if (this._host.ps5Options != null)
            {
               this._host.ps5Options.tick();
               if (this._host.screen != 2)
               {
                  this._host.SaveOptions();
                  this._host.ps5Options.destroy();
                  this._host.ps5Options = null;
                  this._host.removeEventListener(Event.ENTER_FRAME, this._host.OptionsScreen);
                  this._host._router.go("Redirect");
               }
               return;
            }
            this._host.ResetText();
            if (this._host.optGamepad > 0)
            {
               this._host.NavigateMenu();
            }
            if (this._host.menuArrow[0].alpha < 0.75)
            {
               this._host.menuArrow[0].alpha += 0.1;
            }
            if ((this._host.cClick > 0 || this._host.cExit > 0) && this._host.gotim > 10 && this._host.keytim <= 0)
            {
               if (this._host.ReachedCord(this._host.mouseX, this._host.mouseY, this._host.menuArrow[0].x, this._host.menuArrow[0].y, 40 * this._host.resX) || this._host.cExit > 0)
               {
                  this._host.ProduceSound(this._host.sBack, 0, 0, 1);
                  this._host.keytim = 10;
                  this._host.menuArrow[0].alpha = 0.05;
                  this._host.screen = 1;
                  this._host.gotim = 0;
               }
            }
            if ((this._host.cClick > 0 || this._host.cAccess > 0) && this._host.gotim > 10 && this._host.keytim <= 0)
            {
               if (this._host.ReachedCord(this._host.mouseX, this._host.mouseY, this._host.gDisplayIcon.x, this._host.gDisplayIcon.y, 40 * this._host.resX) || this._host.cAccess > 0)
               {
                  this._host.sProceed.play();
                  this._host.screen = 3;
               }
            }
            no_controls = 1;
            if (this._host.optGamepad >= 0)
            {
               no_controls = 4;
            }
            if (this._host.optGamepad >= 0 && this._host.cClick == 0)
            {
               this._host.min = 1;
            }
            else
            {
               this._host.min = 0;
            }
            this._host.n = 1;
            this._host.optControl = this._host.BrowseOption(this._host.optControl, this._host.n, 1, 3, this._host.min, no_controls, 1);
            this._host.GamepadLogic();
            this._host.menuVariable[this._host.n] = this._host.textControl[this._host.optControl];
            this._host.n = 2;
            this._host.optTagControl = this._host.BrowseOption(this._host.optTagControl, this._host.n, 1, 5, 0, 1, 1);
            this._host.menuVariable[this._host.n] = this._host.textTagControl[this._host.optTagControl];
            this._host.n = 3;
            this._host.optLevel = this._host.BrowseOption(this._host.optLevel, this._host.n, 1, 3, 0, 6, 0);
            this._host.menuVariable[this._host.n] = this._host.textLevel[this._host.optLevel];
            this._host.n = 4;
            this._host.optLength = this._host.BrowseOption(this._host.optLength, this._host.n, 1, 3, 1, 3, 0);
            this._host.menuVariable[this._host.n] = this._host.textLength[this._host.optLength];
            this._host.n = 5;
            this._host.optFrameRate = this._host.BrowseOption(this._host.optFrameRate, this._host.n, 1, 2, 15, 60, 0);
            this._host.menuVariable[this._host.n] = 100 + (this._host.optFrameRate - 15) * 10 + "%";
            this._host.n = 6;
            this._host.optReferees = this._host.BrowseOption(this._host.optReferees, this._host.n, 1, 3, 0, 1, 1);
            this._host.menuVariable[this._host.n] = this._host.textOnOff[this._host.optReferees];
            this._host.n = 7;
            this._host.optManagers = this._host.BrowseOption(this._host.optManagers, this._host.n, 1, 3, 0, 1, 1);
            this._host.menuVariable[this._host.n] = this._host.textOnOff[this._host.optManagers];
            this._host.n = 8;
            this._host.optIntruders = this._host.BrowseOption(this._host.optIntruders, this._host.n, 1, 3, 0, 1, 1);
            this._host.menuVariable[this._host.n] = this._host.textOnOff[this._host.optIntruders];
            this._host.n = 9;
            this._host.optEntrances = this._host.BrowseOption(this._host.optEntrances, this._host.n, 1, 3, 0, 1, 1);
            this._host.menuVariable[this._host.n] = this._host.textOnOff[this._host.optEntrances];
            this._host.n = 10;
            this._host.optMusicVol = this._host.BrowseOption(this._host.optMusicVol, this._host.n, 10, 2, 0, 100, 0);
            this._host.menuVariable[this._host.n] = this._host.optMusicVol + "%";
            this._host.ChangeMusicVol(this._host.optMusicVol / 100);
            if (this._host.menuClicked[this._host.no_boxes] != 0)
            {
               this._host.sProceed.play();
               this._host.screen = 3;
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            this._host.MenuCycle();
            if (this._host.ps5Editor != null)
            {
               this._host.ps5Editor.applyPendingActions();
            }
            this._host.gotim += 1;
            if (this._host.screen != 2)
            {
               this._host.SaveOptions();
               this._host.removeChild(this._host.gBackground);
               this._host.removeChild(this._host.menuArrow[0]);
               this._host.removeChild(this._host.gDisplayIcon);
               this._host.cyc = 1;
               while (this._host.cyc <= this._host.no_boxes)
               {
                  this._host.removeChild(this._host.menuBox[this._host.cyc]);
                  this._host.menuBox[this._host.cyc] = null;
                  ++this._host.cyc;
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.OptionsScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function DisplayScreen(event:Event):void
      {
         if (this._host.screenPaused == 0)
         {
            if (this._host.ps5Display != null)
            {
               this._host.ps5Display.tick();
               if (this._host.screen != 3)
               {
                  this._host.SaveOptions();
                  this._host.ps5Display.destroy();
                  this._host.ps5Display = null;
                  this._host.removeEventListener(Event.ENTER_FRAME, this._host.DisplayScreen);
                  this._host._router.go("Redirect");
               }
               return;
            }
            this._host.ResetText();
            if (this._host.optGamepad > 0)
            {
               this._host.NavigateMenu();
            }
            if (this._host.menuArrow[0].alpha < 0.75)
            {
               this._host.menuArrow[0].alpha += 0.1;
            }
            if ((this._host.cClick > 0 || this._host.cExit > 0) && this._host.gotim > 10 && this._host.keytim <= 0)
            {
               if (this._host.ReachedCord(this._host.mouseX, this._host.mouseY, this._host.menuArrow[0].x, this._host.menuArrow[0].y, 40 * this._host.resX) || this._host.cExit > 0)
               {
                  this._host.ProduceSound(this._host.sBack, 0, 0, 1);
                  this._host.keytim = 10;
                  this._host.menuArrow[0].alpha = 0.05;
                  this._host.screen = 2;
                  this._host.gotim = 0;
               }
            }
            this._host.n = 1;
            this._host.optCastLimit = this._host.BrowseOption(this._host.optCastLimit, this._host.n, 1, 2, 2, 50, 0);
            this._host.menuVariable[this._host.n] = this._host.optCastLimit + " Characters";
            if (this._host.optDevice == 3 && this._host.optCastLimit > 4)
            {
               this._host.menuVariable[this._host.n] += " (!)";
            }
            this._host.n = 2;
            this._host.optModels = this._host.BrowseOption(this._host.optModels, this._host.n, 1, 5, 0, 1, 1);
            this._host.menuVariable[this._host.n] = this._host.textModelQuality[this._host.optModels];
            if (this._host.optDevice == 3 && this._host.optModels > 0)
            {
               this._host.menuVariable[this._host.n] += " (!)";
            }
            this._host.n = 3;
            this._host.optShadows = this._host.BrowseOption(this._host.optShadows, this._host.n, 1, 5, 0, 2, 1);
            this._host.menuVariable[this._host.n] = this._host.textShadows[this._host.optShadows];
            if (this._host.optDevice >= 2 && this._host.optShadows == 2)
            {
               this._host.menuVariable[this._host.n] += " (!)";
            }
            this._host.n = 4;
            this._host.optItemLimit = this._host.BrowseOption(this._host.optItemLimit, this._host.n, 1, 2, 0, 30, 0);
            this._host.menuVariable[this._host.n] = this._host.optItemLimit + " Items";
            if (this._host.optDevice == 3 && this._host.optItemLimit > 4)
            {
               this._host.menuVariable[this._host.n] += " (!)";
            }
            this._host.n = 5;
            this._host.optRopes = this._host.BrowseOption(this._host.optRopes, this._host.n, 1, 5, 0, 1, 1);
            this._host.menuVariable[this._host.n] = this._host.textRopeQuality[this._host.optRopes];
            if (this._host.optDevice == 3 && this._host.optRopes > 0)
            {
               this._host.menuVariable[this._host.n] += " (!)";
            }
            this._host.n = 6;
            this._host.optCrowd = this._host.BrowseOption(this._host.optCrowd, this._host.n, 1, 5, 1, this._host.no_arenas + 1, 1);
            this._host.menuVariable[this._host.n] = this._host.textCrowdQuality[this._host.optCrowd];
            if (this._host.optDevice == 3 && this._host.optCrowd >= 1)
            {
               this._host.menuVariable[this._host.n] += " (!)";
            }
            this._host.n = 7;
            this._host.optLight = this._host.BrowseOption(this._host.optLight, this._host.n, 1, 5, 0, 1, 1);
            this._host.menuVariable[this._host.n] = this._host.textOnOff[this._host.optLight];
            this._host.n = 8;
            this._host.optMeters = this._host.BrowseOption(this._host.optMeters, this._host.n, 1, 5, 0, 1, 1);
            this._host.menuVariable[this._host.n] = this._host.textOnOff[this._host.optMeters];
            if ((this._host.optDevice <= 1 || this._host.optGamepad > 0) && this._host.no_boxes >= 9)
            {
               this._host.n = this._host.no_boxes;
               this._host.optKeyPrompts = this._host.BrowseOption(this._host.optKeyPrompts, this._host.n, 1, 5, 0, 1, 1);
               this._host.menuVariable[this._host.n] = this._host.textOnOff[this._host.optKeyPrompts];
            }
            if (this._host.optDevice >= 2 && this._host.optGamepad <= 0 && this._host.no_boxes >= 9)
            {
               this._host.n = this._host.no_boxes;
               this._host.optButtonSize = this._host.BrowseOption(this._host.optButtonSize, this._host.n, 1, 5, 0, 1, 1);
               this._host.menuVariable[this._host.n] = this._host.textButtonSize[this._host.optButtonSize];
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            this._host.MenuCycle();
            if (this._host.ps5Editor != null)
            {
               this._host.ps5Editor.applyPendingActions();
            }
            this._host.gotim += 1;
            if (this._host.screen != 3)
            {
               this._host.SaveOptions();
               this._host.removeChild(this._host.gBackground);
               this._host.removeChild(this._host.menuArrow[0]);
               this._host.cyc = 1;
               while (this._host.cyc <= this._host.no_boxes)
               {
                  this._host.removeChild(this._host.menuBox[this._host.cyc]);
                  this._host.menuBox[this._host.cyc] = null;
                  ++this._host.cyc;
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.DisplayScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function PurchaseScreen(event:Event):void
      {
         if (this._host.screenPaused == 0)
         {
            this._host.ResetText();
            if (this._host.optGamepad > 0)
            {
               this._host.NavigateMenu();
            }
            if (this._host.menuArrow[0].alpha < 0.75)
            {
               this._host.menuArrow[0].alpha += 0.1;
            }
            if ((this._host.cClick > 0 || this._host.cExit > 0) && this._host.keytim <= 0)
            {
               if (this._host.ReachedCord(this._host.mouseX, this._host.mouseY, this._host.menuArrow[0].x, this._host.menuArrow[0].y, 40 * this._host.resX) || this._host.cExit > 0)
               {
                  this._host.ProduceSound(this._host.sBack, 0, 0, 1);
                  this._host.gotim = 0;
                  this._host.keytim = 10;
                  this._host.menuArrow[0].alpha = 0.05;
                  this._host.screen = 1;
               }
            }
            for (this._host.cyc = 1; this._host.cyc <= 2; ++this._host.cyc)
            {
               if (this._host.cClick > 0 && this._host.gotim > 10 && this._host.keytim <= 0)
               {
                  if (Math.abs(this._host.cMouseSX - this._host.gPurchase[this._host.cyc].x) < this._host.gPurchase[this._host.cyc].width / 2 && Math.abs(this._host.cMouseSY - this._host.gPurchase[this._host.cyc].y) < this._host.gPurchase[this._host.cyc].height / 2)
                  {
                     if (this._host.gamPaid[this._host.cyc] == 0 && this._host.purchaseTim[this._host.cyc] == 0)
                     {
                        this._host.sSignature.play();
                        this._host.keytim = 10;
                        this._host.purchaseTim[this._host.cyc] = 1;
                        this._host.gPurchase[this._host.cyc].alpha = 0.1;
                        if (this._host.cyc == 1)
                        {
                           this._host.BuyProduct(this._host.productUpgrade);
                        }
                        if (this._host.cyc == 2)
                        {
                           this._host.BuyProduct(this._host.productBackstage);
                        }
                     }
                     else
                     {
                        this._host.sBlock.play();
                        this._host.keytim = 10;
                     }
                  }
               }
               if (this._host.purchaseTim[this._host.cyc] > 0)
               {
                  this._host.purchaseTim[this._host.cyc] += 1;
               }
               if (this._host.purchaseTim[this._host.cyc] > 250)
               {
                  this._host.purchaseTim[this._host.cyc] = 0;
               }
               if (this._host.gamPaid[this._host.cyc] == 0 && this._host.purchaseTim[this._host.cyc] > 0)
               {
                  this._host.gPurchase[this._host.cyc].gotoAndStop(3);
               }
               else
               {
                  this._host.gPurchase[this._host.cyc].gotoAndStop(1 + this._host.gamPaid[this._host.cyc]);
                  if (this._host.gPurchase[this._host.cyc].Price != null)
                  {
                     if (this._host.productPrice < 4)
                     {
                        this._host.gPurchase[this._host.cyc].Price.gotoAndStop(2);
                     }
                     else
                     {
                        this._host.gPurchase[this._host.cyc].Price.gotoAndStop(1);
                     }
                  }
               }
               if (this._host.gPurchase[this._host.cyc].alpha < 1)
               {
                  this._host.gPurchase[this._host.cyc].alpha += 0.05;
               }
            }
            if (this._host.gamPaid[1] + this._host.gamPaid[2] >= 2)
            {
               this._host.menuActive[1] = 0;
            }
            else
            {
               this._host.menuActive[1] = 1;
            }
            if (this._host.menuClicked[1] != 0 && this._host.gotim > 10 && this._host.keytim <= 0)
            {
               if (this._host.menuActive[1] > 0)
               {
                  this._host.sProceed.play();
                  this._host.purchaseTim[1] = 1;
                  this._host.purchaseTim[2] = 1;
                  this._host.RestorePurchases();
               }
               else
               {
                  this._host.sBlock.play();
                  this._host.keytim = 10;
               }
            }
            if (this._host.menuClicked[2] != 0 && this._host.menuActive[2] > 0 && this._host.gotim > 10 && this._host.keytim <= 0)
            {
               this._host.sProceed.play();
               this._host.keytim = 10;
               this._host.VisitStore();
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            this._host.MenuCycle();
            if (this._host.ps5Editor != null)
            {
               this._host.ps5Editor.applyPendingActions();
            }
            if (this._host.gotim < 0)
            {
               --this._host.gotim;
            }
            else
            {
               this._host.gotim += 1;
            }
            if (this._host.screen != 5)
            {
               this._host.removeChild(this._host.gBackground);
               this._host.removeChild(this._host.menuArrow[0]);
               for (this._host.cyc = 1; this._host.cyc <= 2; this._host.removeChild(this._host.gPurchase[this._host.cyc]), ++this._host.cyc)
               {
               }
               this._host.cyc = 1;
               while (this._host.cyc <= this._host.no_boxes)
               {
                  this._host.removeChild(this._host.menuBox[this._host.cyc]);
                  this._host.menuBox[this._host.cyc] = null;
                  ++this._host.cyc;
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.PurchaseScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function CrossoverScreen(event:Event):void
      {
         if (this._host.screenPaused == 0)
         {
            if (this._host.gotim > 10 && this._host.keytim <= 0)
            {
               if (this._host.menuClicked[1] != 0)
               {
                  this._host.sProceed.play();
                  this._host.keytim = 10;
                  this._host.gotim = -1;
                  if (this._host.onlineData[3] == 1)
                  {
                     this._host.url = "http://store.steampowered.com/app/665330";
                  }
                  if (this._host.onlineData[3] == 2)
                  {
                     this._host.url = "https://play.google.com/store/apps/details?id=air.WeekendWarriors";
                     if (this._host.optDevice == 3)
                     {
                        this._host.url = "https://itunes.apple.com/app/weekend-warriors-mma/id1053130968";
                     }
                  }
                  if (this._host.onlineData[3] == 3)
                  {
                     this._host.url = "https://play.google.com/store/apps/details?id=air.Wrecked";
                     if (this._host.optDevice == 3)
                     {
                        if (this._host.screenSize < 5)
                        {
                           this._host.url = "https://itunes.apple.com/app/wrecked-island-survival-sim/id1210873274";
                        }
                        if (this._host.screenSize >= 5)
                        {
                           this._host.url = "https://itunes.apple.com/app/wrecked-xl-island-survival-sim/id1210878366";
                        }
                     }
                  }
                  if (this._host.onlineData[3] == 4)
                  {
                     this._host.url = "https://play.google.com/store/apps/details?id=air.SchoolPublic";
                     if (this._host.optDevice == 3)
                     {
                        if (this._host.screenSize < 5)
                        {
                           this._host.url = "https://itunes.apple.com/app/school-days-public/id998177668";
                        }
                        if (this._host.screenSize >= 5)
                        {
                           this._host.url = "https://itunes.apple.com/app/school-days-hd/id998178748";
                        }
                     }
                  }
                  if (this._host.onlineData[3] == 5)
                  {
                     this._host.url = "https://play.google.com/store/apps/details?id=air.SuperCity";
                     if (this._host.optDevice == 3)
                     {
                        if (this._host.screenSize < 5)
                        {
                           this._host.url = "https://itunes.apple.com/app/super-city/id1118661709";
                        }
                        if (this._host.screenSize >= 5)
                        {
                           this._host.url = "https://itunes.apple.com/app/super-city-xl/id1118673625";
                        }
                     }
                  }
                  navigateToURL(new URLRequest(this._host.url), "_blank");
               }
               if (this._host.menuClicked[2] != 0)
               {
                  this._host.sBack.play();
                  this._host.keytim = 10;
                  this._host.go = -1;
               }
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            this._host.MenuCycle();
            if (this._host.ps5Editor != null)
            {
               this._host.ps5Editor.applyPendingActions();
            }
            if (this._host.gotim < 0)
            {
               --this._host.gotim;
            }
            else
            {
               this._host.gotim += 1;
            }
            if (this._host.gotim <= -10)
            {
               this._host.go = 1;
            }
            if (this._host.go != 0)
            {
               this._host.removeChild(this._host.gCrossover);
               this._host.cyc = 1;
               while (this._host.cyc <= this._host.no_boxes)
               {
                  this._host.removeChild(this._host.menuBox[this._host.cyc]);
                  this._host.menuBox[this._host.cyc] = null;
                  ++this._host.cyc;
               }
               this._host.gamCrossoverOffered = this._host.onlineData[3];
               this._host.onlineData[3] = 0;
               this._host.SaveSystem();
               this._host.screen = 1;
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.CrossoverScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function CardSelectScreen(event:Event):void
      {
         if (this._host.screenPaused == 0)
         {
            if (this._host.ps5Shows != null)
            {
               this._host.ps5Shows.tick();
               if (this._host.screen != 12)
               {
                  this._host.ps5Shows.destroy();
                  this._host.ps5Shows = null;
                  this._host.removeEventListener(Event.ENTER_FRAME, this._host.CardSelectScreen);
                  this._host._router.go("Redirect");
               }
               return;
            }
            this._host.ResetText();
            if (this._host.optGamepad > 0)
            {
               this._host.NavigateMenu();
            }
            if (this._host.menuArrow[0].alpha < 0.75)
            {
               this._host.menuArrow[0].alpha += 0.1;
            }
            if ((this._host.cClick > 0 || this._host.cExit > 0) && this._host.gotim > 10 && this._host.keytim <= 0)
            {
               if (this._host.ReachedCord(this._host.mouseX, this._host.mouseY, this._host.menuArrow[0].x, this._host.menuArrow[0].y, 40 * this._host.resX) || this._host.cExit > 0)
               {
                  this._host.ProduceSound(this._host.sBack, 0, 0, 1);
                  this._host.keytim = 10;
                  this._host.menuArrow[0].alpha = 0.05;
                  this._host.screen = 1;
                  this._host.gotim = 0;
               }
            }
            for (this._host.count = 1; this._host.count <= this._host.no_boxes; ++this._host.count)
            {
               if (this._host.menuClicked[this._host.count] != 0)
               {
                  if (this._host.menuActive[this._host.count] > 0)
                  {
                     this._host.sProceed.play();
                     this._host.screen = 13;
                     this._host.gamCard = this._host.count;
                     this._host.gamDate = 36 + this._host.count;
                     this._host.gamMode = 0;
                     this._host.screenAgenda = 0;
                  }
                  else if (this._host.keytim <= 0)
                  {
                     this._host.sBlock.play();
                     this._host.keytim = 10;
                  }
               }
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            this._host.MenuCycle();
            if (this._host.ps5Editor != null)
            {
               this._host.ps5Editor.applyPendingActions();
            }
            this._host.gotim += 1;
            if (this._host.screen != 12)
            {
               this._host.removeChild(this._host.gBackground);
               this._host.removeChild(this._host.menuArrow[0]);
               this._host.cyc = 1;
               while (this._host.cyc <= this._host.no_boxes)
               {
                  this._host.removeChild(this._host.menuBox[this._host.cyc]);
                  this._host.menuBox[this._host.cyc] = null;
                  ++this._host.cyc;
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.CardSelectScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function CardScreen(event:Event):void
      {
         var colour:uint = 0;
         var selector:int = 0;
         var rating:int = 0;
         if (this._host.screenPaused == 0)
         {
            this._host.ResetText();
            if (this._host.adLoaded > 0 && this._host.adShowing > 0)
            {
               this._host.DisplayText(1, "Sponsored by", 170 * this._host.resX, 22 * this._host.resY, 1, this._host.fontRevolution, 20, 1, 3355443, 3355443, 100);
            }
            else
            {
               this._host.stringer = this._host.DescribeDate(this._host.gamDate, 0);
               if (this._host.gamCard < 0)
               {
                  this._host.stringer = "Learn to wrestle with " + this._host.charName[2];
               }
               this._host.DisplayText(1, this._host.stringer, 300 * this._host.resX, 22 * this._host.resY, 1, this._host.fontRevolution, 20, 1, 3355443, 3355443, 100);
            }
            this._host.DisplayText(0, "EXIT", 20 * this._host.resX, 22 * this._host.resY, 0, this._host.fontRevolution, 20, 1, 15597568, 15597568, 100);
            if (this._host.gotim > 10 && this._host.keytim <= 0 && this._host.revealTim == 0)
            {
               if (this._host.cClick > 0 && this._host.mouseX <= 85 && this._host.mouseY <= 42 || this._host.cExit > 0)
               {
                  this._host.sBack.play();
                  this._host.go = -1;
               }
            }
            if (this._host.optGamepad > 0)
            {
               this._host.NavigateMenu();
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_boxes; ++this._host.cyc)
            {
               selector = 0;
               if (this._host.gotim > 10 && this._host.keytim <= 0 && this._host.revealTim == 0)
               {
                  if (this._host.cClick > 0 && Math.abs(this._host.mouseX - this._host.cardBox[this._host.cyc].x) < this._host.cardWidth[this._host.cyc] / 2 - 2 && Math.abs(this._host.mouseY - this._host.cardBox[this._host.cyc].y) < this._host.cardHeight[this._host.cyc] / 2 - 2)
                  {
                     this._host.foc = this._host.cyc;
                     selector = this._host.foc;
                  }
                  if (Boolean(this._host.ButtonPressed(1)) && this._host.cyc == this._host.foc)
                  {
                     selector = this._host.foc;
                  }
               }
               if (selector == this._host.cyc)
               {
                  if (this._host.cardActive[this._host.cyc] > 0)
                  {
                     if (this._host.gamMode == 2)
                     {
                        if (this._host.cyc == this._host.no_segments && this._host.gamSchedule[this._host.gamDate] != 4)
                        {
                           if (this._host.confirmer == 0 && this._host.CountSegments() < this._host.no_segments - 1)
                           {
                              this._host.confirmer = 1;
                              this._host.sScribble.play();
                              this._host.keytim = 10;
                           }
                           else
                           {
                              this._host.sSignature.play();
                              this._host.revealTim = 1;
                              this._host.revealFoc = 0;
                              this._host.confirmer = 0;
                           }
                        }
                        else if (this._host.segTime[this._host.cyc] + this._host.segScore[this._host.cyc] == 0)
                        {
                           this._host.sSignature.play();
                           this._host.gotim = -1;
                        }
                     }
                     else
                     {
                        this._host.sSignature.play();
                        this._host.gotim = -1;
                     }
                  }
                  else if (this._host.keytim <= 0)
                  {
                     this._host.sBlock.play();
                     this._host.keytim = 10;
                  }
               }
               if (this._host.foc == this._host.cyc && this._host.revealTim == 0)
               {
                  this._host.ChangeColour(this._host.cardBox[this._host.cyc].Border, 1, 0, 0);
                  colour = 16711680;
                  if (this._host.foc != this._host.no_segments || this._host.gamMode != 2)
                  {
                     this._host.setChildIndex(this._host.cardBox[this._host.cyc], this._host.numChildren - 1);
                  }
                  if (this._host.gamMode != 2 || this._host.segScore[this._host.cyc] + this._host.segTime[this._host.cyc] == 0)
                  {
                     this._host.cardBox[this._host.cyc].Text01.text = this._host.cardText[this._host.cyc][1];
                     this._host.cardBox[this._host.cyc].Text01.textColor = colour;
                     this._host.cardBox[this._host.cyc].Text02.text = this._host.cardText[this._host.cyc][2];
                     this._host.cardBox[this._host.cyc].Text02.textColor = colour;
                     this._host.cardBox[this._host.cyc].Text03.text = this._host.cardText[this._host.cyc][3];
                     this._host.cardBox[this._host.cyc].Text03.textColor = colour;
                     this._host.cardBox[this._host.cyc].Text04.text = this._host.cardText[this._host.cyc][4];
                     this._host.cardBox[this._host.cyc].Text04.textColor = colour;
                     this._host.cardBox[this._host.cyc].Text05.text = this._host.cardText[this._host.cyc][5];
                     this._host.cardBox[this._host.cyc].Text05.textColor = colour;
                  }
               }
               else
               {
                  this._host.ChangeColour(this._host.cardBox[this._host.cyc].Border, this._host.cardR[this._host.cyc], this._host.cardG[this._host.cyc], this._host.cardB[this._host.cyc]);
                  this._host.cardBox[this._host.cyc].Text01.text = this._host.cardText[this._host.cyc][1];
                  this._host.cardBox[this._host.cyc].Text01.textColor = this._host.cardColour[this._host.cyc][1];
                  this._host.cardBox[this._host.cyc].Text02.text = this._host.cardText[this._host.cyc][2];
                  this._host.cardBox[this._host.cyc].Text02.textColor = this._host.cardColour[this._host.cyc][2];
                  this._host.cardBox[this._host.cyc].Text03.text = this._host.cardText[this._host.cyc][3];
                  this._host.cardBox[this._host.cyc].Text03.textColor = this._host.cardColour[this._host.cyc][3];
                  this._host.cardBox[this._host.cyc].Text04.text = this._host.cardText[this._host.cyc][4];
                  this._host.cardBox[this._host.cyc].Text04.textColor = this._host.cardColour[this._host.cyc][4];
                  this._host.cardBox[this._host.cyc].Text05.text = this._host.cardText[this._host.cyc][5];
                  this._host.cardBox[this._host.cyc].Text05.textColor = this._host.cardColour[this._host.cyc][5];
               }
               if (this._host.cardActive[this._host.cyc] == 0)
               {
                  this._host.cardBox[this._host.cyc].alpha = 0.5;
               }
               if (this._host.revealTim > 0 && this._host.cardBox[this._host.cyc].Rating.visible == true && this._host.revealFoc < this._host.no_segments)
               {
                  if (this._host.revealFoc == this._host.cyc)
                  {
                     this._host.cardBox[this._host.cyc].Rating.scaleX = this._host.cardRatingScaleX[this._host.cyc] * 1.25;
                     this._host.cardBox[this._host.cyc].Rating.scaleY = this._host.cardRatingScaleY[this._host.cyc] * 1.25;
                  }
                  else
                  {
                     this._host.cardBox[this._host.cyc].Rating.scaleX = this._host.cardRatingScaleX[this._host.cyc];
                     this._host.cardBox[this._host.cyc].Rating.scaleY = this._host.cardRatingScaleY[this._host.cyc];
                  }
               }
            }
            if (this._host.foc != this._host.no_segments)
            {
               this._host.confirmer = 0;
            }
            if (this._host.gamMode == 2 && this._host.gamSchedule[this._host.gamDate] != 4)
            {
               if (this._host.confirmer == 0 && this._host.revealTim == 0)
               {
                  this._host.cardBox[this._host.no_segments].Text05.text = "Submit";
               }
               if (this._host.confirmer > 0 && this._host.revealTim == 0)
               {
                  this._host.cardBox[this._host.no_segments].Text05.text = "Are You Sure?";
               }
               if (this._host.revealTim > 0)
               {
                  this._host.cardBox[this._host.no_segments].Text05.text = "";
               }
            }
            if (this._host.revealTim > 0)
            {
               this._host.revealTim += 1;
            }
            if (this._host.revealTim == 10 && this._host.revealFoc < this._host.no_segments)
            {
               this._host.ProduceSound(this._host.sTick, 0, 0, (10 - this._host.revealFoc) / 10);
               this._host.revealTim = 1;
               do
               {
                  this._host.revealFoc += 1;
               }
               while (this._host.revealFoc < this._host.no_segments && this._host.segScore[this._host.revealFoc] + this._host.segTime[this._host.revealFoc] == 0);

            }
            if (this._host.revealFoc == this._host.no_segments)
            {
               if (this._host.revealTim == 1)
               {
                  this._host.gamResult[this._host.gamDate] = this._host.GetShowScore();
                  if (this._host.gamResult[this._host.gamDate] < 1)
                  {
                     this._host.gamResult[this._host.gamDate] = 1;
                  }
                  rating = this._host.GetShowRating(this._host.gamResult[this._host.gamDate]);
                  this._host.cardBox[this._host.no_segments].Rating.visible = true;
                  this._host.cardBox[this._host.no_segments].Rating.gotoAndStop(rating);
                  this._host.cardBox[this._host.no_segments].Rating.scaleX = 1.25;
                  this._host.cardBox[this._host.no_segments].Rating.scaleY = 1.25;
                  this._host.cardBox[this._host.no_segments].Rating.x = 0;
                  this._host.cardBox[this._host.no_segments].Rating.y = -18;
                  this._host.RatingReaction(rating, 0.5);
                  if (this._host.gamSchedule[this._host.gamDate] != 4)
                  {
                     this._host.ApplyShowRating(this._host.fed, this._host.gamResult[this._host.gamDate]);
                  }
               }
               if (this._host.revealTim >= 1 && this._host.revealTim <= 10)
               {
                  this._host.DisplayText(2, this._host.fedOldPop[this._host.fed] + "%", this._host.cardBox[this._host.no_segments].x, this._host.cardBox[this._host.no_segments].y + 18, 1, this._host.fontComic, 30, 1, 0, 0, 50);
               }
               if (this._host.revealTim >= 11)
               {
                  if (this._host.fedPop[this._host.fed] < this._host.fedNewPop[this._host.fed])
                  {
                     this._host.fedPop[this._host.fed] = int(this._host.fedPop[this._host.fed]) + 1;
                  }
                  if (this._host.fedPop[this._host.fed] > this._host.fedNewPop[this._host.fed])
                  {
                     this._host.fedPop[this._host.fed] = int(this._host.fedPop[this._host.fed]) - 1;
                  }
                  colour = 16777215;
                  if (this._host.fedPop[this._host.fed] > this._host.fedOldPop[this._host.fed])
                  {
                     colour = 65280;
                  }
                  if (this._host.fedPop[this._host.fed] < this._host.fedOldPop[this._host.fed])
                  {
                     colour = 16711680;
                  }
                  this._host.DisplayText(2, this._host.fedPop[this._host.fed] + "%", this._host.cardBox[this._host.no_segments].x, this._host.cardBox[this._host.no_segments].y + 18, 1, this._host.fontComic, 30, 1, colour, 0, 100);
               }
               if (this._host.revealTim > 30)
               {
                  if (this._host.keyP > 0)
                  {
                     this._host.revealTim = 1;
                     this._host.revealFoc = 0;
                  }
                  if (this._host.cClick > 0 || this._host.cExit > 0 || this._host.ButtonPressed(1) || this._host.revealTim > 75)
                  {
                     this._host.go = 2;
                  }
               }
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            if (this._host.gotim < 0)
            {
               --this._host.gotim;
            }
            else
            {
               this._host.gotim += 1;
            }
            if (this._host.gotim < -5)
            {
               this._host.go = 1;
            }
            if (this._host.go != 0)
            {
               this._host.removeChild(this._host.gBackground);
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_boxes; this._host.removeChild(this._host.cardBox[this._host.cyc]), ++this._host.cyc)
               {
               }
               if (this._host.go == 1)
               {
                  this._host.gamSegment = this._host.foc;
                  if (this._host.gamMode == 2)
                  {
                     if (this._host.gamSchedule[this._host.gamDate] == 4)
                     {
                        this._host.BookInterpromotional();
                     }
                     else
                     {
                        this._host.screen = 14;
                        this._host.screenAgenda = 2;
                     }
                  }
                  else
                  {
                     this._host.ReadCard(this._host.gamCard, this._host.gamSegment);
                     if (this._host.optControl > 0)
                     {
                        if (this._host.gamCard < 0)
                        {
                           this._host.matchPlayer = 1;
                        }
                        else
                        {
                           this._host.matchPlayer = this._host.Rnd(1, this._host.no_wrestlers);
                        }
                     }
                     this._host.screen = 50;
                     this._host.screenAgenda = 0;
                  }
                  this._host.PrepareMatchAd();
               }
               if (this._host.go == 2)
               {
                  this._host.screen = 25;
               }
               if (this._host.go < 0)
               {
                  this._host.adRequest = 0;
                  this._host.screen = 12;
                  if (this._host.gamMode == 0 && this._host.gamCard < 0)
                  {
                     this._host.screen = 1;
                  }
                  if (this._host.gamMode > 0)
                  {
                     this._host.screen = 20;
                  }
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.CardScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function AddRow(size:int):void
      {
         if (size == 1)
         {
            this._host.n += 1;
            this._host.cardShape[this._host.n] = 1;
            this._host.cardX[this._host.n] = 300;
            this._host.cardY[this._host.n] = this._host.listY;
            this._host.listY += 88;
         }
         if (size == 2)
         {
            this._host.n += 1;
            this._host.cardShape[this._host.n] = 2;
            this._host.cardX[this._host.n] = 150;
            this._host.cardY[this._host.n] = this._host.listY;
            this._host.n += 1;
            this._host.cardShape[this._host.n] = 2;
            this._host.cardX[this._host.n] = 449;
            this._host.cardY[this._host.n] = this._host.listY;
            this._host.listY += 88;
         }
         if (size == 3)
         {
            this._host.n += 1;
            this._host.cardShape[this._host.n] = 3;
            this._host.cardX[this._host.n] = 101;
            this._host.cardY[this._host.n] = this._host.listY;
            this._host.n += 1;
            this._host.cardShape[this._host.n] = 3;
            this._host.cardX[this._host.n] = 300;
            this._host.cardY[this._host.n] = this._host.listY;
            this._host.n += 1;
            this._host.cardShape[this._host.n] = 3;
            this._host.cardX[this._host.n] = 498;
            this._host.cardY[this._host.n] = this._host.listY;
            this._host.listY += 88;
         }
         if (size == 4)
         {
            this._host.n += 1;
            this._host.cardShape[this._host.n] = 4;
            this._host.cardX[this._host.n] = 76;
            this._host.cardY[this._host.n] = this._host.listY;
            this._host.n += 1;
            this._host.cardShape[this._host.n] = 4;
            this._host.cardX[this._host.n] = 225;
            this._host.cardY[this._host.n] = this._host.listY;
            this._host.n += 1;
            this._host.cardShape[this._host.n] = 4;
            this._host.cardX[this._host.n] = 374;
            this._host.cardY[this._host.n] = this._host.listY;
            this._host.n += 1;
            this._host.cardShape[this._host.n] = 4;
            this._host.cardX[this._host.n] = 523;
            this._host.cardY[this._host.n] = this._host.listY;
            this._host.listY += 88;
         }
      }

      public function RosterSelectScreen(event:Event):void
      {
         var tempX:int = 0;
         var tempY:int = 0;
         if (this._host.screenPaused == 0)
         {
            if (this._host.ps5Roster != null)
            {
               this._host.ps5Roster.tick();
               if (this._host.screen != 10)
               {
                  if (this._host.screen == 1 && this._host.optRestore > 0)
                  {
                     this._host.SaveDeviceRosters();
                  }
                  this._host.ps5Roster.destroy();
                  this._host.ps5Roster = null;
                  this._host.removeEventListener(Event.ENTER_FRAME, this._host.RosterSelectScreen);
                  this._host._router.go("Redirect");
               }
               return;
            }
            this._host.ResetText();
            if (this._host.optGamepad > 0)
            {
               this._host.NavigateMenu();
            }
            if (this._host.menuArrow[0].alpha < 0.75)
            {
               this._host.menuArrow[0].alpha += 0.1;
            }
            if ((this._host.cClick > 0 || this._host.cExit > 0) && this._host.gotim > 10 && this._host.keytim <= 0)
            {
               if (this._host.ReachedCord(this._host.mouseX, this._host.mouseY, this._host.menuArrow[0].x, this._host.menuArrow[0].y, 40 * this._host.resX) || this._host.cExit > 0)
               {
                  this._host.sBack.play();
                  this._host.menuArrow[0].alpha = 0.05;
                  this._host.screen = 1;
                  if (this._host.screenAgenda == 2)
                  {
                     this._host.screen = 14;
                  }
                  if (this._host.screenAgenda == 7)
                  {
                     this._host.cueChar[this._host.matchCastSlot] = 0;
                     this._host.screen = 14;
                  }
                  if (this._host.screenAgenda == 1 && this._host.moveFoc > 0)
                  {
                     this._host.screen = 11;
                  }
                  if (this._host.screenAgenda == 4)
                  {
                     this._host.screen = 60;
                  }
                  if (this._host.screenAgenda == 5 || this._host.screenAgenda == 6 || this._host.screenAgenda == 8 || this._host.screenAgenda == 1 && this._host.gamMode == 2)
                  {
                     this._host.screen = 20;
                  }
               }
            }
            if (this._host.keyS > 0 && this._host.keytim == 0)
            {
               if (this._host.optLoad == 2 && this._host.optDevice <= 1)
               {
                  this._host.ProduceSound(this._host.sClick, 0, 0, 1);
                  this._host.SaveDefaultRosters();
                  this._host.keyS = 0;
                  this._host.keytim = 20;
               }
            }
            if ((this._host.moveFoc == 0 || this._host.screenAgenda != 1) && this._host.screenAgenda != 3 && this._host.optGamepad <= 0)
            {
               if (this._host.cClick > 0 && this._host.gotim > 10 && this._host.keytim <= 0)
               {
                  if (this._host.ReachedCord(this._host.mouseX, this._host.mouseY, this._host.gSearchIcon.x, this._host.gSearchIcon.y, 30 * this._host.resX))
                  {
                     this._host.sProceed.play();
                     this._host.screen = 17;
                  }
               }
            }
            else
            {
               this._host.gSearchIcon.visible = false;
            }
            this._host.stringer = "Please select a roster:";
            if (this._host.screenAgenda == 1 && this._host.moveFoc > 0)
            {
               this._host.stringer = "Please select a new roster:";
            }
            this._host.DisplayText(0, this._host.stringer, 105 * this._host.resX, 55 * this._host.resY, 0, this._host.fontRevolution, 40, 1, 16777215, 0, 100);
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_feds; ++this._host.cyc)
            {
               tempX = int(this._host.gFed[this._host.cyc].x);
               tempY = int(this._host.gFed[this._host.cyc].y);
               this._host.rangeX = 80 * this._host.resX;
               this._host.rangeY = 40 * this._host.resY;
               if (this._host.cClick > 0 && this._host.gotim > 10 && this._host.keytim <= 0)
               {
                  if (this._host.mouseX >= tempX - this._host.rangeX && this._host.mouseX <= tempX + this._host.rangeX && this._host.mouseY >= tempY - this._host.rangeY && this._host.mouseY <= tempY + this._host.rangeY)
                  {
                     this._host.SelectFed(this._host.cyc);
                  }
               }
               if (this._host.optGamepad > 0)
               {
                  if (this._host.foc == this._host.cyc)
                  {
                     this._host.ChangeColour(this._host.gFed[this._host.cyc], 1, 1, 1);
                  }
                  else
                  {
                     this._host.ChangeColour(this._host.gFed[this._host.cyc], 0.5, 0.5, 0.5);
                  }
                  if (this._host.foc == this._host.cyc && this._host.gotim > 10 && this._host.keytim <= 0)
                  {
                     if (this._host.ButtonPressed(1) > 0)
                     {
                        this._host.SelectFed(this._host.cyc);
                     }
                  }
               }
            }
            if (this._host.gotim < -1)
            {
               this._host.screen = 11;
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            if (this._host.gotim < 0)
            {
               --this._host.gotim;
            }
            else
            {
               this._host.gotim += 1;
            }
            if (this._host.screen != 10)
            {
               this._host.removeChild(this._host.gBackground);
               this._host.removeChild(this._host.menuArrow[0]);
               this._host.removeChild(this._host.gSearchIcon);
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_feds; this._host.removeChild(this._host.gFed[this._host.cyc]), ++this._host.cyc)
               {
               }
               if (this._host.screen == 1 && this._host.optRestore > 0)
               {
                  this._host.SaveDeviceRosters();
               }
               if (this._host.ps5Chrome != null && this._host.ps5Chrome.parent != null)
               {
                  this._host.ps5Chrome.parent.removeChild(this._host.ps5Chrome);
                  this._host.ps5Chrome = null;
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.RosterSelectScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function SelectFed(cyc:int):void
      {
         if (this._host.fedBlocked[cyc] > 0)
         {
            if (this._host.keytim <= 0)
            {
               this._host.sBlock.play();
               this._host.keytim = 10;
            }
         }
         else
         {
            this._host.sProceed.play();
            this._host.keytim = 10;
            if (this._host.gFed != null && this._host.gFed[cyc] != null)
            {
               this._host.ChangeColour(this._host.gFed[cyc], 1.5, 1.5, 1.5);
            }
            this._host.fed = cyc;
            this._host.gotim = -1;
            if (this._host.screenAgenda == 1 && this._host.moveFoc > 0)
            {
               this._host.MoveChar(this._host.editChar, this._host.fed);
            }
         }
      }

      public function CharSelectScreen(event:Event):void
      {
         var colour:uint = 0;
         var tempX:int = 0;
         var tempY:int = 0;
         var tempWidth:int = 0;
         var tempHeight:int = 0;
         if (this._host.screenPaused == 0)
         {
            if (this._host.ps5CharSelect != null)
            {
               this._host.ps5CharSelect.tick();
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_portraits; ++this._host.cyc)
               {
                  if (this._host.pAnim[this._host.cyc] != 0)
                  {
                     this._host.ChangeAnim(this._host.cyc, 0);
                  }
                  this._host.ManageAnimations(this._host.cyc);
                  if (this._host.screen == 11)
                  {
                     this._host.RenderPlayer(this._host.cyc, 0);
                  }
               }
               if (this._host.screenLoaded > 100 && this._host.gBackground != null)
               {
                  if (this._host.gBackground.parent != null)
                  {
                     this._host.gBackground.parent.removeChild(this._host.gBackground);
                  }
                  this._host.gBackground = null;
               }
               this._host.gotim += 1;
               if (this._host.keytim > 0)
               {
                  --this._host.keytim;
               }
               if (this._host.screen != 11 || this._host.go != 0)
               {
                  if (this._host.arena != null)
                  {
                     this._host.arena.dispose();
                  }
                  for (this._host.cyc = 1; this._host.cyc <= this._host.no_portraits; ++this._host.cyc)
                  {
                     if (this._host.pModel[this._host.cyc] != null)
                     {
                        this._host.pModel[this._host.cyc].dispose();
                     }
                  }
                  this._host.scene.freeMemory();
                  if (this._host.gBackground != null && this._host.gBackground.parent != null)
                  {
                     this._host.gBackground.parent.removeChild(this._host.gBackground);
                     this._host.gBackground = null;
                  }
                  if (this._host.go == 2)
                  {
                     this._host.ReadCard(-1, 0);
                     if (this._host.optControl > 0)
                     {
                        this._host.matchPlayer = 1;
                     }
                     this._host.screen = 50;
                  }
                  this._host.searchChar = 0;
                  this._host.ps5CharSelect.destroy();
                  this._host.ps5CharSelect = null;
                  this._host.removeEventListener(Event.ENTER_FRAME, this._host.CharSelectScreen);
                  this._host._router.go("Redirect");
               }
               return;
            }
            this._host.ResetText();
            if (this._host.mouseX >= 0 && this._host.mouseX <= this._host.screenWidth)
            {
               this._host.cMouseX = this._host.mouseX;
            }
            if (this._host.mouseY >= 0 && this._host.mouseY <= this._host.screenHeight)
            {
               this._host.cMouseY = this._host.mouseY;
            }
            if (this._host.optGamepad > 0)
            {
               this._host.NavigateMenu();
            }
            if (this._host.optGamepad > 0)
            {
               if (this._host.padRightStickX[1] != 0 || this._host.padRightStickY[1] != 0)
               {
                  if (this._host.foc > 0 && this._host.moveFoc == 0)
                  {
                     this._host.moveFoc = this._host.foc;
                  }
                  if (this._host.moveFoc > 0)
                  {
                     this._host.cClick = 1;
                     this._host.cMouseX = this._host.menuBox[this._host.moveFoc].x + this._host.padRightStickX[1] * 20;
                     this._host.cMouseY = this._host.menuBox[this._host.moveFoc].y + this._host.padRightStickY[1] * 20;
                  }
               }
               else if (this._host.moveFoc > 0)
               {
                  this._host.cClick = -1;
                  this._host.cMouseX = this._host.menuBox[this._host.moveFoc].x;
                  this._host.cMouseY = this._host.menuBox[this._host.moveFoc].y;
               }
            }
            if (this._host.menuArrow[0].alpha < 0.75)
            {
               this._host.menuArrow[0].alpha += 0.1;
            }
            if ((this._host.cClick > 0 || this._host.cExit > 0) && this._host.gotim > 10 && this._host.keytim <= 0 && this._host.moveFoc == 0)
            {
               if (this._host.ReachedCord(this._host.cMouseSX, this._host.cMouseSY, this._host.menuArrow[0].x, this._host.menuArrow[0].y, 40 * this._host.resX) || this._host.cExit > 0)
               {
                  this._host.sBack.play();
                  this._host.menuArrow[0].alpha = 0.05;
                  this._host.screen = 10;
                  if (this._host.screenAgenda == 2)
                  {
                     this._host.screen = 14;
                  }
                  if (this._host.screenAgenda == 7)
                  {
                     this._host.cueChar[this._host.matchCastSlot] = 0;
                     this._host.screen = 14;
                  }
                  if (this._host.screenAgenda == 4)
                  {
                     this._host.screen = 60;
                  }
                  if (this._host.screenAgenda == 5 || this._host.screenAgenda == 8 || this._host.screenAgenda == 1 && this._host.gamMode == 2)
                  {
                     this._host.screen = 20;
                  }
               }
            }
            if (this._host.gamMode == 2 && this._host.fed == this._host.charFed[this._host.gamChar] && this._host.foc > 0)
            {
               if (this._host.cClick > 0 && this._host.gotim > 10 && this._host.keytim <= 0)
               {
                  this._host.char = this._host.fedRoster[this._host.fed][this._host.foc];
                  if (this._host.cMouseX >= this._host.gProfile.x - 75 * this._host.resX && this._host.cMouseX <= this._host.gProfile.x + 120 * this._host.resX && this._host.charVacant[this._host.char] == 0 && this._host.charInjured[this._host.char] == 0)
                  {
                     this._host.char = this._host.fedRoster[this._host.fed][this._host.foc];
                     for (this._host.count = 2; this._host.count <= 6; ++this._host.count)
                     {
                        this._host.listY = this._host.gProfile.y + this._host.count * 10 * this._host.resY;
                        if (this._host.cMouseY >= this._host.listY - 5 * this._host.resY && this._host.cMouseY <= this._host.listY + 5 * this._host.resY)
                        {
                           this._host.sBrowse.play();
                           this._host.keytim = 5;
                           if (this._host.charTraining[this._host.char] == this._host.count)
                           {
                              this._host.charTraining[this._host.char] = 0;
                           }
                           else
                           {
                              this._host.charTraining[this._host.char] = this._host.count;
                           }
                           this._host.UpdateProfile(this._host.char);
                        }
                     }
                  }
               }
            }
            if (this._host.cClick > 0 && this._host.gotim > 10 && this._host.moveFoc == 0)
            {
               this._host.scrollTX = this._host.scrollX + (this._host.cMouseX - this._host.cMouseSX) * 2;
            }
            if (this._host.moveFoc > 0 || this._host.optGamepad > 0)
            {
               if (this._host.foc != this._host.moveFoc || this._host.optGamepad > 0)
               {
                  if (this._host.scrollTX < -(this._host.menuX[this._host.foc] - 100 * this._host.resX))
                  {
                     this._host.scrollTX = -(this._host.menuX[this._host.foc] - 100 * this._host.resX);
                  }
                  if (this._host.menuX[this._host.foc] > this._host.screenWidth && this._host.scrollTX > -(this._host.menuX[this._host.foc] - this._host.screenWidth + 100 * this._host.resX))
                  {
                     this._host.scrollTX = -(this._host.menuX[this._host.foc] - this._host.screenWidth + 100 * this._host.resX);
                  }
               }
               if (this._host.optGamepad <= 0)
               {
                  if (this._host.cMouseX < 100 * this._host.resX)
                  {
                     this._host.scrollTX = this._host.scrollX + 200 * this._host.resX;
                  }
                  if (this._host.cMouseX > 500 * this._host.resX)
                  {
                     this._host.scrollTX = this._host.scrollX - 200 * this._host.resX;
                  }
               }
            }
            if (this._host.scrollTX < -this._host.scrollLimit)
            {
               this._host.scrollTX = -this._host.scrollLimit;
            }
            if (this._host.scrollTX > 0)
            {
               this._host.scrollTX = 0;
            }
            this._host.scrollX += (this._host.scrollTX - this._host.scrollX) / 5;
            if (this._host.optGamepad <= 0)
            {
               this._host.cMouseSX += (this._host.cMouseX - this._host.cMouseSX) / 5;
            }
            if (this._host.moveFoc > 0)
            {
               this._host.foc = this._host.moveFoc;
            }
            if (this._host.cDoubleClickTim > 0)
            {
               --this._host.cDoubleClickTim;
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_boxes; ++this._host.cyc)
            {
               this._host.char = this._host.fedRoster[this._host.fed][this._host.cyc];
               if (this._host.cyc == this._host.moveFoc)
               {
                  this._host.menuBox[this._host.cyc].x = this._host.cMouseX;
                  this._host.menuBox[this._host.cyc].y = this._host.cMouseY;
               }
               else
               {
                  this._host.menuBox[this._host.cyc].x = this._host.scrollX + this._host.menuX[this._host.cyc];
                  this._host.menuBox[this._host.cyc].y = this._host.scrollY + this._host.menuY[this._host.cyc];
               }
               tempX = int(this._host.menuBox[this._host.cyc].x);
               tempY = int(this._host.menuBox[this._host.cyc].y);
               tempWidth = 196 * this._host.resX;
               tempHeight = int(this._host.menuBox[this._host.cyc].height);
               this._host.BindChampIcons(this._host.char, tempX, tempY);
               if (this._host.cClick != 0 && this._host.gotim > 10 && this._host.cyc != this._host.moveFoc)
               {
                  if (this._host.Reached(this._host.cMouseX, tempX, tempWidth / 2) && this._host.Reached(this._host.cMouseY, tempY, tempHeight / 2))
                  {
                     if (this._host.cClick > 10 && this._host.foc == this._host.cyc && this._host.moveFoc == 0 && this._host.ReachedCord(this._host.cMouseX, this._host.cMouseY, this._host.cMouseSX, this._host.cMouseSY, 20))
                     {
                        this._host.moveFoc = this._host.cyc;
                        this._host.sClick.play();
                     }
                     if (this._host.cClick < 0 && this._host.moveFoc == 0)
                     {
                        if (this._host.Reached(this._host.cMouseSX, tempX, tempWidth / 2) && this._host.Reached(this._host.cMouseSY, tempY, tempHeight / 2))
                        {
                           if (this._host.cDoubleClick == this._host.cyc && this._host.foc == this._host.cyc && this._host.cDoubleClickTim > 0)
                           {
                              this._host.SelectCharacter(this._host.char);
                           }
                        }
                        this._host.cDoubleClick = this._host.cyc;
                        this._host.cDoubleClickTim = 20;
                     }
                     if (this._host.cClick == 1 || this._host.moveFoc > 0)
                     {
                        if (this._host.cyc != this._host.oldFoc)
                        {
                           this._host.sBrowse.play();
                           if (this._host.cClick > 1)
                           {
                              this._host.cClick = 1;
                           }
                        }
                        this._host.foc = this._host.cyc;
                     }
                     if (this._host.cClick < 0 && this._host.moveFoc > 0 && this._host.moveFoc != this._host.cyc)
                     {
                        trace("Switching slot " + this._host.moveFoc + " with " + this._host.foc);
                        this._host.ProduceSound(this._host.sSwing, 0, 0, 0.5);
                        this._host.cClick = 0;
                        this._host.temp = this._host.fedRoster[this._host.fed][this._host.foc];
                        this._host.fedRoster[this._host.fed][this._host.foc] = this._host.fedRoster[this._host.fed][this._host.moveFoc];
                        this._host.fedRoster[this._host.fed][this._host.moveFoc] = this._host.temp;
                        this._host.moveFoc = 0;
                        this._host.oldFoc = 0;
                     }
                  }
               }
               if (this._host.optGamepad > 0 && this._host.gotim > 10 && this._host.foc == this._host.cyc)
               {
                  if (this._host.ButtonPressed(1) > 0)
                  {
                     this._host.SelectCharacter(this._host.char);
                  }
               }
               this._host.char = this._host.fedRoster[this._host.fed][this._host.cyc];
               if (this._host.foc == this._host.cyc || this._host.moveFoc == this._host.cyc)
               {
                  this._host.menuActive[this._host.cyc] = 1;
               }
               else
               {
                  this._host.menuActive[this._host.cyc] = 0;
               }
               if (this._host.menuActive[this._host.cyc] > 0)
               {
                  if (this._host.menuColoured[this._host.cyc] < 0)
                  {
                     this._host.ChangeColour(this._host.menuBox[this._host.cyc], 1, 1, 1);
                     this._host.menuColoured[this._host.cyc] = 1;
                  }
               }
               else if (this._host.menuColoured[this._host.cyc] > 0)
               {
                  this._host.ChangeColour(this._host.menuBox[this._host.cyc], 0.5, 0.5, 0.5);
                  this._host.menuColoured[this._host.cyc] = -1;
               }
               if (this._host.screenAgenda == 1 && this._host.gamMode != 2 && this._host.foc == this._host.cyc)
               {
                  if (this._host.keyB > 0)
                  {
                     this._host.fedBooker[this._host.fed] = this._host.char;
                  }
                  if (this._host.fed != 7 && this._host.fed != 8)
                  {
                     if (this._host.keyW > 0)
                     {
                        this._host.fedChamp[this._host.fed][1] = this._host.char;
                     }
                     if (this._host.keyI > 0)
                     {
                        this._host.fedChamp[this._host.fed][2] = this._host.char;
                     }
                     if (this._host.keyT > 0 && this._host.fed != 10)
                     {
                        this._host.fedChamp[this._host.fed][3] = this._host.char;
                     }
                     if (this._host.keyY > 0 && this._host.fed != 10)
                     {
                        this._host.fedChamp[this._host.fed][4] = this._host.char;
                     }
                  }
                  if (this._host.keyB > 0 || this._host.keyW > 0 || this._host.keyI > 0 || this._host.keyT > 0 || this._host.keyY > 0)
                  {
                     this._host.BindChampIcons(this._host.char, tempX, tempY);
                  }
               }
               if (this._host.menuActive[this._host.cyc] > 0)
               {
                  colour = this._host.menuActiveColourB;
               }
               else
               {
                  colour = this._host.menuInactiveColourB;
               }
               if (this._host.gamMode > 0)
               {
                  if (this._host.charInjured[this._host.char] > 0)
                  {
                     colour = 10027008;
                  }
                  if (this._host.charVacant[this._host.char] > 0)
                  {
                     colour = 0;
                  }
               }
               this._host.offsetX = 0;
               this._host.DisplayText(this._host.menuTitleID[this._host.cyc], this._host.charName[this._host.char], tempX + this._host.offsetX, tempY - 2, 1, this._host.fontComic, this._host.SqueezeFont(this._host.charName[this._host.char], 20, 15), 1, colour, 0, 100);
            }
            if (this._host.foc > 0 && this._host.foc != this._host.oldFoc)
            {
               this._host.UpdateProfilePortrait(1, this._host.fedRoster[this._host.fed][this._host.foc]);
               if (this._host.no_portraits > 1)
               {
                  this._host.UpdateProfilePortrait(2, this._host.pChar[2]);
               }
               this._host.UpdateProfile(this._host.fedRoster[this._host.fed][this._host.foc]);
            }
            this._host.oldFoc = this._host.foc;
            this._host.char = this._host.fedRoster[this._host.fed][this._host.foc];
            if (this._host.screenAgenda == 1 && this._host.gamMode == 0 && this._host.gotim > 10 && this._host.keytim <= 0)
            {
               if (this._host.keyNum[1] > 0)
               {
                  this._host.clipChar = this._host.char;
                  this._host.sClick.play();
                  this._host.keytim = 10;
                  this._host.oldFoc = -1;
                  trace("Copied " + this._host.charName[this._host.clipChar] + " to clipboard");
               }
               if (this._host.keyNum[2] > 0)
               {
                  this._host.CopyCharacter(this._host.clipChar, this._host.char);
                  this._host.sClick.play();
                  this._host.keytim = 10;
                  trace("Pasted " + this._host.charName[this._host.clipChar]);
                  for (this._host.count = 1; this._host.count <= 6; this._host.charRelationship[this._host.char][this._host.count] = 0, ++this._host.count)
                  {
                  }
               }
               if (this._host.keyNum[3] > 0)
               {
                  this._host.CopyMoves(this._host.clipChar, this._host.char);
                  this._host.sClick.play();
                  this._host.keytim = 10;
                  trace("Pasted " + this._host.charName[this._host.clipChar] + "\'s moves");
               }
               if (this._host.keyNum[7] > 0)
               {
                  this._host.charMove[this._host.char][20] = 521;
                  this._host.sHighImpact[1].play();
                  this._host.keytim = 10;
               }
               if (this._host.keyNum[8] > 0)
               {
                  this._host.charMove[this._host.char][20] = 523;
                  this._host.sLowImpact[5].play();
                  this._host.keytim = 10;
               }
               if (this._host.keyNum[9] > 0)
               {
                  this._host.charMove[this._host.char][20] = 531;
                  this._host.sHighImpact[5].play();
                  this._host.keytim = 10;
               }
               if (this._host.keyC > 0)
               {
                  this._host.sProceed.play();
                  this._host.editChar = this._host.char;
                  this._host.GenerateCharacter(this._host.editChar);
                  this._host.oldFoc = -1;
               }
               if (this._host.keyP > 0)
               {
                  this._host.sProceed.play();
                  this._host.editChar = this._host.char;
                  this._host.go = 2;
               }
            }
            if (this._host.keyS > 0 && this._host.keytim == 0)
            {
               if (this._host.optLoad == 2 && this._host.optDevice <= 1 && this._host.gamMode == 0 && this._host.screenAgenda == 1)
               {
                  this._host.ProduceSound(this._host.sClick, 0, 0, 1);
                  this._host.SaveDefaultChars();
                  this._host.keyS = 0;
                  this._host.keytim = 20;
               }
            }
            tempX = int(this._host.gFed[0].x);
            tempY = int(this._host.gFed[0].y);
            tempWidth = int(this._host.gFed[0].width);
            tempHeight = int(this._host.gFed[0].height);
            if ((this._host.cClick > 0 || this._host.cAccess > 0) && this._host.gotim > 10 && this._host.moveFoc == 0)
            {
               if (this._host.Reached(this._host.cMouseSX, tempX, tempWidth / 2) && this._host.Reached(this._host.cMouseSY, tempY, tempHeight / 2) || this._host.cAccess > 0)
               {
                  this._host.blocked = 0;
                  if (this._host.gamMode == 0 && this._host.screenAgenda == 4 && this._host.matchCastSlot >= 1 && this._host.matchCastSlot <= 2)
                  {
                     this._host.blocked = 1;
                  }
                  if (this._host.gamMode == 2 && (this._host.screenAgenda == 2 || this._host.screenAgenda == 7))
                  {
                     this._host.blocked = 1;
                  }
                  if (this._host.gamMode == 2 && this._host.screenAgenda == 4)
                  {
                     this._host.blocked = 1;
                  }
                  if (this._host.blocked > 0)
                  {
                     if (this._host.keytim == 0)
                     {
                        this._host.sBlock.play();
                        this._host.keytim = 10;
                     }
                  }
                  else
                  {
                     this._host.sBack.play();
                     this._host.screen = 10;
                  }
               }
            }
            if (this._host.cClick < 0 && this._host.moveFoc > 0 && this._host.screenAgenda == 1 && this._host.gamMode == 0)
            {
               if (this._host.Reached(this._host.cMouseX, tempX, tempWidth / 2) && this._host.Reached(this._host.cMouseY, tempY, tempHeight / 2) || this._host.cAccess > 0)
               {
                  this._host.blocked = 0;
                  if (this._host.blocked > 0)
                  {
                     this._host.sBlock.play();
                     this._host.moveFoc = 0;
                  }
                  else
                  {
                     this._host.ProduceSound(this._host.sSwing, 0, 0, 0.5);
                     this._host.editChar = this._host.fedRoster[this._host.fed][this._host.moveFoc];
                     this._host.screen = 10;
                  }
               }
            }
            if (this._host.cClick < 0 && this._host.screen != 10)
            {
               this._host.moveFoc = 0;
            }
            if (this._host.moveFoc > 0)
            {
               this._host.setChildIndex(this._host.menuBox[this._host.moveFoc], this._host.numChildren - 1);
               this._host.BindChampIcons(this._host.fedRoster[this._host.fed][this._host.moveFoc], this._host.cMouseX, this._host.cMouseY);
               this._host.setChildIndex(this._host.textOutline[this._host.menuTitleID[this._host.moveFoc]], this._host.numChildren - 1);
               this._host.setChildIndex(this._host.textMessage[this._host.menuTitleID[this._host.moveFoc]], this._host.numChildren - 1);
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_portraits; ++this._host.cyc)
            {
               if (this._host.pAnim[this._host.cyc] != 0)
               {
                  this._host.ChangeAnim(this._host.cyc, 0);
               }
               this._host.ManageAnimations(this._host.cyc);
               if (this._host.screen == 11)
               {
                  this._host.RenderPlayer(this._host.cyc, 0);
               }
            }
            if (this._host.gotim == 0)
            {
               this._host.setChildIndex(this._host.gScreenMask, this._host.numChildren - 1);
               this._host.setChildIndex(this._host.gFed[0], this._host.numChildren - 1);
            }
            if (this._host.gotim == 1)
            {
               this._host.removeChild(this._host.gScreenMask);
            }
            if (this._host.screenLoaded > 100 && this._host.gBackground != null)
            {
               this._host.removeChild(this._host.gBackground);
               this._host.gBackground = null;
            }
            this._host.gotim += 1;
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            if (this._host.cClick < 0)
            {
               this._host.cClick = 0;
            }
            if (this._host.cClick > 0)
            {
               if (this._host.ReachedCord(this._host.cMouseX, this._host.cMouseY, this._host.cMouseSX, this._host.cMouseSY, 20))
               {
                  this._host.cClick += 1;
               }
            }
            if (this._host.screen != 11 || this._host.go != 0)
            {
               this._host.arena.dispose();
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_portraits; this._host.pModel[this._host.cyc].dispose(), ++this._host.cyc)
               {
               }
               this._host.scene.freeMemory();
               if (this._host.gBackground != null)
               {
                  this._host.removeChild(this._host.gBackground);
               }
               this._host.removeChild(this._host.menuArrow[0]);
               this._host.cyc = 1;
               while (this._host.cyc <= this._host.no_boxes)
               {
                  this._host.removeChild(this._host.menuBox[this._host.cyc]);
                  this._host.menuBox[this._host.cyc] = null;
                  ++this._host.cyc;
               }
               for (this._host.cyc = 1; this._host.cyc <= 5; this._host.removeChild(this._host.menuIcon[this._host.cyc]), ++this._host.cyc)
               {
               }
               this._host.removeChild(this._host.gFed[0]);
               this._host.removeChild(this._host.gProfile);
               this._host.removeChild(this._host.gContract);
               if (this._host.go == 2)
               {
                  this._host.ReadCard(-1, 0);
                  if (this._host.optControl > 0)
                  {
                     this._host.matchPlayer = 1;
                  }
                  this._host.screen = 50;
               }
               this._host.searchChar = 0;
               if (this._host.ps5Chrome != null && this._host.ps5Chrome.parent != null)
               {
                  this._host.ps5Chrome.parent.removeChild(this._host.ps5Chrome);
                  this._host.ps5Chrome = null;
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.CharSelectScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function BindChampIcons(char:int, displayX:int, displayY:int):*
      {
         var champ:int = 0;
         for (champ = 1; champ <= 5; champ++)
         {
            if (champ <= 4 && char == this._host.fedChamp[this._host.charFed[char]][champ] || champ == 5 && char == this._host.fedBooker[this._host.charFed[char]])
            {
               this._host.menuIcon[champ].visible = true;
               this._host.menuIcon[champ].x = displayX;
               this._host.menuIcon[champ].y = displayY;
               this._host.setChildIndex(this._host.menuIcon[champ], this._host.numChildren - 1);
            }
         }
      }

      public function SelectCharacter(char:int):void
      {
         if (this._host.screenAgenda == 1 && this._host.gamMode != 2)
         {
            this._host.sProceed.play();
            this._host.editChar = char;
            this._host.screen = 60;
            this._host.editReload = 0;
         }
         if (this._host.screenAgenda == 1 && this._host.gamMode == 2)
         {
            if (this._host.charVacant[char] > 0)
            {
               if (this._host.keytim == 0)
               {
                  this._host.sBlock.play();
                  this._host.keytim = 10;
               }
            }
            else
            {
               if (this._host.fed == this._host.charFed[this._host.gamChar])
               {
                  this._host.sProceed.play();
                  this._host.editChar = char;
                  this._host.screen = 60;
                  this._host.editReload = 0;
               }
               if (this._host.fed != this._host.charFed[this._host.gamChar])
               {
                  this._host.sProceed.play();
                  this._host.negChar = char;
                  this._host.negTopic = 0;
                  this._host.fed = this._host.charFed[this._host.gamChar];
                  this._host.negSetting = 1;
                  this._host.screen = 71;
               }
            }
         }
         if (this._host.screenAgenda == 2)
         {
            if (this._host.FindInCast(char) && char != this._host.matchCast[this._host.matchCastSlot] || this._host.gamMode == 2 && this._host.charVacant[char] > 0)
            {
               if (this._host.keytim == 0)
               {
                  this._host.sBlock.play();
                  this._host.keytim = 10;
               }
            }
            else
            {
               this._host.sProceed.play();
               this._host.matchCast[this._host.matchCastSlot] = char;
               this._host.screen = 14;
            }
         }
         if (this._host.screenAgenda == 3)
         {
            if (char == this._host.fedBooker[this._host.fed])
            {
               if (this._host.keytim == 0)
               {
                  this._host.sBlock.play();
                  this._host.keytim = 10;
               }
            }
            else
            {
               this._host.sProceed.play();
               this._host.editChar = char;
               this._host.screen = 60;
            }
         }
         if (this._host.screenAgenda == 4 && char != this._host.editChar)
         {
            this._host.sProceed.play();
            if (this._host.gamMode == 0)
            {
               this._host.charRelationship[this._host.editChar][this._host.matchCastSlot] = char;
               this._host.screen = 60;
            }
            if (this._host.gamMode == 1)
            {
               if (this._host.charVacant[char] > 0 || this._host.charFed[char] == 0)
               {
                  if (this._host.keytim == 0)
                  {
                     this._host.sBlock.play();
                     this._host.keytim = 10;
                  }
               }
               else
               {
                  this._host.negChar = char;
                  this._host.negSetting = 0;
                  this._host.screen = 70;
                  this._host.gamMeetings = 3;
                  if (this._host.matchCastSlot == 1)
                  {
                     this._host.negTopic = 101;
                  }
                  else
                  {
                     this._host.negTopic = 111;
                  }
                  if (char == this._host.charRelationship[this._host.gamChar][this._host.matchCastSlot])
                  {
                     this._host.negTopic += 1;
                  }
               }
            }
            if (this._host.gamMode == 2)
            {
               if (this._host.charVacant[char] > 0 || this._host.charFed[char] != this._host.charFed[this._host.gamChar])
               {
                  if (this._host.keytim == 0)
                  {
                     this._host.sBlock.play();
                     this._host.keytim = 10;
                  }
               }
               else
               {
                  this._host.charRelationship[this._host.editChar][this._host.matchCastSlot] = char;
                  this._host.screen = 60;
               }
            }
         }
         if (this._host.screenAgenda == 4 && char == this._host.editChar)
         {
            this._host.sBack.play();
            this._host.screen = 60;
            if (this._host.gamMode == 1 && this._host.charFed[char] > 0)
            {
               if (this._host.matchCastSlot == 1 && this._host.charRelationship[this._host.gamChar][1] > 0)
               {
                  this._host.negTopic = 102;
                  this._host.negChar = this._host.charRelationship[this._host.gamChar][1];
                  this._host.negSetting = 0;
                  this._host.screen = 70;
                  this._host.gamMeetings = 3;
               }
               if (this._host.matchCastSlot == 2 && this._host.charRelationship[this._host.gamChar][2] > 0)
               {
                  this._host.negTopic = 112;
                  this._host.negChar = this._host.charRelationship[this._host.gamChar][2];
                  this._host.negSetting = 0;
                  this._host.screen = 70;
                  this._host.gamMeetings = 3;
               }
            }
            if (this._host.screen != 70)
            {
               this._host.charRelationship[this._host.editChar][this._host.matchCastSlot] = 0;
            }
         }
         if (this._host.screenAgenda == 6)
         {
            if (this._host.charVacant[char] > 0 || char == this._host.gamChar)
            {
               if (this._host.keytim == 0)
               {
                  this._host.sBlock.play();
                  this._host.keytim = 10;
               }
            }
            else
            {
               this._host.sProceed.play();
               this._host.negChar = char;
               this._host.negTopic = 0;
               this._host.negSetting = 1;
               this._host.screen = 71;
               if (this._host.charFed[char] == this._host.charFed[this._host.gamChar])
               {
                  if (this._host.charContract[char] > 0 || this._host.fed == 7)
                  {
                     this._host.screen = 70;
                     this._host.negTopic = 1001;
                     if (this._host.fed == 7)
                     {
                        this._host.negTopic = 1002;
                     }
                  }
                  else
                  {
                     this._host.screen = 71;
                     this._host.negTopic = 1;
                  }
               }
               this._host.fed = this._host.charFed[this._host.gamChar];
            }
         }
         if (this._host.screenAgenda == 7)
         {
            if (Boolean(this._host.FindInCast(char)) || this._host.gamMode == 2 && this._host.charVacant[char] > 0)
            {
               if (this._host.keytim == 0)
               {
                  this._host.sBlock.play();
                  this._host.keytim = 10;
               }
            }
            else
            {
               this._host.sProceed.play();
               this._host.cueChar[this._host.matchCastSlot] = char;
               this._host.screen = 14;
            }
         }
         if (this._host.screenAgenda == 8)
         {
            if (char == this._host.gamChar || this._host.charVacant[char] > 0)
            {
               if (this._host.keytim == 0)
               {
                  this._host.sBlock.play();
                  this._host.keytim = 10;
               }
            }
            else
            {
               this._host.sProceed.play();
               this._host.screen = 72;
               this._host.negChar = char;
               this._host.negTopic = 1;
               this._host.negSetting = this._host.RndOr(0, 2);
            }
         }
      }

      public function MatchSetupScreen(event:Event):void
      {
         var colour:uint = 0;
         var reportedCosts:int = 0;
         if (this._host.screenPaused == 0)
         {
            this._host.ResetText();
            if (this._host.mouseX >= 0 && this._host.mouseX <= this._host.screenWidth)
            {
               this._host.cMouseX = this._host.mouseX;
            }
            if (this._host.mouseY >= 0 && this._host.mouseY <= this._host.screenHeight)
            {
               this._host.cMouseY = this._host.mouseY;
            }
            if (this._host.optGamepad > 0)
            {
               this._host.NavigateMenu();
            }
            if (this._host.screenPage == 2 && this._host.optGamepad > 0)
            {
               if (this._host.padRightStickX[1] != 0 || this._host.padRightStickY[1] != 0)
               {
                  if (this._host.moveFoc != this._host.foc)
                  {
                     this._host.moveFoc = this._host.foc;
                     this._host.nameOldX[this._host.moveFoc] = this._host.nameX[this._host.moveFoc];
                     this._host.nameOldY[this._host.moveFoc] = this._host.nameY[this._host.moveFoc];
                     this._host.cMouseSX = this._host.nameX[this._host.moveFoc];
                     this._host.cMouseSY = this._host.nameY[this._host.moveFoc];
                  }
                  this._host.cClick = 2;
                  this._host.cMouseX = this._host.nameX[this._host.moveFoc] + this._host.padRightStickX[1] * 20;
                  this._host.cMouseY = this._host.nameY[this._host.moveFoc] + this._host.padRightStickY[1] * 20;
               }
               else if (this._host.moveFoc > 0 && this._host.oldStick != 0)
               {
                  this._host.cClick = -1;
                  this._host.cMouseX = this._host.nameX[this._host.moveFoc];
                  this._host.cMouseY = this._host.nameY[this._host.moveFoc];
               }
            }
            this._host.oldStick = this._host.padRightStickX[1] + this._host.padRightStickY[1];
            if (this._host.screenPage >= 2 && this._host.screenPage <= 5)
            {
               this._host.lastPage = this._host.screenPage;
            }
            if (this._host.ps5MatchSetup == null && this._host.cClick == 1 && this._host.cMouseY <= 40 * this._host.resY && this._host.keytim <= 0)
            {
               this._host.listX = -48;
               this._host.cyc = 1;
               while (this._host.cyc <= 6)
               {
                  this._host.listX += 100;
                  if (Math.abs(this._host.cMouseX - this._host.listX * this._host.resX) < 50 * this._host.resX && this._host.screenPage != this._host.cyc)
                  {
                     this._host.ChangeTab(this._host.cyc);
                  }
                  ++this._host.cyc;
               }
            }
            if (this._host.padLeftShoulder[1] > 0 && this._host.keytim <= 0)
            {
               this._host.cyc = this._host.screenPage - 1;
               if (this._host.cyc < 1)
               {
                  this._host.cyc = 1;
               }
               if (this._host.screenPage != this._host.cyc)
               {
                  this._host.ChangeTab(this._host.cyc);
               }
            }
            if (this._host.padRightShoulder[1] > 0 && this._host.keytim <= 0)
            {
               this._host.cyc = this._host.screenPage + 1;
               if (this._host.cyc > 6)
               {
                  this._host.cyc = 6;
               }
               if (this._host.screenPage != this._host.cyc)
               {
                  this._host.ChangeTab(this._host.cyc);
               }
            }
            if (this._host.cExit > 0)
            {
               this._host.ChangeTab(1);
            }
            if (this._host.cAccess > 0)
            {
               this._host.ChangeTab(6);
            }
            if (this._host.screenPage == 2 && this._host.go == 0 || this._host.gotim < 0 && this._host.lastPage == 2)
            {
               this._host.DrawMatchText();
               this._host.cyc = 1;
               while (this._host.cyc <= this._host.no_names)
               {
                  this._host.nameBox[this._host.cyc].visible = true;
                  this._host.setChildIndex(this._host.nameBox[this._host.cyc], this._host.numChildren - 1);
                  this._host.nameBox[this._host.cyc].Name.textColor = 14145495;
                  if (this._host.ps5MatchSetup == null && this._host.gotim > 5)
                  {
                     if (Math.abs(this._host.cMouseX - this._host.nameX[this._host.cyc]) < 100 * this._host.nameScale[this._host.cyc] && Math.abs(this._host.cMouseY - this._host.nameY[this._host.cyc]) < 16 * this._host.nameScale[this._host.cyc])
                     {
                        if (this._host.cClick == 1)
                        {
                           this._host.sBrowse.play();
                           this._host.foc = this._host.cyc;
                           this._host.moveFoc = this._host.cyc;
                           this._host.nameOldX[this._host.cyc] = this._host.nameX[this._host.cyc];
                           this._host.nameOldY[this._host.cyc] = this._host.nameY[this._host.cyc];
                        }
                        if (this._host.cClick < 0 && this._host.GetDistance(this._host.cMouseX, this._host.cMouseY, this._host.cMouseSX, this._host.cMouseSY) <= 5)
                        {
                           this._host.sProceed.play();
                           this._host.go = 3;
                           this._host.matchCastSlot = this._host.foc;
                        }
                     }
                     if (this._host.foc == this._host.cyc && Boolean(this._host.ButtonPressed(1)))
                     {
                        this._host.sProceed.play();
                        this._host.go = 3;
                        this._host.matchCastSlot = this._host.foc;
                     }
                  }
                  if (this._host.cClick > 0 && this._host.moveFoc == this._host.cyc)
                  {
                     this._host.nameX[this._host.cyc] = this._host.nameOldX[this._host.cyc] + (this._host.cMouseX - this._host.cMouseSX);
                     this._host.nameY[this._host.cyc] = this._host.nameOldY[this._host.cyc] + (this._host.cMouseY - this._host.cMouseSY);
                  }
                  if (this._host.moveFoc > 0 && this._host.moveFoc != this._host.cyc)
                  {
                     if (Math.abs(this._host.nameX[this._host.moveFoc] - this._host.nameX[this._host.cyc]) < 100 * this._host.nameScale[this._host.cyc] && Math.abs(this._host.nameY[this._host.moveFoc] - this._host.nameY[this._host.cyc]) < 16 * this._host.nameScale[this._host.cyc])
                     {
                        this._host.nameBox[this._host.cyc].Name.textColor = 65280;
                        if (this._host.cClick < 0)
                        {
                           this._host.sSwing.play();
                           this._host.matchCast[this._host.cyc] = this._host.matchCast[this._host.moveFoc];
                           this._host.matchCast[this._host.moveFoc] = this._host.pChar[this._host.cyc];
                           this._host.pChar[this._host.cyc] = this._host.matchCast[this._host.cyc];
                           this._host.pChar[this._host.moveFoc] = this._host.matchCast[this._host.moveFoc];
                           this._host.nameBox[this._host.cyc].Name.text = this._host.charName[this._host.pChar[this._host.cyc]];
                           this._host.ResizeTextfield(this._host.nameBox[this._host.cyc].Name, 0, 0, 14);
                           this._host.nameBox[this._host.moveFoc].Name.text = this._host.charName[this._host.pChar[this._host.moveFoc]];
                           this._host.ResizeTextfield(this._host.nameBox[this._host.moveFoc].Name, 0, 0, 14);
                           this._host.nameX[this._host.moveFoc] = this._host.nameOldX[this._host.moveFoc];
                           this._host.nameY[this._host.moveFoc] = this._host.nameOldY[this._host.moveFoc];
                           this._host.moveFoc = 0;
                        }
                     }
                  }
                  if (this._host.moveFoc == this._host.cyc || this._host.optGamepad > 0 && this._host.foc == this._host.cyc)
                  {
                     this._host.nameBox[this._host.cyc].Name.textColor = 16777215;
                  }
                  this._host.nameBox[this._host.cyc].x = this._host.nameX[this._host.cyc];
                  this._host.nameBox[this._host.cyc].y = this._host.nameY[this._host.cyc];
                  ++this._host.cyc;
               }
               if (this._host.cClick <= 0 && this._host.moveFoc > 0)
               {
                  if (this._host.GetDistance(this._host.nameX[this._host.moveFoc], this._host.nameY[this._host.moveFoc], this._host.nameOldX[this._host.moveFoc], this._host.nameOldY[this._host.moveFoc]) > 10)
                  {
                     this._host.sSwing.play();
                  }
                  this._host.nameX[this._host.moveFoc] = this._host.nameOldX[this._host.moveFoc];
                  this._host.nameY[this._host.moveFoc] = this._host.nameOldY[this._host.moveFoc];
                  this._host.moveFoc = 0;
               }
            }
            else
            {
               this._host.cyc = 1;
               while (this._host.cyc <= this._host.no_names)
               {
                  this._host.nameBox[this._host.cyc].visible = false;
                  ++this._host.cyc;
               }
            }
            if (this._host.screenPage == 3 || this._host.gotim < 0 && this._host.lastPage == 3)
            {
               this._host.n = 1;
               this._host.promoCategory = this._host.BrowseOption(this._host.promoCategory, this._host.n, 1, 3, 0, 4, 1);
               this._host.menuVariable[this._host.n] = this._host.promoCategoryName[this._host.promoCategory];
               this._host.n = 2;
               this._host.promoScript = this._host.BrowseOption(this._host.promoScript, this._host.n, 1, 2, 0, this._host.promoLib[this._host.promoCategory].length - 1, 1);
               if (this._host.menuClicked[2] != 0 && this._host.promoCategory == 0)
               {
                  this._host.promoCategory = 1;
                  this._host.promoScript = 1;
               }
               this._host.matchStartPromo = this._host.promoLib[this._host.promoCategory][this._host.promoScript];
               this._host.menuVariable[this._host.n] = this._host.promoTitle[this._host.matchStartPromo];
               if (this._host.menuClicked[1] != 0 || this._host.menuClicked[2] != 0)
               {
                  this._host.CastActors(this._host.matchStartPromo);
               }
               if (this._host.matchStartPromo > 0)
               {
                  this._host.stringer = this._host.promoExplain[this._host.matchStartPromo];
                  this._host.stringer = this._host.stringer.replace("P1", this._host.charName[this._host.promoChar[1]]);
                  this._host.stringer = this._host.stringer.replace("P2", this._host.charName[this._host.promoChar[2]]);
                  this._host.stringer = this._host.stringer.replace("P3", this._host.charName[this._host.promoChar[3]]);
                  this._host.stringer = this._host.stringer.replace("P4", this._host.charName[this._host.promoChar[4]]);
                  this._host.DisplayText(4, this._host.stringer, 300 * this._host.resX, this._host.menuBox[2].y + 40 * this._host.resY, 1, this._host.fontComic, 14, 1, 10027008, 10027008, 100);
               }
               if (this._host.optIntruders > 0)
               {
                  this._host.DisplayText(5, "Interferences", 300 * this._host.resX, 225 * this._host.resY, 1, this._host.fontRevolution, 20, 1, 0, 0, 100);
                  this._host.count = 1;
                  while (this._host.count <= 3)
                  {
                     this._host.n = 1 + this._host.count * 2;
                     if (this._host.cueChar[this._host.count] > 0)
                     {
                        this._host.menuVariable[this._host.n] = this._host.charName[this._host.cueChar[this._host.count]];
                     }
                     else
                     {
                        this._host.menuVariable[this._host.n] = "Anyone";
                     }
                     if (this._host.ps5MatchSetup == null && this._host.gotim > 5)
                     {
                        if (this._host.menuClicked[this._host.n] != 0)
                        {
                           this._host.sSignature.play();
                           this._host.matchCastSlot = this._host.count;
                           this._host.go = 4;
                        }
                        if (this._host.foc == this._host.n && Boolean(this._host.ButtonPressed(1)))
                        {
                           this._host.sSignature.play();
                           this._host.matchCastSlot = this._host.count;
                           this._host.go = 4;
                        }
                     }
                     this._host.n += 1;
                     this._host.DisplayText(this._host.count, "@", 300 * this._host.resX, this._host.menuBox[this._host.n].y, 1, this._host.fontComic, 18, 0, 0, 0, 100);
                     if (this._host.matchTimeLim > 0)
                     {
                        this._host.max = this._host.matchTimeLim;
                     }
                     else
                     {
                        this._host.max = 60;
                     }
                     this._host.cueMins[this._host.count] = this._host.BrowseOption(this._host.cueMins[this._host.count], this._host.n, 1, 2, 0, this._host.max, 0);
                     this._host.menuVariable[this._host.n] = "Anytime";
                     if (this._host.cueMins[this._host.count] == 1)
                     {
                        this._host.menuVariable[this._host.n] = this._host.cueMins[this._host.count] + " minute";
                     }
                     if (this._host.cueMins[this._host.count] > 1)
                     {
                        this._host.menuVariable[this._host.n] = this._host.cueMins[this._host.count] + " minutes";
                     }
                     ++this._host.count;
                  }
               }
            }
            if (this._host.screenPage == 4 || this._host.gotim < 0 && this._host.lastPage == 4)
            {
               this._host.n = 1;
               this._host.matchPreset = this._host.BrowseOption(this._host.matchPreset, this._host.n, 1, 2, 0, this._host.no_matches, 1);
               this._host.menuVariable[this._host.n] = this._host.textMatch[this._host.matchPreset];
               if (this._host.menuClicked[1] != 0)
               {
                  this._host.GetMatchRules(this._host.matchPreset);
               }
               this._host.n = 2;
               this._host.matchTeams = this._host.BrowseOption(this._host.matchTeams, this._host.n, 1, 3, -1, 2, 1);
               if (this._host.matchTeams < 0)
               {
                  this._host.menuVariable[this._host.n] = "Intervals";
               }
               else
               {
                  this._host.menuVariable[this._host.n] = this._host.textFormat[this._host.matchTeams];
               }
               if (this._host.gamMode == 2 && this._host.optCastLimit > this._host.fedSize[this._host.fed])
               {
                  this._host.optCastLimit = this._host.fedSize[this._host.fed];
               }
               this._host.n = 3;
               this._host.no_wrestlers = this._host.BrowseOption(this._host.no_wrestlers, this._host.n, 1, 2, 2, this._host.optCastLimit, 0);
               if (this._host.no_wrestlers + this._host.no_refs > this._host.optCastLimit)
               {
                  this._host.no_wrestlers = this._host.optCastLimit - this._host.no_refs;
               }
               this._host.menuVariable[this._host.n] = this._host.no_wrestlers;
               this._host.n = 4;
               this._host.matchRules = this._host.BrowseOption(this._host.matchRules, this._host.n, 1, 3, 0, 2, 1);
               this._host.menuVariable[this._host.n] = this._host.textRules[this._host.matchRules];
               this._host.n = 5;
               this._host.no_refs = this._host.BrowseOption(this._host.no_refs, this._host.n, 1, 3, 0, 2, 0);
               if (this._host.no_wrestlers + this._host.no_refs > this._host.optCastLimit)
               {
                  this._host.no_refs = this._host.optCastLimit - this._host.no_wrestlers;
               }
               this._host.menuVariable[this._host.n] = this._host.no_refs;
               this._host.n = 6;
               this._host.matchType = this._host.BrowseOption(this._host.matchType, this._host.n, 1, 3, 0, 5, 1);
               this._host.menuVariable[this._host.n] = this._host.textAim[this._host.matchType];
               this._host.n = 7;
               this._host.matchTimeLim = this._host.BrowseOption(this._host.matchTimeLim, this._host.n, 1, 2, 0, 60, 0);
               if (this._host.matchTimeLim > 0)
               {
                  this._host.menuVariable[this._host.n] = this._host.matchTimeLim + " mins";
               }
               else
               {
                  this._host.menuVariable[this._host.n] = "None";
               }
               this._host.n = 8;
               this._host.matchPins = this._host.BrowseOption(this._host.matchPins, this._host.n, 1, 5, 0, 1, 1);
               this._host.menuVariable[this._host.n] = this._host.matchPins;
               this._host.n = 9;
               this._host.matchSubs = this._host.BrowseOption(this._host.matchSubs, this._host.n, 1, 5, 0, 1, 1);
               this._host.menuVariable[this._host.n] = this._host.matchSubs;
               this._host.n = 10;
               this._host.matchSmashes = this._host.BrowseOption(this._host.matchSmashes, this._host.n, 1, 5, 0, 1, 1);
               this._host.menuVariable[this._host.n] = this._host.matchSmashes;
               this._host.n = 11;
               this._host.matchBlood = this._host.BrowseOption(this._host.matchBlood, this._host.n, 1, 5, 0, 1, 1);
               this._host.menuVariable[this._host.n] = this._host.matchBlood;
               this._host.n = 12;
               this._host.matchCountOuts = this._host.BrowseOption(this._host.matchCountOuts, this._host.n, 1, 3, 0, 4, 1);
               this._host.menuVariable[this._host.n] = this._host.textCountOuts[this._host.matchCountOuts];
               this._host.n = 13;
               this._host.matchKOs = this._host.BrowseOption(this._host.matchKOs, this._host.n, 1, 3, 0, 2, 1);
               this._host.menuVariable[this._host.n] = this._host.textKOs[this._host.matchKOs];
               this._host.n = 14;
               this._host.matchReward = this._host.BrowseOption(this._host.matchReward, this._host.n, 1, 3, -1, 6, 1);
               if (this._host.matchReward < 0)
               {
                  this._host.menuVariable[this._host.n] = "Non-Title";
               }
               else
               {
                  this._host.menuVariable[this._host.n] = this._host.textReward[this._host.matchReward];
               }
               this._host.DisplayText(1, this._host.DescribeRules(1), 300 * this._host.resX, 355 * this._host.resY, 1, this._host.fontComic, 14, 1, 10027008, 10027008, 100);
               this._host.DisplayText(2, this._host.DescribeRules(2), 300 * this._host.resX, 375 * this._host.resY, 1, this._host.fontComic, 14, 1, 10027008, 10027008, 100);
            }
            this._host.gCash.visible = false;
            if (this._host.screenPage == 5 || this._host.gotim < 0 && this._host.lastPage == 5)
            {
               this._host.count = 1;
               while (this._host.count <= this._host.no_boxes)
               {
                  this._host.menuActive[this._host.count] = 1;
                  ++this._host.count;
               }
               colour = 153;
               this._host.n = 1;
               this._host.arenaShape = this._host.BrowseOption(this._host.arenaShape, this._host.n, 1, 3, -4, 2, 1);
               if (this._host.arenaShape == 2)
               {
                  this._host.menuVariable[this._host.n] = "Hall";
               }
               if (this._host.arenaShape == 1)
               {
                  this._host.menuVariable[this._host.n] = "Stadium";
               }
               if (this._host.arenaShape == 0)
               {
                  this._host.menuVariable[this._host.n] = "Locker Room";
               }
               if (this._host.arenaShape == -1)
               {
                  this._host.menuVariable[this._host.n] = "Office";
               }
               if (this._host.arenaShape == -2)
               {
                  this._host.menuVariable[this._host.n] = "Gym";
               }
               if (this._host.arenaShape == -3)
               {
                  this._host.menuVariable[this._host.n] = "Christmas";
               }
               if (this._host.arenaShape == -4)
               {
                  this._host.menuVariable[this._host.n] = "Press Conference";
               }
               if (this._host.arenaShape <= 0)
               {
                  this._host.menuActive[14] = 0;
               }
               if (this._host.arenaShape == 1)
               {
                  this._host.max = this._host.no_decors;
               }
               else
               {
                  this._host.max = this._host.no_decors - 2;
               }
               this._host.n = 2;
               this._host.arenaDecor = this._host.BrowseOption(this._host.arenaDecor, this._host.n, 1, 3, 0, this._host.max, 1);
               this._host.menuVariable[this._host.n] = this._host.textDecor[this._host.arenaDecor];
               this._host.n = 3;
               this._host.ringShape = this._host.BrowseOption(this._host.ringShape, this._host.n, 1, 3, 0, 4, 1);
               this._host.menuVariable[this._host.n] = this._host.textRingShape[this._host.ringShape];
               if (this._host.ringShape <= 0)
               {
                  this._host.count = 4;
                  while (this._host.count <= 13)
                  {
                     this._host.menuActive[this._host.count] = 0;
                     ++this._host.count;
                  }
               }
               this._host.n = 4;
               this._host.ringSize = this._host.BrowseOption(this._host.ringSize, this._host.n, 0.01, 1, 0.25, 1, 0);
               this._host.menuVariable[this._host.n] = Math.round(this._host.ringSize * 100) + "%";
               this._host.n = 5;
               this._host.arenaRopes = this._host.BrowseOption(this._host.arenaRopes, this._host.n, 1, 3, 0, this._host.no_rope_colours + this._host.no_rope_combos, 1);
               this._host.menuVariable[this._host.n] = this._host.textRopes[this._host.arenaRopes];
               if (this._host.arenaRopes == 0)
               {
                  this._host.menuActive[7] = 0;
                  this._host.menuActive[8] = 0;
               }
               this._host.menuBox[this._host.n].ValueText.textColor = colour;
               if (this._host.arenaRopes == 1)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaRopes == 2)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16711680;
               }
               if (this._host.arenaRopes == 3)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 255;
               }
               if (this._host.arenaRopes == 4)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 0;
               }
               if (this._host.arenaRopes == 5)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16772608;
               }
               if (this._host.arenaRopes == 6)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 56576;
               }
               if (this._host.arenaRopes == 7)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16755200;
               }
               if (this._host.arenaRopes == 8)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 8978589;
               }
               if (this._host.arenaRopes == 9)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 2666743;
               }
               this._host.n = 6;
               this._host.arenaCage = this._host.BrowseOption(this._host.arenaCage, this._host.n, 1, 3, 0, this._host.no_cages, 1);
               this._host.menuVariable[this._host.n] = this._host.textCage[this._host.arenaCage];
               this._host.n = 7;
               this._host.arenaPosts = this._host.BrowseOption(this._host.arenaPosts, this._host.n, 1, 3, 1, this._host.no_posts, 1);
               this._host.menuVariable[this._host.n] = this._host.textCorner[this._host.arenaPosts];
               if (this._host.menuClicked[this._host.n] != 0 && this._host.menuActive[this._host.n] > 0)
               {
                  this._host.arenaPads = this._host.arenaPosts + 3;
                  this._host.arenaApron = this._host.arenaPosts;
               }
               this._host.menuBox[this._host.n].ValueText.textColor = colour;
               if (this._host.arenaPosts == 1)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 0;
               }
               if (this._host.arenaPosts == 2)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaPosts == 3)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 255;
               }
               this._host.n = 8;
               this._host.arenaPads = this._host.BrowseOption(this._host.arenaPads, this._host.n, 1, 3, 1, this._host.no_pads, 1);
               this._host.menuVariable[this._host.n] = this._host.textCorner[this._host.arenaPads];
               this._host.menuBox[this._host.n].ValueText.textColor = colour;
               if (this._host.arenaPads == 1 || this._host.arenaPads == 4)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaPads == 2 || this._host.arenaPads == 5)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaPads == 3 || this._host.arenaPads == 6)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               this._host.n = 9;
               this._host.arenaApron = this._host.BrowseOption(this._host.arenaApron, this._host.n, 1, 3, 1, this._host.no_aprons, 1);
               this._host.menuVariable[this._host.n] = this._host.textApronColour[this._host.arenaApron];
               if (this._host.menuClicked[this._host.n] != 0 && this._host.menuActive[this._host.n] > 0)
               {
                  if (this._host.arenaApron == 1 || this._host.arenaApron >= 2 && this._host.arenaApron <= 3 && this._host.ringShape != 2 && this._host.ringShape != 3)
                  {
                     this._host.arenaTrim = 1;
                  }
                  else
                  {
                     this._host.arenaTrim = 0;
                  }
               }
               this._host.menuBox[this._host.n].ValueText.textColor = colour;
               if (this._host.arenaApron == 1)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaApron == 2)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaApron == 3)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaApron == 4)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaApron == 5)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaApron == 6)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaApron == 7)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               this._host.n = 10;
               this._host.wrestlemaniaLogo = this._host.BrowseOption(this._host.wrestlemaniaLogo, this._host.n, 1, 5, 0, 1, 1);
               if (this._host.wrestlemaniaLogo > 0)
               {
                  this._host.menuVariable[this._host.n] = "On";
               }
               else
               {
                  this._host.menuVariable[this._host.n] = "Off";
               }
               this._host.n = 11;
               this._host.arenaTrim = this._host.BrowseOption(this._host.arenaTrim, this._host.n, 1, 5, 0, 1, 1);
               if (this._host.arenaTrim > 0)
               {
                  this._host.menuVariable[this._host.n] = "On";
               }
               else
               {
                  this._host.menuVariable[this._host.n] = "Off";
               }
               this._host.menuBox[this._host.n].ValueText.textColor = colour;
               if (this._host.arenaTrim > 0)
               {
                  if (this._host.arenaApron == 1)
                  {
                     this._host.menuBox[this._host.n].ValueText.textColor = 0;
                  }
                  if (this._host.arenaApron == 2)
                  {
                     this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
                  }
                  if (this._host.arenaApron == 3)
                  {
                     this._host.menuBox[this._host.n].ValueText.textColor = 255;
                  }
               }
               this._host.n = 12;
               this._host.arenaCanvas = this._host.BrowseOption(this._host.arenaCanvas, this._host.n, 1, 3, 1, this._host.no_canvases, 1);
               this._host.menuVariable[this._host.n] = this._host.textCanvas[this._host.arenaCanvas];
               if (this._host.arenaCanvas == 1)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaCanvas == 2)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaCanvas == 3)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaCanvas == 4)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               if (this._host.arenaCanvas == 5)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 16777215;
               }
               this._host.n = 13;
               this._host.arenaMat = this._host.BrowseOption(this._host.arenaMat, this._host.n, 1, 3, 0, this._host.no_mats, 1);
               this._host.menuVariable[this._host.n] = this._host.textMat[this._host.arenaMat];
               this._host.menuBox[this._host.n].ValueText.textColor = colour;
               if (this._host.arenaMat == 1)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 0;
               }
               if (this._host.arenaMat == 2)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 6702114;
               }
               if (this._host.arenaMat == 3)
               {
                  this._host.menuBox[this._host.n].ValueText.textColor = 255;
               }
               this._host.n = 14;
               this._host.optCrowd = this._host.BrowseOption(this._host.optCrowd, this._host.n, 1, 5, 1, this._host.no_arenas + 1, 1);
               this._host.menuVariable[this._host.n] = this._host.textCrowdQuality[this._host.optCrowd];
               this._host.n = 15;
               if (this._host.gamMode > 0)
               {
                  this._host.menuActive[this._host.n] = 0;
               }
               this._host.arenaCrowd = this._host.BrowseOption(this._host.arenaCrowd, this._host.n, 10, 2, 0, 100, 0);
               this._host.menuVariable[this._host.n] = this._host.arenaCrowd + "%";
               if (this._host.gamMode > 0)
               {
                  this._host.menuVariable[this._host.n] = this._host.DisplayFigure(this._host.gamAttendance);
               }
               this._host.n = 17;
               this._host.DisplayText(1, "X", this._host.menuBox[this._host.n].x - 65 * this._host.resX, this._host.menuBox[this._host.n].y, 1, this._host.fontComic, 18, 0, 0, 0, 100);
               this._host.DisplayText(2, "X", this._host.menuBox[this._host.n].x + 65 * this._host.resX, this._host.menuBox[this._host.n].y, 1, this._host.fontComic, 18, 0, 0, 0, 100);
               this._host.n = 20;
               this._host.DisplayText(3, "X", this._host.menuBox[this._host.n].x - 65 * this._host.resX, this._host.menuBox[this._host.n].y, 1, this._host.fontComic, 18, 0, 0, 0, 100);
               this._host.DisplayText(4, "X", this._host.menuBox[this._host.n].x + 65 * this._host.resX, this._host.menuBox[this._host.n].y, 1, this._host.fontComic, 18, 0, 0, 0, 100);
               this._host.n = 16;
               this._host.no_items = this._host.BrowseOption(this._host.no_items, this._host.n, 1, 1, 0, 30, 0);
               this._host.menuVariable[this._host.n] = this._host.no_items;
               this._host.n = 17;
               this._host.itemSelection = this._host.BrowseOption(this._host.itemSelection, this._host.n, 1, 2, 0, this._host.no_itemtypes, 1);
               if (this._host.itemSelection > 0)
               {
                  this._host.menuVariable[this._host.n] = this._host.Pluralize(this._host.iName[this._host.itemSelection]);
               }
               else
               {
                  this._host.menuVariable[this._host.n] = "Furniture";
               }
               this._host.n = 18;
               this._host.itemLayout = this._host.BrowseOption(this._host.itemLayout, this._host.n, 1, 3, 0, 2, 1);
               this._host.menuVariable[this._host.n] = this._host.textLayout[this._host.itemLayout];
               this._host.n = 19;
               this._host.no_weaps = this._host.BrowseOption(this._host.no_weaps, this._host.n, 1, 1, 0, 50, 0);
               this._host.menuVariable[this._host.n] = this._host.no_weaps;
               this._host.n = 20;
               this._host.weapSelection = this._host.BrowseOption(this._host.weapSelection, this._host.n, 1, 2, 0, this._host.no_weaptypes, 1);
               if (this._host.weapSelection > 0)
               {
                  this._host.menuVariable[this._host.n] = this._host.Pluralize(this._host.weapName[this._host.weapSelection]);
               }
               else
               {
                  this._host.menuVariable[this._host.n] = "Weapons";
               }
               this._host.n = 21;
               this._host.weapLayout = this._host.BrowseOption(this._host.weapLayout, this._host.n, 1, 3, 0, 2, 1);
               this._host.menuVariable[this._host.n] = this._host.textLayout[this._host.weapLayout];
               reportedCosts = 0;
               if (this._host.gamMode == 2)
               {
                  reportedCosts = this._host.gamProduction + this._host.ArenaCosts();
               }
               if (reportedCosts > 0)
               {
                  this._host.gCash.visible = true;
                  this._host.gCash.SumText.text = "$" + this._host.DisplayFigure(reportedCosts);
                  this._host.gCash.SumOutline.text = this._host.gCash.SumText.text;
                  this._host.fontResize = new TextFormat();
                  this._host.fontResize.bold = true;
                  this._host.gCash.SumText.setTextFormat(this._host.fontResize);
                  this._host.gCash.SumOutline.setTextFormat(this._host.fontResize);
               }
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            this._host.MenuCycle();
            if (this._host.ps5Editor != null)
            {
               this._host.ps5Editor.applyPendingActions();
            }
            if (this._host.ps5MatchSetup != null)
            {
               this._host.ps5MatchSetup.applyPendingActions();
               this._host.ps5MatchSetup.syncAndRender();
            }
            if (this._host.gPen != null && this._host.ps5MatchSetup == null)
            {
               this._host.gPen.x = this._host.cMouseX;
               this._host.gPen.y = this._host.cMouseY;
               if (this._host.gPen.x < this._host.screenWidth / 2)
               {
                  this._host.gPen.scaleX = -1;
               }
               else
               {
                  this._host.gPen.scaleX = 1;
               }
               this._host.setChildIndex(this._host.gPen, this._host.numChildren - 1);
            }
            if (this._host.cClick > 0)
            {
               this._host.cClick += 1;
            }
            if (this._host.cClick < 0)
            {
               this._host.cClick = 0;
            }
            if (this._host.gotim < 0)
            {
               --this._host.gotim;
            }
            else
            {
               this._host.gotim += 1;
            }
            if (this._host.screenPage == 1 && this._host.gotim <= -3)
            {
               this._host.go = -1;
            }
            if (this._host.screenPage == 6 && this._host.gotim <= -3)
            {
               this._host.go = 1;
            }
            if (this._host.go != 0)
            {
               trace("Reloading page");
               this._host.removeChild(this._host.gBackground);
               this._host.removeChild(this._host.gTabs);
               this._host.cyc = 1;
               while (this._host.cyc <= this._host.no_names)
               {
                  this._host.removeChild(this._host.nameBox[this._host.cyc]);
                  ++this._host.cyc;
               }
               if (this._host.no_boxes > 0)
               {
                  this._host.cyc = 1;
                  while (this._host.cyc <= this._host.no_boxes)
                  {
                     this._host.removeChild(this._host.menuBox[this._host.cyc]);
                     this._host.menuBox[this._host.cyc] = null;
                     ++this._host.cyc;
                  }
               }
               this._host.removeChild(this._host.gCash);
               this._host.removeChild(this._host.gPen);
               if (this._host.go < 0)
               {
                  if (this._host.gamMode == 2)
                  {
                     this._host.screen = 13;
                  }
                  else
                  {
                     this._host.screen = 1;
                  }
               }
               if (this._host.go == 1)
               {
                  if (this._host.optControl > 0)
                  {
                     this._host.matchPlayer = 1;
                  }
                  if (this._host.gamMode == 2)
                  {
                     this._host.gamProduction += this._host.ArenaCosts();
                     this._host.SaveArena();
                     this._host.BackupArena();
                     this._host.PrepareMatchAd();
                  }
                  this._host.screen = 50;
               }
               if (this._host.go == 2)
               {
                  this._host.screen = 14;
               }
               if (this._host.go == 3)
               {
                  this._host.screen = 11;
                  this._host.screenAgenda = 2;
                  this._host.fed = this._host.charFed[this._host.matchCast[this._host.matchCastSlot]];
               }
               if (this._host.go == 4)
               {
                  this._host.screen = 11;
                  this._host.screenAgenda = 7;
                  if (this._host.gamMode != 2)
                  {
                     if (this._host.cueChar[this._host.matchCastSlot] == 0)
                     {
                        this._host.cueChar[this._host.matchCastSlot] = this._host.Rnd(1, this._host.no_chars);
                     }
                     this._host.fed = this._host.charFed[this._host.cueChar[this._host.matchCastSlot]];
                  }
               }
               if (this._host.go == 5)
               {
                  if (this._host.gamMode == 0)
                  {
                     if (this._host.Rnd(0, 1) == 0)
                     {
                        this._host.fed = 0;
                     }
                     else
                     {
                        this._host.fed = this._host.Rnd(1, this._host.no_feds);
                     }
                  }
                  this._host.GenerateExhibition(this._host.fed);
                  this._host.screen = 14;
               }
               if (this._host.ps5Chrome != null && this._host.ps5Chrome.parent != null)
               {
                  this._host.ps5Chrome.parent.removeChild(this._host.ps5Chrome);
                  this._host.ps5Chrome = null;
               }
               if (this._host.ps5MatchSetup != null)
               {
                  this._host.ps5MatchSetup.destroy();
                  this._host.ps5MatchSetup = null;
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.MatchSetupScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function ChangeTab(newPage:int):void
      {
         if (this._host.screenPage != newPage)
         {
            if (newPage == 3)
            {
               this._host.matchStartPromo = this._host.promoLib[this._host.promoCategory][this._host.promoScript];
               if (this._host.matchStartPromo > 0)
               {
                  this._host.CastActors(this._host.matchStartPromo);
               }
            }
            if (newPage == 4)
            {
               this._host.oldWrestlerCount = this._host.no_wrestlers;
               this._host.oldRefCount = this._host.no_refs;
            }
            if (this._host.screenPage == 4)
            {
               this._host.no_plays = this._host.no_wrestlers + this._host.no_refs;
               if (this._host.no_wrestlers != this._host.oldWrestlerCount)
               {
                  if (this._host.oldRefCount > 0)
                  {
                     this._host.matchCast[this._host.no_wrestlers + 1] = this._host.matchCast[this._host.oldWrestlerCount + 1];
                     this._host.matchCast[this._host.oldWrestlerCount + 1] = 0;
                     trace("Adjusting referee slot because no_wrestlers changed");
                  }
                  if (this._host.oldRefCount > 1)
                  {
                     this._host.matchCast[this._host.no_wrestlers + 2] = this._host.matchCast[this._host.oldWrestlerCount + 2];
                     this._host.matchCast[this._host.oldWrestlerCount + 2] = 0;
                  }
               }
            }
            if ((this._host.screenPage == 4 || this._host.screenPage == 5) && newPage != this._host.screenPage)
            {
               this._host.ConsistentRules();
            }
            this._host.screenPage = newPage;
            this._host.UpdateTabs();
            this._host.keytim = 5;
            if (newPage == 1)
            {
               this._host.sTrash.play();
               this._host.gotim = -1;
            }
            if (newPage == 2)
            {
               this._host.go = 2;
            }
            if (newPage >= 3 && newPage <= 5)
            {
               this._host.sPage.play();
               this._host.ChangeMenu();
               this._host.foc = 1;
            }
            if (newPage == 6)
            {
               this._host.sSignature.play();
               this._host.gotim = -1;
            }
         }
      }

      public function UpdateTabs():void
      {
         this._host.gTabs.gotoAndStop(this._host.screenPage);
         this._host.gTabs.TabFront.cacheAsBitmap = true;
         this._host.gTabs.TabMask.cacheAsBitmap = true;
         this._host.gTabs.TabFront.mask = this._host.gTabs.TabMask;
         if (this._host.screenPage == 1)
         {
            this._host.gTabs.Label01.visible = true;
         }
         else
         {
            this._host.gTabs.Label01.visible = false;
         }
         if (this._host.screenPage == 2)
         {
            this._host.gTabs.Label02.visible = true;
         }
         else
         {
            this._host.gTabs.Label02.visible = false;
         }
         if (this._host.screenPage == 3)
         {
            this._host.gTabs.Label03.visible = true;
         }
         else
         {
            this._host.gTabs.Label03.visible = false;
         }
         if (this._host.screenPage == 4)
         {
            this._host.gTabs.Label04.visible = true;
         }
         else
         {
            this._host.gTabs.Label04.visible = false;
         }
         if (this._host.screenPage == 5)
         {
            this._host.gTabs.Label05.visible = true;
         }
         else
         {
            this._host.gTabs.Label05.visible = false;
         }
         if (this._host.screenPage == 6)
         {
            this._host.gTabs.Label06.visible = true;
         }
         else
         {
            this._host.gTabs.Label06.visible = false;
         }
         if (this._host.optGamepad > 0 && this._host.gTabs.L02 != null)
         {
            if (this._host.screenPage == 2)
            {
               this._host.gTabs.L02.visible = true;
               this._host.gTabs.R02.visible = true;
            }
            else
            {
               this._host.gTabs.L02.visible = false;
               this._host.gTabs.R02.visible = false;
            }
            if (this._host.screenPage == 3)
            {
               this._host.gTabs.L03.visible = true;
               this._host.gTabs.R03.visible = true;
            }
            else
            {
               this._host.gTabs.L03.visible = false;
               this._host.gTabs.R03.visible = false;
            }
            if (this._host.screenPage == 4)
            {
               this._host.gTabs.L04.visible = true;
               this._host.gTabs.R04.visible = true;
            }
            else
            {
               this._host.gTabs.L04.visible = false;
               this._host.gTabs.R04.visible = false;
            }
            if (this._host.screenPage == 5)
            {
               this._host.gTabs.L05.visible = true;
               this._host.gTabs.R05.visible = true;
            }
            else
            {
               this._host.gTabs.L05.visible = false;
               this._host.gTabs.R05.visible = false;
            }
         }
      }

      public function DrawMatchText():void
      {
         this._host.offsetY = 0;
         if (this._host.no_wrestlers >= 9 && this._host.no_wrestlers <= 10 || this._host.no_wrestlers > 18)
         {
            this._host.offsetY = 10;
         }
         this._host.listY = 100 - this._host.offsetY;
         this._host.stringer = this._host.DescribeGimmick();
         this._host.DisplayText(1, this._host.stringer, 300 * this._host.resX, (this._host.listY - 32) * this._host.resY, 1, this._host.fontRevolution, 25, 1, 12255232, 12255232, 100);
         this._host.stringer = this._host.DescribeMatch();
         this._host.DisplayText(2, this._host.stringer, 300 * this._host.resX, this._host.listY * this._host.resY, 1, this._host.fontRevolution, this._host.SqueezeFont(this._host.stringer, 45, 15), 1, 13609027, 0, 100);
         if (this._host.cClick == 1 && this._host.gotim > 5 && this._host.keytim <= 0)
         {
            if (this._host.cMouseSX > 100 && this._host.cMouseSX < 600 * this._host.resX && this._host.cMouseSY > 50 * this._host.resY && this._host.cMouseSY < (this._host.listY + 20) * this._host.resY)
            {
               this._host.sSwing.play();
               this._host.go = 5;
            }
         }
         if (this._host.matchTeams > 0 || this._host.no_wrestlers <= 4)
         {
            this._host.DisplayText(3, "Vs", 300 * this._host.resX, 210 * this._host.resY, 1, this._host.fontRevolution, 45, 1, 13609027, 0, 100);
         }
         if (this._host.no_refs == 1)
         {
            this._host.DisplayText(4, "Referee", 300 * this._host.resX, 332 * this._host.resY, 1, this._host.fontRevolution, 20, 0, 13609027, 0, 100);
         }
         if (this._host.no_refs > 1)
         {
            this._host.DisplayText(4, "Referees", 300 * this._host.resX, 332 * this._host.resY, 1, this._host.fontRevolution, 20, 0, 13609027, 0, 100);
         }
      }

      public function SearchScreen(event:Event):void
      {
         var colour:uint = 0;
         if (this._host.screenPaused == 0)
         {
            if (this._host.ps5Search != null)
            {
               this._host.ps5Search.tick();
               if (this._host.screen != 17)
               {
                  this._host.ps5Search.destroy();
                  this._host.ps5Search = null;
                  this._host.removeEventListener(Event.ENTER_FRAME, this._host.SearchScreen);
                  this._host._router.go("Redirect");
               }
               return;
            }
            this._host.ResetText();
            if (this._host.menuArrow[0].alpha < 0.75)
            {
               this._host.menuArrow[0].alpha += 0.1;
            }
            if ((this._host.cClick > 0 || this._host.cExit > 0) && this._host.gotim > 10 && this._host.keytim <= 0)
            {
               if (this._host.ReachedCord(this._host.mouseX, this._host.mouseY, this._host.menuArrow[0].x, this._host.menuArrow[0].y, 40 * this._host.resX) || this._host.cExit > 0)
               {
                  this._host.sBack.play();
                  this._host.menuArrow[0].alpha = 0.05;
                  this._host.screen = 10;
               }
            }
            if (this._host.cClick > 0 && this._host.gotim > 10 && this._host.keytim <= 0)
            {
               if (this._host.Reached(this._host.mouseY, 33 * this._host.resY, 18 * this._host.resY))
               {
                  if (this._host.Reached(this._host.mouseX, 121 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "A";
                  }
                  if (this._host.Reached(this._host.mouseX, 155 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "B";
                  }
                  if (this._host.Reached(this._host.mouseX, 189 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "C";
                  }
                  if (this._host.Reached(this._host.mouseX, 223 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "D";
                  }
                  if (this._host.Reached(this._host.mouseX, 254 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "E";
                  }
                  if (this._host.Reached(this._host.mouseX, 286 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "F";
                  }
                  if (this._host.Reached(this._host.mouseX, 320 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "G";
                  }
                  if (this._host.Reached(this._host.mouseX, 359 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "H";
                  }
                  if (this._host.Reached(this._host.mouseX, 390 * this._host.resX, 12 * this._host.resX))
                  {
                     this._host.searchCriteria = "I";
                  }
                  if (this._host.Reached(this._host.mouseX, 419 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "J";
                  }
                  if (this._host.Reached(this._host.mouseX, 449 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "K";
                  }
                  if (this._host.Reached(this._host.mouseX, 483 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "L";
                  }
                  if (this._host.Reached(this._host.mouseX, 520 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "M";
                  }
                  if (this._host.Reached(this._host.mouseX, 560 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "N";
                  }
               }
               if (this._host.Reached(this._host.mouseY, 77 * this._host.resY, 18 * this._host.resY))
               {
                  if (this._host.Reached(this._host.mouseX, 141 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "O";
                  }
                  if (this._host.Reached(this._host.mouseX, 177 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "P";
                  }
                  if (this._host.Reached(this._host.mouseX, 212 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "Q";
                  }
                  if (this._host.Reached(this._host.mouseX, 246 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "R";
                  }
                  if (this._host.Reached(this._host.mouseX, 278 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "S";
                  }
                  if (this._host.Reached(this._host.mouseX, 311 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "T";
                  }
                  if (this._host.Reached(this._host.mouseX, 344 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "U";
                  }
                  if (this._host.Reached(this._host.mouseX, 381 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "V";
                  }
                  if (this._host.Reached(this._host.mouseX, 422 * this._host.resX, 12 * this._host.resX))
                  {
                     this._host.searchCriteria = "W";
                  }
                  if (this._host.Reached(this._host.mouseX, 465 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "X";
                  }
                  if (this._host.Reached(this._host.mouseX, 504 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "Y";
                  }
                  if (this._host.Reached(this._host.mouseX, 540 * this._host.resX, 15 * this._host.resX))
                  {
                     this._host.searchCriteria = "Z";
                  }
               }
            }
            if (this._host.searchCriteria != this._host.oldCriteria)
            {
               if (this._host.oldCriteria != "")
               {
                  this._host.sBrowse.play();
                  this._host.gSearchIcon.x = this._host.mouseX;
                  this._host.gSearchIcon.y = this._host.mouseY;
                  this._host.gSearchIcon.rotation = this._host.Rnd(0, 359);
               }
               this._host.UpdateSearchResults();
               this._host.oldCriteria = this._host.searchCriteria;
            }
            if (this._host.no_results > 0)
            {
               this._host.listX = 160;
               this._host.listY = 120;
               if (this._host.no_results > 18)
               {
                  this._host.listX = 5;
               }
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_results; ++this._host.cyc)
               {
                  if (this._host.foc == this._host.cyc)
                  {
                     colour = 10092441;
                  }
                  else
                  {
                     colour = 16777215;
                  }
                  this._host.stringer = "- " + this._host.charName[this._host.searchResult[this._host.cyc]] + " (" + this._host.fedName[this._host.charFed[this._host.searchResult[this._host.cyc]]] + ")";
                  this._host.DisplayText(this._host.cyc, this._host.stringer, this._host.listX * this._host.resX, this._host.listY * this._host.resY, 0, this._host.fontComic, 14, 1, colour, 0, 100);
                  if (this._host.cClick > 0 && this._host.gotim > 10 && this._host.foc == 0)
                  {
                     if (this._host.mouseX >= this._host.listX * this._host.resX && this._host.mouseX < (this._host.listX + 250) * this._host.resX && this._host.mouseY >= (this._host.listY - 6) * this._host.resY && this._host.mouseY <= (this._host.listY + 8) * this._host.resY)
                     {
                        this._host.sProceed.play();
                        this._host.foc = this._host.cyc;
                        this._host.gotim = -1;
                     }
                  }
                  this._host.listY += 15;
                  if (this._host.listY >= 390)
                  {
                     this._host.listX += 300;
                     this._host.listY = 120;
                  }
               }
            }
            if (this._host.gotim <= -5)
            {
               this._host.screen = 11;
               this._host.fed = this._host.charFed[this._host.searchResult[this._host.foc]];
               if (this._host.screenAgenda != 4)
               {
                  this._host.searchChar = this._host.searchResult[this._host.foc];
               }
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            if (this._host.gotim < 0)
            {
               --this._host.gotim;
            }
            else
            {
               this._host.gotim += 1;
            }
            if (this._host.screen != 17)
            {
               this._host.removeChild(this._host.gBackground);
               this._host.removeChild(this._host.menuArrow[0]);
               this._host.removeChild(this._host.gSearchIcon);
               this._host.removeChild(this._host.gAlphabet);
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.SearchScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function UpdateSearchResults():void
      {
         this._host.no_results = 0;
         for (this._host.char = 1; this._host.char <= this._host.no_chars; ++this._host.char)
         {
            if (this._host.FirstLetter(this._host.charName[this._host.char]).toUpperCase() == this._host.searchCriteria)
            {
               this._host.no_results += 1;
               this._host.searchResult[this._host.no_results] = this._host.char;
            }
         }
      }

      public function NewDateScreen(event:Event):void
      {
         if (this._host.screenPaused == 0)
         {
            this._host.ResetText();
            if (this._host.scrollX > 300)
            {
               this._host.scrollX -= 50;
            }
            this._host.DisplayText(1, this._host.DescribeDate(this._host.gamDate, 0), this._host.scrollX * this._host.resX, 350 * this._host.resY, 1, this._host.fontComic, 30, 1, 16777215, 0, 100);
            this._host.gotim += 1;
            if (this._host.gotim > 10)
            {
               if (this._host.cClick > 0 || this._host.cExit > 0 || this._host.ButtonPressed(1) > 0 || this._host.optDevice >= 2)
               {
                  this._host.go = 1;
               }
            }
            if (this._host.gotim > 50)
            {
               this._host.go = 1;
            }
            if (this._host.go != 0)
            {
               this._host.removeChild(this._host.gBackground);
               this._host.removeChild(this._host.gLogo);
               this._host.screen = 20;
               this._host.gamMeetings = 0;
               this._host.gamSaved = 0;
               this._host.FindWeeklyNews();
               if (this._host.no_events > 0)
               {
                  this._host.screen = 21;
               }
               else
               {
                  this._host.gamMeetings = 1;
                  this._host.FindMeetings();
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.NewDateScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function NewsScreen(event:Event):void
      {
         if (this._host.screenLoaded > 100 && this._host.screenPaused == 0)
         {
            if (this._host.gotim == 0)
            {
               this._host.sPage.play();
               this._host.removeChild(this._host.gScreenMask);
               this._host.removeChild(this._host.gLogo);
            }
            this._host.ResetText();
            this._host.NewsCycle();
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_portraits; ++this._host.cyc)
            {
               this._host.pAnimFrame[this._host.cyc] = this._host.eAnim[this._host.foc][this._host.cyc];
               this._host.pTransition[this._host.cyc] = 1;
               this._host.pA[this._host.cyc] = this._host.eDir[this._host.foc][this._host.cyc];
               this._host.pTA[this._host.cyc] = this._host.pA[this._host.cyc];
               this._host.pTurnSpeed[this._host.cyc] = 1;
               if (this._host.cyc == 1 && this._host.eEvent[this._host.foc] == -45)
               {
                  this._host.pBlood[this._host.cyc] = 2;
               }
               else
               {
                  this._host.pBlood[this._host.cyc] = 0;
               }
               if (this._host.eZoom[this._host.foc] == 0)
               {
                  this._host.pX[this._host.cyc] = -11;
                  this._host.pY[this._host.cyc] = 14.5;
                  this._host.pZ[this._host.cyc] = 31;
               }
               if (this._host.eZoom[this._host.foc] == 1)
               {
                  this._host.pX[this._host.cyc] = -19;
                  this._host.pY[this._host.cyc] = 15.5;
                  this._host.pZ[this._host.cyc] = 44;
               }
               if (this._host.eZoom[this._host.foc] == 2)
               {
                  this._host.pX[this._host.cyc] = -24;
                  this._host.pY[this._host.cyc] = 16.5;
                  this._host.pZ[this._host.cyc] = 63;
               }
               if (this._host.eZoom[this._host.foc] == 3)
               {
                  this._host.pX[this._host.cyc] = -36;
                  this._host.pY[this._host.cyc] = 15.5;
                  this._host.pZ[this._host.cyc] = 96;
               }
            }
            if (this._host.eChar[this._host.foc][1] == this._host.eChar[this._host.foc][2])
            {
               this._host.pY[2] = -1000;
            }
            else
            {
               this._host.pX[1] *= 1.2;
               this._host.pX[2] *= 0.6;
               this._host.pZ[1] += 2;
               this._host.pZ[2] -= 2;
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_portraits; this._host.RenderPlayer(this._host.cyc, 0), ++this._host.cyc)
            {
            }
            this._host.gotim += 1;
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            if (this._host.go != 0)
            {
               this._host.arena.dispose();
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_portraits; this._host.pModel[this._host.cyc].dispose(), ++this._host.cyc)
               {
               }
               this._host.scene.freeMemory();
               this._host.removeChild(this._host.gArticle);
               this._host.removeChild(this._host.gFed[0]);
               this._host.removeChild(this._host.gProfile);
               this._host.removeChild(this._host.gContract);
               this._host.screen = 20;
               this._host.gamMeetings = 1;
               this._host.FindMeetings();
               if (this._host.charFed[this._host.gamChar] == 0)
               {
                  if (this._host.gamMode == 2)
                  {
                     this._host.gamBooker = 0;
                  }
                  else
                  {
                     this._host.gamWrestler = 0;
                  }
                  this._host.SaveSystem();
                  this._host.screen = 1;
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.NewsScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function CalendarScreen(event:Event):void
      {
         var lineTextA:* = null;
         var lineTextB:* = null;
         var lineTextC:* = null;
         var lineYA:int = 0;
         var lineYB:int = 0;
         var lineYC:int = 0;
         var lineColourA:* = undefined;
         var lineColourB:* = undefined;
         var lineColourC:* = undefined;
         var titler:int = 0;
         if (this._host.screenLoaded > 0 && this._host.screenPaused == 0)
         {
            this._host.ResetText();
            if (this._host.optGamepad > 0)
            {
               this._host.NavigateMenu();
            }
            if (this._host.menuArrow[0].alpha < 0.75)
            {
               this._host.menuArrow[0].alpha += 0.1;
            }
            if ((this._host.cClick > 0 || this._host.cExit > 0) && this._host.gotim > 10 && this._host.keytim <= 0)
            {
               if (this._host.ReachedCord(this._host.cMouseX, this._host.cMouseY, this._host.menuArrow[0].x, this._host.menuArrow[0].y, 40 * this._host.resX) || this._host.cExit > 0)
               {
                  this._host.ProduceSound(this._host.sBack, 0, 0, 1);
                  this._host.keytim = 10;
                  this._host.menuArrow[0].alpha = 0.05;
                  this._host.screen = 1;
               }
            }
            if (this._host.mouseX >= 0 && this._host.mouseX <= this._host.screenWidth)
            {
               this._host.cMouseX = this._host.mouseX;
            }
            if (this._host.mouseY >= 0 && this._host.mouseY <= this._host.screenHeight)
            {
               this._host.cMouseY = this._host.mouseY;
            }
            if (this._host.scrollTim > 0 && this._host.cClick == 0)
            {
               --this._host.scrollTim;
            }
            if (this._host.scrollTim <= 0 && this._host.cClick == 0)
            {
               this._host.focDate = this._host.gamDate;
               this._host.focChar = this._host.gamChar;
               this._host.scrollTX = 525 - this._host.GetMonth(this._host.focDate) * 220;
            }
            if (this._host.cClick > 0 && this._host.gotim > 10)
            {
               if (this._host.cMouseSY > 140 * this._host.resY && this._host.cMouseSY < 240 * this._host.resY)
               {
                  this._host.scrollTX = this._host.scrollX + (this._host.cMouseX - this._host.cMouseSX);
                  this._host.scrollTim = 100;
               }
            }
            if (this._host.scrollTX < -1935)
            {
               this._host.scrollTX = -1935;
            }
            if (this._host.scrollTX > 120)
            {
               this._host.scrollTX = 120;
            }
            this._host.scrollX += (this._host.scrollTX - this._host.scrollX) / 5;
            this._host.cMouseSX += (this._host.cMouseX - this._host.cMouseSX) / 5;
            this._host.flashTim += 1;
            if (this._host.flashTim >= 20)
            {
               this._host.flashTim = 0;
            }
            this._host.listX = this._host.scrollX;
            if (this._host.gamMode == 2)
            {
               this._host.gRatings.visible = false;
            }
            for (this._host.month = 1; this._host.month <= 12; ++this._host.month)
            {
               this._host.gMonth[this._host.month].x = this._host.listX * this._host.resX;
               for (this._host.week = 1; this._host.week <= 4; ++this._host.week)
               {
                  this._host.date = this._host.GetDate(this._host.month, this._host.week);
                  if (this._host.week == 1)
                  {
                     this._host.weekClip = this._host.gMonth[this._host.month].Week01;
                  }
                  if (this._host.week == 2)
                  {
                     this._host.weekClip = this._host.gMonth[this._host.month].Week02;
                  }
                  if (this._host.week == 3)
                  {
                     this._host.weekClip = this._host.gMonth[this._host.month].Week03;
                  }
                  if (this._host.week == 4)
                  {
                     this._host.weekClip = this._host.gMonth[this._host.month].Week04;
                  }
                  if (this._host.cClick == 1 && this._host.gotim > 10)
                  {
                     this._host.tX = this._host.gMonth[this._host.month].x + this._host.weekClip.x * this._host.resX;
                     this._host.tY = this._host.gMonth[this._host.month].y + this._host.weekClip.y * this._host.resY;
                     if (this._host.ReachedCord(this._host.cMouseSX, this._host.cMouseSY, this._host.tX, this._host.tY, 23 * this._host.resX))
                     {
                        if (this._host.focDate != this._host.date)
                        {
                           this._host.focDate = this._host.date;
                           this._host.sBrowse.play();
                        }
                        else if (this._host.cDoubleClickTim > 0)
                        {
                           if (this._host.gamMode == 1 && this._host.date >= this._host.gamDate && this._host.gamSchedule[this._host.date] <= 2 && this._host.gamOpponent[this._host.date] == 0)
                           {
                              this._host.sProceed.play();
                              this._host.negDate = this._host.date;
                              this._host.screen = 11;
                              this._host.screenAgenda = 8;
                              this._host.editChar = this._host.gamChar;
                           }
                        }
                        this._host.cDoubleClickTim = 20;
                        this._host.focChar = this._host.gamChar;
                        if (this._host.gamSchedule[this._host.date] > 0 && this._host.gamOpponent[this._host.date] > 0)
                        {
                           this._host.focChar = this._host.gamOpponent[this._host.date];
                        }
                        if (this._host.gamSchedule[this._host.date] == 4 && this._host.gamOpponent[this._host.date] < 0)
                        {
                           this._host.focChar = this._host.fedBooker[Math.abs(this._host.gamOpponent[this._host.date])];
                        }
                        this._host.scrollTim = 100;
                     }
                  }
                  if (this._host.gamMode == 2 && this._host.date == this._host.focDate && this._host.date < this._host.gamDate && this._host.gamResult[this._host.date] > 0)
                  {
                     this._host.gRatings.visible = true;
                     this._host.gRatings.x = this._host.gMonth[this._host.month].x + this._host.weekClip.x * this._host.resX;
                     this._host.gRatings.gotoAndStop(this._host.GetShowRating(this._host.gamResult[this._host.focDate]));
                  }
                  if (this._host.gamMission > 0 && this._host.gamDeadline == this._host.date)
                  {
                     if (this._host.flashTim < 10)
                     {
                        this._host.gWarning.visible = true;
                     }
                     else
                     {
                        this._host.gWarning.visible = false;
                     }
                     this._host.gWarning.x = this._host.gMonth[this._host.month].x + this._host.weekClip.x * this._host.resX - 25 * this._host.resX;
                     this._host.gWarning.y = this._host.gMonth[this._host.month].y - 13 * this._host.resY;
                  }
                  if (this._host.date == this._host.focDate || this._host.date == this._host.gamDate)
                  {
                     this._host.r = 1;
                     this._host.g = 1;
                     this._host.b = 1;
                  }
                  else
                  {
                     this._host.r = 0.5;
                     this._host.g = 0.5;
                     this._host.b = 0.5;
                  }
                  if (this._host.date < this._host.gamDate && this._host.gamMode == 1)
                  {
                     if (this._host.gamResult[this._host.date] < 0)
                     {
                        this._host.g /= 2;
                        this._host.b /= 2;
                     }
                     if (this._host.gamResult[this._host.date] > 0)
                     {
                        this._host.r /= 2;
                        this._host.b /= 2;
                     }
                  }
                  this._host.ChangeColour(this._host.weekClip, this._host.r, this._host.g, this._host.b);
               }
               if (this._host.month == this._host.GetMonth(this._host.focDate))
               {
                  this._host.ChangeColour(this._host.gMonth[this._host.month], 1, 1, 1);
               }
               else
               {
                  this._host.ChangeColour(this._host.gMonth[this._host.month], 0.75, 0.75, 0.75);
               }
               this._host.listX += 220;
            }
            if (this._host.cAccess > 0 && this._host.gotim > 10 && this._host.keytim <= 0)
            {
               this._host.sBrowse.play();
               this._host.keytim = 10;
               if (this._host.focChar == this._host.gamChar && this._host.gamSchedule[this._host.focDate] > 0 && this._host.gamOpponent[this._host.focDate] > 0)
               {
                  this._host.focChar = this._host.gamOpponent[this._host.focDate];
                  this._host.scrollTim = 100;
               }
               else
               {
                  this._host.focChar = this._host.gamChar;
               }
               if (this._host.previewRules > 0)
               {
                  this._host.previewRules = 0;
               }
               else
               {
                  this._host.previewRules = 100;
               }
            }
            lineTextA = "";
            lineTextB = "";
            lineTextC = "";
            lineYA = 230 * this._host.resY;
            lineYB = 245 * this._host.resY;
            lineYC = 270 * this._host.resY;
            lineColourA = 16777215;
            lineColourB = 16777215;
            lineColourC = 16777215;
            if (this._host.gamMode == 1 && this._host.focDate != this._host.oldDate && this._host.gamMatch[this._host.focDate] >= 0)
            {
               this._host.RestoreArena();
               this._host.GetMatchRules(this._host.gamMatch[this._host.focDate]);
               this._host.matchLegit = 1;
               if (this._host.gamMatchSize[this._host.focDate] > 0)
               {
                  this._host.ChangeMatchSize(this._host.gamMatchSize[this._host.focDate]);
               }
               this._host.AddGimmick(this._host.gamGimmick[this._host.focDate]);
               this._host.matchStartPromo = this._host.gamPromo[this._host.focDate];
               this._host.oldDate = this._host.focDate;
               this._host.previewRules = 0;
            }
            if (this._host.gamSchedule[this._host.focDate] == 0)
            {
               lineTextB = "Empty";
               lineColourB = 12303291;
               lineTextC = "Nothing scheduled";
               lineColourC = 16777215;
            }
            if (this._host.gamSchedule[this._host.focDate] == 10)
            {
               lineTextB = "Injured";
               lineColourB = 16711680;
               lineTextC = "Unable to complete";
               lineColourC = 16777215;
               if (this._host.focDate >= this._host.gamDate)
               {
                  lineTextC = this._host.textInjury[this._host.charInjured[this._host.gamChar]] + " (" + this._host.charInjuryTime[this._host.gamChar] + " weeks)";
               }
            }
            if (this._host.gamSchedule[this._host.focDate] > 0 && this._host.gamSchedule[this._host.focDate] < 10)
            {
               lineTextB = this._host.textEvent[this._host.gamSchedule[this._host.focDate]];
               lineColourB = 16768278;
               if (this._host.gamSchedule[this._host.focDate] == 6)
               {
                  this._host.char = this._host.fedRoster[0][this._host.fedSize[0]];
                  lineTextB = this._host.charName[this._host.char] + " Memorial";
               }
               if (this._host.gamSchedule[this._host.focDate] == 1 && this._host.fed == 7)
               {
                  lineTextB = "Training Session";
               }
               if (this._host.gamSchedule[this._host.focDate] == 1)
               {
                  lineColourB = 4176110;
               }
               if (this._host.gamSchedule[this._host.focDate] == 2)
               {
                  lineColourB = 13010391;
               }
               if (this._host.gamSchedule[this._host.focDate] == 3)
               {
                  lineColourB = 16768256;
               }
               if (this._host.gamSchedule[this._host.focDate] == 4)
               {
                  lineColourB = 4910150;
               }
               if (this._host.gamSchedule[this._host.focDate] == 5)
               {
                  lineColourB = 16750029;
               }
               if (this._host.gamSchedule[this._host.focDate] == 6)
               {
                  lineColourB = 10066329;
               }
               if (this._host.gamMode == 1 && this._host.gamMatch[this._host.focDate] >= 0)
               {
                  lineTextB = this._host.DescribeMatch();
                  lineTextA = this._host.DescribeGimmick();
                  lineColourA = 16711680;
                  if (this._host.matchReward == 0 && this._host.matchGimmick == 0 && this._host.focDate >= this._host.gamDate)
                  {
                     titler = this._host.TitleMatch(this._host.gamChar, this._host.gamOpponent[this._host.focDate]);
                     if (titler == 1)
                     {
                        lineTextA = this._host.fedBeltName[this._host.fed][1] + " Championship";
                        lineColourA = 16769024;
                     }
                     if (titler == 2)
                     {
                        lineTextA = this._host.fedBeltName[this._host.fed][2] + " Championship";
                        lineColourA = 16769024;
                     }
                     if (titler == 3)
                     {
                        lineTextA = "Tag Championship";
                        lineColourA = 16769024;
                     }
                  }
                  if (lineTextA != "")
                  {
                     lineYB += 4;
                  }
                  lineYA = lineYB - 13;
                  if ((this._host.cClick > 0 || this._host.cAccess > 0) && this._host.gotim > 10 && this._host.keytim <= 0 && this._host.focDate >= this._host.gamDate)
                  {
                     if (this._host.Reached(this._host.cMouseSX, 300 * this._host.resX, 100 * this._host.resX) && this._host.Reached(this._host.cMouseSY, 257 * this._host.resY, 20 * this._host.resY) || this._host.cAccess > 0)
                     {
                        this._host.sBrowse.play();
                        this._host.keytim = 10;
                        if (this._host.previewRules > 0)
                        {
                           this._host.previewRules = 0;
                        }
                        else
                        {
                           this._host.previewRules = 100;
                        }
                     }
                  }
               }
               if (this._host.gamMode == 1)
               {
                  lineTextC = "Vs ???";
                  lineColourC = 16777215;
                  if (this._host.gamOpponent[this._host.focDate] < 0)
                  {
                     lineTextC = "Vs " + this._host.fedName[Math.abs(this._host.gamOpponent[this._host.focDate])];
                  }
                  if (this._host.gamOpponent[this._host.focDate] > 0)
                  {
                     this._host.namer = this._host.charName[this._host.gamOpponent[this._host.focDate]];
                     if (this._host.matchTeams > 0 && this._host.no_wrestlers >= 4)
                     {
                        this._host.namer = this._host.charTeamName[this._host.gamOpponent[this._host.focDate]];
                        if (this._host.FirstWord(this._host.namer) == "Team")
                        {
                           this._host.namer = this._host.charName[this._host.gamOpponent[this._host.focDate]] + "\'s team";
                        }
                     }
                     lineTextC = "Vs " + this._host.namer;
                     if (this._host.matchTeams <= 0 && this._host.no_wrestlers > 2)
                     {
                        lineTextC = "Vs Multiple Opponents";
                     }
                     if (this._host.focDate < this._host.gamDate)
                     {
                        if (this._host.gamResult[this._host.focDate] < 0)
                        {
                           lineTextC = "Lost to " + this._host.namer;
                        }
                        if (this._host.gamResult[this._host.focDate] > 0)
                        {
                           lineTextC = "Defeated " + this._host.namer;
                        }
                     }
                  }
               }
               if (this._host.gamMode == 2)
               {
                  lineColourC = 16777215;
                  lineTextC = this._host.DisplayFigure(this._host.gamAttendance) + " @ " + this._host.fedCity[this._host.fed][this._host.gamCity[this._host.focDate]];
                  if (this._host.focDate < this._host.gamDate)
                  {
                     lineTextC = this._host.DisplayFigure(this._host.gamDraw[this._host.focDate]) + " @ " + this._host.fedCity[this._host.fed][this._host.gamCity[this._host.focDate]];
                  }
                  if (this._host.focDate > this._host.gamDate)
                  {
                     lineTextC = "Card Subject To Change";
                  }
                  if (this._host.gamSchedule[this._host.focDate] == 4 && this._host.gamOpponent[this._host.focDate] < 0)
                  {
                     lineTextC = "Vs " + this._host.fedName[Math.abs(this._host.gamOpponent[this._host.focDate])];
                  }
               }
            }
            if (this._host.gamMode == 1 && this._host.focDate >= this._host.gamDate && this._host.gamSchedule[this._host.focDate] <= 2 && this._host.gamOpponent[this._host.focDate] == 0)
            {
               if (this._host.cDoubleClickTim > 0)
               {
                  lineTextC = "Double-tap to book";
                  if (this._host.optDevice <= 1)
                  {
                     lineTextC = "Double-click to book";
                  }
               }
            }
            if (this._host.previewRules > 0)
            {
               --this._host.previewRules;
            }
            if (this._host.gamMode == 1 && this._host.previewRules > 0 && this._host.gamSchedule[this._host.focDate] > 0 && this._host.gamSchedule[this._host.focDate] < 10 && this._host.gamMatch[this._host.focDate] >= 0)
            {
               this._host.DisplayText(this._host.menuTextCount + 2, this._host.DescribeRules(1), 300 * this._host.resX, 247 * this._host.resY, 1, this._host.fontComic, 12, 1, 16777215, 0, 100);
               this._host.DisplayText(this._host.menuTextCount + 3, this._host.DescribeRules(2), 300 * this._host.resX, 267 * this._host.resY, 1, this._host.fontComic, 12, 1, 16777215, 0, 100);
            }
            else
            {
               this._host.DisplayText(this._host.menuTextCount + 1, lineTextA, this._host.screenWidth / 2, lineYA, 1, this._host.fontComic, 14, 1, lineColourA, 0, 100);
               this._host.DisplayText(this._host.menuTextCount + 2, lineTextB, this._host.screenWidth / 2, lineYB, 1, this._host.fontComic, 20, 1, lineColourB, 0, 100);
               this._host.DisplayText(this._host.menuTextCount + 3, lineTextC, this._host.screenWidth / 2, lineYC, 1, this._host.fontComic, 20, 1, lineColourC, 0, 100);
            }
            if (this._host.cClick > 0 && this._host.gotim > 10 && this._host.keytim <= 0)
            {
               if (this._host.Reached(this._host.cMouseX, this._host.gFed[0].x, this._host.gFed[0].width / 2) && this._host.Reached(this._host.cMouseY, this._host.gFed[0].y, this._host.gFed[0].height / 2))
               {
                  this._host.sProceed.play();
                  this._host.fed = this._host.charFed[this._host.gamChar];
                  this._host.screen = 11;
                  if (this._host.gamMode == 2)
                  {
                     this._host.screenAgenda = 1;
                  }
                  else
                  {
                     this._host.screenAgenda = 5;
                  }
               }
               if (this._host.gamMode == 1)
               {
                  if (this._host.Reached(this._host.cMouseX, 275 * this._host.resX, 25 * this._host.resX) && this._host.Reached(this._host.cMouseY, 65 * this._host.resY, 50 * this._host.resY))
                  {
                     if (this._host.focChar != this._host.gamChar)
                     {
                        this._host.sBrowse.play();
                        this._host.keytim = 5;
                        this._host.focChar = this._host.gamChar;
                     }
                  }
                  if (this._host.Reached(this._host.cMouseX, 400 * this._host.resX, 80 * this._host.resX) && this._host.Reached(this._host.cMouseY, 75 * this._host.resY, 40 * this._host.resY))
                  {
                     if (this._host.focChar != this._host.gamChar)
                     {
                        this._host.sBrowse.play();
                        this._host.keytim = 5;
                        this._host.focChar = this._host.gamChar;
                     }
                  }
               }
            }
            if (this._host.menuClicked[1] != 0 && this._host.keytim == 0)
            {
               if (this._host.focDate == this._host.gamDate || this._host.gamMode == 2)
               {
                  this._host.screen = 22;
                  this._host.screenAgenda = 0;
                  if (this._host.gamMode == 1 && this._host.gamSchedule[this._host.gamDate] > 0 && this._host.gamSchedule[this._host.gamDate] < 10)
                  {
                     this._host.screen = 50;
                  }
                  if (this._host.gamMode == 2)
                  {
                     if (this._host.gamSchedule[this._host.gamDate] > 0)
                     {
                        this._host.screen = 13;
                     }
                     else
                     {
                        this._host.screen = 22;
                        this._host.fedOldPop[this._host.fed] = this._host.fedPop[this._host.fed];
                     }
                  }
                  if (this._host.screen != 13)
                  {
                     this._host.sProceed.play();
                     this._host.keytim = 5;
                  }
               }
               else
               {
                  this._host.sBrowse.play();
                  this._host.keytim = 5;
                  this._host.focDate = this._host.gamDate;
                  this._host.focChar = this._host.gamChar;
                  this._host.scrollTim = 0;
               }
            }
            if (this._host.no_boxes >= 2 && this._host.menuClicked[2] != 0 && this._host.keytim == 0)
            {
               if (this._host.gamMode == 1)
               {
                  this._host.sProceed.play();
                  this._host.editChar = this._host.gamChar;
                  this._host.screen = 60;
                  this._host.screenAgenda = 0;
               }
               else
               {
                  this._host.sProceed.play();
                  this._host.keytim = 5;
                  this._host.screen = 11;
                  this._host.screenAgenda = 1;
                  this._host.fed = this._host.charFed[this._host.gamChar];
               }
            }
            if (this._host.no_boxes >= 3 && this._host.menuClicked[3] != 0 && this._host.keytim == 0)
            {
               if (this._host.gamMode == 1)
               {
                  this._host.sProceed.play();
                  this._host.editChar = this._host.gamChar;
                  this._host.screen = 61;
                  this._host.screenAgenda = 0;
               }
               else
               {
                  this._host.sProceed.play();
                  this._host.keytim = 5;
                  this._host.screen = 10;
                  this._host.screenAgenda = 6;
                  this._host.fed = this._host.charFed[this._host.gamChar];
               }
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            this._host.MenuCycle();
            if (this._host.ps5Editor != null)
            {
               this._host.ps5Editor.applyPendingActions();
            }
            if (this._host.focChar == 0)
            {
               this._host.focChar = this._host.gamChar;
            }
            if (this._host.gamMode == 1 && this._host.focChar > 0 && this._host.focChar != this._host.oldFoc)
            {
               this._host.UpdateProfilePortrait(1, this._host.focChar);
               if (this._host.no_portraits > 1)
               {
                  this._host.UpdateProfilePortrait(2, this._host.pChar[2]);
               }
               this._host.UpdateProfile(this._host.focChar);
            }
            this._host.oldFoc = this._host.focChar;
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_portraits; ++this._host.cyc)
            {
               if (this._host.pAnim[this._host.cyc] != 0)
               {
                  this._host.ChangeAnim(this._host.cyc, 0);
               }
               this._host.ManageAnimations(this._host.cyc);
               if (this._host.screen == 20)
               {
                  this._host.RenderPlayer(this._host.cyc, 0);
               }
            }
            if (this._host.gotim == 0)
            {
               this._host.setChildIndex(this._host.gScreenMask, this._host.numChildren - 1);
               this._host.setChildIndex(this._host.gLogo, this._host.numChildren - 1);
            }
            if (this._host.gotim == 1)
            {
               this._host.removeChild(this._host.gScreenMask);
               this._host.removeChild(this._host.gLogo);
            }
            if (this._host.screenLoaded > 100 && this._host.gBackground != null)
            {
               this._host.removeChild(this._host.gBackground);
               this._host.gBackground = null;
            }
            this._host.gotim += 1;
            if (this._host.cClick < 0)
            {
               this._host.cClick = 0;
            }
            if (this._host.cClick > 0)
            {
               this._host.cClick += 1;
            }
            if (this._host.cDoubleClickTim > 0)
            {
               --this._host.cDoubleClickTim;
            }
            if (this._host.screen != 20)
            {
               this._host.arena.dispose();
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_portraits; this._host.pModel[this._host.cyc].dispose(), ++this._host.cyc)
               {
               }
               this._host.scene.freeMemory();
               if (this._host.gBackground != null)
               {
                  this._host.removeChild(this._host.gBackground);
               }
               this._host.removeChild(this._host.menuArrow[0]);
               this._host.cyc = 1;
               while (this._host.cyc <= this._host.no_boxes)
               {
                  this._host.removeChild(this._host.menuBox[this._host.cyc]);
                  this._host.menuBox[this._host.cyc] = null;
                  ++this._host.cyc;
               }
               for (this._host.cyc = 1; this._host.cyc <= 12; this._host.removeChild(this._host.gMonth[this._host.cyc]), ++this._host.cyc)
               {
               }
               if (this._host.gamMode == 2)
               {
                  this._host.removeChild(this._host.gRatings);
               }
               this._host.removeChild(this._host.gWarning);
               this._host.removeChild(this._host.gFed[0]);
               this._host.removeChild(this._host.gProfile);
               if (this._host.gamMode == 1)
               {
                  this._host.removeChild(this._host.gContract);
               }
               if (this._host.screen == 50)
               {
                  if (this._host.gamMatch[this._host.gamDate] == 0)
                  {
                     this._host.gamTutorial = 1;
                  }
                  if (this._host.gamTutorial == 1 && this._host.optEntrances == 0)
                  {
                     this._host.matchStartPromo = 100 + this._host.gamTutorial;
                  }
                  this._host.CastMatch(this._host.gamChar, this._host.gamOpponent[this._host.gamDate]);
                  this._host.PrepareMatchAd();
                  if (this._host.matchStartPromo >= 90 && this._host.matchStartPromo < 100)
                  {
                     this._host.gamPromo[this._host.gamDate] = this._host.matchStartPromo;
                     this._host.gamPromoPerspective[this._host.gamDate] = this._host.Rnd(-1, 0);
                  }
                  this._host.AssignPromo();
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.CalendarScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function ReviewScreen(event:Event):void
      {
         if (this._host.screenPaused == 0)
         {
            this._host.ResetText();
            this._host.NewsCycle();
            this._host.gotim += 1;
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            if (this._host.go != 0)
            {
               this._host.removeChild(this._host.gArticle);
               this._host.removeChild(this._host.gPhoto);
               if (this._host.gRatings != null)
               {
                  this._host.removeChild(this._host.gRatings);
               }
               this._host.removeChild(this._host.gFed[0]);
               this._host.removeChild(this._host.gProfile);
               this._host.removeChild(this._host.gContract);
               this._host.screen = 20;
               if (this._host.matchLegit > 0)
               {
                  this._host.screen = 22;
                  if (this._host.gamMode == 2)
                  {
                     this._host.screen = 13;
                     trace("Completed " + this._host.CountSegments() + " of " + this._host.no_segments + " segments");
                     if (this._host.gamSchedule[this._host.gamDate] == 4 && this._host.CountSegments() >= this._host.no_segments)
                     {
                        this._host.screen = 25;
                        trace("Auto ending week because interpromotional is finished");
                     }
                  }
               }
               if (this._host.gamMode == 2 && this._host.matchLegit == 0)
               {
                  this._host.screen = 11;
                  this._host.screenAgenda = 1;
                  this._host.fed = this._host.charFed[this._host.gamChar];
               }
               trace("negChar=" + this._host.negChar + " negTopic=" + this._host.negTopic + " gamMeetings=" + this._host.gamMeetings);
               if (this._host.negChar > 0 && this._host.negTopic > 0 && this._host.screen != 25)
               {
                  this._host.screen = 70;
               }
               if ((this._host.screen == 13 || this._host.screen == 20) && this._host.matchReward > 0)
               {
                  this._host.matchReward = 0;
               }
               if (this._host.charFed[this._host.gamChar] == 0)
               {
                  if (this._host.gamMode == 2)
                  {
                     this._host.gamBooker = 0;
                  }
                  else
                  {
                     this._host.gamWrestler = 0;
                  }
                  this._host.SaveSystem();
                  this._host.screen = 1;
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.ReviewScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function FinanceScreen(event:Event):void
      {
         if (this._host.screenPaused == 0)
         {
            if (this._host.gotim > 10 && this._host.foc == 0)
            {
               this._host.foc = 1;
            }
            for (this._host.cyc = 1; this._host.cyc <= 7; ++this._host.cyc)
            {
               if (this._host.foc == this._host.cyc)
               {
                  if (this._host.gamFinances[this._host.cyc][0] != this._host.gamFinances[this._host.cyc][1])
                  {
                     if (this._host.cyc == 1)
                     {
                        this._host.transition = 3;
                     }
                     else
                     {
                        this._host.transition = 5;
                     }
                     this._host.gamFinances[this._host.cyc][0] = this._host.PursueInt(this._host.gamFinances[this._host.cyc][0], this._host.gamFinances[this._host.cyc][1], this._host.transition, 10);
                     this._host.keytim = 5;
                     if (this._host.gamFinances[this._host.cyc][0] == this._host.gamFinances[this._host.cyc][1] && this._host.gamFinances[this._host.cyc][0] != 0)
                     {
                        if (this._host.cyc == 7)
                        {
                           this._host.sCash.play();
                           this._host.gamBank = this._host.gamFinances[7][1];
                           if (this._host.AdViable() && this._host.adInters > 0 && this._host.gamSchedule[this._host.gamDate] > 0 && this._host.gamSchedule[this._host.gamDate] < 10)
                           {
                              this._host.chance = 1;
                              if (this._host.Rnd(0, this._host.chance) == 0)
                              {
                                 this._host.DisplayInterstitial(1);
                                 this._host.adShown = 1;
                              }
                           }
                        }
                        else
                        {
                           this._host.sScribble.play();
                        }
                     }
                  }
                  if (this._host.keytim <= 0)
                  {
                     this._host.foc += 1;
                  }
               }
            }
            this._host.UpdateFinances();
            if (this._host.cClick > 0 || this._host.cExit > 0 || this._host.ButtonPressed(1) > 0)
            {
               if (this._host.foc > 7 && this._host.keytim <= 0)
               {
                  this._host.sProceed.play();
                  this._host.go = 1;
               }
            }
            this._host.gotim += 1;
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            if (this._host.go != 0)
            {
               if (this._host.AdViable() && this._host.gamSchedule[this._host.gamDate] > 0 && this._host.gamSchedule[this._host.gamDate] < 10)
               {
                  if (this._host.VideoReady() && this._host.adShown == 0 && this._host.Rnd(0, 1) == 0)
                  {
                     this._host.DisplayVideoAd();
                  }
               }
               this._host.removeChild(this._host.gBackground);
               this._host.removeChild(this._host.gFinances);
               this._host.screen = 23;
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.FinanceScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function ChartsScreen(event:Event):void
      {
         if (this._host.screenPaused == 0)
         {
            this._host.gotim += 1;
            if (this._host.gotim > 20 && this._host.foc > 0)
            {
               this._host.gotim = 20;
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            if (this._host.gotim > 10 && this._host.keytim <= 0)
            {
               if (this._host.cClick > 0 || this._host.cExit > 0 || this._host.ButtonPressed(1) > 0)
               {
                  this._host.showTim = 0;
                  this._host.keytim = 5;
               }
               if (this._host.foc <= 0)
               {
                  if (this._host.cClick > 0 || this._host.cExit > 0 || this._host.ButtonPressed(1) > 0 || this._host.gotim > 100)
                  {
                     this._host.screen = 22;
                  }
               }
            }
            --this._host.showTim;
            if (this._host.showTim <= 0 && this._host.foc >= 1 && this._host.foc <= 10)
            {
               this._host.sBrowse.play();
               this._host.gChart[this._host.foc].visible = true;
               if (this._host.chartShow[this._host.foc] == this._host.fed)
               {
                  if (this._host.showRanked[this._host.chartShow[this._host.foc]] > this._host.showOldRank[this._host.chartShow[this._host.foc]])
                  {
                     this._host.ProduceSound(this._host.sCrowd[5], 0, 0, 0.5);
                  }
                  if (this._host.showRanked[this._host.chartShow[this._host.foc]] < this._host.showOldRank[this._host.chartShow[this._host.foc]])
                  {
                     this._host.ProduceSound(this._host.sCrowd[4], 0, 0, 0.5);
                  }
               }
               if (this._host.foc == 1)
               {
                  this._host.ProduceSound(this._host.sCrowd[6], 0, 0, 0.5);
                  this._host.ProduceSound(this._host.sCrowd[9], 0, 0, 0.5);
               }
               if (this._host.foc == 2)
               {
                  this._host.ProduceSound(this._host.sCrowd[2], 0, 0, 0.5);
               }
               if (this._host.foc == 3)
               {
                  this._host.ProduceSound(this._host.sCrowd[4], 0, 0, 0.5);
               }
               --this._host.foc;
               this._host.showTim = 10;
               if (this._host.foc == 3)
               {
                  this._host.showTim = 15;
               }
               if (this._host.foc == 2)
               {
                  this._host.showTim = 20;
               }
               if (this._host.foc == 1)
               {
                  this._host.showTim = 25;
               }
            }
            if (this._host.screen != 25)
            {
               this._host.removeChild(this._host.gBackground);
               for (this._host.cyc = 1; this._host.cyc <= 10; this._host.removeChild(this._host.gChart[this._host.cyc]), ++this._host.cyc)
               {
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.ChartsScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function GameScreen(event:Event):void
      {
         if (this._host.screenLoaded == 110)
         {
            this._host.removeChild(this._host.gLoading);
            this._host.gLoading = null;
         }
         if (this._host.screenLoaded > 100 && this._host.screenLoaded <= 110)
         {
            this._host.screenLoaded += 1;
         }
         if (this._host.screenLoaded >= 109 && this._host.screenPaused == 0)
         {
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            this._host.PauseProcess();
            if (this._host.matchPaused == 0)
            {
               this._host.ResetText();
               if (this._host.optDevice == 0)
               {
                  if (this._host.keyF > 0)
                  {
                     this._host.stage.frameRate = 2;
                  }
                  else if (this._host.stage.frameRate != this._host.optFrameRate)
                  {
                     this._host.stage.frameRate = this._host.optFrameRate;
                  }
               }
               this._host.ManageMatch();
               if (this._host.gKey[1] != null && this._host.optKeyPrompts > 0)
               {
                  this._host.DisplayKeyPrompts();
               }
               this._host.PlayerCycle(0);
               if (this._host.no_items > 0)
               {
                  this._host.ItemCycle();
               }
               if (this._host.no_weaps > 0)
               {
                  this._host.WeaponCycle();
               }
               if (this._host.matchRated > 0)
               {
                  this._host.MonitorEntertainment();
               }
               this._host.ManageCrowd();
               if (this._host.arenaAtmos > 0)
               {
                  this._host.ManageAtmos();
               }
               if (this._host.ringShape > 0 && this._host.optRopes > 0)
               {
                  this._host.ManageRing();
               }
               if (this._host.optRopes > 0 && this._host.no_ropes > 0)
               {
                  this._host.ManageRopes();
               }
               if (this._host.arenaCage > 0)
               {
                  this._host.ManageCage();
               }
               this._host.ManageCamera();
               if (this._host.optLight > 0)
               {
                  this._host.ManageLighting();
               }
               if (this._host.keyTab > 0 && this._host.gotim > 10 && this._host.keytim <= 0)
               {
                  if (this._host.gamMode != 1 && this._host.matchPlayer > 0 && this._host.pActive[this._host.matchPlayer] > 0)
                  {
                     this._host.ControlNewPlayer(this._host.matchPlayer, 0, 0);
                     this._host.keytim = 10;
                  }
               }
               if (this._host.optMeters > 0)
               {
                  this._host.DisplayMeters();
               }
               if (this._host.matchState > 0 || this._host.matchState == 0 && this._host.gamTutorial == 2)
               {
                  if (this._host.matchPromo == 0 && this._host.comTim == 0)
                  {
                     this._host.DisplayClock();
                  }
               }
               this._host.DisplayCommentary();
               this._host.ManagePromos();
               if (this._host.gLoading != null)
               {
                  this._host.setChildIndex(this._host.gLoading, this._host.numChildren - 1);
               }
               if (this._host.matchState != 0 || this._host.adRequest > 0)
               {
                  if (this._host.adLoaded > 0 || this._host.adShowing > 0)
                  {
                     this._host.CheckAdFailure();
                     this._host.RemoveAd();
                  }
               }
               if (this._host.matchPromo == 0)
               {
                  this._host.gotim += 1;
               }
               if (this._host.keytim > 0)
               {
                  --this._host.keytim;
               }
               if (this._host.cClick > 0)
               {
                  this._host.cClick += 1;
               }
               if (this._host.cClick < 0)
               {
                  this._host.cClick = 0;
               }
               if (this._host.matchState < 0 && this._host.matchPromo == 0)
               {
                  if (this._host.gotim > 1500 || this._host.gotim > 10 && this._host.cExit > 0)
                  {
                     this._host.ProduceSound(this._host.sProceed, 0, 0, 1);
                     this._host.go = 1;
                  }
               }
               if (this._host.go != 0)
               {
                  if (this._host.arenaCrowd > 0)
                  {
                     this._host.chCrowd.stop();
                  }
                  if (this._host.arenaAtmos > 0)
                  {
                     this._host.chAtmos.stop();
                  }
                  if (this._host.chThemePlaying < 0)
                  {
                     this._host.StopDeviceSong();
                  }
                  if (this._host.chThemePlaying != 1)
                  {
                     this._host.PlayTheme(1, 0, this._host.optMusicVol / 100);
                  }
                  if (this._host.gamMode > 0)
                  {
                     this._host.scene.removeEventListener(Scene3D.POSTRENDER_EVENT, this._host.RenderScreen);
                  }
                  if (this._host.optShadows >= 2)
                  {
                     this._host.shadowProject.dispose();
                  }
                  this._host.arena.dispose();
                  if (this._host.arenaShape > 0)
                  {
                     this._host.pyro.dispose();
                     this._host.a_backstage.dispose();
                  }
                  if (this._host.ringShape > 0)
                  {
                     this._host.ring.dispose();
                  }
                  if (this._host.no_ropes > 0)
                  {
                     for (this._host.cyc = 1; this._host.cyc <= this._host.no_ropes; this._host.ropes[this._host.cyc].dispose(), ++this._host.cyc)
                     {
                     }
                  }
                  if (this._host.arenaCage > 0)
                  {
                     for (this._host.cyc = 1; this._host.cyc <= this._host.no_sides; this._host.cage[this._host.cyc].dispose(), ++this._host.cyc)
                     {
                     }
                  }
                  if (this._host.no_items > 0)
                  {
                     for (this._host.cyc = 1; this._host.cyc <= this._host.no_items; this._host.iModel[this._host.cyc].dispose(), ++this._host.cyc)
                     {
                     }
                  }
                  if (this._host.no_weaps > 0)
                  {
                     for (this._host.cyc = 1; this._host.cyc <= this._host.no_weaps; this._host.weapModel[this._host.cyc].dispose(), ++this._host.cyc)
                     {
                     }
                  }
                  for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
                  {
                     trace("Removing P" + this._host.cyc);
                     if (this._host.pModel[this._host.cyc] != null)
                     {
                        this._host.pModel[this._host.cyc].dispose();
                        if (this._host.optShadows == 1)
                        {
                           this._host.pShadow[this._host.cyc].dispose();
                        }
                        if (this._host.optLabels > 0)
                        {
                           this._host.removeChild(this._host.pLabelSprite[this._host.cyc]);
                        }
                     }
                  }
                  this._host.scene.freeMemory();
                  if (this._host.optControl == 1 && this._host.optDevice >= 2 && this._host.optGamepad <= 0)
                  {
                     for (this._host.cyc = 1; this._host.cyc <= 4; this._host.removeChild(this._host.gDirection[this._host.cyc]), ++this._host.cyc)
                     {
                     }
                     for (this._host.cyc = 1; this._host.cyc <= 6; this._host.removeChild(this._host.gButton[this._host.cyc]), ++this._host.cyc)
                     {
                     }
                  }
                  if (this._host.gKey[1] != null)
                  {
                     for (this._host.cyc = 1; this._host.cyc <= this._host.no_keys; this._host.removeChild(this._host.gKey[this._host.cyc]), ++this._host.cyc)
                     {
                     }
                  }
                  if (this._host.matchRated > 0)
                  {
                     this._host.removeChild(this._host.gRatings);
                  }
                  if (this._host.gamMode == 2 && this._host.entDisplay == 0)
                  {
                     this._host.entDisplay = 2;
                  }
                  if (this._host.optMeters > 0)
                  {
                     for (this._host.cyc = 1; this._host.cyc <= 2; this._host.removeChild(this._host.meter[this._host.cyc]), ++this._host.cyc)
                     {
                     }
                  }
                  for (this._host.cyc = 1; this._host.cyc <= 13; this._host.removeChild(this._host.gNameplate[this._host.cyc]), ++this._host.cyc)
                  {
                  }
                  if (this._host.optEntrances > 0 && this._host.optDevice >= 2 && this._host.optGamepad <= 0)
                  {
                     if (this._host.gSkip != null)
                     {
                        this._host.removeChild(this._host.gSkip);
                        this._host.gSkip = null;
                     }
                  }
                  this._host.removeChild(this._host.gSpeech);
                  this._host.removeChild(this._host.gBlackout);
                  this._host.cyc = 1;
                  while (this._host.cyc <= this._host.no_boxes)
                  {
                     this._host.removeChild(this._host.menuBox[this._host.cyc]);
                     this._host.menuBox[this._host.cyc] = null;
                     ++this._host.cyc;
                  }
                  if (this._host.AdViable() && this._host.adRequest == 0 && this._host.matchMins >= 1 && this._host.gamMode != 1)
                  {
                     if (this._host.Rnd(0, 2) == 0 && Boolean(this._host.InterstitialReady()))
                     {
                        this._host.adRequest = -1;
                     }
                  }
                  else
                  {
                     this._host.adRequest = 0;
                  }
                  this._host.promoCategory = 0;
                  this._host.promoScript = 0;
                  this._host.count = 0;
                  while (this._host.count <= 3)
                  {
                     this._host.cueChar[this._host.count] = 0;
                     this._host.cueMins[this._host.count] = 0;
                     ++this._host.count;
                  }
                  if (this._host.gamTutorialProgress < this._host.gamTutorial)
                  {
                     this._host.gamTutorialProgress = this._host.gamTutorial;
                     trace("Updating tutorial progress to " + this._host.gamTutorialProgress);
                  }
                  this._host.optLength = this._host.optOldLength;
                  this._host.SaveOptions();
                  this._host.screen = 13;
                  if (this._host.screenAgenda == 1)
                  {
                     this._host.screen = 11;
                     this._host.fed = this._host.charFed[this._host.editChar];
                  }
                  if (this._host.screenAgenda == 2)
                  {
                     this._host.screen = 14;
                  }
                  if (this._host.gamMode == 1 || this._host.gamMode == 2 && this._host.matchState != 0)
                  {
                     this._host.FindMatchNews();
                     this._host.screen = 26;
                  }
                  if (this._host.gamMode == 2 && this._host.matchState == 0)
                  {
                     this._host.screen = 13;
                  }
                  this._host.stage.frameRate = 15;
                  this._host.removeEventListener(Event.ENTER_FRAME, this._host.GameScreen);
                  this._host._router.go("Redirect");
               }
            }
         }
      }

      public function EditScreen(event:Event):void
      {
         var colour:uint = 0;
         var c:int = 0;
         var newPage:int = 0;
         var reportedCosts:int = 0;
         var s:Number = NaN;
         var tempX:Number = NaN;
         var tempY:Number = NaN;
         var tempWidth:Number = NaN;
         var tempHeight:Number = NaN;
         var farLeft:Number = NaN;
         var farRight:Number = NaN;
         var factor:Number = NaN;
         var oldClick:int = 0;
         var newStat:int = 0;
         var leaveList:int = 0;
         if (this._host.screenLoaded == 102)
         {
            this._host.removeChild(this._host.gLoading);
            this._host.screenLoaded = 103;
         }
         if (this._host.screenLoaded == 101)
         {
            this._host.screenLoaded = 102;
         }
         if (this._host.screenLoaded > 100 && this._host.screenPaused == 0)
         {
            this._host.ResetText();
            if (this._host.optGamepad > 0)
            {
               this._host.NavigateMenu();
            }
            if (this._host.mouseX >= 0 && this._host.mouseX <= this._host.screenWidth)
            {
               this._host.cMouseX = this._host.mouseX;
            }
            if (this._host.mouseY >= 0 && this._host.mouseY <= this._host.screenHeight)
            {
               this._host.cMouseY = this._host.mouseY;
            }
            this._host.cyc = 1;
            this._host.char = this._host.pChar[this._host.cyc];
            this._host.coz = this._host.pCostume[this._host.cyc];
            this._host.CopyCostume(this._host.char, this._host.coz, 0, 1, 1);
            for (this._host.limb = 1; this._host.limb <= this._host.no_limbs; this._host.limbUpdate[this._host.limb] = 0, ++this._host.limb)
            {
            }
            newPage = -2;
            for (this._host.cyc = 0; this._host.cyc <= 3; ++this._host.cyc)
            {
               if (this._host.cyc == 0 || this._host.screenPage == 140 && this._host.optGamepad <= 0)
               {
                  if (this._host.menuArrow[this._host.cyc].alpha < 0.75)
                  {
                     this._host.menuArrow[this._host.cyc].alpha += 0.1;
                  }
                  if (this._host.cClick > 0 && this._host.keytim <= 0 || this._host.cExit > 0 && this._host.cyc == 0 && this._host.keytim <= 0)
                  {
                     if (this._host.cyc > 0)
                     {
                        this._host.range = 30;
                     }
                     else
                     {
                        this._host.range = 40;
                     }
                     if ((this._host.ps5Editor == null && this._host.ReachedCord(this._host.cMouseSX, this._host.cMouseSY, this._host.menuArrow[this._host.cyc].x, this._host.menuArrow[this._host.cyc].y, this._host.range * this._host.resX)) || this._host.cExit > 0 && this._host.cyc == 0)
                     {
                        if (this._host.cyc == 0)
                        {
                           this._host.cExit = 0;
                           this._host.sBack.play();
                           this._host.keytim = 5;
                           this._host.menuArrow[this._host.cyc].alpha = 0.05;
                           if (this._host.screenPage == 0)
                           {
                              this._host.go = -1;
                           }
                           if (this._host.screenPage == 110 || this._host.screenPage == 120 || this._host.screenPage == 130 || this._host.screenPage == 140 || this._host.screenPage == 150 || this._host.screenPage == 160 || this._host.screenPage == 170)
                           {
                              newPage = 0;
                           }
                           if (this._host.screenPage == 141)
                           {
                              newPage = 140;
                           }
                           if (this._host.screenPage >= 1 && this._host.screenPage < 100)
                           {
                              newPage = 141;
                           }
                           if (this._host.screenPage >= 151 && this._host.screenPage <= 159)
                           {
                              newPage = 150;
                           }
                           if (newPage >= 0 && this._host.screenPage != newPage)
                           {
                              trace("Exiting from screen " + this._host.screenPage + " to " + newPage);
                              this._host.foc = 1;
                              if (newPage == 141)
                              {
                                 if (this._host.screenPage == 18)
                                 {
                                    this._host.foc = 1;
                                 }
                                 if (this._host.screenPage == 3)
                                 {
                                    this._host.foc = 2;
                                 }
                                 if (this._host.screenPage == 2)
                                 {
                                    this._host.foc = 3;
                                 }
                                 if (this._host.screenPage == 8)
                                 {
                                    this._host.foc = 4;
                                 }
                                 if (this._host.screenPage == 11)
                                 {
                                    this._host.foc = 5;
                                 }
                                 if (this._host.screenPage == 1)
                                 {
                                    this._host.foc = 6;
                                 }
                              }
                              this._host.screenPage = newPage;
                              this._host.ChangeMenu();
                           }
                           if (this._host.screenPage == -1)
                           {
                              this._host.ApplyListSelection(this._host.char);
                              this._host.screenPage = this._host.listReturnPage;
                              this._host.foc = this._host.listReturnFoc;
                              this._host.ChangeMenu();
                              this._host.menuBox[this._host.foc].Highlight.alpha = 0.6;
                           }
                        }
                        if (this._host.screenPage == 140)
                        {
                           if (this._host.cyc == 1)
                           {
                              this._host.CopyCostume(this._host.char, 1, this._host.char, 2, 1);
                              this._host.pCostume[1] = 2;
                              this._host.coz = this._host.pCostume[1];
                              this._host.oldCostume = -1;
                           }
                           if (this._host.cyc == 2)
                           {
                              this._host.CopyCostume(this._host.char, 2, this._host.char, 1, 1);
                              this._host.pCostume[1] = 1;
                              this._host.coz = this._host.pCostume[1];
                              this._host.oldCostume = -1;
                           }
                           if (this._host.cyc == 3)
                           {
                              this._host.CopyCostume(this._host.char, 2, this._host.char, 3, 1);
                              this._host.pCostume[1] = 3;
                              this._host.coz = this._host.pCostume[1];
                              this._host.oldCostume = -1;
                           }
                           if (this._host.cyc > 0)
                           {
                              this._host.sSwing.play();
                              this._host.keytim = 5;
                              this._host.menuArrow[this._host.cyc].alpha = 0;
                              this._host.screenPage = 141;
                              this._host.foc = 1;
                              this._host.gotim = 0;
                              this._host.ChangeMenu();
                           }
                        }
                     }
                  }
               }
               else
               {
                  this._host.menuArrow[this._host.cyc].alpha = 0;
               }
            }
            this._host.cyc = 1;
            if (this._host.screenPage >= 0 && this._host.screenPage <= 150 || this._host.screenPage >= 160)
            {
               if (this._host.screenPage == 18 && this._host.foc == 2)
               {
                  this._host.pTA[this._host.cyc] = 0;
               }
               else
               {
                  this._host.pTA[this._host.cyc] = 135;
               }
               if (this._host.cClick > 1)
               {
                  if (Math.abs(this._host.cMouseSX - this._host.ScreenX(this._host.pModel[this._host.cyc])) < 90 * this._host.pScale[this._host.cyc])
                  {
                     if (this._host.cMouseSY < this._host.ScreenY(this._host.pModel[this._host.cyc]) + 25 * this._host.pScale[this._host.cyc] && this._host.cMouseSY > this._host.ScreenY(this._host.pModel[this._host.cyc]) - 300 * this._host.pScale[this._host.cyc])
                     {
                        this._host.distance = this._host.cMouseOldX - this._host.cMouseX;
                        this._host.pTA[this._host.cyc] = this._host.pA[this._host.cyc] + this._host.distance;
                     }
                  }
               }
               this._host.pA[this._host.cyc] = this._host.pTA[this._host.cyc];
               this._host.pTurnSpeed[this._host.cyc] = 1;
            }
            newPage = 0;
            this._host.cyc = 1;
            this._host.char = this._host.pChar[this._host.cyc];
            this._host.coz = this._host.pCostume[this._host.cyc];
            if (this._host.screenPage >= 1 && this._host.screenPage < 100 || this._host.screenPage == 141)
            {
               if (this._host.cClick < 0 && this._host.cMouseSX < this._host.screenWidth / 2)
               {
                  if (this._host.ReachedCord(this._host.cMouseX, this._host.cMouseY, this._host.cMouseSX, this._host.cMouseSY, 5))
                  {
                     s = Number(this._host.pScale[this._host.cyc]);
                     for (this._host.limb = 1; this._host.limb <= 15; ++this._host.limb)
                     {
                        this._host.limbX[this._host.limb] = this._host.ScreenX(this._host.pModel[this._host.cyc].getChildByName(this._host.limbName[this._host.limb]));
                        this._host.limbY[this._host.limb] = this._host.ScreenY(this._host.pModel[this._host.cyc].getChildByName(this._host.limbName[this._host.limb]));
                     }
                     if (this._host.cMouseX > this._host.limbX[8] && this._host.cMouseX < this._host.limbX[11] && this._host.cMouseY < this._host.limbY[2] && this._host.cMouseY > this._host.limbY[3])
                     {
                        newPage = 2;
                        this._host.limbFoc = 2;
                        this._host.foc = 2;
                     }
                     if (this._host.cMouseX > this._host.limbX[3] - 25 * s && this._host.cMouseX < this._host.limbX[3] + 25 * s)
                     {
                        trace("HeadX=" + this._host.limbX[3] + " MouseX=" + this._host.cMouseX);
                        if (this._host.cMouseY <= this._host.limbY[3] + 25 * s && this._host.cMouseY > this._host.limbY[3] + 5 * s)
                        {
                           newPage = 2;
                           this._host.limbFoc = 20;
                           this._host.foc = 4;
                        }
                        if (this._host.cMouseY <= this._host.limbY[3] + 10 * s && this._host.cMouseY > this._host.limbY[3] - 15 * s)
                        {
                           newPage = 3;
                           this._host.limbFoc = 3;
                           this._host.foc = 1;
                        }
                        if (this._host.cMouseY <= this._host.limbY[3] - 15 * s && this._host.cMouseY > this._host.limbY[3] - 60 * s)
                        {
                           newPage = 18;
                           this._host.limbFoc = 18;
                           this._host.foc = 1;
                        }
                     }
                     if (this._host.cMouseX > this._host.limbX[1] - 35 * s && this._host.cMouseX < this._host.limbX[1] + 35 * s && this._host.cMouseY < this._host.limbY[1] + 25 * s && this._host.cMouseY > this._host.limbY[1] - 15 * s)
                     {
                        newPage = 1;
                        this._host.limbFoc = 1;
                        this._host.foc = 1;
                     }
                     if (this._host.cMouseX > this._host.limbX[5] - 10 * s && this._host.cMouseX < this._host.limbX[4] + 10 * s && this._host.cMouseY < this._host.limbY[5] && this._host.cMouseY > this._host.limbY[4])
                     {
                        newPage = 1;
                        this._host.limbFoc = 4;
                        this._host.foc = 3;
                     }
                     if (this._host.cMouseX > this._host.limbX[14] - 10 * s && this._host.cMouseX < this._host.limbX[5] + 10 * s && this._host.cMouseY < this._host.limbY[14] && this._host.cMouseY > this._host.limbY[5])
                     {
                        newPage = 5;
                        this._host.limbFoc = 5;
                        this._host.foc = 3;
                     }
                     if (this._host.cMouseX > this._host.limbX[14] - 10 * s && this._host.cMouseX < this._host.limbX[14] + 10 * s && this._host.cMouseY < this._host.limbY[14] + 40 * s && this._host.cMouseY > this._host.limbY[14])
                     {
                        newPage = 5;
                        this._host.limbFoc = 14;
                        this._host.foc = 4;
                     }
                     if (this._host.cMouseX > this._host.limbX[6] - 10 * s && this._host.cMouseX < this._host.limbX[7] + 10 * s && this._host.cMouseY < this._host.limbY[7] && this._host.cMouseY > this._host.limbY[6])
                     {
                        newPage = 1;
                        this._host.limbFoc = 4;
                        this._host.foc = 3;
                     }
                     if (this._host.cMouseX > this._host.limbX[7] - 10 * s && this._host.cMouseX < this._host.limbX[15] + 10 * s && this._host.cMouseY < this._host.limbY[15] && this._host.cMouseY > this._host.limbY[7])
                     {
                        newPage = 5;
                        this._host.limbFoc = 5;
                        this._host.foc = 3;
                     }
                     if (this._host.cMouseX > this._host.limbX[15] - 10 * s && this._host.cMouseX < this._host.limbX[15] + 10 * s && this._host.cMouseY < this._host.limbY[15] + 25 * s && this._host.cMouseY > this._host.limbY[15])
                     {
                        newPage = 5;
                        this._host.limbFoc = 14;
                        this._host.foc = 4;
                     }
                     if (this._host.cMouseX > this._host.limbX[9] - 10 * s && this._host.cMouseX < this._host.limbX[8] + 10 * s && this._host.cMouseY < this._host.limbY[9] && this._host.cMouseY > this._host.limbY[8])
                     {
                        newPage = 8;
                        this._host.limbFoc = 8;
                        this._host.foc = 1;
                     }
                     if (this._host.cMouseX > this._host.limbX[9] - 10 * s && this._host.cMouseX < this._host.limbX[10] + 10 * s && this._host.cMouseY < this._host.limbY[10] && this._host.cMouseY > this._host.limbY[9])
                     {
                        newPage = 9;
                        this._host.limbFoc = 9;
                        this._host.foc = 1;
                     }
                     if (this._host.cMouseX > this._host.limbX[10] - 10 * s && this._host.cMouseX < this._host.limbX[10] + 10 * s && this._host.cMouseY < this._host.limbY[10] + 25 * s && this._host.cMouseY > this._host.limbY[10])
                     {
                        newPage = 9;
                        this._host.limbFoc = 10;
                        this._host.foc = 4;
                     }
                     if (this._host.cMouseX > this._host.limbX[11] - 10 * s && this._host.cMouseX < this._host.limbX[12] + 10 * s && this._host.cMouseY < this._host.limbY[12] && this._host.cMouseY > this._host.limbY[11])
                     {
                        newPage = 11;
                        this._host.limbFoc = 11;
                        this._host.foc = 1;
                     }
                     if (this._host.cMouseX > this._host.limbX[12] - 10 * s && this._host.cMouseX < this._host.limbX[13] + 10 * s && this._host.cMouseY < this._host.limbY[13] && this._host.cMouseY > this._host.limbY[12])
                     {
                        newPage = 12;
                        this._host.limbFoc = 12;
                        this._host.foc = 1;
                     }
                     if (this._host.cMouseX > this._host.limbX[13] - 10 * s && this._host.cMouseX < this._host.limbX[13] + 10 * s && this._host.cMouseY < this._host.limbY[13] + 25 * s && this._host.cMouseY > this._host.limbY[13])
                     {
                        newPage = 12;
                        this._host.limbFoc = 13;
                        this._host.foc = 4;
                     }
                  }
               }
               if (newPage > 0)
               {
                  trace("Accessing new body part " + newPage + " from direct click");
                  this._host.sProceed.play();
                  this._host.keytim = 5;
                  this._host.screenPage = newPage;
                  this._host.ChangeMenu();
                  this._host.menuBox[this._host.foc].Highlight.alpha = 0.6;
               }
            }
            this._host.char = this._host.pChar[this._host.cyc];
            this._host.coz = this._host.pCostume[this._host.cyc];
            for (this._host.cyc = 1; this._host.cyc <= 3; ++this._host.cyc)
            {
               if (this._host.screenPage >= 1 && this._host.screenPage <= this._host.no_limbs)
               {
                  tempX = Number(this._host.menuSlider[this._host.cyc].x);
                  tempY = Number(this._host.menuSlider[this._host.cyc].y);
                  tempWidth = Number(this._host.menuSlider[this._host.cyc].width);
                  tempHeight = Number(this._host.menuSlider[this._host.cyc].height);
                  farLeft = tempX - tempWidth / 2;
                  farRight = tempX + tempWidth / 2;
                  factor = 0;
                  oldClick = int(this._host.menuSliderClicked[this._host.cyc]);
                  this._host.menuSliderClicked[this._host.cyc] = 0;
                  this._host.menuSlider[this._host.cyc].visible = true;
                  if (this._host.menuSlider[this._host.cyc].alpha < 1)
                  {
                     this._host.menuSlider[this._host.cyc].alpha += 0.1;
                  }
                  if (this._host.gotim > 10)
                  {
                     if (this._host.cClick > 0 && this._host.cMouseSX > tempX - 150 * this._host.resX && this._host.cMouseSY < 155 * this._host.resY)
                     {
                        if (this._host.cMouseY >= tempY - tempHeight / 2 && this._host.cMouseY <= tempY + tempHeight / 2)
                        {
                           if (this._host.cMouseX >= farLeft - 15 && this._host.cMouseX <= farRight + 15)
                           {
                              this._host.menuSliderClicked[this._host.cyc] = 1;
                              if (oldClick == 0)
                              {
                                 this._host.ProduceSound(this._host.sBrowse, 0, 0, 1);
                              }
                           }
                           if (this._host.cMouseX >= farLeft && this._host.cMouseX <= farRight)
                           {
                              factor = this._host.GetPercent(this._host.cMouseX - farLeft, farRight - farLeft) * 2;
                              if (factor < 5)
                              {
                                 factor = 5;
                              }
                              if (factor > 200)
                              {
                                 factor = 200;
                              }
                           }
                           if (this._host.cMouseX >= farLeft - 15 && this._host.cMouseX < farLeft)
                           {
                              factor = 5;
                           }
                           if (this._host.cMouseX > farRight && this._host.cMouseX <= farRight + 15)
                           {
                              factor = 200;
                           }
                           factor = Math.round(factor / 5) * 5;
                           if (factor > 0 && this._host.cyc == 1)
                           {
                              this._host.charR[this._host.char][this._host.coz][this._host.limbFoc] = factor / 100;
                           }
                           if (factor > 0 && this._host.cyc == 2)
                           {
                              this._host.charG[this._host.char][this._host.coz][this._host.limbFoc] = factor / 100;
                           }
                           if (factor > 0 && this._host.cyc == 3)
                           {
                              this._host.charB[this._host.char][this._host.coz][this._host.limbFoc] = factor / 100;
                           }
                        }
                     }
                     if (this._host.optGamepad > 0 && this._host.foc == this._host.no_boxes + this._host.cyc)
                     {
                        if (this._host.ButtonBrowse(1, 1) < 0)
                        {
                           if (this._host.cyc == 1 && this._host.charR[this._host.char][this._host.coz][this._host.limbFoc] > 0.1)
                           {
                              this._host.charR[this._host.char][this._host.coz][this._host.limbFoc] -= 0.05;
                           }
                           if (this._host.cyc == 2 && this._host.charG[this._host.char][this._host.coz][this._host.limbFoc] > 0.1)
                           {
                              this._host.charG[this._host.char][this._host.coz][this._host.limbFoc] -= 0.05;
                           }
                           if (this._host.cyc == 3 && this._host.charB[this._host.char][this._host.coz][this._host.limbFoc] > 0.1)
                           {
                              this._host.charB[this._host.char][this._host.coz][this._host.limbFoc] -= 0.05;
                           }
                           this._host.menuSliderClicked[this._host.cyc] = 1;
                        }
                        if (this._host.ButtonBrowse(1, 1) > 0)
                        {
                           if (this._host.cyc == 1 && this._host.charR[this._host.char][this._host.coz][this._host.limbFoc] < 2)
                           {
                              this._host.charR[this._host.char][this._host.coz][this._host.limbFoc] += 0.05;
                           }
                           if (this._host.cyc == 2 && this._host.charG[this._host.char][this._host.coz][this._host.limbFoc] < 2)
                           {
                              this._host.charG[this._host.char][this._host.coz][this._host.limbFoc] += 0.05;
                           }
                           if (this._host.cyc == 3 && this._host.charB[this._host.char][this._host.coz][this._host.limbFoc] < 2)
                           {
                              this._host.charB[this._host.char][this._host.coz][this._host.limbFoc] += 0.05;
                           }
                           this._host.menuSliderClicked[this._host.cyc] = 1;
                        }
                     }
                  }
                  if (this._host.optGamepad > 0 && this._host.foc == this._host.no_boxes + this._host.cyc)
                  {
                     colour = 16772608;
                  }
                  else
                  {
                     colour = 16737894;
                  }
                  if (this._host.cyc == 1)
                  {
                     this._host.DisplayText(this._host.cyc, Math.round(this._host.charR[this._host.char][this._host.coz][this._host.limbFoc] * 100) + "%", farLeft + 5 + this._host.PercentOf(tempWidth / 2, this._host.charR[this._host.char][this._host.coz][this._host.limbFoc] * 100), tempY, 1, this._host.fontComic, 24, 1, colour, 0, 100);
                  }
                  if (this._host.optGamepad > 0 && this._host.foc == this._host.no_boxes + this._host.cyc)
                  {
                     colour = 16772608;
                  }
                  else
                  {
                     colour = 10092441;
                  }
                  if (this._host.cyc == 2)
                  {
                     this._host.DisplayText(this._host.cyc, Math.round(this._host.charG[this._host.char][this._host.coz][this._host.limbFoc] * 100) + "%", farLeft + 5 + this._host.PercentOf(tempWidth / 2, this._host.charG[this._host.char][this._host.coz][this._host.limbFoc] * 100), tempY, 1, this._host.fontComic, 24, 1, colour, 0, 100);
                  }
                  if (this._host.optGamepad > 0 && this._host.foc == this._host.no_boxes + this._host.cyc)
                  {
                     colour = 16772608;
                  }
                  else
                  {
                     colour = 10066431;
                  }
                  if (this._host.cyc == 3)
                  {
                     this._host.DisplayText(this._host.cyc, Math.round(this._host.charB[this._host.char][this._host.coz][this._host.limbFoc] * 100) + "%", farLeft + 5 + this._host.PercentOf(tempWidth / 2, this._host.charB[this._host.char][this._host.coz][this._host.limbFoc] * 100), tempY, 1, this._host.fontComic, 24, 1, colour, 0, 100);
                  }
               }
               else
               {
                  this._host.menuSlider[this._host.cyc].visible = false;
               }
            }
            this._host.cyc = 1;
            this._host.char = this._host.pChar[this._host.cyc];
            this._host.coz = this._host.pCostume[this._host.cyc];
            if (this._host.screenPage == 0)
            {
               if (this._host.gamMode > 0 && this._host.charEditBlock[this._host.editChar] == 2)
               {
                  this._host.menuActive[1] = 0;
               }
               if (this._host.gamMode > 0 && this._host.charEditBlock[this._host.editChar] == 1)
               {
                  this._host.menuActive[4] = 0;
               }
               if (this._host.gamMode > 0 && this._host.charEditBlock[this._host.editChar] == 9)
               {
                  this._host.menuActive[6] = 0;
               }
               if (this._host.screenAgenda == 3)
               {
                  this._host.menuActive[6] = 0;
               }
               for (this._host.count = 1; this._host.count < this._host.no_boxes; ++this._host.count)
               {
                  if (this._host.screenAgenda != 3)
                  {
                     if (this._host.gamMode == 1 && this._host.charClause[this._host.editChar][1] == 0)
                     {
                        this._host.menuActive[this._host.count] = 0;
                     }
                     if (this._host.gamMode == 2 && this._host.charClause[this._host.editChar][1] > 0 && this._host.editChar != this._host.gamChar)
                     {
                        this._host.menuActive[this._host.count] = 0;
                     }
                  }
                  if (this._host.menuClicked[this._host.count] != 0 && this._host.keytim == 0)
                  {
                     if (this._host.menuActive[this._host.count] > 0)
                     {
                        if (this._host.count == 2 && this._host.gamMode > 0 && this._host.screenAgenda != 3)
                        {
                           this._host.sProceed.play();
                           this._host.go = 3;
                        }
                        else
                        {
                           this._host.sBrowse.play();
                           this._host.keytim = 10;
                           this._host.screenPage = 100 + 10 * this._host.count;
                           this._host.foc = 1;
                           this._host.gotim = 0;
                           this._host.ChangeMenu();
                        }
                     }
                     else
                     {
                        this._host.sBlock.play();
                        this._host.keytim = 10;
                     }
                  }
               }
               if (this._host.menuClicked[this._host.no_boxes] != 0 && this._host.keytim == 0)
               {
                  this._host.sProceed.play();
                  this._host.go = 1;
               }
            }
            if (this._host.screenPage == 110)
            {
               if (this._host.gamMode > 0 && this._host.charEditBlock[this._host.editChar] == 2 || this._host.optTextInput == 0)
               {
                  this._host.menuActive[1] = 0;
               }
               if (this._host.gamMode > 0 && this._host.screenAgenda != 3)
               {
                  this._host.menuActive[2] = 0;
                  this._host.menuActive[3] = 0;
                  this._host.menuActive[4] = 0;
                  this._host.menuActive[8] = 0;
               }
               this._host.charAge[this._host.char] = this._host.BrowseOption(this._host.charAge[this._host.char], 2, 1, 1, 16, 99, 0);
               this._host.menuVariable[2] = this._host.CareerAge(this._host.char) + " yrs";
               this._host.charGender[this._host.char] = this._host.BrowseOption(this._host.charGender[this._host.char], 3, 1, 5, 0, 1, 1);
               this._host.menuVariable[3] = this._host.textGender[this._host.charGender[this._host.char]];
               this._host.n = 4;
               this._host.charHeight[this._host.char] = this._host.BrowseOption(this._host.charHeight[this._host.char], this._host.n, 1, 2, 28, 206, 0);
               this._host.menuVariable[this._host.n] = this._host.DescribeHeight(this._host.charHeight[this._host.char]);
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.pScale[this._host.cyc] = this._host.charHeight[this._host.char] / 100;
                  this._host.scaler = 0.06 * this._host.pScale[this._host.cyc];
                  this._host.pModel[this._host.cyc].setScale(this._host.scaler, this._host.scaler, this._host.scaler);
               }
               if (this._host.gamMode > 0 && this._host.screenAgenda != 3)
               {
                  this._host.menuActive[5] = 0;
               }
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
               this._host.n = 5;
               this._host.charBuild[this._host.char] = this._host.BrowseOption(this._host.charBuild[this._host.char], this._host.n, 1, 3, this._host.min, this._host.max, 1);
               this._host.menuVariable[this._host.n] = this._host.textBuild[this._host.charBuild[this._host.char]];
               this._host.n = 6;
               if (this._host.charBuild[this._host.char] != this._host.editMould)
               {
                  this._host.menuActive[this._host.n] = 1;
               }
               else
               {
                  this._host.menuActive[this._host.n] = 0;
               }
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  if (this._host.menuActive[this._host.n] > 0)
                  {
                     this._host.sProceed.play();
                     this._host.editReload = this._host.coz;
                     this._host.go = 1;
                     this._host.screen = 60;
                  }
                  else if (this._host.keytim <= 0)
                  {
                     this._host.sBlock.play();
                     this._host.keytim = 10;
                  }
               }
               if (this._host.gamMode > 0 && (this._host.editChar == this._host.gamChar || this._host.charEditBlock[this._host.editChar] == 3))
               {
                  this._host.menuActive[7] = 0;
               }
               if (this._host.gamMode > 0 && this._host.charEditBlock[this._host.editChar] == 4)
               {
                  this._host.menuActive[8] = 0;
               }
               this._host.n = 7;
               this._host.charRole[this._host.char] = this._host.BrowseOption(this._host.charRole[this._host.char], this._host.n, 1, 5, 1, 3, 1);
               this._host.menuVariable[this._host.n] = this._host.textRole[this._host.charRole[this._host.char]];
               this._host.n = 8;
               this._host.charHeel[this._host.char] = this._host.BrowseOption(this._host.charHeel[this._host.char], this._host.n, 1, 5, 0, 1, 1);
               this._host.menuVariable[this._host.n] = this._host.textAllegiance[this._host.charHeel[this._host.char]];
            }
            if (this._host.screenPage == 120)
            {
               if (this._host.screenAgenda == 3)
               {
                  this._host.editPoints = 350;
               }
               else
               {
                  this._host.editPoints = 999;
               }
               for (this._host.count = 2; this._host.count <= 6; this._host.editPoints -= this._host.charStat[this._host.char][this._host.count], ++this._host.count)
               {
               }
               if (this._host.editPoints < 0)
               {
                  this._host.editPoints = 0;
               }
               if (this._host.screenAgenda == 3)
               {
                  if (this._host.editPoints > 0)
                  {
                     this._host.DisplayText(1, this._host.editPoints + " Points Remaining", 430 * this._host.resX, 22 * this._host.resY, 1, this._host.fontComic, 18, 1, 16772608, 0, 100);
                  }
                  if (this._host.editPoints <= 0)
                  {
                     this._host.DisplayText(1, "No Points Remaining!", 430 * this._host.resX, 22 * this._host.resY, 1, this._host.fontComic, 18, 1, 16711680, 0, 100);
                  }
               }
               if (this._host.screenAgenda == 3)
               {
                  this._host.menuActive[1] = 0;
                  this._host.menuActive[7] = 0;
                  this._host.menuActive[8] = 0;
               }
               for (this._host.count = 1; this._host.count <= 8; ++this._host.count)
               {
                  if (this._host.gamMode > 0 && this._host.screenAgenda != 3)
                  {
                     this._host.menuActive[this._host.count] = 0;
                  }
                  newStat = int(this._host.charStat[this._host.char][this._host.count]);
                  newStat = this._host.BrowseOption(this._host.charStat[this._host.char][this._host.count], this._host.count, 1, 1, 50, 99, 0);
                  if (this._host.editPoints <= 0 && newStat > this._host.charStat[this._host.char][this._host.count])
                  {
                     newStat = int(this._host.charStat[this._host.char][this._host.count]);
                  }
                  this._host.charStat[this._host.char][this._host.count] = newStat;
                  this._host.pStat[this._host.cyc][this._host.count] = newStat;
                  this._host.menuVariable[this._host.count] = this._host.charStat[this._host.char][this._host.count] + "%";
               }
            }
            if (this._host.screenPage == 130)
            {
               if (this._host.gamMode > 0 && this._host.charEditBlock[this._host.editChar] == 5)
               {
                  for (this._host.count = 1; this._host.count <= 6; this._host.menuActive[this._host.count] = 0, ++this._host.count)
                  {
                  }
               }
               this._host.charStance[this._host.char] = this._host.BrowseOption(this._host.charStance[this._host.char], 1, 1, 2, 1, this._host.no_stances, 1);
               this._host.charWalk[this._host.char] = this._host.BrowseOption(this._host.charWalk[this._host.char], 2, 1, 2, 1, this._host.no_walks, 1);
               for (this._host.count = 1; this._host.count <= 4; ++this._host.count)
               {
                  this._host.charTaunt[this._host.char][this._host.count] = this._host.BrowseOption(this._host.charTaunt[this._host.char][this._host.count], 2 + this._host.count, 1, 1, 0, this._host.tauntStandard.length - 1, 1);
               }
            }
            if (this._host.screenPage == 170)
            {
               if (this._host.gamMode > 0 && this._host.charEditBlock[this._host.editChar] == 6)
               {
                  this._host.menuActive[3] = 0;
               }
               if (this._host.gamMode > 0 && this._host.charEditBlock[this._host.editChar] == 10)
               {
                  this._host.menuActive[1] = 0;
               }
               this._host.n = 1;
               this._host.charProp[this._host.char] = this._host.BrowseOption(this._host.charProp[this._host.char], this._host.n, 1, 2, 0, this._host.no_weaptypes, 1);
               if (this._host.charProp[this._host.char] > 0)
               {
                  this._host.menuVariable[this._host.n] = this._host.weapName[this._host.charProp[this._host.char]];
               }
               else
               {
                  this._host.menuVariable[this._host.n] = "None";
               }
               this._host.n = 2;
               this._host.charLight[this._host.char] = this._host.BrowseOption(this._host.charLight[this._host.char], this._host.n, 1, 2, 0, this._host.no_lights, 1);
               this._host.menuVariable[this._host.n] = this._host.textLight[this._host.charLight[this._host.char]];
               this._host.n = 3;
               this._host.charTheme[this._host.char] = this._host.BrowseOption(this._host.charTheme[this._host.char], this._host.n, 1, 2, 0, this._host.no_themes, 1);
               if (this._host.charTheme[this._host.char] == 0)
               {
                  this._host.menuVariable[this._host.n] = "None";
               }
               if (this._host.foc == this._host.n)
               {
                  if (this._host.charTheme[this._host.char] == 0 && this._host.chTheme != null)
                  {
                     this._host.StopTheme();
                     this._host.chTheme = null;
                     this._host.chThemePlaying = 0;
                  }
                  if (this._host.charTheme[this._host.char] > 0 && this._host.chThemePlaying != this._host.charTheme[this._host.char])
                  {
                     this._host.PlayTheme(this._host.charTheme[this._host.char], this._host.charThemeStart[this._host.char], 1);
                  }
               }
               this._host.n = 4;
               this._host.charTitan[this._host.char] = this._host.BrowseOption(this._host.charTitan[this._host.char], this._host.n, 1, 2, 0, this._host.no_Titan, 1);
               this._host.menuVariable[this._host.n] = this._host.textTitan[this._host.charTitan[this._host.char]];
               this._host.n = 5;
               this._host.charPyro[this._host.char] = this._host.BrowseOption(this._host.charPyro[this._host.char], this._host.n, 1, 2, 0, this._host.no_pyro, 1);
               this._host.menuVariable[this._host.n] = this._host.textPyro[this._host.charPyro[this._host.char]];
               this._host.n = 6;
               this._host.charGear[this._host.char] = this._host.BrowseOption(this._host.charGear[this._host.char], this._host.n, 1, 2, 0, this._host.no_gears, 1);
               this._host.menuVariable[this._host.n] = this._host.textGear[this._host.charGear[this._host.char]];
               if (this._host.optDeviceMusic > 0)
               {
                  this._host.n += 1;
                  this._host.menuActive[this._host.n] = this._host.menuActive[3];
                  if (this._host.menuClicked[this._host.n] != 0 && this._host.keytim == 0)
                  {
                     if (this._host.menuActive[this._host.n] > 0)
                     {
                        this._host.PickDeviceSong();
                        this._host.keytim = 10;
                     }
                     else
                     {
                        this._host.sBlock.play();
                        this._host.keytim = 10;
                     }
                  }
                  this._host.menuVariable[this._host.n] = this._host.charThemeName[this._host.char];
               }
               this._host.n += 1;
               this._host.menuActive[this._host.n] = this._host.menuActive[3];
               this._host.charThemeStart[this._host.char] = this._host.BrowseOption(this._host.charThemeStart[this._host.char], this._host.n, 1, 1, 0, 90, 0);
               this._host.menuVariable[this._host.n] = this._host.charThemeStart[this._host.char] + " seconds";
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.PlayCharTheme(this._host.char);
               }
               this._host.n += 1;
               if (this._host.no_boxes == this._host.n && this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.sProceed.play();
                  this._host.go = 2;
               }
            }
            if (this._host.screenPage == 140)
            {
               for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
               {
                  if (this._host.menuClicked[this._host.count] != 0 && this._host.keytim == 0)
                  {
                     this._host.sBrowse.play();
                     this._host.keytim = 10;
                     this._host.pCostume[this._host.cyc] = this._host.count;
                     this._host.coz = this._host.pCostume[this._host.cyc];
                     this._host.screenPage = 141;
                     this._host.foc = 1;
                     this._host.gotim = 0;
                     this._host.ChangeMenu();
                  }
               }
            }
            if (this._host.screenPage == 141)
            {
               for (this._host.count = 1; this._host.count <= 9; ++this._host.count)
               {
                  if (this._host.menuClicked[this._host.count] != 0 && this._host.keytim == 0)
                  {
                     trace("Accessing body part option " + this._host.count + " from menu");
                     this._host.ProduceSound(this._host.sProceed, 0, 0, 1);
                     this._host.keytim = 10;
                     this._host.screenPage = this._host.limbMap[this._host.count];
                     this._host.foc = 1;
                     this._host.gotim = 0;
                     this._host.limbFoc = this._host.screenPage;
                     this._host.limbOldFoc = this._host.limbFoc;
                     this._host.ChangeMenu();
                  }
               }
            }
            if (this._host.screenPage == 18)
            {
               this._host.n = 1;
               this._host.charHairStyle[this._host.char] = this._host.BrowseOption(this._host.charHairStyle[this._host.char], this._host.n, 1, 2, 0, this._host.no_hairstyles, 1);
               this._host.n = 2;
               this._host.charHairLength[this._host.char] = this._host.BrowseOption(this._host.charHairLength[this._host.char], this._host.n, 1, 3, 0, 3, 1);
               if (this._host.charHairLength[this._host.char] == 0)
               {
                  this._host.menuVariable[this._host.n] = "None";
               }
               if (this._host.charHairLength[this._host.char] == 1)
               {
                  this._host.menuVariable[this._host.n] = "Ponytail";
               }
               if (this._host.charHairLength[this._host.char] == 2)
               {
                  this._host.menuVariable[this._host.n] = "Thick";
               }
               if (this._host.charHairLength[this._host.char] == 3)
               {
                  this._host.menuVariable[this._host.n] = "Transparent";
               }
               this._host.n = 3;
               this._host.charLimb[this._host.char][this._host.coz][18] = this._host.BrowseOption(this._host.charLimb[this._host.char][this._host.coz][18], this._host.n, 1, 2, 1, this._host.no_hairs + this._host.no_alpha_hairs - 2, 1);
               this._host.n = 4;
               this._host.charShave[this._host.char] = this._host.BrowseOption(this._host.charShave[this._host.char], this._host.n, 1, 2, 0, this._host.no_shaves, 1);
               this._host.n = 5;
               this._host.charLimb[this._host.char][this._host.coz][22] = this._host.BrowseOption(this._host.charLimb[this._host.char][this._host.coz][22], this._host.n, 1, 2, 0, this._host.no_hats, 1);
               if (this._host.foc == 5)
               {
                  this._host.limbFoc = 22;
               }
               else
               {
                  this._host.limbFoc = 18;
               }
            }
            if (this._host.screenPage == 3)
            {
               if (this._host.foc == 5)
               {
                  this._host.limbFoc = 21;
               }
               else
               {
                  this._host.limbFoc = 3;
               }
               if (this._host.gamMode > 0 && this._host.screenAgenda != 3)
               {
                  this._host.menuActive[1] = 0;
                  this._host.menuActive[2] = 0;
               }
               this._host.n = 1;
               this._host.charLimb[this._host.char][this._host.coz][3] = this._host.BrowseOption(this._host.charLimb[this._host.char][this._host.coz][3], this._host.n, 1, 2, 1, this._host.no_faces, 1);
               this._host.n = 2;
               this._host.charEyes[this._host.char] = this._host.BrowseOption(this._host.charEyes[this._host.char], this._host.n, 1, 2, 0, this._host.no_eyes, 1);
               this._host.n = 3;
               this._host.charBrows[this._host.char] = this._host.BrowseOption(this._host.charBrows[this._host.char], this._host.n, 1, 3, 1, 3, 1);
               this._host.menuVariable[this._host.n] = this._host.textDemeanour[this._host.charBrows[this._host.char]];
               this._host.n = 4;
               this._host.charBeard[this._host.char] = this._host.BrowseOption(this._host.charBeard[this._host.char], this._host.n, 1, 2, 0, this._host.no_beards, 1);
               this._host.n = 5;
               this._host.charLimb[this._host.char][this._host.coz][21] = this._host.BrowseOption(this._host.charLimb[this._host.char][this._host.coz][21], this._host.n, 1, 2, 0, this._host.no_alpha_beards, 1);
            }
            if (this._host.screenPage == 2)
            {
               if (this._host.limbFoc != 2 && this._host.limbFoc != 20)
               {
                  this._host.limbFoc = 2;
               }
               this._host.n = 1;
               this._host.charFlesh[this._host.char][this._host.coz][2] = this._host.BrowseOption(this._host.charFlesh[this._host.char][this._host.coz][2], this._host.n, 1, 2, 0, this._host.no_bodies_flesh, 1);
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.limbFoc = 2;
               }
               this._host.n = 2;
               this._host.charLimb[this._host.char][this._host.coz][2] = this._host.BrowseOption(this._host.charLimb[this._host.char][this._host.coz][2], this._host.n, 1, 2, 1, this._host.no_bodies, 1);
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.limbFoc = 2;
               }
               this._host.n = 3;
               this._host.charBaggy[this._host.char][this._host.coz][2] = this._host.BrowseOption(this._host.charBaggy[this._host.char][this._host.coz][2], this._host.n, 1, 5, 0, 1, 1);
               this._host.menuVariable[this._host.n] = this._host.textOnOff[this._host.charBaggy[this._host.char][this._host.coz][2]];
               this._host.n = 4;
               this._host.charLimb[this._host.char][this._host.coz][20] = this._host.BrowseOption(this._host.charLimb[this._host.char][this._host.coz][20], this._host.n, 1, 2, 1, this._host.no_necks, 1);
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.limbFoc = 20;
               }
               this._host.n = 5;
               this._host.charFlesh[this._host.char][this._host.coz][20] = this._host.BrowseOption(this._host.charFlesh[this._host.char][this._host.coz][20], this._host.n, 1, 2, 0, this._host.no_necks_flesh, 1);
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.limbFoc = 20;
               }
            }
            if (this._host.screenPage == 8 || this._host.screenPage == 11)
            {
               if (this._host.screenPage == 11)
               {
                  this._host.limb = 11;
               }
               else
               {
                  this._host.limb = 8;
               }
               if (this._host.limbFoc != this._host.limb)
               {
                  this._host.limbFoc = this._host.limb;
               }
               this._host.n = 1;
               this._host.charLimb[this._host.char][this._host.coz][this._host.limb] = this._host.BrowseOption(this._host.charLimb[this._host.char][this._host.coz][this._host.limb], this._host.n, 1, 2, 1, this._host.no_arms, 1);
               this._host.n = 2;
               this._host.charFlesh[this._host.char][this._host.coz][this._host.limb] = this._host.BrowseOption(this._host.charFlesh[this._host.char][this._host.coz][this._host.limb], this._host.n, 1, 2, 0, this._host.no_arms_flesh, 1);
               this._host.n = 3;
               this._host.charPads[this._host.char][this._host.coz][this._host.limb] = this._host.BrowseOption(this._host.charPads[this._host.char][this._host.coz][this._host.limb], this._host.n, 1, 3, 0, this._host.no_elbowpads, 1);
            }
            if (this._host.screenPage == 9 || this._host.screenPage == 12)
            {
               if (this._host.screenPage == 12)
               {
                  this._host.limb = 12;
               }
               else
               {
                  this._host.limb = 9;
               }
               if (this._host.limbFoc != this._host.limb && this._host.limbFoc != this._host.limb + 1)
               {
                  this._host.limbFoc = this._host.limb;
               }
               this._host.n = 1;
               this._host.charLimb[this._host.char][this._host.coz][this._host.limb] = this._host.BrowseOption(this._host.charLimb[this._host.char][this._host.coz][this._host.limb], this._host.n, 1, 2, 1, this._host.no_arms, 1);
               this._host.n = 2;
               this._host.charFlesh[this._host.char][this._host.coz][this._host.limb] = this._host.BrowseOption(this._host.charFlesh[this._host.char][this._host.coz][this._host.limb], this._host.n, 1, 2, 0, this._host.no_arms_flesh, 1);
               this._host.n = 3;
               this._host.charBaggy[this._host.char][this._host.coz][9] = this._host.BrowseOption(this._host.charBaggy[this._host.char][this._host.coz][9], this._host.n, 1, 3, 0, 1, 1);
               this._host.menuVariable[this._host.n] = this._host.textOnOff[this._host.charBaggy[this._host.char][this._host.coz][9]];
               if (this._host.menuClicked[1] != 0 || this._host.menuClicked[2] != 0 || this._host.menuClicked[3] != 0)
               {
                  this._host.limbFoc = this._host.limb;
               }
               this._host.n = 4;
               this._host.charLimb[this._host.char][this._host.coz][this._host.limb + 1] = this._host.BrowseOption(this._host.charLimb[this._host.char][this._host.coz][this._host.limb + 1], this._host.n, 1, 2, 1, this._host.no_hands, 1);
               this._host.n = 5;
               this._host.charFlesh[this._host.char][this._host.coz][this._host.limb + 1] = this._host.BrowseOption(this._host.charFlesh[this._host.char][this._host.coz][this._host.limb + 1], this._host.n, 1, 2, 0, this._host.no_hands_flesh, 1);
               if (this._host.menuClicked[4] != 0 || this._host.menuClicked[5] != 0)
               {
                  this._host.limbFoc = this._host.limb + 1;
               }
            }
            if (this._host.screenPage == 1 || this._host.screenPage == 4 || this._host.screenPage == 16)
            {
               if (this._host.limbFoc != 1 && this._host.limbFoc != 4)
               {
                  this._host.limbFoc = 1;
               }
               this._host.n = 1;
               this._host.charLimb[this._host.char][this._host.coz][1] = this._host.BrowseOption(this._host.charLimb[this._host.char][this._host.coz][1], this._host.n, 1, 2, 1, this._host.no_legs, 1);
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.limbFoc = 1;
               }
               this._host.n = 2;
               this._host.charBaggy[this._host.char][this._host.coz][4] = this._host.BrowseOption(this._host.charBaggy[this._host.char][this._host.coz][4], this._host.n, 1, 5, 0, 1, 1);
               this._host.menuVariable[this._host.n] = this._host.textOnOff[this._host.charBaggy[this._host.char][this._host.coz][4]];
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.limbFoc = 1;
               }
               this._host.n = 3;
               this._host.charLimb[this._host.char][this._host.coz][4] = this._host.BrowseOption(this._host.charLimb[this._host.char][this._host.coz][4], this._host.n, 1, 2, 1, this._host.no_legs, 1);
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.limbFoc = 4;
               }
               this._host.n = 4;
               this._host.charFlesh[this._host.char][this._host.coz][4] = this._host.BrowseOption(this._host.charFlesh[this._host.char][this._host.coz][4], this._host.n, 1, 2, 0, this._host.no_legs_flesh, 1);
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.limbFoc = 1;
               }
               this._host.n = 5;
               this._host.charPads[this._host.char][this._host.coz][4] = this._host.BrowseOption(this._host.charPads[this._host.char][this._host.coz][4], this._host.n, 1, 2, 0, this._host.no_kneepads, 1);
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.limbFoc = 4;
               }
            }
            if (this._host.screenPage == 5 || this._host.screenPage == 14)
            {
               if (this._host.limbFoc != 5 && this._host.limbFoc != 14)
               {
                  this._host.limbFoc = 14;
               }
               this._host.n = 1;
               this._host.charPads[this._host.char][this._host.coz][4] = this._host.BrowseOption(this._host.charPads[this._host.char][this._host.coz][4], this._host.n, 1, 2, 0, this._host.no_kneepads, 1);
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.limbFoc = 5;
               }
               this._host.n = 2;
               this._host.charFlesh[this._host.char][this._host.coz][5] = this._host.BrowseOption(this._host.charFlesh[this._host.char][this._host.coz][5], this._host.n, 1, 2, 0, this._host.no_legs_flesh, 1);
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.limbFoc = 5;
               }
               this._host.n = 3;
               this._host.charLimb[this._host.char][this._host.coz][5] = this._host.BrowseOption(this._host.charLimb[this._host.char][this._host.coz][5], this._host.n, 1, 2, 1, this._host.no_legs, 1);
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.limbFoc = 5;
               }
               this._host.n = 4;
               this._host.charLimb[this._host.char][this._host.coz][14] = this._host.BrowseOption(this._host.charLimb[this._host.char][this._host.coz][14], this._host.n, 1, 2, 1 - this._host.no_feet, this._host.no_legs, 1);
               if (this._host.charLimb[this._host.char][this._host.coz][14] == -1)
               {
                  this._host.menuVariable[this._host.n] = "White Wrap";
               }
               if (this._host.charLimb[this._host.char][this._host.coz][14] == -2)
               {
                  this._host.menuVariable[this._host.n] = "Black Wrap";
               }
               if (this._host.menuClicked[this._host.n] != 0)
               {
                  this._host.limbFoc = 14;
               }
               this._host.n = 5;
               this._host.charBaggy[this._host.char][this._host.coz][5] = this._host.BrowseOption(this._host.charBaggy[this._host.char][this._host.coz][5], this._host.n, 1, 3, 0, 1, 1);
               this._host.menuVariable[this._host.n] = this._host.textOnOff[this._host.charBaggy[this._host.char][this._host.coz][5]];
            }
            if (this._host.screenPage == 150)
            {
               if (this._host.gamMode > 0 && this._host.charEditBlock[this._host.editChar] == 7)
               {
                  this._host.menuActive[1] = 0;
                  this._host.menuActive[2] = 0;
               }
               if (this._host.gamMode > 0 && this._host.charEditBlock[this._host.editChar] == 8)
               {
                  this._host.menuActive[3] = 0;
                  this._host.menuActive[4] = 0;
                  this._host.menuActive[5] = 0;
                  this._host.menuActive[6] = 0;
               }
               for (this._host.count = 1; this._host.count <= this._host.no_boxes; ++this._host.count)
               {
                  if (this._host.menuClicked[this._host.count] != 0 && this._host.keytim == 0)
                  {
                     if (this._host.menuActive[this._host.count] > 0)
                     {
                        this._host.sBrowse.play();
                        this._host.keytim = 10;
                        this._host.screenPage = 150 + this._host.count;
                        this._host.gotim = 0;
                        if (this._host.optGamepad > 0)
                        {
                           this._host.foc = 1;
                        }
                        else
                        {
                           this._host.foc = 0;
                        }
                        this._host.ChangeMenu();
                     }
                     else
                     {
                        this._host.sBlock.play();
                        this._host.keytim = 10;
                     }
                  }
               }
            }
            if (this._host.screenPage == 158)
            {
               var sfChar:int = this._host.char;
               var curSigType:int = this._host.GetSignatureFinisher().getSignatureType(sfChar);
               var curSigMove:int = this._host.GetSignatureFinisher().getSignatureMove(sfChar);
               var curFinType:int = this._host.GetSignatureFinisher().getFinisherType(sfChar);
               var curFinMove:int = this._host.GetSignatureFinisher().getFinisherMove(sfChar);

               // Row 1: Signature Type (0=Grapple, 1=Attack)
               var newSigType:int = this._host.BrowseOption(curSigType, 1, 1, 3, 0, 1, 1);
               this._host.menuVariable[1] = (newSigType == 1) ? "Attack" : "Grapple";
               if (newSigType != curSigType)
               {
                  curSigType = newSigType;
                  curSigMove = (curSigType == 1) ? int(this._host.charAttack[sfChar][3]) : int(this._host.charMove[sfChar][9]);
                  this._host.GetSignatureFinisher().setSignatureConfig(sfChar, curSigType, curSigMove);
                  this._host.GetSignatureFinisher().saveConfigs();
               }

               // Row 2: Signature Move (cycles Attack slots 3..4 or Front Grapple slots 9..15)
               var sigPool:Array = (curSigType == 1)
                  ? [this._host.charAttack[sfChar][3], this._host.charAttack[sfChar][4], this._host.charAttack[sfChar][5]]
                  : [this._host.charMove[sfChar][9], this._host.charMove[sfChar][10], this._host.charMove[sfChar][11], this._host.charMove[sfChar][12], this._host.charMove[sfChar][13], this._host.charMove[sfChar][14], this._host.charMove[sfChar][15]];
               var sigIdx:int = 0;
               for (var si:int = 0; si < sigPool.length; si++)
               {
                  if (int(sigPool[si]) == curSigMove)
                  {
                     sigIdx = si;
                     break;
                  }
               }
               var newSigIdx:int = this._host.BrowseOption(sigIdx, 2, 1, 3, 0, sigPool.length - 1, 1);
               if (newSigIdx != sigIdx)
               {
                  curSigMove = int(sigPool[newSigIdx]);
                  this._host.GetSignatureFinisher().setSignatureConfig(sfChar, curSigType, curSigMove);
                  this._host.GetSignatureFinisher().saveConfigs();
               }
               this._host.menuVariable[2] = (this._host.textMove[curSigMove] != null) ? this._host.textMove[curSigMove] : ("Move #" + curSigMove);

               // Row 3: Finisher Type (0=Grapple, 1=Attack)
               var newFinType:int = this._host.BrowseOption(curFinType, 3, 1, 3, 0, 1, 1);
               this._host.menuVariable[3] = (newFinType == 1) ? "Attack" : "Grapple";
               if (newFinType != curFinType)
               {
                  curFinType = newFinType;
                  curFinMove = (curFinType == 1) ? int(this._host.charAttack[sfChar][4]) : int(this._host.charMove[sfChar][15]);
                  this._host.GetSignatureFinisher().setFinisherConfig(sfChar, curFinType, curFinMove);
                  this._host.GetSignatureFinisher().saveConfigs();
               }

               // Row 4: Finisher Move
               var finPool:Array = (curFinType == 1)
                  ? [this._host.charAttack[sfChar][3], this._host.charAttack[sfChar][4], this._host.charAttack[sfChar][5]]
                  : [this._host.charMove[sfChar][9], this._host.charMove[sfChar][10], this._host.charMove[sfChar][11], this._host.charMove[sfChar][12], this._host.charMove[sfChar][13], this._host.charMove[sfChar][14], this._host.charMove[sfChar][15]];
               var finIdx:int = 0;
               for (var fi:int = 0; fi < finPool.length; fi++)
               {
                  if (int(finPool[fi]) == curFinMove)
                  {
                     finIdx = fi;
                     break;
                  }
               }
               var newFinIdx:int = this._host.BrowseOption(finIdx, 4, 1, 3, 0, finPool.length - 1, 1);
               if (newFinIdx != finIdx)
               {
                  curFinMove = int(finPool[newFinIdx]);
                  this._host.GetSignatureFinisher().setFinisherConfig(sfChar, curFinType, curFinMove);
                  this._host.GetSignatureFinisher().saveConfigs();
               }
               this._host.menuVariable[4] = (this._host.textMove[curFinMove] != null) ? this._host.textMove[curFinMove] : ("Move #" + curFinMove);
            }
            if (this._host.screenPage >= 151 && this._host.screenPage <= 157)
            {
               for (this._host.count = 1; this._host.count <= this._host.no_boxes; ++this._host.count)
               {
                  if (this._host.screenPage == 151)
                  {
                     this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charAttack[this._host.char][this._host.count]];
                  }
                  if (this._host.screenPage == 152)
                  {
                     this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charCrush[this._host.char][this._host.count + 1]];
                  }
                  if (this._host.screenPage == 153)
                  {
                     this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charMove[this._host.char][this._host.count]];
                  }
                  if (this._host.screenPage == 154)
                  {
                     if (this._host.count <= 4)
                     {
                        this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charMove[this._host.char][8 + this._host.count]];
                     }
                     if (this._host.count == 5)
                     {
                        this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charMove[this._host.char][14]];
                     }
                     if (this._host.count == 6)
                     {
                        this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charMove[this._host.char][13]];
                     }
                     if (this._host.count == 7)
                     {
                        this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charMove[this._host.char][15]];
                     }
                  }
                  if (this._host.screenPage == 155)
                  {
                     if (this._host.count == 1)
                     {
                        this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charBackMove[this._host.char][1]];
                     }
                     if (this._host.count == 2)
                     {
                        this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charBackMove[this._host.char][5]];
                     }
                     if (this._host.count == 3)
                     {
                        this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charBackMove[this._host.char][2]];
                     }
                     if (this._host.count == 4)
                     {
                        this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charBackMove[this._host.char][6]];
                     }
                     if (this._host.count == 5)
                     {
                        this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charBackMove[this._host.char][3]];
                     }
                     if (this._host.count == 6)
                     {
                        this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charBackMove[this._host.char][7]];
                     }
                     if (this._host.count == 7)
                     {
                        this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charBackMove[this._host.char][4]];
                     }
                  }
                  if (this._host.screenPage == 156)
                  {
                     this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charMove[this._host.char][15 + this._host.count]];
                  }
                  if (this._host.screenPage == 157 && this._host.count <= 3)
                  {
                     this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charGroundMove[this._host.char][1][this._host.count]];
                  }
                  if (this._host.screenPage == 157 && this._host.count >= 4)
                  {
                     this._host.menuVariable[this._host.count] = this._host.textMove[this._host.charGroundMove[this._host.char][2][this._host.count - 3]];
                  }
                  if (this._host.menuClicked[this._host.count] != 0)
                  {
                     this._host.sBrowse.play();
                     this._host.keytim = 10;
                     this._host.gotim = 0;
                     this._host.CreateAlphabet();
                     this._host.pAnimTim[1] = 0;
                     this._host.screenPage = -1;
                     this._host.ChangeMenu();
                  }
               }
            }
            if (this._host.screenPage == 160)
            {
               if (this._host.gamMode > 0 && this._host.charEditBlock[this._host.editChar] == 2 || this._host.optTextInput == 0)
               {
                  this._host.menuActive[1] = 0;
               }
               for (this._host.count = 1; this._host.count <= 6; ++this._host.count)
               {
                  if (this._host.gamMode > 0 && this._host.count >= 3)
                  {
                     this._host.menuActive[this._host.count + 1] = 0;
                  }
                  this._host.menuVariable[this._host.count + 1] = this._host.charName[this._host.charRelationship[this._host.char][this._host.count]];
                  if (this._host.charRelationship[this._host.char][this._host.count] == 0)
                  {
                     this._host.menuVariable[this._host.count + 1] = "None";
                  }
                  if (this._host.menuClicked[this._host.count + 1] != 0)
                  {
                     if (this._host.menuActive[this._host.count + 1] > 0)
                     {
                        this._host.sProceed.play();
                        this._host.matchCastSlot = this._host.count;
                        this._host.go = 1;
                        this._host.screenAgenda = 4;
                     }
                     else if (this._host.keytim == 0)
                     {
                        this._host.sBlock.play();
                        this._host.keytim = 10;
                     }
                  }
               }
            }
            if (this._host.screenPage == -1)
            {
               leaveList = 0;
               if (this._host.no_options > 16)
               {
                  if (this._host.cClick <= 0)
                  {
                     if (this._host.scrollSpeedY > 0)
                     {
                        --this._host.scrollSpeedY;
                        if (this._host.scrollSpeedY < 0)
                        {
                           this._host.scrollSpeedY = 0;
                        }
                     }
                     if (this._host.scrollSpeedY < 0)
                     {
                        this._host.scrollSpeedY += 1;
                        if (this._host.scrollSpeedY > 0)
                        {
                           this._host.scrollSpeedY = 0;
                        }
                     }
                  }
                  if (this._host.cClick > 1)
                  {
                     this._host.scrollSpeedY = this._host.cMouseY - this._host.cMouseOldY;
                  }
                  this._host.scrollY += this._host.scrollSpeedY;
                  if (this._host.optGamepad > 0)
                  {
                     if (this._host.foc > 16)
                     {
                        this._host.scrollY = (16 - this._host.foc) * 20;
                     }
                     else
                     {
                        this._host.scrollY = 0;
                     }
                  }
                  if (this._host.scrollY < (16 - this._host.no_options) * 20)
                  {
                     this._host.scrollY = (16 - this._host.no_options) * 20;
                  }
                  if (this._host.scrollY > 0)
                  {
                     this._host.scrollY = 0;
                  }
                  this._host.scrollY = Math.round(this._host.scrollY);
               }
               this._host.listX = 430;
               this._host.listY = 50 + this._host.scrollY;
               this._host.spacing = 20;
               for (this._host.cyc = 0; this._host.cyc <= this._host.no_options; ++this._host.cyc)
               {
                  if (this._host.cClick == 1 && this._host.gotim >= 5 && this._host.keytim <= 0)
                  {
                     if (Math.abs(this._host.cMouseSX - this._host.listX * this._host.resX) < 100 && Math.abs(this._host.cMouseSY - this._host.listY * this._host.resY) < 10)
                     {
                        if (this._host.foc == this._host.cyc)
                        {
                           leaveList = 1;
                        }
                        else
                        {
                           this._host.sBrowse.play();
                           this._host.foc = this._host.cyc;
                           if (this._host.listReturnPage >= 151 && this._host.listReturnPage <= 156)
                           {
                              this._host.pAnimTim[1] = 0;
                           }
                        }
                     }
                  }
                  if (this._host.foc == this._host.cyc)
                  {
                     colour = 16711680;
                  }
                  else
                  {
                     colour = 16777215;
                  }
                  this._host.DisplayText(this._host.cyc, this._host.GetListName(this._host.cyc), this._host.listX * this._host.resX, this._host.listY * this._host.resY, 1, this._host.fontComic, 14, 1, colour, 0, 100);
                  this._host.listY += this._host.spacing;
               }
               if (this._host.optGamepad > 0 && this._host.gotim >= 10 && this._host.keytim <= 0)
               {
                  if (this._host.ButtonPressed(1) > 0)
                  {
                     leaveList = 1;
                  }
               }
               if (leaveList > 0)
               {
                  this._host.sProceed.play();
                  this._host.ApplyListSelection(this._host.char);
                  this._host.screenPage = this._host.listReturnPage;
                  this._host.foc = this._host.listReturnFoc;
                  this._host.ChangeMenu();
                  this._host.gotim = 0;
                  this._host.menuBox[this._host.foc].Highlight.alpha = 0.6;
                  this._host.ResetText();
               }
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            this._host.MenuCycle();
            if (this._host.ps5Editor != null)
            {
               this._host.ps5Editor.applyPendingActions();
            }
            if (this._host.screenPage == 110 || this._host.screenPage == 160)
            {
               this._host.NameBox.y = this._host.menuBox[1].y - 10;
               this._host.NameOutline.y = this._host.NameBox.y + 1;
               this._host.menuVariable[1] = "";
               if (this._host.menuClicked[1] > 0 && this._host.keytim <= 0)
               {
                  if (this._host.menuActive[1] > 0)
                  {
                     this._host.NameBox.text = "";
                     this._host.sClick.play();
                     this._host.keytim = 10;
                     if (this._host.optTextInput == 2)
                     {
                        this._host.textInputField.assignFocus();
                        this._host.textInput = "";
                        this._host.textInputField.text = "";
                        this._host.padButtonA[1] = 0;
                        this._host.padButtonZ[1] = 0;
                        this._host.cClick = 0;
                        this._host.menuClicked[1] = 0;
                     }
                  }
                  else
                  {
                     this._host.sBlock.play();
                     this._host.keytim = 10;
                  }
               }
               this._host.fontComic.size = 16;
               this._host.fontComic.bold = true;
               this._host.fontComic.align = "center";
               this._host.NameBox.visible = true;
               this._host.NameBox.selectable = true;
               this._host.NameBox.setTextFormat(this._host.fontComic);
               if (this._host.optGamepad > 0)
               {
                  if (this._host.foc == 1)
                  {
                     this._host.NameBox.textColor = 16777215;
                  }
                  else
                  {
                     this._host.NameBox.textColor = 8947848;
                  }
               }
               if (this._host.optTextInput == 2)
               {
                  this._host.NameBox.text = this._host.textInputField.text;
               }
               this._host.NameOutline.text = this._host.NameBox.text;
               if (this._host.NameBox.text == 0 || this._host.NameBox.text == null || this._host.NameBox.text == "")
               {
                  this._host.NameOutline.text = "";
               }
               if (this._host.screenPage == 110)
               {
                  this._host.charName[this._host.editChar] = this._host.NameBox.text;
               }
               if (this._host.screenPage == 160)
               {
                  this._host.charTeamName[this._host.editChar] = this._host.NameBox.text;
               }
               if (this._host.optOutline > 0)
               {
                  this._host.NameOutline.visible = true;
                  this._host.NameOutline.setTextFormat(this._host.fontComic);
                  this._host.setChildIndex(this._host.NameOutline, this._host.numChildren - 1);
               }
               this._host.setChildIndex(this._host.NameBox, this._host.numChildren - 1);
            }
            else
            {
               this._host.NameBox.visible = false;
               this._host.NameBox.selectable = false;
               this._host.NameOutline.visible = false;
               this._host.NameOutline.selectable = false;
               if (this._host.charName[this._host.editChar] == "")
               {
                  this._host.charName[this._host.editChar] = this._host.charName[0];
               }
               if (this._host.charTeamName[this._host.editChar] == "")
               {
                  this._host.charTeamName[this._host.editChar] = "Team " + this._host.ShortName(this._host.charName[this._host.editChar], 1);
               }
               if (this._host.FirstWord(this._host.charTeamName[this._host.editChar]) == "Team")
               {
                  this._host.charTeamName[this._host.editChar] = "Team " + this._host.ShortName(this._host.charName[this._host.editChar], 1);
               }
            }
            this._host.cyc = 1;
            this._host.char = this._host.pChar[this._host.cyc];
            if (this._host.screenPage == 0 || this._host.screenPage >= 100 && this._host.screenPage != 141)
            {
               this._host.pCostume[this._host.cyc] = this._host.charRole[this._host.char];
            }
            this._host.coz = this._host.pCostume[this._host.cyc];
            for (this._host.limb = 1; this._host.limb <= this._host.no_limbs; ++this._host.limb)
            {
               c = this._host.charLimb[this._host.char][this._host.coz][this._host.limb];
               if (this._host.charLimb[this._host.char][this._host.coz][this._host.limb] != this._host.charLimb[0][1][this._host.limb])
               {
                  this._host.limbUpdate[this._host.limb] = 1;
                  if (this._host.oldCostume == this._host.coz)
                  {
                     if (this._host.limb == 1)
                     {
                        if (this._host.charBaggy[this._host.char][this._host.coz][4] == 0)
                        {
                           this._host.CopyLimb(this._host.char, this._host.coz, this._host.limb, this._host.coz, 4);
                           this._host.CopyLimb(this._host.char, this._host.coz, this._host.limb, this._host.coz, 5);
                           this._host.CopyLimb(this._host.char, this._host.coz, this._host.limb, this._host.coz, 14);
                        }
                     }
                     if (this._host.limb == 4)
                     {
                        this._host.CopyLimb(this._host.char, this._host.coz, this._host.limb, this._host.coz, 5);
                        this._host.CopyLimb(this._host.char, this._host.coz, this._host.limb, this._host.coz, 14);
                     }
                     if (this._host.limb == 5)
                     {
                        this._host.CopyLimb(this._host.char, this._host.coz, this._host.limb, this._host.coz, 14);
                        if (this._host.FindBareFeet(this._host.char, this._host.coz, this._host.limb) <= 0)
                        {
                           this._host.charLimb[this._host.char][this._host.coz][14] = this._host.FindBareFeet(this._host.char, this._host.coz, this._host.limb);
                        }
                     }
                     if (this._host.limb == 8)
                     {
                        this._host.CopyLimb(this._host.char, this._host.coz, this._host.limb, this._host.coz, 9);
                        this._host.CopyLimb(this._host.char, this._host.coz, this._host.limb, this._host.coz, 11);
                        this._host.CopyLimb(this._host.char, this._host.coz, this._host.limb, this._host.coz, 12);
                     }
                     if (this._host.limb == 9 || this._host.limb == 11)
                     {
                        this._host.CopyLimb(this._host.char, this._host.coz, this._host.limb, this._host.coz, 12);
                     }
                     if (this._host.limb == 10)
                     {
                        this._host.CopyLimb(this._host.char, this._host.coz, this._host.limb, this._host.coz, 13);
                     }
                     if (this._host.limb == 18)
                     {
                        if (this._host.charHairLength[this._host.char] <= 2)
                        {
                           this._host.CopyLimb(this._host.char, this._host.coz, this._host.limb, this._host.coz, 19);
                        }
                     }
                  }
                  if (this._host.limb == 22)
                  {
                     this._host.limbUpdate[18] = 1;
                  }
               }
               if (this._host.charR[this._host.char][this._host.coz][this._host.limb] != this._host.charR[0][1][this._host.limb] || this._host.charG[this._host.char][this._host.coz][this._host.limb] != this._host.charG[0][1][this._host.limb] || this._host.charB[this._host.char][this._host.coz][this._host.limb] != this._host.charB[0][1][this._host.limb])
               {
                  this._host.limbUpdate[this._host.limb] = 1;
                  if (this._host.oldCostume == this._host.coz)
                  {
                     if (this._host.limb == 1)
                     {
                        if (this._host.charBaggy[this._host.char][this._host.coz][4] == 0)
                        {
                           this._host.CopyColour(this._host.char, this._host.coz, this._host.limb, 4);
                           this._host.CopyColour(this._host.char, this._host.coz, this._host.limb, 5);
                           this._host.CopyColour(this._host.char, this._host.coz, this._host.limb, 14);
                        }
                     }
                     if (this._host.limb == 3)
                     {
                        for (this._host.v = 1; this._host.v <= 17; this._host.limbUpdate[this._host.v] = 1, ++this._host.v)
                        {
                        }
                        this._host.limbUpdate[20] = 1;
                     }
                     if (this._host.limb == 4)
                     {
                        this._host.CopyColour(this._host.char, this._host.coz, this._host.limb, 5);
                        this._host.CopyColour(this._host.char, this._host.coz, this._host.limb, 14);
                     }
                     if (this._host.limb == 5)
                     {
                        this._host.CopyColour(this._host.char, this._host.coz, this._host.limb, 14);
                     }
                     if (this._host.limb == 8)
                     {
                        for (this._host.v = this._host.limb + 1; this._host.v <= 13; this._host.CopyColour(this._host.char, this._host.coz, this._host.limb, this._host.v), ++this._host.v)
                        {
                        }
                     }
                     if (this._host.limb == 9)
                     {
                        this._host.CopyColour(this._host.char, this._host.coz, this._host.limb, 10);
                        this._host.CopyColour(this._host.char, this._host.coz, this._host.limb, 12);
                     }
                     if (this._host.limb == 10)
                     {
                        this._host.CopyColour(this._host.char, this._host.coz, this._host.limb, 13);
                     }
                     if (this._host.limb == 11)
                     {
                        this._host.CopyColour(this._host.char, this._host.coz, this._host.limb, 12);
                        this._host.CopyColour(this._host.char, this._host.coz, this._host.limb, 13);
                     }
                     if (this._host.limb == 12)
                     {
                        this._host.CopyColour(this._host.char, this._host.coz, this._host.limb, 13);
                     }
                  }
               }
               if (this._host.charFlesh[this._host.char][this._host.coz][this._host.limb] != this._host.charFlesh[0][1][this._host.limb])
               {
                  trace("Changing limb " + this._host.limb + " flesh from " + this._host.charFlesh[0][this._host.coz][this._host.limb] + " to " + this._host.charFlesh[this._host.char][this._host.coz][this._host.limb]);
                  this._host.limbUpdate[this._host.limb] = 1;
                  if (this._host.limb == 4 || this._host.limb == 5)
                  {
                     this._host.limbUpdate[1] = 1;
                     this._host.limbUpdate[4] = 1;
                     this._host.limbUpdate[5] = 1;
                     this._host.limbUpdate[14] = 1;
                  }
                  if (this._host.limb >= 8 && this._host.limb <= 10 && this._host.oldCostume == this._host.coz)
                  {
                     this._host.charFlesh[this._host.char][this._host.coz][this._host.limb + 3] = this._host.charFlesh[this._host.char][this._host.coz][this._host.limb];
                     this._host.limbUpdate[this._host.limb + 3] = 1;
                  }
               }
               if (this._host.charPads[this._host.char][this._host.coz][this._host.limb] != this._host.charPads[0][1][this._host.limb])
               {
                  this._host.limbUpdate[this._host.limb] = 1;
                  this._host.limbUpdate[this._host.limb + 1] = 1;
                  if (this._host.limb == 8 && this._host.oldCostume == this._host.coz)
                  {
                     this._host.charPads[this._host.char][this._host.coz][this._host.limb + 3] = this._host.charPads[this._host.char][this._host.coz][this._host.limb];
                     this._host.limbUpdate[this._host.limb + 3] = 1;
                  }
               }
               if (this._host.charBaggy[this._host.char][this._host.coz][this._host.limb] != this._host.charBaggy[0][1][this._host.limb])
               {
                  this._host.limbUpdate[this._host.limb] = 1;
                  if (this._host.limb == 9)
                  {
                     this._host.limbUpdate[12] = 1;
                  }
               }
            }
            if (this._host.charHairStyle[this._host.char] != this._host.charHairStyle[0] || this._host.charHairLength[this._host.char] != this._host.charHairLength[0])
            {
               this._host.limbUpdate[18] = 1;
               if (this._host.charLimb[this._host.char][this._host.coz][22] > 0)
               {
                  this._host.limbUpdate[22] = 1;
               }
            }
            if (this._host.charBeard[this._host.char] != this._host.charBeard[0] || this._host.charShave[this._host.char] != this._host.charShave[0])
            {
               this._host.limbUpdate[3] = 1;
            }
            if (this._host.oldCostume == this._host.coz && this._host.limbUpdate[3] > 0)
            {
               for (this._host.v = 1; this._host.v <= 3; ++this._host.v)
               {
                  if (this._host.v != this._host.coz)
                  {
                     this._host.CopyLimb(this._host.char, this._host.coz, 3, this._host.v, 3);
                  }
               }
            }
            if (this._host.GetRace(this._host.char) != this._host.GetRace(0))
            {
               for (this._host.limb = 1; this._host.limb <= 14; this._host.limbUpdate[this._host.limb] = 1, ++this._host.limb)
               {
               }
               this._host.limbUpdate[20] = 1;
            }
            for (this._host.limb = 1; this._host.limb <= this._host.no_limbs; ++this._host.limb)
            {
               if (this._host.limbUpdate[this._host.limb] > 0)
               {
                  this._host.UpdateLimb(this._host.cyc, this._host.char, this._host.coz, this._host.limb);
               }
            }
            if (this._host.oldCostume == this._host.coz && this._host.limbUpdate[18] + this._host.limbUpdate[19] + this._host.limbUpdate[21] > 0)
            {
               for (this._host.v = 1; this._host.v <= 3; ++this._host.v)
               {
                  if (this._host.v != this._host.coz)
                  {
                     this._host.CopyLimb(this._host.char, this._host.coz, 21, this._host.v, 21);
                     this._host.CopyLimb(this._host.char, this._host.coz, 18, this._host.v, 18);
                     this._host.CopyLimb(this._host.char, this._host.coz, 19, this._host.v, 19);
                  }
               }
            }
            this._host.oldCostume = this._host.coz;
            reportedCosts = 0;
            if (this._host.screenAgenda != 3)
            {
               if (this._host.gamMode == 1 && this._host.charClause[this._host.gamChar][1] > 0)
               {
                  reportedCosts = this._host.gamCostumeChanges + this._host.FindCostumeChanges(this._host.editChar, this._host.no_chars + 1);
                  if (this._host.charProp[this._host.editChar] > 0 && this._host.charEditBlock[this._host.editChar] != 10)
                  {
                     reportedCosts += this._host.weapCost[this._host.charProp[this._host.editChar]];
                  }
               }
               if (this._host.gamMode == 2)
               {
                  reportedCosts = this._host.gamProduction + this._host.FindCostumeChanges(this._host.editChar, this._host.no_chars + 1);
               }
            }
            if (reportedCosts > 0)
            {
               this._host.gCash.visible = true;
               this._host.gCash.SumText.text = "$" + this._host.DisplayFigure(reportedCosts);
               this._host.gCash.SumOutline.text = this._host.gCash.SumText.text;
               this._host.fontResize = new TextFormat();
               this._host.fontResize.bold = true;
               this._host.gCash.SumText.setTextFormat(this._host.fontResize);
               this._host.gCash.SumOutline.setTextFormat(this._host.fontResize);
            }
            else
            {
               this._host.gCash.visible = false;
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
            {
               this._host.anim = 0;
               if (this._host.cyc == 1)
               {
                  this._host.pTaunt[this._host.cyc] = 0;
                  this._host.pSellTim[this._host.cyc] = 0;
                  if (this._host.screenPage == 130)
                  {
                     if (this._host.foc == 2)
                     {
                        this._host.anim = 10;
                        this._host.pRun[this._host.cyc] = 0;
                     }
                     if (this._host.foc >= 3 && this._host.foc <= 6)
                     {
                        this._host.pTaunt[this._host.cyc] = 5;
                        this._host.pTauntAnim[this._host.cyc] = this._host.tauntStandard[this._host.charTaunt[this._host.pChar[this._host.cyc]][this._host.foc - 2]];
                     }
                  }
                  if (this._host.screenPage == 151 || this._host.screenPage == 152)
                  {
                     this._host.pHangTime[this._host.cyc] = 12;
                  }
                  if (this._host.screenPage == 153 || this._host.screenPage == 154 || this._host.screenPage == 156)
                  {
                     this._host.anim = 201;
                  }
                  if (this._host.screenPage == 155)
                  {
                     this._host.anim = 301;
                  }
                  if (this._host.screenPage == 157)
                  {
                     this._host.anim = 410;
                  }
                  if (this._host.screenPage == -1 && this._host.listReturnPage != 160)
                  {
                     if (this._host.libAlphabet[this._host.foc] == 0 && this._host.pAnimTim[this._host.cyc] <= 1)
                     {
                        this._host.anim = this._host.libAlphabet[this._host.Rnd(1, this._host.no_options)];
                     }
                     if (this._host.libAlphabet[this._host.foc] > 0)
                     {
                        this._host.anim = this._host.libAlphabet[this._host.foc];
                     }
                  }
               }
               if (this._host.cyc == 2)
               {
            if (this._host.screenPage >= 151 && this._host.screenPage <= 157)
                  {
                     this._host.anim = -1;
                  }
                  if (this._host.screenPage == -1 && this._host.listReturnPage >= 151 && this._host.listReturnPage <= 156)
                  {
                     this._host.anim = -1;
                  }
               }
               if (this._host.pAnim[this._host.cyc] != this._host.anim)
               {
                  if (this._host.cyc == 1 && (this._host.screenPage >= 151 && this._host.screenPage <= 156 || this._host.screenPage == -1 && this._host.listReturnPage >= 151 && this._host.listReturnPage <= 156))
                  {
                     if (this._host.pAnimTim[this._host.cyc] <= 1 || this._host.pAnim[this._host.cyc] < 200)
                     {
                        if (this._host.anim >= 201 && this._host.anim < 600 || this._host.anim >= 800 && this._host.anim < 1000 || this._host.anim >= 3000 && this._host.anim < 9000)
                        {
                           this._host.ExecuteMove(1, 2, this._host.anim, 0);
                        }
                        else
                        {
                           this._host.ChangeAnim(this._host.cyc, this._host.anim);
                        }
                     }
                  }
                  else if (this._host.anim >= 201 && this._host.anim < 600 || this._host.anim >= 800 && this._host.anim < 1000 || this._host.anim >= 3000 && this._host.anim < 9000)
                  {
                     this._host.ExecuteMove(1, 2, this._host.anim, 0);
                  }
                  else
                  {
                     this._host.ChangeAnim(this._host.cyc, this._host.anim);
                  }
               }
               this._host.pDT[this._host.cyc] = 0;
               this._host.pDizzy[this._host.cyc] = 0;
               this._host.pBlind[this._host.cyc] = 0;
               this._host.pStance[this._host.cyc] = 0;
               this._host.pRunUp[this._host.cyc] = 0;
               this._host.pFoc[this._host.cyc] = this._host.Counterpart(this._host.cyc);
               this._host.pTA[this._host.cyc] = this._host.pA[this._host.cyc];
               if (this._host.screenPage == -1)
               {
                  if (this._host.cyc == 2 && this._host.listReturnPage == 154 && this._host.listReturnFoc == 5)
                  {
                     this._host.pRunUp[this._host.cyc] = 1;
                  }
                  if (this._host.cyc == 1 && this._host.listReturnPage == 154 && this._host.listReturnFoc == 6)
                  {
                     this._host.pRunUp[this._host.cyc] = 1;
                  }
                  if (this._host.cyc == 1 && this._host.listReturnPage == 156 && this._host.listReturnFoc == 1)
                  {
                     this._host.pRunUp[this._host.cyc] = 1;
                  }
                  if (this._host.cyc == 2 && this._host.listReturnPage == 156 && this._host.listReturnFoc == 2)
                  {
                     this._host.pRunUp[this._host.cyc] = 1;
                  }
                  if (this._host.cyc == 2 && this._host.listReturnPage == 156 && this._host.listReturnFoc >= 3 && this._host.listReturnFoc <= 4)
                  {
                     this._host.pRunUp[this._host.cyc] = -1;
                  }
               }
               if (this._host.cyc == 1)
               {
                  this._host.pSting[this._host.cyc] = 0;
                  this._host.ManageAnimations(this._host.cyc);
               }
               if (this._host.gotim <= 1 || this._host.pAnimTim[1] <= 1 || this._host.pAnim[1] < 200 || this._host.pAnim[1] >= 1000)
               {
                  if (this._host.cyc == 1)
                  {
                     this._host.pX[this._host.cyc] = -18;
                     this._host.pZ[this._host.cyc] = 50;
                  }
                  if (this._host.cyc == 2)
                  {
                     if (this._host.screenPage >= 0 && this._host.screenPage <= 152 || this._host.screenPage >= 160)
                     {
                        this._host.pX[this._host.cyc] = 180;
                        this._host.pZ[this._host.cyc] = 50;
                     }
                  }
               }
               if (this._host.FlyViable(this._host.cyc) == 0)
               {
                  this._host.pY[this._host.cyc] = this._host.ringGround;
               }
               this._host.pTX[this._host.cyc] = this._host.pX[this._host.cyc];
               this._host.pTZ[this._host.cyc] = this._host.pZ[this._host.cyc];
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; this._host.RenderPlayer(this._host.cyc, 0), ++this._host.cyc)
            {
            }
            this._host.stringer = "";
            if (this._host.optRestore == 0 && this._host.editChar == 100 && this._host.screenPage >= 0)
            {
               this._host.stringer = "Please note that changes won\'t be saved until the editor is finalized!";
            }
            if (this._host.screenAgenda != 3)
            {
               if (this._host.gamMode == 1 && this._host.charClause[this._host.editChar][1] == 0)
               {
                  this._host.stringer = "You do not have creative control in your contract!";
               }
               if (this._host.gamMode == 2 && this._host.charClause[this._host.editChar][1] > 0 && this._host.editChar != this._host.gamChar)
               {
                  this._host.stringer = this._host.charName[this._host.editChar] + "\'s contract does not permit you to make changes!";
               }
            }
            if (this._host.stringer != "")
            {
               this._host.DisplayText(4, this._host.stringer, 300 * this._host.resX, 385 * this._host.resY, 1, this._host.fontComic, 14, 1, 16711680, 0, 100);
            }
            this._host.gotim += 1;
            if (this._host.cClick > 0)
            {
               this._host.cClick += 1;
            }
            if (this._host.cClick < 0)
            {
               this._host.cClick = 0;
            }
            this._host.cMouseOldX = this._host.cMouseX;
            this._host.cMouseOldY = this._host.cMouseY;
            if (this._host.ps5Editor != null)
            {
               this._host.ps5Editor.syncAndRender();
            }
            if (this._host.go != 0)
            {
               if (this._host.chThemePlaying != 1)
               {
                  this._host.PlayTheme(1, 0, this._host.optMusicVol / 100);
               }
               this._host.ChangeMusicVol(this._host.optMusicVol / 100);
               this._host.char = this._host.editChar;
               if (this._host.screenAgenda != 4)
               {
                  this._host.ConsistentRelationships(this._host.char, -1);
                  for (this._host.count = 2; this._host.count <= 6; ++this._host.count)
                  {
                     this._host.v = this._host.charRelationship[this._host.char][this._host.count];
                     if (this._host.v > 0)
                     {
                        if (this._host.charRelationship[this._host.v][this._host.count] == 0)
                        {
                           this._host.charRelationship[this._host.v][this._host.count] = this._host.char;
                        }
                     }
                  }
               }
               if (this._host.gamMode == 1 && this._host.screenAgenda != 3 && this._host.charClause[this._host.gamChar][1] > 0)
               {
                  this._host.gamCostumeChanges += this._host.FindCostumeChanges(this._host.editChar, this._host.no_chars + 1);
               }
               if (this._host.gamMode == 2 && this._host.screenAgenda != 3)
               {
                  this._host.gamProduction += this._host.FindCostumeChanges(this._host.editChar, this._host.no_chars + 1);
               }
               this._host.ResetOldStats(this._host.char);
               this._host.ResetNewStats(this._host.char);
               if (this._host.screenAgenda != 4 && this._host.editReload == 0)
               {
                  if (this._host.optRestore > 0)
                  {
                     this._host.SaveDeviceChars(this._host.char);
                  }
                  else if (this._host.gamMode == 0 && this._host.optLoad == 2 && this._host.optDevice <= 1 && this._host.screenAgenda == 1)
                  {
                     this._host.SaveDefaultChars();
                  }
               }
               this._host.arena.dispose();
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; this._host.pModel[this._host.cyc].dispose(), ++this._host.cyc)
               {
               }
               this._host.scene.freeMemory();
               for (this._host.cyc = 0; this._host.cyc <= 3; this._host.removeChild(this._host.menuArrow[this._host.cyc]), ++this._host.cyc)
               {
               }
               this._host.cyc = 1;
               while (this._host.cyc <= this._host.no_boxes)
               {
                  this._host.removeChild(this._host.menuBox[this._host.cyc]);
                  this._host.menuBox[this._host.cyc] = null;
                  ++this._host.cyc;
               }
               for (this._host.cyc = 1; this._host.cyc <= 3; this._host.removeChild(this._host.menuSlider[this._host.cyc]), ++this._host.cyc)
               {
               }
               this._host.removeChild(this._host.gCash);
               if (this._host.NameBox != null && this._host.NameBox.parent == this._host)
               {
                  this._host.removeChild(this._host.NameBox);
               }
               if (this._host.NameOutline != null && this._host.NameOutline.parent == this._host)
               {
                  this._host.removeChild(this._host.NameOutline);
               }
               if (this._host.optTextInput == 2)
               {
                  this._host.textInputField = null;
               }
               if (this._host.editReload == 0)
               {
                  this._host.screen = 11;
                  this._host.fed = this._host.charFed[this._host.editChar];
                  if (this._host.gamMode == 1 || this._host.screenAgenda == 3)
                  {
                     this._host.screen = 20;
                  }
                  if (this._host.screenAgenda == 3 && this._host.gamMode == 0)
                  {
                     this._host.screen = 13;
                     this._host.gamCard = -1;
                     this._host.gamMode = 0;
                     this._host.screenAgenda = 0;
                  }
                  if (this._host.screenAgenda == 4)
                  {
                     this._host.screen = 11;
                     this._host.v = this._host.charRelationship[this._host.editChar][this._host.matchCastSlot];
                     if (this._host.v > 0 && this._host.charFed[this._host.v] > 0)
                     {
                        this._host.fed = this._host.charFed[this._host.v];
                     }
                     if (this._host.matchCastSlot <= 2)
                     {
                        this._host.fed = this._host.charFed[this._host.editChar];
                     }
                  }
                  if (this._host.gamMode == 2 && this._host.screenAgenda == 3)
                  {
                     this._host.StartBookingCareer(this._host.fed);
                  }
                  if (this._host.go == 2)
                  {
                     this._host.ReadCard(-1, 0);
                     if (this._host.optControl > 0)
                     {
                        this._host.matchPlayer = 1;
                     }
                     this._host.screen = 50;
                  }
                  if (this._host.go == 3)
                  {
                     this._host.screen = 61;
                  }
               }
               if (this._host.ps5Editor != null)
               {
                  this._host.ps5Editor.destroy();
                  this._host.ps5Editor = null;
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.EditScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function TrainingScreen(event:Event):void
      {
         if (this._host.screenLoaded == 103)
         {
            this._host.removeChild(this._host.gLoading);
         }
         if (this._host.screenLoaded > 100)
         {
            this._host.screenLoaded += 1;
         }
         if (this._host.screenLoaded > 100 && this._host.screenPaused == 0)
         {
            this._host.ResetText();
            if (this._host.chThemeVol > this._host.optMusicVol / 400)
            {
               this._host.chThemeVol -= 0.025;
            }
            if (this._host.screenPage >= 2 && this._host.screenPage <= 6)
            {
               if (this._host.chThemeVol > 0)
               {
                  this._host.chThemeVol -= 0.025;
               }
               if (this._host.chThemeVol < 0)
               {
                  this._host.chThemeVol = 0;
               }
            }
            else if (this._host.chThemeVol < this._host.optMusicVol / 400)
            {
               this._host.chThemeVol += 0.025;
            }
            this._host.ChangeMusicVol(this._host.chThemeVol);
            if (this._host.optGamepad > 0 && this._host.screenPage == 1)
            {
               this._host.NavigateMenu();
            }
            if (this._host.screenPage == 1)
            {
               if (this._host.menuArrow[0].alpha < 0.8)
               {
                  this._host.menuArrow[0].alpha += 0.1;
               }
               if ((this._host.cClick > 0 || this._host.cExit > 0) && this._host.gotim > 10 && this._host.keytim <= 0)
               {
                  if (this._host.ReachedCord(this._host.mouseX, this._host.mouseY, this._host.menuArrow[0].x, this._host.menuArrow[0].y, 40 * this._host.resX) || this._host.cExit > 0)
                  {
                     if (this._host.screenPage == 1)
                     {
                        this._host.sBack.play();
                        this._host.go = -1;
                        this._host.menuArrow[0].alpha = 0;
                     }
                  }
               }
            }
            else if (this._host.menuArrow[0].alpha > 0)
            {
               this._host.menuArrow[0].alpha -= 0.1;
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_boxes; ++this._host.cyc)
            {
               if (this._host.screenPage == 1)
               {
                  this._host.menuActive[this._host.cyc] = 1;
               }
               else
               {
                  this._host.menuActive[this._host.cyc] = -1;
               }
               if (this._host.menuActive[this._host.cyc] > 0)
               {
                  this._host.menuBox[this._host.cyc].visible = true;
                  if (this._host.cyc == 1)
                  {
                     this._host.optTraining = this._host.BrowseOption(this._host.optTraining, this._host.cyc, 1, 5, 0, 1, 1);
                     if (this._host.optTraining > 0)
                     {
                        this._host.menuVariable[this._host.cyc] = "Interactive";
                     }
                     else
                     {
                        this._host.menuVariable[this._host.cyc] = "Automated";
                     }
                  }
                  if (this._host.menuClicked[this._host.cyc] != 0 && this._host.cyc >= 2 && this._host.cyc <= 6)
                  {
                     this._host.sBrowse.play();
                     this._host.screenPage = this._host.cyc;
                     this._host.gotim = 0;
                     this._host.trainOldStat = this._host.charStat[this._host.editChar][this._host.screenPage];
                     this._host.matchSecs = 10;
                     this._host.matchClock = 0;
                     this._host.trainState = 0;
                     this._host.trainProgress = 0;
                     if (this._host.screenPage == 2)
                     {
                        this._host.pHolding[1] = 1;
                     }
                     else
                     {
                        this._host.pHolding[1] = 0;
                     }
                  }
                  if (this._host.menuClicked[this._host.cyc] != 0 && this._host.cyc == this._host.no_boxes)
                  {
                     this._host.sProceed.play();
                     this._host.go = 2;
                  }
               }
               else
               {
                  this._host.menuBox[this._host.cyc].visible = false;
               }
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            this._host.MenuCycle();
            if (this._host.ps5Editor != null)
            {
               this._host.ps5Editor.applyPendingActions();
            }
            if (this._host.screenPage == 1)
            {
               if (this._host.gInfo.alpha > 0.5)
               {
                  this._host.gInfo.alpha -= 0.05;
               }
               if (this._host.gInfo.alpha < 0.5 && this._host.adShowing == 0)
               {
                  this._host.gInfo.alpha += 0.025;
               }
               if ((this._host.cClick > 0 || this._host.cAccess > 0) && this._host.gotim > 10 && this._host.keytim <= 0 && this._host.negSignTim == 0)
               {
                  if (this._host.ReachedCord(this._host.cMouseX, this._host.cMouseY, this._host.gInfo.x, this._host.gInfo.y, 40 * this._host.resX) || this._host.cAccess > 0)
                  {
                     this._host.sBrowse.play();
                     this._host.gInfo.alpha = 1;
                     this._host.keytim = 5;
                     if (this._host.gProfile.visible == false)
                     {
                        this._host.gProfile.visible = true;
                     }
                     else
                     {
                        this._host.gProfile.visible = false;
                     }
                     if (this._host.gProfile.visible == true)
                     {
                        this._host.UpdateProfile(this._host.negInfo);
                     }
                  }
               }
            }
            else
            {
               this._host.gProfile.visible = false;
               if (this._host.gInfo.alpha > 0)
               {
                  this._host.gInfo.alpha -= 0.1;
               }
            }
            if (this._host.screenPage >= 2 && this._host.screenPage <= 6)
            {
               if (this._host.gotim == 20 && this._host.trainState == 0)
               {
                  this._host.ChangeMusicVol(0);
                  this._host.sWhistle.play();
                  this._host.trainState = 1;
                  this._host.ChangeAnim(1, 130 + this._host.screenPage);
                  this._host.pTransition[1] = 10;
               }
               if (this._host.optTV > 0)
               {
                  this._host.offsetY = -5;
               }
               else
               {
                  this._host.offsetY = 0;
               }
               if (this._host.trainState == 0)
               {
                  this._host.stringer = "Get ready to tap to fill the meter...";
                  if (this._host.optDevice <= 1)
                  {
                     this._host.stringer = "Press alternate keys to fill meter...";
                  }
                  if (this._host.optGamepad > 0)
                  {
                     this._host.stringer = "Press alternate buttons to fill...";
                  }
                  if (this._host.optTraining == 0)
                  {
                     this._host.stringer = "Automated training engaged...";
                  }
                  this._host.DisplayText(1, this._host.stringer, 137 * this._host.resX, (360 + this._host.offsetY) * this._host.resY, 0, this._host.fontComic, 22, 1, 16776960, 0, 100);
               }
               if (this._host.trainState > 0 && this._host.gotim < 30)
               {
                  this._host.DisplayText(1, "GO!!!", 137 * this._host.resX, (360 + this._host.offsetY) * this._host.resY, 0, this._host.fontComic, 24, 1, 56576, 0, 100);
               }
               if (this._host.trainState > 0)
               {
                  this._host.matchClock -= 4;
                  if (this._host.matchClock < 0)
                  {
                     if (this._host.matchSecs > 0)
                     {
                        --this._host.matchSecs;
                        this._host.matchClock = 59;
                     }
                     else
                     {
                        this._host.matchSecs = 0;
                        this._host.matchClock = 0;
                        this._host.sWhistle.play();
                        this._host.ChangeAnim(1, 130);
                        this._host.TrainingEffects(this._host.editChar);
                        this._host.trainState = -1;
                        this._host.gotim = 0;
                     }
                  }
               }
               if (this._host.trainState > 0)
               {
                  this._host.trainOldInput = this._host.trainInput;
                  if (this._host.optDevice <= 1)
                  {
                     if (this._host.cLeft > 0)
                     {
                        this._host.trainInput = 1;
                     }
                     if (this._host.cRight > 0)
                     {
                        this._host.trainInput = 2;
                     }
                     if (this._host.cUp > 0)
                     {
                        this._host.trainInput = 3;
                     }
                     if (this._host.cDown > 0)
                     {
                        this._host.trainInput = 4;
                     }
                     if (this._host.keyA > 0)
                     {
                        this._host.trainInput = 5;
                     }
                     if (this._host.keyS > 0)
                     {
                        this._host.trainInput = 6;
                     }
                     if (this._host.keyZ > 0)
                     {
                        this._host.trainInput = 7;
                     }
                     if (this._host.keyX > 0)
                     {
                        this._host.trainInput = 8;
                     }
                  }
                  if (this._host.optGamepad > 0)
                  {
                     if (this._host.padButtonA[1] > 0)
                     {
                        this._host.trainInput = 5;
                     }
                     if (this._host.padButtonS[1] > 0)
                     {
                        this._host.trainInput = 6;
                     }
                     if (this._host.padButtonZ[1] > 0)
                     {
                        this._host.trainInput = 7;
                     }
                     if (this._host.padButtonX[1] > 0)
                     {
                        this._host.trainInput = 8;
                     }
                  }
                  if (this._host.cClick < 0)
                  {
                     this._host.trainInput = 1;
                     this._host.trainOldInput = 0;
                  }
                  if (this._host.optTraining == 0 && this._host.Rnd(0, 10) == 0)
                  {
                     this._host.trainChance = this._host.Rnd(1, 2);
                  }
                  if (this._host.optTraining == 0 && this._host.Rnd(0, this._host.trainChance) == 0 || this._host.optTraining > 0 && this._host.trainOldInput != this._host.trainInput)
                  {
                     this._host.trainProgress += 150 + this._host.Rnd(0, this._host.charHealth[this._host.editChar] / 2);
                     if (this._host.optTraining > 0)
                     {
                        if (this._host.optGamepad > 0 || this._host.optDevice <= 1)
                        {
                           this._host.trainProgress -= 50;
                        }
                     }
                     if (this._host.gamMode == 1)
                     {
                        if (this._host.charRelationship[this._host.editChar][1] > 0 || this._host.charRelationship[this._host.editChar][2] > 0)
                        {
                           this._host.trainProgress += this._host.Rnd(0, 25);
                        }
                     }
                  }
                  this._host.trainProgress -= this._host.Rnd(0, 100);
                  if (this._host.trainProgress >= 1125)
                  {
                     this._host.trainProgress -= 5;
                  }
                  if (this._host.trainProgress >= 2250)
                  {
                     this._host.trainProgress -= 5;
                  }
                  if (this._host.trainProgress >= 3375)
                  {
                     this._host.trainProgress -= 5;
                  }
                  if (this._host.trainProgress < 0)
                  {
                     this._host.trainProgress = 0;
                  }
                  if (this._host.trainProgress > 4500)
                  {
                     this._host.trainProgress = 4500;
                  }
                  this._host.trainExpect = 450 * (10 - this._host.matchSecs);
                  this._host.pTaunt[2] = 2;
                  this._host.pTauntAnim[2] = -28;
                  if (this._host.Rnd(0, 40) <= 1)
                  {
                     this._host.PainSound(1, Math.random());
                  }
               }
               this._host.gTrainMeter.visible = true;
               this._host.gTrainMeter.Secs.text = this._host.Dig(this._host.matchSecs);
               this._host.gTrainMeter.SecsOutline.text = this._host.Dig(this._host.matchSecs);
               this._host.gTrainMeter.Millisecs.text = ":" + this._host.Dig(this._host.matchClock);
               this._host.gTrainMeter.MillisecsOutline.text = ":" + this._host.Dig(this._host.matchClock);
               if (this._host.matchSecs <= 0 && this._host.matchClock <= 0)
               {
                  this._host.gTrainMeter.Secs.textColor = 15597568;
                  this._host.gTrainMeter.Millisecs.textColor = 15597568;
               }
               else
               {
                  this._host.gTrainMeter.Secs.textColor = 16777215;
                  this._host.gTrainMeter.Millisecs.textColor = 16777215;
               }
               this._host.gTrainMeter.Meter.scaleX = this._host.trainProgress / 4500;
               if (this._host.trainProgress >= 1125)
               {
                  this._host.ChangeColour(this._host.gTrainMeter.LevelA, 1, 0.9, 0);
               }
               else
               {
                  this._host.ChangeColour(this._host.gTrainMeter.LevelA, 0.75, 0.75, 0.75);
               }
               if (this._host.trainProgress >= 2250)
               {
                  this._host.ChangeColour(this._host.gTrainMeter.LevelB, 1, 0.9, 0);
               }
               else
               {
                  this._host.ChangeColour(this._host.gTrainMeter.LevelB, 0.75, 0.75, 0.75);
               }
               if (this._host.trainProgress >= 3375)
               {
                  this._host.ChangeColour(this._host.gTrainMeter.LevelC, 1, 0.9, 0);
               }
               else
               {
                  this._host.ChangeColour(this._host.gTrainMeter.LevelC, 0.75, 0.75, 0.75);
               }
               if (this._host.trainState < 0 && this._host.gotim > 10 && this._host.matchPromo == 0)
               {
                  this._host.TriggerPromo(10 + this._host.screenPage);
                  this._host.screenPage = -1;
               }
            }
            else
            {
               this._host.gTrainMeter.visible = false;
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
            {
               this._host.ManageAnimations(this._host.cyc);
               this._host.RenderPlayer(this._host.cyc, 0);
            }
            if (this._host.gotim >= 10 && this._host.screenPage == 0 && this._host.matchPromo == 0)
            {
               this._host.TriggerPromo(1);
            }
            this._host.ManagePromos();
            this._host.ManageCamera();
            this._host.gotim += 1;
            if (this._host.cClick < 0)
            {
               this._host.cClick = 0;
            }
            if (this._host.go != 0)
            {
               this._host.arena.dispose();
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
               {
                  this._host.CheckStatLimits(this._host.pChar[this._host.cyc]);
                  this._host.pModel[this._host.cyc].dispose();
               }
               if (this._host.optShadows >= 2)
               {
                  this._host.shadowProject.dispose();
               }
               this._host.scene.freeMemory();
               this._host.removeChild(this._host.menuArrow[0]);
               this._host.cyc = 1;
               while (this._host.cyc <= this._host.no_boxes)
               {
                  this._host.removeChild(this._host.menuBox[this._host.cyc]);
                  this._host.menuBox[this._host.cyc] = null;
                  ++this._host.cyc;
               }
               this._host.removeChild(this._host.gTrainMeter);
               this._host.removeChild(this._host.gSpeech);
               this._host.removeChild(this._host.gProfile);
               this._host.removeChild(this._host.gInfo);
               this._host.screen = 20;
               if (this._host.gamMode == 2)
               {
                  this._host.screen = 11;
                  this._host.screenAgenda = 1;
                  this._host.fed = this._host.charFed[this._host.editChar];
               }
               if (this._host.go == 2)
               {
                  this._host.fed = this._host.charFed[this._host.editChar];
                  if (this._host.fed == 9)
                  {
                     this._host.GetMatchRules(11);
                  }
                  else
                  {
                     this._host.GetMatchRules(2);
                  }
                  this._host.matchLegit = 0;
                  this._host.matchTimeLim = this._host.optLength;
                  this._host.AddGimmick(4);
                  this._host.arenaShape = -2;
                  this._host.arenaDecor = 0;
                  this._host.ringShape = 1;
                  do
                  {
                     this._host.newbie = this._host.fedRoster[7][this._host.Rnd(1, this._host.fedSize[7])];
                  }
                  while (this._host.newbie == this._host.editChar || this._host.newbie == this._host.gamOpponent[this._host.gamDate]);

                  this._host.CastMatch(this._host.editChar, this._host.newbie);
                  if (this._host.gamMode == 2 && this._host.optControl > 0)
                  {
                     for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
                     {
                        if (this._host.pChar[this._host.cyc] == this._host.editChar)
                        {
                           this._host.matchPlayer = this._host.cyc;
                        }
                     }
                  }
                  this._host.screen = 50;
                  this._host.screenAgenda = 0;
               }
               if (this._host.screen == 20)
               {
                  if (this._host.chThemePlaying != 1)
                  {
                     this._host.PlayTheme(1, 0, this._host.optMusicVol / 100);
                  }
                  this._host.ChangeMusicVol(this._host.optMusicVol / 100);
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.TrainingScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function MeetingScreen(event:Event):void
      {
         if (this._host.screenLoaded == 103)
         {
            this._host.removeChild(this._host.gLoading);
         }
         if (this._host.screenLoaded > 100)
         {
            this._host.screenLoaded += 1;
         }
         if (this._host.screenLoaded > 100 && this._host.screenPaused == 0)
         {
            this._host.ResetText();
            if (this._host.negTopic != 9)
            {
               if (this._host.chThemeVol > this._host.optMusicVol / 400)
               {
                  this._host.chThemeVol -= 0.05;
               }
               this._host.ChangeMusicVol(this._host.chThemeVol);
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
            {
               if (this._host.pAnim[this._host.cyc] != 0 && this._host.pAnim[this._host.cyc] != 4)
               {
                  this._host.ChangeAnim(this._host.cyc, 0);
               }
               this._host.ManageAnimations(this._host.cyc);
               this._host.RenderPlayer(this._host.cyc, 0);
            }
            if (this._host.gotim >= 10 && this._host.negTopic != 0 && this._host.matchPromo == 0)
            {
               this._host.TriggerPromo(this._host.negTopic);
            }
            this._host.ManagePromos();
            this._host.ManageCamera();
            if (this._host.negStage == 1)
            {
               if (this._host.gInfo.alpha > 0.5)
               {
                  this._host.gInfo.alpha -= 0.05;
               }
               if (this._host.gInfo.alpha < 0.5 && this._host.adShowing == 0)
               {
                  this._host.gInfo.alpha += 0.025;
               }
               if ((this._host.cClick > 0 || this._host.cAccess > 0) && this._host.gotim > 10 && this._host.keytim <= 0 && this._host.negSignTim == 0)
               {
                  if (this._host.ReachedCord(this._host.cMouseX, this._host.cMouseY, this._host.gInfo.x, this._host.gInfo.y, 40 * this._host.resX) || this._host.cAccess > 0)
                  {
                     this._host.sBrowse.play();
                     this._host.gInfo.alpha = 1;
                     this._host.keytim = 5;
                     if (this._host.gProfile.visible == false)
                     {
                        this._host.gProfile.visible = true;
                     }
                     else
                     {
                        this._host.gProfile.visible = false;
                     }
                     this._host.gContract.visible = this._host.gProfile.visible;
                  }
               }
            }
            else
            {
               this._host.gProfile.visible = false;
               this._host.gContract.visible = false;
               if (this._host.gInfo.alpha > 0)
               {
                  this._host.gInfo.alpha -= 0.1;
               }
            }
            this._host.gotim += 1;
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            if (this._host.cClick < 0)
            {
               this._host.cClick = 0;
            }
            if (this._host.go != 0)
            {
               if (this._host.negTopic == 9)
               {
                  this._host.PlayTheme(1, 0, this._host.optMusicVol / 100);
               }
               this._host.arena.dispose();
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
               {
                  this._host.CheckStatLimits(this._host.pChar[this._host.cyc]);
                  this._host.pModel[this._host.cyc].dispose();
               }
               if (this._host.optShadows >= 2)
               {
                  this._host.shadowProject.dispose();
               }
               this._host.scene.freeMemory();
               this._host.removeChild(this._host.gSpeech);
               this._host.removeChild(this._host.gProfile);
               this._host.removeChild(this._host.gContract);
               this._host.removeChild(this._host.gInfo);
               if (this._host.gamMode == 2 && this._host.negTopic == 2 && this._host.negVerdict > 0)
               {
                  this._host.GenerateArena(this._host.fed);
                  this._host.ResetCard();
                  this._host.GenerateExhibition(this._host.fed);
               }
               if (this._host.negTopic == 251)
               {
                  if (this._host.fed == 7 || this._host.gamMode == 2)
                  {
                     this._host.MoveChar(this._host.gamChar, 0);
                     if (this._host.gamMode == 2)
                     {
                        this._host.gamBooker = 0;
                     }
                     else
                     {
                        this._host.gamWrestler = 0;
                     }
                     this._host.SaveSystem();
                     this._host.screen = 1;
                  }
                  else
                  {
                     this._host.MoveChar(this._host.gamChar, 7);
                  }
                  if (this._host.gamMode == 2)
                  {
                     this._host.MoveChar(this._host.fedOwner[this._host.fed], this._host.fed);
                     this._host.fedBooker[this._host.fed] = this._host.fedOwner[this._host.fed];
                  }
               }
               if (this._host.screenAgenda == 4)
               {
                  this._host.screen = 60;
               }
               else if (this._host.gamMode == 1 && this._host.gamWrestler > 0 || this._host.gamMode == 2 && this._host.gamBooker > 0)
               {
                  this._host.gamMeetings += 1;
                  if (this._host.gamMode == 1 && this._host.gamMeetings > 4)
                  {
                     this._host.screen = 22;
                  }
                  else
                  {
                     this._host.screen = 20;
                  }
                  if (this._host.go <= 1 && this._host.gamMeetings <= 3)
                  {
                     this._host.FindMeetings();
                  }
               }
               if (this._host.go == 2)
               {
                  this._host.fed = this._host.charFed[this._host.gamChar];
                  this._host.GetMatchRules(1);
                  this._host.matchLegit = -1;
                  this._host.AddGimmick(13);
                  if (this._host.negSetting == 1)
                  {
                     this._host.AddGimmick(11);
                  }
                  if (this._host.negSetting == 2)
                  {
                     this._host.arenaShape = -2;
                  }
                  if (this._host.gamMode == 1 && this._host.negTopic == 41)
                  {
                     this._host.CastMatch(this._host.gamChar, this._host.negVariable);
                  }
                  else
                  {
                     this._host.CastMatch(this._host.gamChar, this._host.negChar);
                  }
                  this._host.screen = 50;
                  this._host.screenAgenda = 0;
               }
               if (this._host.go == 3)
               {
                  this._host.fed = this._host.charFed[this._host.gamChar];
                  this._host.RestoreArena();
                  if (this._host.fed == 9)
                  {
                     this._host.GetMatchRules(11);
                  }
                  else
                  {
                     this._host.GetMatchRules(2);
                  }
                  this._host.matchLegit = 1;
                  this._host.AddGimmick(0);
                  this._host.gamOpponent[this._host.gamDate] = this._host.AssignOpponent(this._host.gamChar, this._host.gamDate, 0);
                  this._host.CastMatch(this._host.gamChar, this._host.gamOpponent[this._host.gamDate]);
                  this._host.screen = 50;
                  this._host.screenAgenda = 0;
               }
               if (this._host.go == 4)
               {
                  this._host.fed = this._host.charFed[this._host.gamChar];
                  this._host.RestoreArena();
                  if (this._host.fed == 9)
                  {
                     this._host.GetMatchRules(11);
                  }
                  else
                  {
                     this._host.GetMatchRules(2);
                  }
                  this._host.matchLegit = 1;
                  this._host.AddGimmick(24);
                  this._host.CastMatch(this._host.negChar, this._host.AssignOpponent(this._host.negChar, this._host.gamDate, 0));
                  this._host.screen = 50;
                  this._host.screenAgenda = 0;
               }
               if (this._host.go == 5)
               {
                  this._host.fed = this._host.charFed[this._host.gamChar];
                  this._host.RestoreArena();
                  if (this._host.fed == 9)
                  {
                     this._host.GetMatchRules(11);
                  }
                  else
                  {
                     this._host.GetMatchRules(2);
                  }
                  this._host.matchLegit = 1;
                  this._host.AddGimmick(10);
                  do
                  {
                     this._host.newbie = this._host.fedRoster[this._host.fed][this._host.Rnd(1, this._host.fedSize[this._host.fed])];
                  }
                  while (this._host.newbie == this._host.gamChar);

                  this._host.CastMatch(this._host.newbie, this._host.AssignOpponent(this._host.newbie, this._host.gamDate, 0));
                  this._host.pChar[this._host.no_wrestlers + 1] = this._host.gamChar;
                  this._host.screen = 50;
                  this._host.screenAgenda = 0;
               }
               if (this._host.screen < 50)
               {
                  this._host.ChangeMusicVol(this._host.optMusicVol / 100);
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.MeetingScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function ContractScreen(event:Event):void
      {
         var contractX:int = 0;
         var contractY:int = 0;
         var partner:int = 0;
         if (this._host.screenLoaded == 103)
         {
            this._host.removeChild(this._host.gLoading);
         }
         if (this._host.screenLoaded > 100)
         {
            this._host.screenLoaded += 1;
         }
         if (this._host.screenLoaded > 100 && this._host.screenPaused == 0)
         {
            this._host.ResetText();
            if (this._host.chThemeVol > this._host.optMusicVol / 400)
            {
               this._host.chThemeVol -= 0.05;
            }
            this._host.ChangeMusicVol(this._host.chThemeVol);
            if (this._host.mouseX >= 0 && this._host.mouseX <= this._host.screenWidth)
            {
               this._host.cMouseX = this._host.mouseX;
            }
            if (this._host.mouseY >= 0 && this._host.mouseY <= this._host.screenHeight)
            {
               this._host.cMouseY = this._host.mouseY;
            }
            if (this._host.optGamepad > 0)
            {
               this._host.NavigateMenu();
            }
            if (this._host.negStage == 3 || this._host.negStage == 4)
            {
               this._host.promoFoc = this._host.matchPlayer;
               if (this._host.negSignTim < 0)
               {
                  --this._host.negSignTim;
                  this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 1, 0);
                  if (this._host.negSignTim < -10)
                  {
                     this._host.promoFoc = this._host.negVisitor;
                  }
                  if (this._host.negSignTim < -15)
                  {
                     this._host.NextStage(5);
                     this._host.negVerdict = 99;
                  }
               }
               if (this._host.negSignTim > 0)
               {
                  this._host.negSignTim += 1;
                  this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 3, 0);
                  if (this._host.negSignTim > 15)
                  {
                     this._host.promoFoc = this._host.negVisitor;
                  }
                  if (this._host.negSignTim > 20)
                  {
                     if (this._host.gamMode == 1 && this._host.DealChanged() == 0)
                     {
                        this._host.negStage = 4;
                        this._host.negVerdict = 0;
                     }
                     if (this._host.negStage == 4)
                     {
                        this._host.NextStage(5);
                     }
                     else
                     {
                        this._host.NextStage(2);
                        if (this._host.gamMode == 1)
                        {
                           this._host.GetContractVerdict(this._host.gamChar);
                        }
                        if (this._host.gamMode == 2)
                        {
                           this._host.GetBookingContractVerdict(this._host.negChar);
                        }
                     }
                  }
               }
            }
            if ((this._host.negStage == 3 || this._host.negStage == 4) && this._host.promoTim >= 0 && this._host.negSignTim >= 0 && this._host.negSignTim <= 5)
            {
               this._host.gContractPage.visible = true;
               contractX = this._host.gContractPage.x;
               contractY = this._host.gContractPage.y;
               this._host.gPen.visible = true;
               if (this._host.cClick > 0 || this._host.optDevice <= 1)
               {
                  if (this._host.cMouseX > contractX - 190 && this._host.cMouseX < contractX + 190 && this._host.cMouseY > contractY - 140)
                  {
                     this._host.gPen.x = this._host.cMouseX;
                     this._host.gPen.y = this._host.cMouseY;
                     if (this._host.gPen.x < this._host.screenWidth / 2)
                     {
                        this._host.gPen.scaleX = -1;
                     }
                     else
                     {
                        this._host.gPen.scaleX = 1;
                     }
                  }
               }
               if (this._host.optGamepad > 0)
               {
                  this._host.cClick = 0;
                  if (this._host.ButtonBrowse(1, 1) < 0)
                  {
                     this._host.cClick = 1;
                     this._host.cMouseX = contractX - 1;
                  }
                  if (this._host.ButtonBrowse(1, 1) > 0)
                  {
                     this._host.cClick = 1;
                     this._host.cMouseX = contractX + 1;
                  }
               }
               if (this._host.cClick > 0 && this._host.promoTim > -5 && this._host.keytim <= 0 && this._host.negSignTim == 0)
               {
                  if (this._host.negStage == 3)
                  {
                     this._host.tY = contractY + this._host.gContractPage.PayOffSum.y * this._host.resY;
                     if (this._host.Reached(this._host.cMouseX, contractX, 160 * this._host.resX) && this._host.cMouseY >= this._host.tY && this._host.cMouseY <= this._host.tY + 40 * this._host.resY || this._host.optGamepad > 0 && this._host.foc == 1)
                     {
                        this._host.sScribble.play();
                        this._host.foc = 1;
                        this._host.keytim = 2;
                        this._host.negChanged = 1;
                        if (this._host.cClick > 10)
                        {
                           this._host.keytim = 1;
                        }
                        if (this._host.cMouseX < contractX)
                        {
                           this._host.negPayOff -= 1000;
                           this._host.negChangeTim = -5;
                        }
                        else
                        {
                           this._host.negPayOff += 1000;
                           this._host.negChangeTim = 5;
                        }
                     }
                     this._host.tY = contractY + this._host.gContractPage.SalarySum.y * this._host.resY;
                     if (this._host.Reached(this._host.cMouseX, contractX, 160 * this._host.resX) && this._host.cMouseY >= this._host.tY && this._host.cMouseY <= this._host.tY + 40 * this._host.resY || this._host.optGamepad > 0 && this._host.foc == 2)
                     {
                        this._host.sScribble.play();
                        this._host.foc = 2;
                        this._host.keytim = 2;
                        this._host.negChanged = 1;
                        if (this._host.cClick > 10)
                        {
                           this._host.keytim = 1;
                        }
                        if (this._host.cMouseX < contractX)
                        {
                           this._host.negSalary -= 100;
                           this._host.negChangeTim = -5;
                        }
                        else
                        {
                           this._host.negSalary += 100;
                           this._host.negChangeTim = 5;
                        }
                     }
                     this._host.tY = contractY + this._host.gContractPage.ContractSum.y * this._host.resY;
                     if (this._host.Reached(this._host.cMouseX, contractX, 160 * this._host.resX) && this._host.cMouseY >= this._host.tY && this._host.cMouseY <= this._host.tY + 40 * this._host.resY || this._host.optGamepad > 0 && this._host.foc == 3)
                     {
                        this._host.sScribble.play();
                        this._host.foc = 3;
                        this._host.keytim = 2;
                        this._host.negChanged = 1;
                        if (this._host.cClick > 10)
                        {
                           this._host.keytim = 1;
                        }
                        if (this._host.cMouseX < contractX)
                        {
                           --this._host.negContract;
                           this._host.negChangeTim = -5;
                        }
                        else
                        {
                           this._host.negContract += 1;
                           this._host.negChangeTim = 5;
                        }
                     }
                     this._host.tX = contractX + this._host.gContractPage.CreativeBox.x * this._host.resX;
                     this._host.tY = contractY + this._host.gContractPage.CreativeBox.y * this._host.resY;
                     if (this._host.Reached(this._host.cMouseX, this._host.tX, 20 * this._host.resX) && this._host.Reached(this._host.cMouseY, this._host.tY, 15 * this._host.resY) || this._host.optGamepad > 0 && this._host.foc == 4)
                     {
                        this._host.sTick.play();
                        this._host.foc = 4;
                        this._host.keytim = 5;
                        this._host.negChanged = 1;
                        if (this._host.negClause[1] > 0)
                        {
                           this._host.negClause[1] = 0;
                        }
                        else
                        {
                           this._host.negClause[1] = 1;
                        }
                     }
                     this._host.tX = contractX + this._host.gContractPage.PerformBox.x * this._host.resX;
                     this._host.tY = contractY + this._host.gContractPage.PerformBox.y * this._host.resY;
                     if (this._host.Reached(this._host.cMouseX, this._host.tX, 20 * this._host.resX) && this._host.Reached(this._host.cMouseY, this._host.tY, 15 * this._host.resY) || this._host.optGamepad > 0 && this._host.foc == 5)
                     {
                        this._host.sTick.play();
                        this._host.foc = 5;
                        this._host.keytim = 5;
                        this._host.negChanged = 1;
                        if (this._host.negClause[2] > 0)
                        {
                           this._host.negClause[2] = 0;
                        }
                        else
                        {
                           this._host.negClause[2] = 1;
                        }
                     }
                     this._host.tX = contractX + this._host.gContractPage.HealthBox.x * this._host.resX;
                     this._host.tY = contractY + this._host.gContractPage.HealthBox.y * this._host.resY;
                     if (this._host.Reached(this._host.cMouseX, this._host.tX, 20 * this._host.resX) && this._host.Reached(this._host.cMouseY, this._host.tY, 15 * this._host.resY) || this._host.optGamepad > 0 && this._host.foc == 6)
                     {
                        this._host.sTick.play();
                        this._host.foc = 6;
                        this._host.keytim = 5;
                        this._host.negChanged = 1;
                        if (this._host.negClause[3] > 0)
                        {
                           this._host.negClause[3] = 0;
                        }
                        else
                        {
                           this._host.negClause[3] = 1;
                        }
                     }
                  }
                  this._host.tY = contractY + this._host.gContractPage.Signature.y * this._host.resY;
                  if (this._host.Reached(this._host.cMouseX, contractX, 120 * this._host.resX) && this._host.cMouseY >= this._host.tY - 10 * this._host.resY && this._host.cMouseY <= this._host.tY + 40 * this._host.resY || this._host.optGamepad > 0 && this._host.foc == 7)
                  {
                     this._host.sSignature.play();
                     this._host.foc = 7;
                     this._host.negSignTim = 1;
                     if (this._host.optGamepad > 0)
                     {
                        this._host.negSignTim = 5;
                     }
                  }
               }
               if (this._host.negPayOff > 1000000)
               {
                  this._host.negPayOff = 1000000;
               }
               if (this._host.gamMode == 2)
               {
                  if (this._host.negPayOff < this._host.negBuyOut)
                  {
                     this._host.negPayOff = this._host.negBuyOut;
                  }
                  if (this._host.negPayOff > this._host.gamBank)
                  {
                     this._host.negPayOff = this._host.gamBank;
                  }
               }
               if (this._host.negPayOff < 0)
               {
                  this._host.negPayOff = 0;
               }
               if (this._host.negSalary < 0)
               {
                  this._host.negSalary = 0;
               }
               if (this._host.negSalary > 100000)
               {
                  this._host.negSalary = 100000;
               }
               if (this._host.negContract < 1)
               {
                  this._host.negContract = 1;
               }
               if (this._host.negContract > 48)
               {
                  this._host.negContract = 48;
               }
               this._host.gContractPage.PayOffSum.text = "$" + this._host.DisplayFigure(this._host.negPayOff);
               this._host.gContractPage.PayOffSum.scaleX = 1;
               this._host.gContractPage.PayOffSum.scaleY = 1;
               if (this._host.foc == 1 && this._host.negChangeTim < 0)
               {
                  this._host.gContractPage.PayOffSum.scaleX = 0.9;
                  this._host.gContractPage.PayOffSum.scaleY = 0.9;
               }
               if (this._host.foc == 1 && this._host.negChangeTim > 0)
               {
                  this._host.gContractPage.PayOffSum.scaleX = 1.1;
                  this._host.gContractPage.PayOffSum.scaleY = 1.1;
               }
               this._host.gContractPage.PayOffSum.y = -(111 + this._host.gContractPage.PayOffSum.height / 2);
               if (this._host.optGamepad > 0)
               {
                  if (this._host.foc == 1)
                  {
                     this._host.gContractPage.PayOffTitle.textColor = 0;
                     this._host.gContractPage.PayOffSum.textColor = 0;
                  }
                  else
                  {
                     this._host.gContractPage.PayOffTitle.textColor = 10066329;
                     this._host.gContractPage.PayOffSum.textColor = 10066329;
                  }
               }
               this._host.gContractPage.SalarySum.text = "$" + this._host.DisplayFigure(this._host.negSalary);
               this._host.gContractPage.SalarySum.scaleX = 1;
               this._host.gContractPage.SalarySum.scaleY = 1;
               if (this._host.foc == 2 && this._host.negChangeTim < 0)
               {
                  this._host.gContractPage.SalarySum.scaleX = 0.9;
                  this._host.gContractPage.SalarySum.scaleY = 0.9;
               }
               if (this._host.foc == 2 && this._host.negChangeTim > 0)
               {
                  this._host.gContractPage.SalarySum.scaleX = 1.1;
                  this._host.gContractPage.SalarySum.scaleY = 1.1;
               }
               this._host.gContractPage.SalarySum.y = -(71 + this._host.gContractPage.SalarySum.height / 2);
               if (this._host.optGamepad > 0)
               {
                  if (this._host.foc == 2)
                  {
                     this._host.gContractPage.SalaryTitle.textColor = 0;
                     this._host.gContractPage.SalarySum.textColor = 0;
                  }
                  else
                  {
                     this._host.gContractPage.SalaryTitle.textColor = 10066329;
                     this._host.gContractPage.SalarySum.textColor = 10066329;
                  }
               }
               this._host.gContractPage.ContractSum.text = this._host.negContract + " weeks";
               this._host.gContractPage.ContractSum.scaleX = 1;
               this._host.gContractPage.ContractSum.scaleY = 1;
               if (this._host.foc == 3 && this._host.negChangeTim < 0)
               {
                  this._host.gContractPage.ContractSum.scaleX = 0.9;
                  this._host.gContractPage.ContractSum.scaleY = 0.9;
               }
               if (this._host.foc == 3 && this._host.negChangeTim > 0)
               {
                  this._host.gContractPage.ContractSum.scaleX = 1.1;
                  this._host.gContractPage.ContractSum.scaleY = 1.1;
               }
               this._host.gContractPage.ContractSum.y = -(31 + this._host.gContractPage.ContractSum.height / 2);
               if (this._host.optGamepad > 0)
               {
                  if (this._host.foc == 3)
                  {
                     this._host.gContractPage.ContractTitle.textColor = 0;
                     this._host.gContractPage.ContractSum.textColor = 0;
                  }
                  else
                  {
                     this._host.gContractPage.ContractTitle.textColor = 10066329;
                     this._host.gContractPage.ContractSum.textColor = 10066329;
                  }
               }
               this._host.gContractPage.CreativeBox.gotoAndStop(1 + this._host.negClause[1]);
               if (this._host.optGamepad > 0)
               {
                  if (this._host.foc == 4)
                  {
                     this._host.gContractPage.CreativeTitle.textColor = 0;
                  }
                  else
                  {
                     this._host.gContractPage.CreativeTitle.textColor = 10066329;
                  }
               }
               this._host.gContractPage.PerformBox.gotoAndStop(1 + this._host.negClause[2]);
               if (this._host.optGamepad > 0)
               {
                  if (this._host.foc == 5)
                  {
                     this._host.gContractPage.PerformTitle.textColor = 0;
                  }
                  else
                  {
                     this._host.gContractPage.PerformTitle.textColor = 10066329;
                  }
               }
               this._host.gContractPage.HealthBox.gotoAndStop(1 + this._host.negClause[3]);
               if (this._host.optGamepad > 0)
               {
                  if (this._host.foc == 6)
                  {
                     this._host.gContractPage.HealthTitle.textColor = 0;
                  }
                  else
                  {
                     this._host.gContractPage.HealthTitle.textColor = 10066329;
                  }
               }
               if (this._host.negChangeTim > 0)
               {
                  --this._host.negChangeTim;
               }
               if (this._host.negChangeTim < 0)
               {
                  this._host.negChangeTim += 1;
               }
               if (this._host.negSignTim > 0)
               {
                  this._host.gContractPage.Signature.text = this._host.charName[this._host.gamChar];
               }
               else
               {
                  this._host.gContractPage.Signature.text = "";
                  if (this._host.optGamepad > 0 && this._host.foc == 7)
                  {
                     this._host.gContractPage.Signature.text = this._host.charName[this._host.gamChar];
                  }
               }
               if (this._host.gInfo.alpha > 0.5)
               {
                  this._host.gInfo.alpha -= 0.05;
               }
               if (this._host.gInfo.alpha < 0.5 && this._host.adShowing == 0)
               {
                  this._host.gInfo.alpha += 0.025;
               }
               if ((this._host.cClick > 0 || this._host.cAccess > 0) && this._host.gotim > 10 && this._host.keytim <= 0 && this._host.negSignTim == 0)
               {
                  if (this._host.ReachedCord(this._host.cMouseX, this._host.cMouseY, this._host.gInfo.x, this._host.gInfo.y, 40 * this._host.resX) || this._host.cAccess > 0)
                  {
                     this._host.sBrowse.play();
                     this._host.gInfo.alpha = 1;
                     this._host.keytim = 5;
                     if (this._host.gProfile.visible == false)
                     {
                        this._host.gProfile.visible = true;
                     }
                     else
                     {
                        this._host.gProfile.visible = false;
                     }
                     this._host.gContract.visible = this._host.gProfile.visible;
                  }
               }
               if (this._host.menuArrow[0].alpha < 0.7)
               {
                  this._host.menuArrow[0].alpha += 0.1;
               }
               if ((this._host.cClick > 0 || this._host.cExit > 0) && this._host.gotim > 10 && this._host.keytim <= 0 && this._host.negSignTim == 0)
               {
                  if (this._host.ReachedCord(this._host.cMouseX, this._host.cMouseY, this._host.menuArrow[0].x, this._host.menuArrow[0].y, 40 * this._host.resX) || this._host.cExit > 0)
                  {
                     this._host.sBack.play();
                     this._host.menuArrow[0].alpha = 0;
                     this._host.keytim = 10;
                     this._host.negSignTim = -1;
                  }
               }
            }
            else
            {
               this._host.gContractPage.visible = false;
               this._host.gPen.visible = false;
               this._host.gProfile.visible = false;
               this._host.gContract.visible = false;
               if (this._host.menuArrow[0].alpha > 0)
               {
                  this._host.menuArrow[0].alpha -= 0.1;
               }
               if (this._host.gInfo.alpha > 0)
               {
                  this._host.gInfo.alpha -= 0.1;
               }
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
            {
               if (this._host.pAnim[this._host.cyc] != 0 && this._host.pAnim[this._host.cyc] != 4)
               {
                  this._host.ChangeAnim(this._host.cyc, 0);
               }
               this._host.ManageAnimations(this._host.cyc);
               this._host.RenderPlayer(this._host.cyc, 0);
            }
            if (this._host.gotim >= 10 && this._host.negTopic != 0 && this._host.matchPromo == 0)
            {
               this._host.TriggerPromo(this._host.negTopic);
            }
            this._host.ManagePromos();
            this._host.ManageCamera();
            this._host.gotim += 1;
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            if (this._host.cClick < 0)
            {
               this._host.cClick = 0;
            }
            if (this._host.cClick > 0)
            {
               this._host.cClick += 1;
            }
            if (this._host.go != 0)
            {
               if (this._host.gamMode == 1)
               {
                  this._host.char = this._host.gamChar;
               }
               else
               {
                  this._host.char = this._host.negChar;
               }
               if (this._host.go > 0)
               {
                  this._host.charWorth[this._host.char] = this._host.CalculateWorth(this._host.char);
                  if (this._host.charFed[this._host.char] != this._host.fed)
                  {
                     this._host.MoveChar(this._host.char, this._host.fed);
                     this._host.charEditBlock[this._host.char] = 0;
                     this._host.charArrived[this._host.char] = 0;
                     if (this._host.gamMode == 2)
                     {
                        this._host.charVacant[this._host.char] = this._host.negArriveDelay;
                        if (this._host.negArriveDelay == 0)
                        {
                           this._host.charArrived[this._host.char] = 1;
                        }
                        this._host.gamSaved = 0;
                     }
                     if (this._host.gamMode == 1 && this._host.fedPop[this._host.fed] > this._host.fedPop[this._host.charFed[this._host.char]] && this._host.charStat[this._host.char][1] < this._host.fedPop[this._host.fed])
                     {
                        this._host.charStat[this._host.char][1] += 1;
                     }
                     partner = int(this._host.charRelationship[this._host.char][2]);
                     if (this._host.gamMode == 1 && partner > 0)
                     {
                        if (this._host.charFed[partner] == 7)
                        {
                           this._host.MoveChar(partner, this._host.fed);
                           this._host.charContract[partner] = this._host.negContract;
                           this._host.charSalary[partner] = this._host.negSalary;
                           for (this._host.count = 1; this._host.count <= 3; this._host.charClause[partner][this._host.count] = this._host.negClause[this._host.count], ++this._host.count)
                           {
                           }
                        }
                        else
                        {
                           this._host.charRelationship[this._host.char][2] = 0;
                        }
                     }
                     if (this._host.gamMode == 1 && this._host.fed != 7 && this._host.fed != 8)
                     {
                        this._host.randy = this._host.Rnd(0, 2);
                        if (this._host.randy == 0)
                        {
                           this._host.gamPromo[this._host.gamDate] = 214 + this._host.charHeel[this._host.gamChar];
                        }
                        if (this._host.randy == 1)
                        {
                           this._host.gamPromo[this._host.gamDate] = 216;
                        }
                        this._host.gamPromoVariable[this._host.gamDate] = this._host.charOldFed[this._host.char];
                        trace("OldFed=" + this._host.charOldFed[this._host.char]);
                     }
                     if (this._host.gamMode == 1 && this._host.charOldFed[this._host.char] == 8)
                     {
                        this._host.gamNextDate = this._host.NextFreeDate(this._host.gamDate);
                        this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(271, 272);
                     }
                  }
                  if (this._host.gamMode == 2)
                  {
                     this._host.gamBank -= this._host.negPayOff;
                  }
                  else
                  {
                     this._host.gamBank += this._host.negPayOff;
                  }
                  this._host.charContract[this._host.char] = this._host.negContract;
                  this._host.charSalary[this._host.char] = this._host.negSalary;
                  for (this._host.count = 1; this._host.count <= 3; this._host.charClause[this._host.char][this._host.count] = this._host.negClause[this._host.count], ++this._host.count)
                  {
                  }
                  if (this._host.gamMode == 2 && this._host.negVerdict == -1)
                  {
                     this._host.charStat[this._host.char][8] = this._host.charStat[this._host.char][8] - 1;
                  }
                  else
                  {
                     this._host.charStat[this._host.char][8] += 1;
                  }
               }
               else if (this._host.charFed[this._host.char] == this._host.fed)
               {
                  if (this._host.gamMode == 2 && this._host.charOldFed[this._host.char] == 8)
                  {
                     this._host.MoveChar(this._host.char, this._host.charOldFed[this._host.char]);
                  }
                  else
                  {
                     this._host.MoveChar(this._host.char, 7);
                     this._host.charStat[this._host.char][1] = this._host.charStat[this._host.char][1] - 1;
                     this._host.charStat[this._host.char][8] = this._host.charStat[this._host.char][8] - 1;
                     if (this._host.gamMode == 1 && this._host.charOldFed[this._host.char] == 8)
                     {
                        this._host.gamNextDate = this._host.NextFreeDate(this._host.gamDate);
                        this._host.gamPromo[this._host.gamNextDate] = this._host.Rnd(271, 272);
                     }
                  }
                  if (this._host.gamMode == 2)
                  {
                     this._host.gamSaved = 0;
                  }
               }
               if (this._host.gamMode == 2 && this._host.gamNegotiated[this._host.negChar] < 1)
               {
                  this._host.gamNegotiated[this._host.negChar] = 1;
               }
               this._host.arena.dispose();
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
               {
                  this._host.CheckStatLimits(this._host.pChar[this._host.cyc]);
                  this._host.pModel[this._host.cyc].dispose();
               }
               if (this._host.optShadows >= 2)
               {
                  this._host.shadowProject.dispose();
               }
               this._host.scene.freeMemory();
               this._host.removeChild(this._host.menuArrow[0]);
               this._host.removeChild(this._host.gSpeech);
               this._host.removeChild(this._host.gContractPage);
               this._host.removeChild(this._host.gPen);
               this._host.removeChild(this._host.gProfile);
               this._host.removeChild(this._host.gContract);
               this._host.removeChild(this._host.gInfo);
               this._host.screen = 20;
               this._host.negChar = 0;
               if (this._host.gamMode == 2 && this._host.gamMeetings == 1 && this._host.no_renewals > 1)
               {
                  for (this._host.cyc = 1; this._host.cyc <= this._host.no_renewals; ++this._host.cyc)
                  {
                     if (this._host.negRenewChar[this._host.cyc] > 0 && this._host.negChar == 0)
                     {
                        this._host.negChar = this._host.negRenewChar[this._host.cyc];
                        this._host.negRenewChar[this._host.cyc] = 0;
                        this._host.negTopic = this._host.negRenewTopic[this._host.cyc];
                     }
                  }
               }
               if (this._host.negChar > 0)
               {
                  this._host.screen = 71;
               }
               if (this._host.negChar == 0 && this._host.gamMeetings == 1)
               {
                  this._host.gamMeetings = 2;
                  this._host.FindMeetings();
               }
               if (this._host.screen < 50)
               {
                  this._host.ChangeMusicVol(this._host.optMusicVol / 100);
               }
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.ContractScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function ArrangeMatchScreen(event:Event):void
      {
         var contractX:int = 0;
         var contractY:int = 0;
         if (this._host.screenLoaded == 103)
         {
            this._host.removeChild(this._host.gLoading);
         }
         if (this._host.screenLoaded > 100)
         {
            this._host.screenLoaded += 1;
         }
         if (this._host.screenLoaded > 100 && this._host.screenPaused == 0)
         {
            this._host.ResetText();
            if (this._host.chThemeVol > this._host.optMusicVol / 400)
            {
               this._host.chThemeVol -= 0.05;
            }
            this._host.ChangeMusicVol(this._host.chThemeVol);
            if (this._host.mouseX >= 0 && this._host.mouseX <= this._host.screenWidth)
            {
               this._host.cMouseX = this._host.mouseX;
            }
            if (this._host.mouseY >= 0 && this._host.mouseY <= this._host.screenHeight)
            {
               this._host.cMouseY = this._host.mouseY;
            }
            if (this._host.optGamepad > 0)
            {
               this._host.NavigateMenu();
            }
            if (this._host.negStage == 3 || this._host.negStage == 4)
            {
               this._host.promoFoc = this._host.matchPlayer;
               if (this._host.negSignTim < 0)
               {
                  --this._host.negSignTim;
                  this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 1, 0);
                  if (this._host.negSignTim < -10)
                  {
                     this._host.promoFoc = this._host.negVisitor;
                  }
                  if (this._host.negSignTim < -15)
                  {
                     this._host.NextStage(5);
                     this._host.negVerdict = 99;
                  }
               }
               if (this._host.negSignTim > 0)
               {
                  this._host.negSignTim += 1;
                  this._host.MakeSpeech(this._host.matchPlayer, this._host.negVisitor, 3, 0);
                  if (this._host.negSignTim > 15)
                  {
                     this._host.promoFoc = this._host.negVisitor;
                  }
                  if (this._host.negSignTim > 20)
                  {
                     if (this._host.negStage == 4)
                     {
                        this._host.NextStage(5);
                     }
                     else
                     {
                        this._host.NextStage(2);
                        this._host.GetMatchVerdict();
                     }
                  }
               }
            }
            if ((this._host.negStage == 3 || this._host.negStage == 4) && this._host.promoTim >= 0 && this._host.negSignTim >= 0 && this._host.negSignTim <= 5)
            {
               this._host.gContractPage.visible = true;
               contractX = this._host.gContractPage.x;
               contractY = this._host.gContractPage.y;
               this._host.gPen.visible = true;
               if (this._host.cClick > 0 || this._host.optDevice <= 1)
               {
                  if (this._host.cMouseX > contractX - 190 && this._host.cMouseX < contractX + 190 && this._host.cMouseY > contractY - 140)
                  {
                     this._host.gPen.x = this._host.cMouseX;
                     this._host.gPen.y = this._host.cMouseY;
                     if (this._host.gPen.x < this._host.screenWidth / 2)
                     {
                        this._host.gPen.scaleX = -1;
                     }
                     else
                     {
                        this._host.gPen.scaleX = 1;
                     }
                  }
               }
               if (this._host.optGamepad > 0)
               {
                  this._host.cClick = 0;
                  if (this._host.ButtonBrowse(1, 1) < 0)
                  {
                     this._host.cClick = 1;
                     this._host.cMouseX = contractX - 1;
                  }
                  if (this._host.ButtonBrowse(1, 1) > 0)
                  {
                     this._host.cClick = 1;
                     this._host.cMouseX = contractX + 1;
                  }
               }
               if (this._host.cClick > 0 && this._host.promoTim > -5 && this._host.keytim <= 0 && this._host.negSignTim == 0)
               {
                  if (this._host.negStage == 3)
                  {
                     this._host.tY = contractY + this._host.gContractPage.Date.y * this._host.resY;
                     if (this._host.Reached(this._host.cMouseX, contractX, 160 * this._host.resX) && this._host.cMouseY >= this._host.tY && this._host.cMouseY <= this._host.tY + 40 * this._host.resY || this._host.optGamepad > 0 && this._host.foc == 1)
                     {
                        this._host.sScribble.play();
                        this._host.foc = 1;
                        this._host.keytim = 2;
                        this._host.negChanged = 1;
                        if (this._host.cMouseX < contractX + this._host.gContractPage.Date.x)
                        {
                           --this._host.negDate;
                           this._host.negChangeTim = -5;
                        }
                        else
                        {
                           this._host.negDate += 1;
                           this._host.negChangeTim = 5;
                        }
                     }
                     this._host.tY = contractY + this._host.gContractPage.Match.y * this._host.resY;
                     if (this._host.Reached(this._host.cMouseX, contractX, 160 * this._host.resX) && this._host.cMouseY >= this._host.tY && this._host.cMouseY <= this._host.tY + 40 * this._host.resY || this._host.optGamepad > 0 && this._host.foc == 2)
                     {
                        this._host.sScribble.play();
                        this._host.foc = 2;
                        this._host.keytim = 2;
                        this._host.negChanged = 1;
                        if (this._host.cMouseX < contractX + this._host.gContractPage.Match.x)
                        {
                           --this._host.negMatch;
                           this._host.negChangeTim = -5;
                        }
                        else
                        {
                           this._host.negMatch += 1;
                           this._host.negChangeTim = 5;
                        }
                     }
                     this._host.tY = contractY + this._host.gContractPage.Gimmick.y * this._host.resY;
                     if (this._host.Reached(this._host.cMouseX, contractX, 160 * this._host.resX) && this._host.cMouseY >= this._host.tY && this._host.cMouseY <= this._host.tY + 40 * this._host.resY || this._host.optGamepad > 0 && this._host.foc == 3)
                     {
                        this._host.sScribble.play();
                        this._host.foc = 3;
                        this._host.keytim = 2;
                        this._host.negChanged = 1;
                        this._host.negChangeTim = -5;
                        do
                        {
                           if (this._host.cMouseX < contractX + this._host.gContractPage.Gimmick.x)
                           {
                              --this._host.negGimmick;
                           }
                           else
                           {
                              this._host.negGimmick += 1;
                           }
                           if (this._host.negGimmick < 0)
                           {
                              this._host.negGimmick = this._host.no_gimmicks;
                           }
                           if (this._host.negGimmick > this._host.no_gimmicks)
                           {
                              this._host.negGimmick = 0;
                           }
                        }
                        while (this._host.GimmickCompatible(this._host.negGimmick, this._host.charFed[this._host.gamChar]) == 0);

                     }
                  }
                  this._host.tY = contractY + this._host.gContractPage.Signature.y * this._host.resY;
                  if (this._host.Reached(this._host.cMouseX, contractX, 120 * this._host.resX) && this._host.cMouseY >= this._host.tY - 10 * this._host.resY && this._host.cMouseY <= this._host.tY + 40 * this._host.resY || this._host.optGamepad > 0 && this._host.foc == 4)
                  {
                     this._host.sSignature.play();
                     this._host.foc = 4;
                     this._host.negSignTim = 1;
                     if (this._host.optGamepad > 0)
                     {
                        this._host.negSignTim = 5;
                     }
                  }
               }
               if (this._host.negDate < this._host.gamDate)
               {
                  this._host.negDate = this._host.gamDate;
               }
               if (this._host.negDate < 1)
               {
                  this._host.negDate = 1;
               }
               if (this._host.negDate > 48)
               {
                  this._host.negDate = 48;
               }
               if (this._host.negMatch < 1)
               {
                  this._host.negMatch = this._host.no_matches;
               }
               if (this._host.negMatch > this._host.no_matches)
               {
                  this._host.negMatch = 1;
               }
               this._host.gContractPage.Date.text = this._host.DescribeDate(this._host.negDate, -1);
               this._host.DisplayContractVariable(1, this._host.gContractPage.Date, -107);
               this._host.gContractPage.Match.text = this._host.textMatch[this._host.negMatch];
               this._host.DisplayContractVariable(2, this._host.gContractPage.Match, -62);
               if (this._host.negGimmick > 0)
               {
                  this._host.gContractPage.Gimmick.text = this._host.textGimmick[this._host.negGimmick];
               }
               else
               {
                  this._host.gContractPage.Gimmick.text = "None";
               }
               this._host.DisplayContractVariable(3, this._host.gContractPage.Gimmick, -17);
               if (this._host.negChangeTim > 0)
               {
                  --this._host.negChangeTim;
               }
               if (this._host.negChangeTim < 0)
               {
                  this._host.negChangeTim += 1;
               }
               if (this._host.negSignTim > 0)
               {
                  this._host.gContractPage.Signature.text = this._host.charName[this._host.gamChar];
               }
               else
               {
                  this._host.gContractPage.Signature.text = "";
                  if (this._host.optGamepad > 0 && this._host.foc == 4)
                  {
                     this._host.gContractPage.Signature.text = this._host.charName[this._host.gamChar];
                  }
               }
               if (this._host.gInfo.alpha > 0.5)
               {
                  this._host.gInfo.alpha -= 0.05;
               }
               if (this._host.gInfo.alpha < 0.5 && this._host.adShowing == 0)
               {
                  this._host.gInfo.alpha += 0.025;
               }
               if ((this._host.cClick > 0 || this._host.cAccess > 0) && this._host.gotim > 10 && this._host.keytim <= 0 && this._host.negSignTim == 0)
               {
                  if (this._host.ReachedCord(this._host.cMouseX, this._host.cMouseY, this._host.gInfo.x, this._host.gInfo.y, 40 * this._host.resX) || this._host.cAccess > 0)
                  {
                     this._host.sBrowse.play();
                     this._host.gInfo.alpha = 1;
                     this._host.keytim = 5;
                     if (this._host.gProfile.visible == false)
                     {
                        this._host.gProfile.visible = true;
                     }
                     else
                     {
                        this._host.gProfile.visible = false;
                     }
                     this._host.gContract.visible = this._host.gProfile.visible;
                  }
               }
               if (this._host.menuArrow[0].alpha < 0.7)
               {
                  this._host.menuArrow[0].alpha += 0.1;
               }
               if ((this._host.cClick > 0 || this._host.cExit > 0) && this._host.gotim > 10 && this._host.keytim <= 0 && this._host.negSignTim == 0)
               {
                  if (this._host.ReachedCord(this._host.cMouseX, this._host.cMouseY, this._host.menuArrow[0].x, this._host.menuArrow[0].y, 40 * this._host.resX) || this._host.cExit > 0)
                  {
                     this._host.sBack.play();
                     this._host.menuArrow[0].alpha = 0;
                     this._host.keytim = 10;
                     this._host.negSignTim = -1;
                  }
               }
            }
            else
            {
               if (this._host.menuArrow[0].alpha > 0)
               {
                  this._host.menuArrow[0].alpha -= 0.1;
               }
               this._host.gContractPage.visible = false;
               this._host.gPen.visible = false;
               this._host.gProfile.visible = false;
               this._host.gContract.visible = false;
               if (this._host.gInfo.alpha > 0)
               {
                  this._host.gInfo.alpha -= 0.1;
               }
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
            {
               trace("Render player " + this._host.cyc + " of " + this._host.no_plays);
               if (this._host.pAnim[this._host.cyc] != 0 && this._host.pAnim[this._host.cyc] != 4)
               {
                  this._host.ChangeAnim(this._host.cyc, 0);
               }
               this._host.ManageAnimations(this._host.cyc);
               this._host.RenderPlayer(this._host.cyc, 0);
            }
            if (this._host.gotim >= 10 && this._host.negTopic != 0 && this._host.matchPromo == 0)
            {
               this._host.TriggerPromo(this._host.negTopic);
            }
            this._host.ManagePromos();
            this._host.ManageCamera();
            this._host.gotim += 1;
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            if (this._host.cClick < 0)
            {
               this._host.cClick = 0;
            }
            if (this._host.go != 0)
            {
               if (this._host.go > 0)
               {
                  if (this._host.gamSchedule[this._host.negDate] == 0)
                  {
                     this._host.gamSchedule[this._host.negDate] = 2;
                  }
                  this._host.gamOpponent[this._host.negDate] = this._host.negChar;
                  this._host.gamMatch[this._host.negDate] = this._host.negMatch;
                  this._host.gamMatchSize[this._host.negDate] = 0;
                  this._host.gamGimmick[this._host.negDate] = this._host.negGimmick;
                  this._host.gamSaved = 0;
               }
               this._host.gamNegotiated[this._host.negChar] = 1;
               this._host.arena.dispose();
               for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
               {
                  this._host.CheckStatLimits(this._host.pChar[this._host.cyc]);
                  this._host.pModel[this._host.cyc].dispose();
               }
               if (this._host.optShadows >= 2)
               {
                  this._host.shadowProject.dispose();
               }
               this._host.scene.freeMemory();
               this._host.removeChild(this._host.menuArrow[0]);
               this._host.removeChild(this._host.gSpeech);
               this._host.removeChild(this._host.gContractPage);
               this._host.removeChild(this._host.gPen);
               this._host.removeChild(this._host.gProfile);
               this._host.removeChild(this._host.gContract);
               this._host.removeChild(this._host.gInfo);
               this._host.screen = 20;
               this._host.ChangeMusicVol(this._host.optMusicVol / 100);
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.ArrangeMatchScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function FramerScreen(event:Event):void
      {
         if (this._host.screenLoaded >= 100 && this._host.screenPaused == 0)
         {
            if (this._host.screenLoaded < 103)
            {
               this._host.stage.scaleMode = StageScaleMode.EXACT_FIT;
               this._host.screenLoaded = 103;
            }
            this._host.ResetText();
            this._host.cyc = 1;
            this._host.v = 2;
            this._host.n = 1;
            this._host.testFile[this._host.cyc] = this._host.BrowseOption(this._host.testFile[this._host.cyc], this._host.n, 1, 3, 0, this._host.animFiles, 1);
            this._host.menuVariable[this._host.n] = "File: " + this._host.TranslateAnimFileID(this._host.testFile[this._host.cyc]);
            this._host.n = 2;
            this._host.testFile[this._host.v] = this._host.BrowseOption(this._host.testFile[this._host.v], this._host.n, 1, 3, 0, this._host.animFiles, 1);
            this._host.menuVariable[this._host.n] = "File: " + this._host.TranslateAnimFileID(this._host.testFile[this._host.v]);
            if (this._host.cClick >= 10)
            {
               this._host.speeder = 1;
            }
            else
            {
               this._host.speeder = 3;
            }
            this._host.n = 3;
            this._host.testFrame[this._host.cyc] = this._host.BrowseOption(this._host.testFrame[this._host.cyc], this._host.n, 1, this._host.speeder, 0, 120, 1);
            this._host.menuVariable[this._host.n] = "Frame: " + this._host.testFrame[this._host.cyc];
            this._host.pAnimFrame[this._host.cyc] = this._host.animID[this._host.TranslateAnimFileID(this._host.testFile[this._host.cyc])] + this._host.testFrame[this._host.cyc];
            this._host.n = 4;
            this._host.testFrame[this._host.v] = this._host.BrowseOption(this._host.testFrame[this._host.v], this._host.n, 1, this._host.speeder, 0, 120, 1);
            this._host.menuVariable[this._host.n] = "Frame: " + this._host.testFrame[this._host.v];
            this._host.pAnimFrame[this._host.v] = this._host.animID[this._host.TranslateAnimFileID(this._host.testFile[this._host.v])] + this._host.testFrame[this._host.v];
            this._host.n = 5;
            this._host.pA[this._host.cyc] = this._host.BrowseOption(this._host.pA[this._host.cyc], this._host.n, 5, 1, 0, 355, 1);
            this._host.menuVariable[this._host.n] = "Angle: " + this._host.pA[this._host.cyc];
            if (this._host.no_boxes == 12)
            {
               this._host.menuVariable[this._host.n] = "Angle: " + (this._host.pA[this._host.cyc] - this._host.cornerA[1]);
            }
            this._host.n = 6;
            this._host.pA[this._host.v] = this._host.BrowseOption(this._host.pA[this._host.v], this._host.n, 5, 1, 0, 355, 1);
            this._host.menuVariable[this._host.n] = "Angle: " + this._host.pA[this._host.v];
            if (this._host.no_boxes == 12)
            {
               this._host.menuVariable[this._host.n] = "Angle: " + (this._host.pA[this._host.v] - this._host.cornerA[1]);
            }
            this._host.n = 7;
            this._host.pOffsetY[this._host.cyc] = this._host.BrowseOption(this._host.pOffsetY[this._host.cyc], this._host.n, 1, 1, -100, 100, 0);
            this._host.menuVariable[this._host.n] = "Offset Y: " + this._host.pOffsetY[this._host.cyc];
            this._host.n = 8;
            this._host.pOffsetY[this._host.v] = this._host.BrowseOption(this._host.pOffsetY[this._host.v], this._host.n, 1, 1, -100, 100, 0);
            this._host.menuVariable[this._host.n] = "Offset Y: " + this._host.pOffsetY[this._host.v];
            if (this._host.no_boxes == 10)
            {
               this._host.n = 9;
               this._host.testAngle = this._host.BrowseOption(this._host.testAngle, this._host.n, 5, 1, 0, 355, 1);
               this._host.menuVariable[this._host.n] = "Angle: " + this._host.testAngle;
               this._host.n = 10;
               this._host.testRange = this._host.BrowseOption(this._host.testRange, this._host.n, 1, 1, -100, 100, 0);
               this._host.menuVariable[this._host.n] = "Range: " + this._host.testRange;
               this._host.pX[this._host.v] = this._host.pX[this._host.cyc] + this._host.AdvanceX(this._host.pA[this._host.cyc] + this._host.testAngle, this._host.testRange);
               this._host.pZ[this._host.v] = this._host.pZ[this._host.cyc] + this._host.AdvanceZ(this._host.pA[this._host.cyc] + this._host.testAngle, this._host.testRange);
            }
            if (this._host.no_boxes == 12)
            {
               this._host.n = 9;
               this._host.testAngle = this._host.BrowseOption(this._host.testAngle, this._host.n, 5, 1, 0, 355, 1);
               this._host.menuVariable[this._host.n] = "Angle A: " + this._host.testAngle;
               this._host.n = 10;
               this._host.testRange = this._host.BrowseOption(this._host.testRange, this._host.n, 1, 1, -100, 100, 0);
               this._host.menuVariable[this._host.n] = "Range A: " + this._host.testRange;
               this._host.pX[this._host.cyc] = this._host.cornerX[1] + this._host.AdvanceX(this._host.cornerA[1] + this._host.testAngle, this._host.testRange * this._host.ringSize);
               this._host.pZ[this._host.cyc] = this._host.cornerZ[1] + this._host.AdvanceZ(this._host.cornerA[1] + this._host.testAngle, this._host.testRange * this._host.ringSize);
               this._host.n = 11;
               this._host.testAngleB = this._host.BrowseOption(this._host.testAngleB, this._host.n, 5, 1, 0, 355, 1);
               this._host.menuVariable[this._host.n] = "Angle B: " + this._host.testAngleB;
               this._host.n = 12;
               this._host.testRangeB = this._host.BrowseOption(this._host.testRangeB, this._host.n, 1, 1, -100, 100, 0);
               this._host.menuVariable[this._host.n] = "Range B: " + this._host.testRangeB;
               this._host.pX[this._host.v] = this._host.cornerX[1] + this._host.AdvanceX(this._host.cornerA[1] + this._host.testAngleB, this._host.testRangeB * this._host.ringSize);
               this._host.pZ[this._host.v] = this._host.cornerZ[1] + this._host.AdvanceZ(this._host.cornerA[1] + this._host.testAngleB, this._host.testRangeB * this._host.ringSize);
            }
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            this._host.MenuCycle();
            if (this._host.ps5Editor != null)
            {
               this._host.ps5Editor.applyPendingActions();
            }
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_plays; ++this._host.cyc)
            {
               this._host.pModel[this._host.cyc].x = this._host.pX[this._host.cyc];
               this._host.pModel[this._host.cyc].z = this._host.pZ[this._host.cyc];
               this._host.pModel[this._host.cyc].y = this._host.pY[this._host.cyc] + this._host.pOffsetY[this._host.cyc];
               this._host.pModel[this._host.cyc].setRotation(0, this._host.pA[this._host.cyc], 0);
               if (this._host.pAnimFrame[this._host.cyc] != this._host.pOldFrame[this._host.cyc])
               {
                  this._host.pTransition[this._host.cyc] = 10;
                  this._host.pModel[this._host.cyc].gotoAndStop(this._host.pAnimFrame[this._host.cyc], this._host.pTransition[this._host.cyc]);
                  this._host.pOldFrame[this._host.cyc] = this._host.pAnimFrame[this._host.cyc];
               }
            }
            this._host.gotim += 1;
            if (this._host.keytim > 0)
            {
               --this._host.keytim;
            }
            if (this._host.cClick > 0)
            {
               this._host.cClick += 1;
            }
            if (this._host.cClick < 0)
            {
               this._host.cClick = 0;
            }
            if (this._host.cExit > 0)
            {
               this._host.go = -1;
            }
            if (this._host.go != 0)
            {
               this._host.screen = 1;
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.FramerScreen);
               this._host._router.go("Redirect");
            }
         }
      }

      public function DelayScreen(event:Event):void
      {
         if (this._host.screenPaused == 0)
         {
            this._host.ResetText();
            this._host.stringer = "Saving Progress";
            if (this._host.screenAgenda == -1)
            {
               this._host.stringer = "Generating Characters";
            }
            if (this._host.screenAgenda == -2)
            {
               this._host.stringer = "Restoring Characters";
            }
            this._host.DisplayText(1, this._host.stringer, 300 * this._host.resX, 350 * this._host.resY, 1, this._host.fontComic, 30, 1, 16777215, 0, 100);
            if (this._host.screenAgenda < 0)
            {
               if (this._host.gotim == 0)
               {
                  this._host.LoadDefaultChars();
               }
               if (this._host.gotim > 5 && this._host.loadedDefaultChars > 0 && this._host.loadedDefaultRosters > 0)
               {
                  this._host.go = 1;
               }
            }
            this._host.gotim += 1;
            if (this._host.gotim > 10)
            {
               this._host.go = 1;
            }
            if (this._host.go != 0)
            {
               if (this._host.screenAgenda == -1)
               {
                  for (this._host.char = 1; this._host.char <= this._host.no_chars; this._host.GenerateCharacter(this._host.char), ++this._host.char)
                  {
                  }
               }
               if (this._host.optRestore > 0)
               {
                  if (this._host.screen == 20 && this._host.gamMode == 1)
                  {
                     this._host.BookDate(this._host.gamDate);
                  }
                  this._host.SaveDeviceChars(0);
                  this._host.SaveDeviceRosters();
                  this._host.SaveProgress();
               }
               this._host.gamSaved = 1;
               this._host.removeChild(this._host.gBackground);
               this._host.removeChild(this._host.gLogo);
               this._host.removeEventListener(Event.ENTER_FRAME, this._host.DelayScreen);
               this._host._router.go("Redirect");
            }
         }
      }
   }
}
