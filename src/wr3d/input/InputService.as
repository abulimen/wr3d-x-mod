package wr3d.input
{
   import flash.display.DisplayObject;
   import flash.display.StageDisplayState;
   import flash.events.Event;
   import flash.events.GameInputEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TouchEvent;
   import flash.ui.GameInput;
   import flash.ui.GameInputControl;
   import flash.ui.GameInputDevice;
   import flash.ui.Keyboard;
   import wr3d.combat.DualHandItemService;

   /**
    * Concrete input, touch, keyboard, mouse, virtual controls, and gamepad
    * subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving 100% exact input behavior.
    */
   public class InputService implements IInputService
   {
      private var _host:Object;

      public function InputService(host:Object)
      {
         this._host = host;
      }

      public function DeactivateDevice(event:Event):void
      {
         if (this._host.screenPaused == 0)
         {
            this._host.scene.pause();
            this._host.StopSounds();
            this._host.screenPaused = 1;
         }
      }

      public function ReactivateDevice(event:Event):void
      {
         if (this._host.screenPaused == 1)
         {
            this._host.scene.resume();
            this._host.RestoreSounds();
            this._host.screenPaused = 0;
         }
      }

      public function TouchBegin(e:TouchEvent):void
      {
         if (this._host.optControl == 1)
         {
            if (e.stageX < this._host.screenWidth / 2)
            {
               this._host.cTouchCount = 1;
            }
            else if (this._host.cTouch[2] > 0)
            {
               this._host.cTouchCount = 3;
            }
            else
            {
               this._host.cTouchCount = 2;
            }
         }
         else
         {
            this._host.cTouchCount += 1;
            if (this._host.cTouchCount > 2)
            {
               this._host.cTouchCount = 1;
            }
            if (this._host.cTouchCount == 2 && this._host.cTouch[1] == 0)
            {
               this._host.cTouchCount = 1;
            }
         }
         this._host.t = this._host.cTouchCount;
         this._host.cTouch[this._host.t] = e.touchPointID + 1;
         this._host.cTouchTim[this._host.t] = 0;
         this._host.cTouchX[this._host.t] = e.stageX;
         this._host.cTouchY[this._host.t] = e.stageY;
         this._host.cTouchSX[this._host.t] = e.stageX;
         this._host.cTouchSY[this._host.t] = e.stageY;
         this._host.cPinch = 0;
         this._host.cZigZag = 0;
      }

      public function TouchMove(e:TouchEvent):void
      {
         if (this._host.cTouch[1] == e.touchPointID + 1)
         {
            this._host.t = 1;
         }
         if (this._host.cTouch[2] == e.touchPointID + 1)
         {
            this._host.t = 2;
         }
         if (this._host.cTouch[3] == e.touchPointID + 1)
         {
            this._host.t = 3;
         }
         this._host.cTouchX[this._host.t] = e.stageX;
         this._host.cTouchY[this._host.t] = e.stageY;
      }

      public function TouchRelease(e:TouchEvent):void
      {
         if (this._host.cTouch[1] == e.touchPointID + 1)
         {
            this._host.t = 1;
         }
         if (this._host.cTouch[2] == e.touchPointID + 1)
         {
            this._host.t = 2;
         }
         if (this._host.cTouch[3] == e.touchPointID + 1)
         {
            this._host.t = 3;
         }
         this._host.cTouch[this._host.t] = 0;
      }

      public function FindGestures():void
      {
         var startDistance:Number = NaN;
         var currentDistance:Number = NaN;
         if (this._host.cTouch[1] > 0)
         {
            this._host.cTouchTim[1] += 1;
         }
         else
         {
            this._host.cTouchTim[1] = this._host.cTouchTim[1] - 1;
         }
         if (this._host.cTouch[2] > 0)
         {
            this._host.cTouchTim[2] += 1;
         }
         else
         {
            this._host.cTouchTim[2] = this._host.cTouchTim[2] - 1;
         }
         if (this._host.cPinch > -2 && this._host.cPinch < 2 && this._host.cTouch[1] > 0 && this._host.cTouch[2] > 0)
         {
            startDistance = this._host.GetDistance(this._host.cTouchSX[1], this._host.cTouchSY[1], this._host.cTouchSX[2], this._host.cTouchSY[2]);
            currentDistance = this._host.GetDistance(this._host.cTouchX[1], this._host.cTouchY[1], this._host.cTouchX[2], this._host.cTouchY[2]);
            if (currentDistance < startDistance / 100 * 60)
            {
               this._host.cPinch = 1;
            }
            if (currentDistance > startDistance * 2)
            {
               this._host.cPinch = -1;
            }
            if (this._host.cPinch != 0)
            {
               this._host.cTouchSX[1] = this._host.cTouchX[1];
               this._host.cTouchSY[1] = this._host.cTouchY[1];
               this._host.cTouchSX[2] = this._host.cTouchX[2];
               this._host.cTouchSY[2] = this._host.cTouchY[2];
            }
         }
         if (this._host.cPinch > 1)
         {
            this._host.cPinch += 1;
         }
         if (this._host.cPinch < -1)
         {
            --this._host.cPinch;
         }
         if (this._host.cPinch > 10)
         {
            this._host.cPinch = 0;
         }
         if (this._host.cPinch < -10)
         {
            this._host.cPinch = 0;
         }
         if (this._host.cTouch[1] == 0 || this._host.cTouch[2] == 0)
         {
            if (this._host.cPinch == 1)
            {
               this._host.cPinch = 2;
            }
            if (this._host.cPinch == -1)
            {
               this._host.cPinch = -2;
            }
         }
         if (this._host.cTouch[2] > 0 && this._host.cTouch[1] == 0)
         {
            this._host.t = 2;
         }
         else
         {
            this._host.t = 1;
         }
         if (this._host.cTouch[this._host.t] > 0)
         {
            if (this._host.cTouchX[this._host.t] < this._host.cTouchSX[this._host.t] - 100 && this._host.cZigZag != -2)
            {
               if (this._host.cZigZag == 1)
               {
                  this._host.cZigZag = -2;
               }
               else
               {
                  this._host.cZigZag = -1;
               }
            }
            if (this._host.cTouchX[this._host.t] > this._host.cTouchSX[this._host.t] + 100 && this._host.cZigZag != 2)
            {
               if (this._host.cZigZag == -1)
               {
                  this._host.cZigZag = 2;
               }
               else
               {
                  this._host.cZigZag = 1;
               }
            }
            if (this._host.cTouchY[this._host.t] < this._host.cTouchSY[this._host.t] - 50 && this._host.cZigZag != -12)
            {
               if (this._host.cZigZag == 11)
               {
                  this._host.cZigZag = -12;
               }
               else
               {
                  this._host.cZigZag = -11;
               }
            }
            if (this._host.cTouchY[this._host.t] > this._host.cTouchSY[this._host.t] + 50 && this._host.cZigZag != 12)
            {
               if (this._host.cZigZag == -11)
               {
                  this._host.cZigZag = 12;
               }
               else
               {
                  this._host.cZigZag = 11;
               }
            }
         }
      }

      public function MousePress(event:MouseEvent):void
      {
         if (this._host.cClick <= 0)
         {
            this._host.cMouseSX = this._host.mouseX;
            this._host.cMouseSY = this._host.mouseY;
         }
         this._host.cMouseX = this._host.mouseX;
         this._host.cMouseY = this._host.mouseY;
         this._host.cClick = 1;
      }

      public function MouseRelease(event:MouseEvent):void
      {
         this._host.cClick = -1;
      }

      public function KeyPress(event:KeyboardEvent):void
      {
         this.SetKeyStatus(event.keyCode, 1);
         if (event.keyCode == Keyboard.MENU || event.keyCode == Keyboard.BACK || event.keyCode == Keyboard.SEARCH)
         {
            event.preventDefault();
         }
         if (this._host.optGamepad > 0 && event.keyCode == Keyboard.HOME)
         {
            event.preventDefault();
         }
         if (event.keyCode == 13 || event.keyCode == 27)
         {
            event.preventDefault();
         }
      }

      public function KeyRelease(event:KeyboardEvent):void
      {
         this.SetKeyStatus(event.keyCode, 0);
         if (event.keyCode == Keyboard.MENU || event.keyCode == Keyboard.BACK || event.keyCode == Keyboard.SEARCH)
         {
            event.preventDefault();
         }
         if (this._host.optGamepad > 0 && event.keyCode == Keyboard.HOME)
         {
            event.preventDefault();
         }
         if (event.keyCode == 13 || event.keyCode == 27)
         {
            event.preventDefault();
         }
      }

      public function SetKeyStatus(k:*, num:*):void
      {
         var count:int = 0;
         if (this._host.screen != 60 || this._host.screenPage != 21 || this._host.foc != 1)
         {
            if (k == 38)
            {
               this._host.cUp = num;
            }
            if (k == 40)
            {
               this._host.cDown = num;
            }
            if (k == 37)
            {
               this._host.cLeft = num;
            }
            if (k == 39)
            {
               this._host.cRight = num;
            }
            if (k == 32)
            {
               this._host.keySpace = num;
            }
            if (k == 13)
            {
               this._host.keyEnter = num;
            }
            for (count = 0; count <= 9; count++)
            {
               if (k - 48 == count)
               {
                  this._host.keyNum[count] = num;
               }
            }
            if (k == 65)
            {
               this._host.keyA = num;
            }
            if (k == 83)
            {
               this._host.keyS = num;
            }
            if (k == 68)
            {
               this._host.keyD = num;
            }
            if (k == 70)
            {
               this._host.keyF = num;
            }
            if (k == 76)
            {
               this._host.keyL = num;
            }
            if (k == 90)
            {
               this._host.keyZ = num;
            }
            if (k == 88)
            {
               this._host.keyX = num;
            }
            if (k == 67)
            {
               this._host.keyC = num;
            }
            if (k == 80)
            {
               this._host.keyP = num;
            }
            if (k == 66)
            {
               this._host.keyB = num;
            }
            if (k == 73)
            {
               this._host.keyI = num;
            }
            if (k == 84)
            {
               this._host.keyT = num;
            }
            if (k == 89)
            {
               this._host.keyY = num;
            }
            if (k == 188)
            {
               this._host.keyAngleLeft = num;
            }
            if (k == 190)
            {
               this._host.keyAngleRight = num;
            }
            if (k == 189)
            {
               this._host.keyMinus = num;
            }
            if (k == 187)
            {
               this._host.keyPlus = num;
            }
            if (k == 8 || k == 46)
            {
               this._host.keyDelete = num;
            }
            if (k == 16)
            {
               this._host.keyShift = num;
            }
            if (k == 17)
            {
               this._host.keyCtrl = num;
            }
            if (k == 9)
            {
               this._host.keyTab = num;
            }
            if (k == 87)
            {
               this._host.keyW = num;
            }
            if (k == 81)
            {
               this._host.keyQ = num;
            }
            if (k == 69)
            {
               this._host.keyE = num;
            }
            if (k == 82)
            {
               this._host.keyR = num;
            }
         }
         if (k == 27)
         {
            if (this._host.stage.displayState != StageDisplayState.FULL_SCREEN)
            {
               this._host.cExit = num;
            }
         }
         if (this._host.optGamepad <= 0 || this._host.padType[1] == 4)
         {
            if (k == Keyboard.BACK)
            {
               this._host.cExit = num;
            }
         }
         if (this._host.screen == 50 && num > 0 && this._host.padType[1] != 4)
         {
            if (k == Keyboard.MENU)
            {
               this._host.cPause = num;
            }
         }
      }

      public function GetInput(cyc:int):void
      {
         var protectRunUp:int = 0;
         if (this._host.gotim > 10 && this._host.keytim <= 0 && this._host.optGamepad > 0 && this._host.pGamepad[cyc] > 0 && this._host.cExit == 0)
         {
            if (this._host.gamMode != 1 || this._host.pChar[cyc] != this._host.gamChar || this._host.optMultiplayer > 0)
            {
               this._host.port = this._host.pGamepad[cyc];
               if (this._host.padLeftTrigger[this._host.port] == 1 || this._host.padRightTrigger[this._host.port] == 1)
               {
                  trace("Requesting new player for P" + cyc);
                  this.ControlNewPlayer(cyc, 0, 0);
                  this._host.keytim = 5;
               }
            }
         }
         this._host.pTA[cyc] = this._host.pA[cyc];
         if (this._host.TurnViable(cyc))
         {
            this._host.v = this._host.pFoc[cyc];
            if (this._host.v > 0 && this._host.pRun[cyc] >= 0 && this._host.pAnim[this._host.v] != 12 && this._host.pAnim[this._host.v] != 14)
            {
               if (this._host.pAnim[cyc] >= 109 && this._host.pAnim[cyc] <= 111)
               {
                  this._host.pTA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.LimbX(this._host.v, 3), this._host.LimbZ(this._host.v, 3));
               }
               else
               {
                  this._host.pTA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
               }
               this._host.pTurnSpeed[cyc] = 5;
            }
         }
         this._host.pOldAttack[cyc] = this._host.pAttack[cyc];
         this._host.pOldGrapple[cyc] = this._host.pGrapple[cyc];
         this._host.pOldRun[cyc] = this._host.pRun[cyc];
         this._host.pOldPickUp[cyc] = this._host.pPickUp[cyc];
         this._host.pAttack[cyc] = 0;
         this._host.pGrapple[cyc] = 0;
         this._host.pPin[cyc] = 0;
         if (this._host.pAnim[cyc] != 140 && this._host.pAnim[cyc] != 142 && this._host.pAnim[cyc] != 150 && this._host.pAnim[cyc] != 151)
         {
            if (this._host.pControl[cyc] == 0 && this._host.pAgenda[cyc] != 3 && this._host.pAgenda[cyc] != 4)
            {
               this._host.pPickUp[cyc] = 0;
            }
            if (this._host.pControl[cyc] > 0)
            {
               this._host.pPickUp[cyc] = 0;
            }
         }
         if (this._host.pPickUp[cyc] < 0)
         {
            this._host.pPickUp[cyc] = 0;
         }
         if (this._host.pRun[cyc] > 0)
         {
            this._host.pRun[cyc] = this._host.pRun[cyc] - 1;
         }
         if (this._host.pRun[cyc] < 0)
         {
            this._host.pRun[cyc] += 1;
         }
         if (this._host.pRun[cyc] == -1)
         {
            this._host.pRun[cyc] = 5;
         }
         if (this._host.pRunUp[cyc] > 4)
         {
            this._host.pRunUp[cyc] = 4;
         }
         protectRunUp = 0;
         if (this._host.pAnim[cyc] >= 1000 || this._host.pAnim[cyc] == 200)
         {
            protectRunUp = 1;
         }
         if (this._host.pGrappling[cyc] > 0 || this._host.pGrappler[cyc] > 0)
         {
            protectRunUp = 1;
         }
         if (this._host.pAnim[cyc] == 700 || this._host.pAnim[cyc] == 701 || this._host.pAnim[cyc] == 708)
         {
            protectRunUp = 1;
         }
         if (protectRunUp == 0 || this._host.pRunUp[cyc] > 1)
         {
            if (this._host.pRunUp[cyc] > 0)
            {
               this._host.pRunUp[cyc] = this._host.pRunUp[cyc] - 1;
            }
            if (this._host.pRunUp[cyc] < 0)
            {
               this._host.pRunUp[cyc] = 0;
            }
         }
         if (this._host.pControl[cyc] == 1 && this._host.optDevice >= 2 && this._host.optGamepad <= 0)
         {
            this.VirtualInput(cyc);
         }
         if (this._host.pControl[cyc] == 1)
         {
            this.GamepadInput(cyc, this._host.pGamepad[cyc]);
         }
         if (this._host.pControl[cyc] == 0)
         {
            this._host.AI(cyc);
         }
      }

      public function TranslateInput(cyc:int):void
      {
         this._host.char = this._host.pChar[cyc];
         if (this._host.matchState == 0 || this._host.matchPromo > 0)
         {
            this._host.pAttack[cyc] = 0;
            this._host.pGrapple[cyc] = 0;
         }
         if (this._host.matchState > 0 && this._host.pRole[cyc] != 3 && this._host.pChaosTim[cyc] <= 0)
         {
            if (this._host.pPlatform[cyc] == 0 || this._host.pPlatform[cyc] >= 11)
            {
               if (this._host.LegalMan(cyc) == 0 && this._host.pGround[cyc] == this._host.ringGround)
               {
                  this._host.pAttack[cyc] = 0;
                  this._host.pGrapple[cyc] = 0;
               }
            }
         }
         if (this._host.matchState > 0 && this._host.matchFists > 0)
         {
            if (this._host.LegalMan(cyc))
            {
               this._host.pGrapple[cyc] = 0;
            }
         }
         if (this._host.pRun[cyc] < 0 || this._host.pDizzy[cyc] > 0 || this._host.pBlind[cyc] > 0)
         {
            if (this._host.pGrappling[cyc] == 0)
            {
               this._host.pAttack[cyc] = 0;
               this._host.pGrapple[cyc] = 0;
               this._host.pPickUp[cyc] = 0;
               this._host.pPin[cyc] = 0;
            }
            this._host.pDashState[cyc] = 0;
         }
         if (this._host.pAttack[cyc] > 0)
         {
            this._host.pAttackMode[cyc] = 1;
         }
         if (this._host.pGrapple[cyc] > 0)
         {
            // Ground-Crawl Leg-Reach Lunge (Player & AI, ALL difficulties; ONLY when crawling 90..94, NOT kneeling 96/97)
            if (this._host.pGrappling[cyc] == 0 && this._host.pGrappler[cyc] == 0 && this._host.GetSmartAI().canStartGroundReach(cyc))
            {
               var reachFoc:int = this._host.pFoc[cyc];
               if (reachFoc > 0 && this._host.pAnim[reachFoc] < 50)
               {
                  this._host.pA[cyc] = this._host.LookAngle(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[reachFoc], this._host.pZ[reachFoc]);
                  this._host.pTA[cyc] = this._host.pA[cyc];
               }
               this._host.pTravelA[cyc] = this._host.pA[cyc];
               this._host.pTravel[cyc] = 0;
               this._host.ChangeAnim(cyc, 990);
               this._host.pGrapple[cyc] = 0;
               return;
            }
            this._host.pAttackMode[cyc] = 2;
         }
         if (this._host.pHeat[cyc] >= 1000 && this._host.pSpecial[cyc] <= 0)
         {
            if (this._host.TauntViable(cyc) > 0 && this._host.pAnim[cyc] != 1)
            {
               this._host.TriggerTaunt(cyc, this._host.tauntStandard[this._host.charTaunt[this._host.char][3]]);
               this._host.ChangeAnim(cyc, 1);
            }
         }
         if (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] >= 10 && this._host.pAnim[cyc] <= 15)
         {
            this._host.plat = this._host.pPlatform[cyc];
            if (this._host.plat >= 11 && this._host.plat <= 18)
            {
               this._host.ChangeAnim(cyc, 28);
            }
            if (this._host.plat >= 21 && this._host.plat <= 28)
            {
               this._host.ChangeAnim(cyc, 25);
            }
            if (this._host.plat > 100 && this._host.plat < 1000)
            {
               if (this._host.iType[this._host.plat - 100] == 2 && this._host.pY[cyc] < this._host.iY[this._host.plat - 100] + this._host.iHeight[this._host.iType[this._host.plat - 100]] - 5)
               {
                  this._host.ChangeAnim(cyc, 47);
               }
            }
         }
         if (this._host.pActive[cyc] == 1 && this._host.pZ[cyc] >= 300)
         {
            this._host.pTZ[cyc] = 0;
            if (this._host.pX[cyc] < -10 || this._host.pX[cyc] > 10 || this._host.pControl[cyc] > 0)
            {
               this._host.pTX[cyc] = 0;
            }
            if (this._host.pTX[cyc] < -10 || this._host.pTX[cyc] > 10)
            {
               this._host.pTX[cyc] = 0;
            }
         }
         if (this._host.pAnim[cyc] == 0 && this._host.pAnimTim[cyc] >= 0)
         {
            if (this._host.ReachedCord(this._host.pX[cyc], this._host.pZ[cyc], this._host.pTX[cyc], this._host.pTZ[cyc], this._host.pFollow[cyc]) == 0 || this._host.pRun[cyc] != 0 || this._host.AngleDistance(this._host.pA[cyc], this._host.pTA[cyc]) > 25 && this._host.pDizzy[cyc] <= 0 && this._host.pBlind[cyc] <= 0)
            {
               if (this._host.pSatisfied[cyc] <= 0 || this._host.pControl[cyc] > 0 || this._host.pRun[cyc] > 1)
               {
                  this._host.ChangeAnim(cyc, 10);
               }
            }
         }
         if (this._host.pAnim[cyc] == 0 && this._host.pAnimTim[cyc] >= 0 || this._host.pAnim[cyc] == 10 && this._host.pRun[cyc] >= 0 || this._host.pAnim[cyc] >= 96 && this._host.pAnim[cyc] <= 97 && this._host.pDT[cyc] <= 0)
         {
            if (this._host.pDashState[cyc] <= -1000 && this._host.pDashTim[cyc] > 0 && this._host.CanWrestlerRun(cyc))
            {
               this._host.angle = Math.abs(this._host.pDashState[cyc]) - 1000;
               this._host.pDashState[cyc] = 0;
               this._host.anim = 0;
               if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc]) <= 30)
               {
                  this._host.anim = 11;
                  this._host.pTravelA[cyc] = this._host.pA[cyc];
                  this._host.pTravel[cyc] = 6 * (this._host.pStat[cyc][4] / 100);
                  if (this._host.pStat[cyc][4] >= 75 || this._host.pAnim[cyc] >= 96 && this._host.pAnim[cyc] <= 97)
                  {
                     this._host.anim = 700 + this._host.Rnd(0, 1) * 8;
                     this._host.pTravel[cyc] = this._host.RndDec(2, 3);
                     this._host.pRunUp[cyc] = 2;
                  }
               }
               if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] + 90) <= 60)
               {
                  this._host.anim = 12;
                  this._host.pTravelA[cyc] = this._host.pA[cyc] + 90;
                  this._host.pTravel[cyc] = 6 * (this._host.pStat[cyc][4] / 100);
               }
               if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] - 90) <= 60)
               {
                  this._host.anim = 14;
                  this._host.pTravelA[cyc] = this._host.pA[cyc] - 90;
                  this._host.pTravel[cyc] = 6 * (this._host.pStat[cyc][4] / 100);
               }
               if (this._host.AngleDistance(this._host.angle, this._host.pA[cyc] + 180) <= 45)
               {
                  this._host.anim = 13;
                  this._host.pTravelA[cyc] = this._host.pA[cyc] + 180;
                  this._host.pTravel[cyc] = 6 * (this._host.pStat[cyc][4] / 100);
               }
               if (this._host.anim >= 11 && this._host.anim <= 14)
               {
                  if (this._host.pAnim[cyc] >= 96 && this._host.pAnim[cyc] <= 97)
                  {
                     this._host.anim = 0;
                  }
                  if (this._host.pRun[cyc] > 0)
                  {
                     this._host.anim = 0;
                  }
               }
               if (this._host.anim > 0)
               {
                  this._host.ChangeAnim(cyc, this._host.anim);
               }
            }
         }
         if (this._host.pPin[cyc] > 0 && this._host.matchState > 0 && this._host.matchPins > 0 && this._host.pPinning[cyc] == 0 && this._host.pPinner[cyc] == 0)
         {
            this._host.v = this._host.pFoc[cyc];
            if (this._host.pControl[cyc] > 0)
            {
               if (this._host.PinViable(cyc, this._host.v) == 0)
               {
                  this._host.v = this._host.NearestOpponent(cyc);
               }
            }
            if (this._host.PinViable(cyc, this._host.v))
            {
               this._host.pFoc[cyc] = this._host.v;
               this._host.pTaunt[cyc] = 0;
               this._host.ImpactChecks(cyc, this._host.v);
               this._host.pPinning[cyc] = this._host.v;
               this._host.pPinner[this._host.v] = cyc;
               this._host.pSell[cyc] = this._host.NearestPinSide(cyc, this._host.v);
               if ((this._host.pSell[cyc] == 2 || this._host.pSell[cyc] == 4) && this._host.Rnd(0, 1) == 0)
               {
                  this._host.pSell[cyc] += 10;
               }
               this._host.ChangeAnim(cyc, 100);
               this._host.GroundReaction(this._host.v, 0);
               this._host.pBreathe[cyc] = this._host.Rnd(10, 30);
               this._host.pBreathe[this._host.v] = this._host.Rnd(10, 30);
               this._host.RemoveSelling(cyc, 1);
               this._host.RemoveSelling(this._host.v, 1);
               this._host.pPinCount[this._host.v] = 0;
               this._host.pCountTim[cyc] = 0;
               trace("Pinning with DT of " + this._host.pDT[this._host.v] + " from health of " + this._host.pHealth[this._host.v]);
            }
         }
         if (this._host.pPin[cyc] > 0 && this._host.pRole[cyc] == 3)
         {
            if (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10 || this._host.pAnim[cyc] == 25 || this._host.pAnim[cyc] == 28 || this._host.pAnim[cyc] >= 93 && this._host.pAnim[cyc] <= 97)
            {
               this._host.v = this._host.pFoc[cyc];
               if (this._host.pControl[cyc] > 0)
               {
                  if (this._host.RefViable(this._host.v) == 0)
                  {
                     this._host.v = this._host.NearestOpponent(cyc);
                  }
               }
               this._host.viable = this._host.RefViable(this._host.v);
               if (this._host.pChecked[this._host.v] > 0)
               {
                  this._host.viable = 0;
               }
               if (this._host.viable >= 1 && this._host.viable <= 4 || this._host.viable >= 11 && this._host.viable <= 14)
               {
                  if (this._host.viable != 3 && this._host.viable != 13 || this._host.matchKOs < 2)
                  {
                     if (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10 || this._host.pAnim[cyc] >= 93 && this._host.pAnim[cyc] <= 97)
                     {
                        if (this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]) < 35 && Math.abs(this._host.pGround[cyc] - this._host.pGround[this._host.v]) < 5)
                        {
                           if ((this._host.viable == 2 || this._host.viable == 12) && this._host.AttackViable(this._host.v) <= 2)
                           {
                              this._host.pAnimTim[cyc] = 0;
                              if (this._host.pAnim[cyc] >= 91 && this._host.pAnim[cyc] <= 94 || this._host.pAnim[cyc] == 95 && this._host.pAnimTim[cyc] < 4)
                              {
                                 this._host.pAnimTim[cyc] = -7;
                              }
                              this._host.pAnim[cyc] = 109;
                           }
                           else
                           {
                              this._host.pAnimTim[cyc] = -7;
                              if (this._host.pAnim[cyc] >= 91 && this._host.pAnim[cyc] <= 95)
                              {
                                 this._host.pAnimTim[cyc] = 0;
                              }
                              if (this._host.pAnim[cyc] >= 96 && this._host.pAnim[cyc] <= 97)
                              {
                                 this._host.pAnimTim[cyc] = -3;
                              }
                              this._host.pAnim[cyc] = 110;
                           }
                           this._host.pBreathe[cyc] = this._host.Rnd(10, 30);
                           this._host.pCountTim[cyc] = 0;
                           this._host.pRefAward[cyc] = 0;
                           this._host.pRefVictim[cyc] = this._host.v;
                           this._host.pChecked[this._host.v] = cyc;
                           if (this._host.pPinner[this._host.v] > 0)
                           {
                              this._host.pRefAward[cyc] = this._host.pPinner[this._host.v];
                              this._host.pPinCount[this._host.v] = 0;
                           }
                           if (this._host.pGrappler[this._host.v] > 0)
                           {
                              this._host.pRefAward[cyc] = this._host.pGrappler[this._host.v];
                           }
                           this._host.pFoc[cyc] = this._host.v;
                           this._host.pPin[cyc] = 0;
                           this._host.pTaunt[cyc] = 0;
                           this._host.RemoveSelling(cyc, 0);
                        }
                     }
                  }
               }
               if (this._host.viable == 5 || this._host.viable == 3 && this._host.matchKOs == 2)
               {
                  if (this._host.matchCounter == 0 || this._host.matchCounter == cyc)
                  {
                     if (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10 || this._host.pAnim[cyc] == 25 || this._host.pAnim[cyc] == 28 || this._host.pAnim[cyc] == 96 || this._host.pAnim[cyc] == 97)
                     {
                        this._host.ChangeAnim(cyc, 112);
                        this._host.pRefAward[cyc] = 0;
                        this._host.pRefVictim[cyc] = this._host.v;
                        for (this._host.count = 1; this._host.count <= this._host.no_plays; ++this._host.count)
                        {
                           this._host.viable = this._host.RefViable(this._host.count);
                           if (this._host.viable == 5 && this._host.count != this._host.v)
                           {
                              this._host.pAnim[cyc] = 113;
                           }
                           if (this._host.viable == 3 && this._host.matchKOs == 2 && this._host.count != this._host.v)
                           {
                              this._host.pAnim[cyc] = 113;
                           }
                        }
                        this._host.matchCounter = cyc;
                        this._host.pFoc[cyc] = this._host.v;
                        this._host.pPin[cyc] = 0;
                        this._host.pTaunt[cyc] = 0;
                     }
                  }
               }
            }
         }
         this._host.v = this._host.pFoc[cyc];
         if (this._host.charStat[this._host.char][4] >= 75 || this._host.pSpecial[cyc] > 0 || this._host.gamTutorial > 0)
         {
            if (this._host.pAttack[cyc] > 0 && this._host.pAnim[cyc] == 10 && this._host.pRunUp[cyc] > 2 && this._host.pPlatform[cyc] == 0 && this._host.pY[cyc] == this._host.ringGround)
            {
               if (this._host.v >= 0 && this._host.pGround[this._host.v] == this._host.arenaGround && this._host.arenaCage == 0 && this._host.matchCountOuts != 3)
               {
                  if (this._host.pAnim[this._host.v] != 22 && this._host.pAnim[this._host.v] != 23 && this._host.pAnim[this._host.v] != 37 && this._host.pAnim[this._host.v] != 38)
                  {
                     if (Boolean(this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -25)) && this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -55) == 0)
                     {
                        this._host.angle = this._host.LookAngle(this._host.RingCentre(this._host.pX[cyc]), 0, this._host.pX[cyc], this._host.pZ[cyc]);
                        if (this._host.AngleDistance(this._host.pA[cyc], this._host.angle) < 90)
                        {
                           this._host.ChangeAnim(cyc, 1300);
                        }
                     }
                  }
               }
            }
            if (this._host.no_ropes > 0 && (this._host.pAttack[cyc] > 0 || this._host.pGrapple[cyc] > 0))
            {
               if (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10 || this._host.pAnim[cyc] == 11 || this._host.pAnim[cyc] == 15 && this._host.pAnimTim[cyc] <= 2 || this._host.pAnim[cyc] == 38 && this._host.pAnimTim[cyc] <= 2 || this._host.pAnim[cyc] == 96 && this._host.pDT[cyc] <= 0 || this._host.pAnim[cyc] == 97)
               {
                  if (this._host.pAnimTim[cyc] >= 0 || this._host.pAnim[cyc] == 38)
                  {
                     if (this._host.v >= 0 && this._host.pPlatform[cyc] == 0 && this._host.pY[cyc] == this._host.ringGround)
                     {
                        this._host.pOldPlatform[cyc] = this._host.pPlatform[cyc];
                        if (this._host.pAnim[cyc] == 10 && this._host.pRunUp[cyc] > 0)
                        {
                           this._host.range = 8;
                        }
                        else
                        {
                           this._host.range = 4;
                        }
                        this._host.pPlatform[cyc] = this._host.InRopes(this._host.pX[cyc], this._host.pZ[cyc], this._host.range);
                        if (this._host.pPlatform[cyc] > 0)
                        {
                           if (this._host.AngleDistance(this._host.pA[cyc], this._host.ropeA[this._host.pPlatform[cyc]]) > 90)
                           {
                              this._host.pPlatform[cyc] = 0;
                              trace("Not facing ropes");
                           }
                           if (this._host.Facing(cyc, this._host.pX[this._host.v], this._host.pZ[this._host.v], 90) > 0 || this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]) < 30)
                           {
                              if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], 0) == this._host.InsideRing(this._host.pX[this._host.v], this._host.pZ[this._host.v], 0))
                              {
                                 this._host.pPlatform[cyc] = 0;
                                 trace("Victim not in place");
                              }
                           }
                        }
                        if (this._host.pGround[this._host.v] == this._host.arenaGround || this._host.pPlatform[this._host.v] >= 1 && this._host.pPlatform[this._host.v] <= 28)
                        {
                           if (this._host.matchCountOuts == 3 || this._host.arenaCage > 0)
                           {
                              this._host.pPlatform[cyc] = 0;
                           }
                        }
                        if (this._host.pPlatform[cyc] > 0)
                        {
                           this._host.ChangeAnim(cyc, 32);
                           this._host.pPlatformA[cyc] = this._host.ropeA[this._host.pPlatform[cyc]];
                           this._host.pPlatformY[cyc] = this._host.ringTopRope;
                        }
                     }
                  }
               }
            }
         }
         if (this._host.pAttack[cyc] > 0 || this._host.pGrapple[cyc] > 0)
         {
            this._host.anim = this._host.pAnim[cyc];
            this._host.ready = 0;
            if (this._host.pAnimTim[cyc] >= 0)
            {
               if (this._host.anim == 0 || this._host.anim == 10 || this._host.anim == 11)
               {
                  this._host.ready = 1;
               }
               if (this._host.anim == 15 && this._host.pAnimTim[cyc] >= 7)
               {
                  this._host.ready = 1;
               }
               if (this._host.anim == 25 || this._host.anim == 28 && this._host.pDT[cyc] <= 0 || this._host.anim == 41)
               {
                  this._host.ready = 1;
               }
               if (this._host.anim == 47 && this._host.pStep[cyc] >= 2 && this._host.pStep[cyc] <= 5)
               {
                  this._host.ready = 2;
               }
               if (this._host.anim >= 50 && this._host.anim <= 51 && this._host.pAnimTim[cyc] > 1 && this._host.Rnd(0, 8) == 0)
               {
                  this._host.ready = 1;
                  trace("Quick recovery to attack");
               }
               if (this._host.pDT[cyc] <= 0)
               {
                  if (this._host.anim == 96 || this._host.anim == 97)
                  {
                     this._host.ready = 1;
                  }
                  if (this._host.anim == 701 && this._host.pAnimTim[cyc] >= 6)
                  {
                     this._host.ready = 1;
                  }
               }
            }
            if (this._host.ready > 0)
            {
               this._host.viable = this._host.AttackViable(this._host.v);
               this._host.w = this._host.pHolding[cyc];
               if (this._host.weapWear[this._host.w] > 0)
               {
                  this._host.w = 0;
               }
               this._host.plat = this._host.pPlatform[cyc];
               this._host.distance = this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.v], this._host.pZ[this._host.v]);
               this._host.anim = 0;
               if (this._host.AimLevel(cyc, this._host.v) >= 3)
               {
                  this._host.anim = this._host.libCrush[2][this._host.Rnd(1, this._host.libCrush[2].length - 1)];
                  if (this._host.Rnd(0, 1) == 0 && this._host.charCrush[this._host.char][2] > 0)
                  {
                     this._host.anim = this._host.charCrush[this._host.char][2];
                  }
                  if (this._host.w > 0)
                  {
                     this._host.anim = 1290;
                  }
                  if (this._host.w > 0 && this._host.weapHold[this._host.weapType[this._host.w]] == 2)
                  {
                     this._host.anim = 1291;
                  }
                  if (this._host.pAttack[cyc] == 3)
                  {
                     if (this._host.charCrush[this._host.char][3] > 0)
                     {
                        this._host.anim = this._host.charCrush[this._host.char][3];
                     }
                     else
                     {
                        this._host.anim = this._host.libCrush[3][this._host.Rnd(1, this._host.libCrush[3].length - 1)];
                     }
                  }
                  if (this._host.pRunUp[cyc] > 0)
                  {
                     if (this._host.charCrush[this._host.char][4] > 0)
                     {
                        this._host.anim = this._host.charCrush[this._host.char][4];
                     }
                     else
                     {
                        this._host.anim = this._host.libCrush[4][this._host.Rnd(1, this._host.libCrush[4].length - 1)];
                     }
                  }
                  if (this._host.pGrapple[cyc] > 0)
                  {
                     this._host.anim = 400;
                  }
               }
               else
               {
                  if (this._host.pAttack[cyc] >= 1 && this._host.pAttack[cyc] <= 2)
                  {
                     this._host.anim = this._host.SelectAttack(cyc, this._host.v, this._host.pAttack[cyc]);
                  }
                  if (this._host.w > 0)
                  {
                     if (this._host.Rnd(0, 2) == 0)
                     {
                        this._host.anim = 1101;
                     }
                     if (this._host.weapHold[this._host.weapType[this._host.w]] == 1)
                     {
                        this._host.anim = this._host.RndOr(1090, 1190);
                     }
                     if (this._host.weapHold[this._host.weapType[this._host.w]] == 2)
                     {
                        this._host.anim = 1191;
                     }
                  }
                  if (this._host.pAnim[cyc] == 96)
                  {
                     this._host.anim = 1080;
                  }
                  if (this._host.v > 0)
                  {
                     if (this._host.Facing(cyc, this._host.pX[this._host.v], this._host.pZ[this._host.v], 90) < 0)
                     {
                        if (this._host.pAnim[cyc] == 96)
                        {
                           this._host.anim = 1081;
                        }
                        else
                        {
                           this._host.anim = 1104;
                        }
                     }
                  }
                  if (this._host.pAttack[cyc] == 3)
                  {
                     if (this._host.charAttack[this._host.char][3] > 0)
                     {
                        this._host.anim = this._host.charAttack[this._host.char][3];
                     }
                     else
                     {
                        this._host.anim = this._host.libAttack[3][this._host.Rnd(1, this._host.libAttack[3].length - 1)];
                     }
                  }
                  if (this._host.pRunUp[cyc] > 0)
                  {
                     if (this._host.charAttack[this._host.char][4] > 0)
                     {
                        this._host.anim = this._host.charAttack[this._host.char][4];
                     }
                     else
                     {
                        this._host.anim = this._host.libAttack[4][this._host.Rnd(1, this._host.libAttack[4].length - 1)];
                     }
                  }
                  if (this._host.pAttack[cyc] == 3 || this._host.pRunUp[cyc] > 0)
                  {
                     if (this._host.w > 0)
                     {
                        this._host.anim = 1101;
                        if (this._host.weapHold[this._host.weapType[this._host.w]] == 1)
                        {
                           this._host.anim = 1190;
                        }
                        if (this._host.weapHold[this._host.weapType[this._host.w]] == 2)
                        {
                           this._host.anim = 1191;
                        }
                     }
                  }
                  if (this._host.anim == 1117 && this._host.pSpecial[cyc] > 0)
                  {
                     this._host.anim = 1118;
                  }
                  if (this._host.pGrapple[cyc] > 0)
                  {
                     this._host.anim = 200;
                  }
               }
               if (this._host.plat >= 11 && this._host.plat <= 38 || this._host.plat >= 51 && this._host.plat <= 58)
               {
                  this._host.anim = 1300;
               }
               if (this._host.plat != this._host.pPlatform[this._host.v])
               {
                  if (this._host.plat >= 41 && this._host.plat <= 48)
                  {
                     this._host.anim = 1300;
                  }
                  if (this._host.plat > 100 && this._host.plat < 1000)
                  {
                     if (this._host.pAnim[cyc] != 47 || this._host.pPlatform[this._host.v] != this._host.pPlatform[cyc])
                     {
                        this._host.anim = 1300;
                     }
                  }
                  if (this._host.plat > 1000)
                  {
                     this._host.anim = 1300;
                  }
               }
               if (this._host.v > 0 && this._host.plat >= 1 && this._host.plat <= 8 && this._host.plat != this._host.pPlatform[this._host.v])
               {
                  if (this._host.pGround[this._host.v] == this._host.arenaGround && this._host.AngleDistance(this._host.pA[cyc], this._host.ropeA[this._host.plat]) < 90 && this._host.arenaCage == 0 && this._host.matchCountOuts != 3)
                  {
                     this._host.anim = 1300;
                  }
                  else if (this._host.no_ropes > 0 && (this._host.charStat[this._host.char][4] >= 75 || this._host.pSpecial[cyc] > 0 || this._host.gamTutorial > 0))
                  {
                     if (this._host.distance > 30 * this._host.pScale[cyc] || this._host.pGround[this._host.v] == this._host.arenaGround)
                     {
                        if (this._host.EntryBlock(cyc) == 0 || this._host.pGround[this._host.v] != this._host.ringGround)
                        {
                           this._host.pOldPlatform[cyc] = this._host.pPlatform[cyc];
                           this._host.anim = 32;
                           this._host.pPlatformA[cyc] = this._host.ropeA[this._host.plat] + 180;
                           this._host.pPlatformY[cyc] = this._host.ringTopRope;
                        }
                     }
                  }
               }
               if (this._host.pAnim[cyc] == 15)
               {
                  if (this._host.InsideRing(this._host.pX[cyc], this._host.pZ[cyc], -23) == 0)
                  {
                     this._host.anim = 0;
                  }
               }
               if (this._host.anim > 0)
               {
                  this._host.ChangeAnim(cyc, this._host.anim);
               }
            }
         }
         if (this._host.pPickUp[cyc] > 0 && this._host.pCarrying[cyc] == 0)
         {
            this._host.viable = 0;
            if (this._host.pAnimTim[cyc] >= 0)
            {
               if (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10)
               {
                  this._host.viable = 1;
               }
               if (this._host.pAnim[cyc] >= 96 && this._host.pAnim[cyc] <= 97 && this._host.pDT[cyc] <= 0)
               {
                  this._host.viable = 2;
               }
            }
            if (this._host.viable == 1)
            {
               if (this._host.pControl[cyc] > 0)
               {
                  this._host.pPickUp[cyc] = this._host.NearestItem(cyc);
               }
               this._host.v = this._host.pPickUp[cyc];
               if (this._host.pControl[cyc] == 0 && this._host.v < 100)
               {
                  if (this._host.pPlatform[cyc] > 10 || this._host.pGround[cyc] != this._host.iGround[this._host.v])
                  {
                     this._host.v = 0;
                  }
                  else
                  {
                     if (this._host.iBroken[this._host.v] > 0)
                     {
                        this._host.range = 10;
                     }
                     else
                     {
                        this._host.range = 5;
                     }
                     if (this._host.InsideItem(this._host.v, this._host.pX[cyc], this._host.pZ[cyc], this._host.range) == 0)
                     {
                        this._host.v = 0;
                     }
                  }
               }
               if (this._host.v > 0 && this._host.v < 100)
               {
                  this._host.ChangeAnim(cyc, 140);
                  this._host.pTravel[cyc] = 1;
               }
            }
            if (this._host.viable > 0 && this._host.pHolding[cyc] > 0)
            {
               var nearWep:int = (this._host.pControl[cyc] > 0) ? this._host.NearestWeapon(cyc) : 0;
               if (nearWep > 0 && this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.weapX[nearWep], this._host.weapZ[nearWep]) <= 36 && this._host.GetDualHand().canEquip(cyc, nearWep))
               {
                  // Auto-fill free Left Hand instead of dropping Right Hand!
                  this._host.pPickUp[cyc] = 100 + nearWep;
                  this._host.ChangeAnim(cyc, 150);
                  this._host.pTravel[cyc] = 1;
                  if (this._host.weapY[nearWep] > this._host.pY[cyc] + 15)
                  {
                     this._host.pAnim[cyc] = 151;
                  }
               }
               else if (this._host.pAnim[cyc] == 140)
               {
                  this._host.v = this._host.pPickUp[cyc];
                  if (this._host.iBroken[this._host.v] > 0)
                  {
                     this._host.range = 10;
                  }
                  else
                  {
                     this._host.range = 5;
                  }
                  if (this._host.InsideItem(this._host.v, this._host.pX[cyc], this._host.pZ[cyc], this._host.range) == 0)
                  {
                     this._host.pPickUp[cyc] = -1;
                     trace("Converting item pick-up to weapon drop because not close");
                  }
                  if (this._host.pControl[cyc] > 0 && this.DirPressed(cyc))
                  {
                     this._host.pPickUp[cyc] = -2;
                  }
               }
               else
               {
                  this._host.pPickUp[cyc] = -1;
                  trace("Queuing weapon drop because no item pick-up");
               }
            }
            if (this._host.viable > 0 && this._host.pHolding[cyc] == 0)
            {
               this._host.v = this._host.pPickUp[cyc] - 100;
               if (this._host.pControl[cyc] > 0)
               {
                  this._host.v = this._host.NearestWeapon(cyc);
                  if (this._host.v > 0 && this._host.pAnim[cyc] == 140)
                  {
                     if (this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.weapX[this._host.v], this._host.weapZ[this._host.v]) < this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.iX[this._host.pPickUp[cyc]], this._host.iZ[this._host.pPickUp[cyc]]))
                     {
                        this._host.pPickUp[cyc] = 100 + this._host.v;
                        trace("Converting to weapon pick-up because closer");
                     }
                     else
                     {
                        this._host.v = 0;
                     }
                  }
               }
               if (this._host.v > 0 && this._host.pControl[cyc] == 0)
               {
                  if (this._host.weapY[this._host.v] > this._host.pY[cyc] + 15)
                  {
                     this._host.range = 15 + this._host.weapSize[this._host.weapType[this._host.v]];
                  }
                  else
                  {
                     this._host.range = 10 + this._host.weapSize[this._host.weapType[this._host.v]];
                  }
                  if (this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.weapX[this._host.v], this._host.weapZ[this._host.v]) > this._host.range)
                  {
                     this._host.v = 0;
                  }
                  if (this._host.weapY[this._host.v] < this._host.pY[cyc] || this._host.weapY[this._host.v] > this._host.pY[cyc] + 40 * this._host.pScale[cyc])
                  {
                     this._host.v = 0;
                  }
               }
               if (this._host.v > 0 || this._host.pControl[cyc] > 0 && this._host.pHolding[cyc] == 0 && this._host.pAnim[cyc] != 140)
               {
                  this._host.pPickUp[cyc] = 100 + this._host.v;
                  this._host.ChangeAnim(cyc, 150);
                  this._host.pTravel[cyc] = 1;
                  if (this._host.weapY[this._host.v] > this._host.pY[cyc] + 15)
                  {
                     this._host.pAnim[cyc] = 151;
                  }
               }
            }
         }
         this._host.v = this._host.pHolding[cyc];
         if (this._host.pPickUp[cyc] < 0 && this._host.v > 0 && this._host.pCarrying[cyc] == 0)
         {
            this._host.viable = 0;
            if (this._host.pAnimTim[cyc] >= 0)
            {
               if (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10 || this._host.pAnim[cyc] == 140)
               {
                  this._host.viable = 1;
               }
               if (this._host.weapWear[this._host.v] == 0)
               {
                  if (this._host.pAnim[cyc] == 25)
                  {
                     this._host.viable = 1;
                  }
                  if (this._host.pAnim[cyc] >= 96 && this._host.pAnim[cyc] <= 97 && this._host.pDT[cyc] <= 0)
                  {
                     this._host.viable = 1;
                  }
               }
            }
            if (this._host.viable > 0)
            {
               if (this._host.weapWear[this._host.v] > 0)
               {
                  this._host.ChangeAnim(cyc, 155 + this._host.weapWear[this._host.v]);
               }
               else
               {
                  if (this._host.pControl[cyc] > 0 && this.DirPressed(cyc))
                  {
                     this._host.pPickUp[cyc] = -2;
                  }
                  if (this._host.pPickUp[cyc] == -2)
                  {
                     this._host.ChangeAnim(cyc, 153);
                  }
                  else
                  {
                     this._host.ChangeAnim(cyc, 152);
                  }
               }
            }
         }
         if (this._host.v > 0)
         {
            this._host.viable = this._host.DropViable(cyc);
            if (this._host.viable > 0)
            {
               this._host.DropWeapon(cyc, this._host.viable);
            }
         }
         this._host.v = this._host.pCarrying[cyc];
         if (this._host.v > 0 && this._host.pAnim[cyc] == 141 && this._host.pAnimTim[cyc] >= 0)
         {
            // Attack (A) while carrying furniture -> Charging Battering-Ram Attack (2x steel chair impact!)
            if (this._host.pAttack[cyc] > 0 && this._host.GetHeavyFurniture != null && this._host.GetHeavyFurniture().startRam(cyc))
            {
               this._host.pAttack[cyc] = 0;
            }
            // Off-hand Throw (E / Shift+A) or Sprinting Drop (X while moving) -> Ballistic Launch if strong enough!
            var wantLaunch:Boolean = (this._host.pControl[cyc] > 0 && (this._host.keyE > 0 || (this._host.keyShift > 0 && this._host.keyA > 0))) ||
               (this._host.pPickUp[cyc] < 0 && (this._host.pRun[cyc] > 0 || this.DirPressed(cyc)));
            if (wantLaunch && this._host.GetHeavyFurniture != null && this._host.GetHeavyFurniture().launchCarried(cyc))
            {
               this._host.pPickUp[cyc] = 0;
               this._host.v = 0;
            }
         }
         if (this._host.pPickUp[cyc] < 0 && this._host.v > 0 && this._host.pAnim[cyc] == 141 && this._host.pAnimTim[cyc] >= 0)
         {
            this._host.ChangeAnim(cyc, 144);
            if (this._host.iBroken[this._host.v] > 0)
            {
               this._host.ChangeAnim(cyc, 143);
               this._host.iAnim[this._host.v] = 20;
               this._host.iAnimTim[this._host.v] = 0;
               this._host.iBroken[this._host.v] = 0;
            }
            this._host.StackItem(this._host.v, 0);
            if (this._host.iStacked[this._host.v] > 0)
            {
               this._host.ChangeAnim(cyc, 142);
               this._host.pPickUp[cyc] = this._host.v;
            }
            if (this._host.iStacked[this._host.v] == 0)
            {
               this._host.iTravelA[this._host.v] = this._host.pA[cyc];
               this._host.iTravel[this._host.v] = 0.75;
               if (this._host.iAnim[this._host.v] == 20)
               {
                  this._host.iTravel[this._host.v] += 0.5;
               }
            }
            this._host.iCarrier[this._host.v] = 0;
            this._host.pCarrying[cyc] = 0;
         }
         if (this._host.v > 0 && this._host.pAnim[cyc] != 141 && this._host.pAnim[cyc] != 20 && this._host.pAnim[cyc] != 23)
         {
            this._host.iCarrier[this._host.v] = 0;
            this._host.pCarrying[cyc] = 0;
         }
         if (this._host.pReaction[cyc] != 0)
         {
            if (this._host.TauntViable(cyc) > 0)
            {
               this._host.TriggerTaunt(cyc, this._host.pReaction[cyc]);
               trace("P" + cyc + " used reaction #" + this._host.pReaction[cyc]);
               this._host.pReaction[cyc] = 0;
            }
         }
      }

      public function ControlNewPlayer(cyc:int, newbie:int, role:int):void
      {
         var v:int = 0;
         trace("Finding new character to control...");
         if (newbie == 0)
         {
            v = cyc + 1;
            if (v > this._host.no_plays)
            {
               v = 1;
            }
            while (newbie == 0 && v != cyc)
            {
               trace("Considering P" + v);
               if (this._host.pControl[v] == 0 && this._host.pActive[v] > 0 && this._host.pEliminated[v] == 0)
               {
                  if (this._host.pRole[newbie] == role || role == 0)
                  {
                     newbie = v;
                     trace("Happy with P" + v);
                  }
               }
               if (newbie == v && this._host.matchTeams == 2)
               {
                  if (this._host.pRole[cyc] == 1 && this._host.LegalMan(cyc) && this._host.pRole[v] == 1 && this._host.LegalMan(v) == 0)
                  {
                     newbie = 0;
                     trace("Rejecting P" + v + " because of tagging");
                  }
               }
               if (newbie == v && this._host.gamMode == 2)
               {
                  if (this._host.charFed[this._host.pChar[newbie]] != this._host.charFed[this._host.gamChar])
                  {
                     newbie = 0;
                     trace("Rejecting P" + v + " because fed=" + this._host.charFed[this._host.pChar[newbie]]);
                  }
               }
               v += 1;
               if (v > this._host.no_plays)
               {
                  v = 1;
               }
            }
         }
         if (newbie > 0)
         {
            this._host.sSwing.play();
            trace("Passing control from P" + cyc + " to P" + newbie);
            this._host.pControl[newbie] = this._host.pControl[cyc];
            this._host.pControl[cyc] = 0;
            this._host.pGamepad[newbie] = this._host.pGamepad[cyc];
            this._host.pGamepad[cyc] = 0;
            if (cyc == this._host.matchPlayer)
            {
               this._host.matchPlayer = newbie;
            }
            if (cyc == this._host.camDefaultFoc)
            {
               this._host.camDefaultFoc = newbie;
            }
            trace("P" + newbie + " gamepad=" + this._host.pGamepad[newbie]);
            this._host.matchControlTim = 50;
         }
      }

      public function DirPressed(cyc:int):Boolean
      {
         var returnValue:Boolean = false;
         returnValue = false;
         this._host.port = this._host.pGamepad[cyc];
         if (this._host.padLeft[this._host.port] > 0 || this._host.padRight[this._host.port] > 0 || this._host.padUp[this._host.port] > 0 || this._host.padDown[this._host.port] > 0)
         {
            returnValue = true;
         }
         return returnValue;
      }

      public function ActionPressed(cyc:int):Boolean
      {
         var returnValue:Boolean = false;
         returnValue = false;
         if (this._host.pGrapple[cyc] > 0 || this._host.pAttack[cyc] > 0 || this._host.pRun[cyc] > 0 || this._host.pPickUp[cyc] != 0)
         {
            returnValue = true;
         }
         if (this._host.pControl[cyc] == 1)
         {
            this._host.port = this._host.pGamepad[cyc];
            if (this._host.padTaunt[this._host.port] > 0)
            {
               if (this._host.pAnim[cyc] >= 90 && this._host.pAnim[cyc] <= 94)
               {
                  returnValue = true;
               }
            }
            if (this._host.pTaunt[cyc] > 0 && this._host.pTauntAnim[cyc] == -4)
            {
               returnValue = true;
            }
            if (this._host.padSwitch[this._host.port] != 0)
            {
               if (this._host.pAnim[cyc] >= 90 && this._host.pAnim[cyc] <= 96)
               {
                  returnValue = true;
               }
            }
         }
         return returnValue;
      }

      public function FindStruggle(cyc:int):int
      {
         var struggle:int = 0;
         struggle = 0;
         if (this._host.pControl[cyc] > 0)
         {
            this._host.port = this._host.pGamepad[cyc];
            if (this.DirPressed(cyc))
            {
               struggle = 1;
            }
            if (this._host.pGrapple[cyc] > 0 || this._host.pAttack[cyc] > 0 || this._host.pRun[cyc] > 0 || this._host.pPickUp[cyc] != 0)
            {
               struggle = 2;
            }
            if (this._host.pAttack[cyc] != this._host.pOldAttack[cyc] || this._host.pGrapple[cyc] != this._host.pOldGrapple[cyc])
            {
               struggle = 2;
            }
            if (this._host.pRun[cyc] != this._host.pOldRun[cyc] || this._host.pPickUp[cyc] != this._host.pOldPickUp[cyc])
            {
               struggle = 2;
            }
            if (this._host.padTaunt[this._host.port] != 0 || this._host.padSwitch[this._host.port] != 0)
            {
               struggle = 2;
            }
         }
         else
         {
            struggle = this._host.Rnd(1, 2);
         }
         return struggle;
      }

      public function NearestPoint(sX:Number, sY:Number, tX:Number, tY:Number, points:int):int
      {
         var returnValue:int = 0;
         var hi:int = 0;
         returnValue = 0;
         hi = 9999;
         this._host.distance = this._host.GetDistance(tX, tY, sX, sY - 100);
         if (this._host.distance < hi)
         {
            hi = this._host.distance;
            returnValue = 1;
         }
         this._host.distance = this._host.GetDistance(tX, tY, sX + 100, sY);
         if (this._host.distance < hi)
         {
            hi = this._host.distance;
            returnValue = 3;
         }
         this._host.distance = this._host.GetDistance(tX, tY, sX, sY + 100);
         if (this._host.distance < hi)
         {
            hi = this._host.distance;
            returnValue = 5;
         }
         this._host.distance = this._host.GetDistance(tX, tY, sX - 100, sY);
         if (this._host.distance < hi)
         {
            hi = this._host.distance;
            returnValue = 7;
         }
         if (points > 4)
         {
            this._host.distance = this._host.GetDistance(tX, tY, sX + 100, sY - 100);
            if (this._host.distance < hi)
            {
               hi = this._host.distance;
               returnValue = 2;
            }
            this._host.distance = this._host.GetDistance(tX, tY, sX + 100, sY + 100);
            if (this._host.distance < hi)
            {
               hi = this._host.distance;
               returnValue = 4;
            }
            this._host.distance = this._host.GetDistance(tX, tY, sX - 100, sY + 100);
            if (this._host.distance < hi)
            {
               hi = this._host.distance;
               returnValue = 6;
            }
            this._host.distance = this._host.GetDistance(tX, tY, sX - 100, sY - 100);
            if (this._host.distance < hi)
            {
               hi = this._host.distance;
               returnValue = 8;
            }
         }
         return returnValue;
      }

      public function RequestAngle(cyc:int):int
      {
         var orient:int = 0;
         var angle:int = 0;
         orient = this._host.LookAngle(this._host.camX, this._host.camZ, this._host.camFocX, this._host.camFocZ);
         if (this._host.camType == 5)
         {
            orient = this._host.camA;
         }
         angle = int(this._host.pA[cyc]);
         if (this._host.pControl[cyc] == 1)
         {
            this._host.port = this._host.pGamepad[cyc];
            if (this._host.padLeft[this._host.port] > 0)
            {
               angle = orient + 270;
            }
            if (this._host.padRight[this._host.port] > 0)
            {
               angle = orient + 90;
            }
            if (this._host.padUp[this._host.port] > 0)
            {
               angle = orient;
            }
            if (this._host.padDown[this._host.port] > 0)
            {
               angle = orient + 180;
            }
            if (this._host.padLeft[this._host.port] > 0 && this._host.padUp[this._host.port] > 0)
            {
               angle = orient + 315;
            }
            if (this._host.padLeft[this._host.port] > 0 && this._host.padDown[this._host.port] > 0)
            {
               angle = orient + 225;
            }
            if (this._host.padRight[this._host.port] > 0 && this._host.padUp[this._host.port] > 0)
            {
               angle = orient + 45;
            }
            if (this._host.padRight[this._host.port] > 0 && this._host.padDown[this._host.port] > 0)
            {
               angle = orient + 135;
            }
         }
         return this._host.CleanAngle(angle);
      }

      public function SwitchFocus(cyc:int, dir:int):void
      {
         this._host.newbie = this._host.pFoc[cyc];
         if (this._host.pSwitchTim[cyc] <= 0)
         {
            this._host.newbie = this._host.NearestOpponent(cyc);
            if (this._host.newbie > 0 && this._host.pFoc[cyc] > 0)
            {
               if (this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.pX[this._host.newbie], this._host.pZ[this._host.newbie]) > 100)
               {
                  this._host.newbie = 0;
               }
            }
         }
         if (this._host.newbie == this._host.pFoc[cyc])
         {
            do
            {
               this._host.newbie += dir;
               this._host.satisfied = 1;
               if (this._host.newbie < 0)
               {
                  this._host.newbie = this._host.no_plays;
               }
               if (this._host.newbie > this._host.no_plays)
               {
                  this._host.newbie = 0;
               }
               if (this._host.newbie > 0)
               {
                  if (this._host.newbie == cyc || this._host.pTeam[this._host.newbie] == this._host.pTeam[cyc] || this._host.pActive[this._host.newbie] <= 0)
                  {
                     this._host.satisfied = 0;
                  }
               }
            }
            while (this._host.satisfied == 0);

         }
         if (this._host.newbie != this._host.pFoc[cyc])
         {
            this._host.ProduceSound(this._host.sBrowse, 0, 0, 0.5);
            if (this._host.newbie > 0)
            {
               this._host.meterFoc[2] = this._host.newbie;
            }
         }
         this._host.pFoc[cyc] = this._host.newbie;
         this._host.pSwitchTim[cyc] = 20;
      }

      public function ControllerActivated(e:GameInputEvent):void
      {
         var cyc:int = 0;
         var device:GameInputDevice = null;
         var count:int = 0;
         var control:GameInputControl = null;
         GameInputControlName.initialize(e.device);
         for (cyc = 1; cyc <= GameInput.numDevices; cyc++)
         {
            device = GameInput.getDeviceAt(cyc - 1);
            device.enabled = true;
            this._host.padConnected[cyc] = 1;
            this._host.padType[cyc] = 0;
            if (this._host.optDevice != 5)
            {
               if (this._host.optDevice >= 2)
               {
                  if (this._host.FirstLetter(device.name).toLowerCase() == "n")
                  {
                     this._host.padType[cyc] = 4;
                  }
                  if (this._host.FirstLetter(device.name).toLowerCase() == "m" || device.name == "Moga Pro HID")
                  {
                     this._host.padType[cyc] = 3;
                  }
               }
               if (this._host.FirstLetter(device.name).toLowerCase() == "x" || device.name == "Xbox 360 Controller (XInput STANDARD GAMEPAD)")
               {
                  this._host.padType[cyc] = 1;
               }
               if (this._host.FirstLetter(device.name).toLowerCase() == "p" || device.name == "PLAYSTATION(R)3 Controller" || device.name == "MotioninJoy Virtual Game Controller")
               {
                  this._host.padType[cyc] = 2;
               }
            }
            this._host.testDevice = this._host.FirstLetter(device.name).toLowerCase() + " = " + device.name;
            trace("Device added at Port " + cyc + " out of " + GameInput.numDevices + " devices.");
            trace("Device ID: " + device.id + " Device Name: " + device.name);
            for (count = 0; count < device.numControls; count++)
            {
               control = device.getControlAt(count);
               if (cyc <= 1 || cyc > 4)
               {
                  control.addEventListener(Event.CHANGE, this._host.UpdateP1Gamepad);
               }
               if (cyc == 2)
               {
                  control.addEventListener(Event.CHANGE, this._host.UpdateP2Gamepad);
               }
               if (cyc == 3)
               {
                  control.addEventListener(Event.CHANGE, this._host.UpdateP3Gamepad);
               }
               if (cyc == 4)
               {
                  control.addEventListener(Event.CHANGE, this._host.UpdateP4Gamepad);
               }
            }
            this._host.optGamepad = 0;
            if (this._host.optDevice <= 1 || this._host.optDevice == 5 || this._host.padType[cyc] == 3 || this._host.padType[cyc] == 4)
            {
               this._host.optGamepad = 1;
               if (this._host.optControl == 1)
               {
                  this._host.optControl = 2;
               }
            }
         }
      }

      public function ControllerRemoved(event:GameInputEvent):void
      {
         trace("Device removed!");
         if (this._host.optDevice <= 1)
         {
            this._host.padConnected[1] = 0;
         }
      }

      public function UpdateP1Gamepad(event:Event):void
      {
         var control:GameInputControl = null;
         control = event.target as GameInputControl;
         this.MapGamepad(1, control.id, control.value);
      }

      public function UpdateP2Gamepad(event:Event):void
      {
         var control:GameInputControl = null;
         control = event.target as GameInputControl;
         this.MapGamepad(2, control.id, control.value);
      }

      public function UpdateP3Gamepad(event:Event):void
      {
         var control:GameInputControl = null;
         control = event.target as GameInputControl;
         this.MapGamepad(3, control.id, control.value);
      }

      public function UpdateP4Gamepad(event:Event):void
      {
         var control:GameInputControl = null;
         control = event.target as GameInputControl;
         this.MapGamepad(4, control.id, control.value);
      }

      public function MapGamepad(cyc:int, controlID:String, controlValue:Number):void
      {
         var n:int = 0;
         if (controlValue > 0 && controlValue < 0.3 || controlValue > -0.3 && controlValue < 0)
         {
            controlValue = 0;
         }
         if (controlValue != 0)
         {
            this._host.testInput = controlID + " (" + controlValue + ")";
         }
         trace("P" + cyc + " " + controlID + " = " + controlValue);
         n = int(this._host.padType[cyc]);
         if (controlID == this._host.padMap[n][13])
         {
            this._host.padLeftStickX[cyc] = controlValue;
            if (this._host.padLeftStickX[cyc] <= 0)
            {
               this._host.padLeft[cyc] = -this._host.padLeftStickX[cyc];
            }
            if (this._host.padLeftStickX[cyc] >= 0)
            {
               this._host.padRight[cyc] = this._host.padLeftStickX[cyc];
            }
         }
         if (controlID == this._host.padMap[n][14])
         {
            this._host.padLeftStickY[cyc] = controlValue;
            if (this._host.padType[cyc] == 1)
            {
               this._host.padLeftStickY[cyc] = -this._host.padLeftStickY[cyc];
            }
            if (this._host.padLeftStickY[cyc] <= 0)
            {
               this._host.padUp[cyc] = -this._host.padLeftStickY[cyc];
            }
            if (this._host.padLeftStickY[cyc] >= 0)
            {
               this._host.padDown[cyc] = this._host.padLeftStickY[cyc];
            }
         }
         if (controlID == this._host.padMap[n][14])
         {
            this._host.padLeftStickPress[cyc] = controlValue;
         }
         if (controlID == this._host.padMap[n][16])
         {
            this._host.padRightStickX[cyc] = controlValue;
         }
         if (controlID == this._host.padMap[n][17])
         {
            this._host.padRightStickY[cyc] = controlValue;
            if (this._host.padType[cyc] == 1)
            {
               this._host.padRightStickY[cyc] = -this._host.padRightStickY[cyc];
            }
         }
         if (controlID == this._host.padMap[n][18])
         {
            this._host.padRightStickPress[cyc] = controlValue;
         }
         if (this._host.padLeftStickY[cyc] == 0)
         {
            if (controlID == this._host.padMap[n][1] && this._host.padMap[n][1] == this._host.padMap[n][2])
            {
               if (controlValue < 0)
               {
                  this._host.padUp[cyc] = Math.abs(controlValue);
               }
               if (controlValue == 0)
               {
                  this._host.padUp[cyc] = 0;
                  this._host.padDown[cyc] = 0;
               }
               if (controlValue > 0)
               {
                  this._host.padDown[cyc] = controlValue;
               }
            }
            else
            {
               if (controlID == this._host.padMap[n][1])
               {
                  this._host.padUp[cyc] = controlValue;
               }
               if (controlID == this._host.padMap[n][2])
               {
                  this._host.padDown[cyc] = controlValue;
               }
            }
         }
         if (this._host.padLeftStickX[cyc] == 0)
         {
            if (controlID == this._host.padMap[n][3] && this._host.padMap[n][3] == this._host.padMap[n][4])
            {
               if (controlValue < 0)
               {
                  this._host.padLeft[cyc] = Math.abs(controlValue);
               }
               if (controlValue == 0)
               {
                  this._host.padLeft[cyc] = 0;
                  this._host.padRight[cyc] = 0;
               }
               if (controlValue > 0)
               {
                  this._host.padRight[cyc] = controlValue;
               }
            }
            else
            {
               if (controlID == this._host.padMap[n][3])
               {
                  this._host.padLeft[cyc] = controlValue;
               }
               if (controlID == this._host.padMap[n][4])
               {
                  this._host.padRight[cyc] = controlValue;
               }
            }
         }
         if (controlID == this._host.padMap[n][7])
         {
            this._host.padButtonA[cyc] = controlValue;
         }
         if (controlID == this._host.padMap[n][8])
         {
            this._host.padButtonS[cyc] = controlValue;
            if ((this._host.screen != 50 || this._host.matchPaused > 0) && (this._host.screen != 61 || this._host.screenPage == 1))
            {
               this._host.cAccess = controlValue;
            }
         }
         if (controlID == this._host.padMap[n][5])
         {
            this._host.padButtonZ[cyc] = controlValue;
         }
         if (controlID == this._host.padMap[n][6])
         {
            this._host.padButtonX[cyc] = controlValue;
            if ((this._host.screen != 50 || this._host.matchPaused > 0) && (this._host.screen != 61 || this._host.screenPage == 1))
            {
               this._host.cExit = controlValue;
            }
         }
         if (controlID == this._host.padMap[n][9])
         {
            this._host.padLeftShoulder[cyc] = controlValue;
            if (this._host.screen != 14 && this._host.screen != 50)
            {
               this._host.cExit = controlValue;
            }
         }
         if (controlID == this._host.padMap[n][10])
         {
            this._host.padRightShoulder[cyc] = controlValue;
            if (this._host.screen != 14 && this._host.screen != 50)
            {
               this._host.cAccess = controlValue;
            }
         }
         if (controlID == this._host.padMap[n][11])
         {
            this._host.padLeftTrigger[cyc] = controlValue;
            if (this._host.screen == 50)
            {
               if (this._host.matchEnter > 0 || this._host.matchPaused > 0 || this._host.matchPromo > 0 || this._host.matchState < 0)
               {
                  if (this._host.padLeftTrigger[cyc] >= 1)
                  {
                     this._host.cExit = 1;
                  }
                  else
                  {
                     this._host.cExit = 0;
                  }
               }
               if (this._host.cExit > 0 && controlValue == 0)
               {
                  this._host.cExit = 0;
               }
            }
            else if (this._host.padLeftTrigger[cyc] >= 1)
            {
               this._host.cExit = 1;
            }
            else
            {
               this._host.cExit = 0;
            }
         }
         if (controlID == this._host.padMap[n][12])
         {
            this._host.padRightTrigger[cyc] = controlValue;
            if (this._host.screen == 50)
            {
               if (this._host.matchEnter > 0 || this._host.matchPaused > 0 || this._host.matchPromo > 0 || this._host.matchState < 0)
               {
                  if (this._host.padRightTrigger[cyc] >= 1)
                  {
                     this._host.cExit = 1;
                  }
                  else
                  {
                     this._host.cExit = 0;
                  }
               }
               if (this._host.cExit > 0 && controlValue == 0)
               {
                  this._host.cExit = 0;
               }
            }
            else if (this._host.padRightTrigger[cyc] >= 1)
            {
               this._host.cAccess = 1;
            }
            else
            {
               this._host.cAccess = 0;
            }
         }
         if (controlID == this._host.padMap[n][19])
         {
            this._host.padSelect[cyc] = controlValue;
            if (this._host.screen == 50 && this._host.matchState > 0 && this._host.matchPromo == 0)
            {
               this._host.keyP = this._host.padSelect[cyc];
            }
            else
            {
               this._host.cExit = this._host.padSelect[cyc];
            }
         }
         if (controlID == this._host.padMap[n][20])
         {
            this._host.padStart[cyc] = controlValue;
            if (this._host.screen == 50)
            {
               this._host.keyP = this._host.padStart[cyc];
            }
            else
            {
               this._host.cAccess = this._host.padStart[cyc];
            }
         }
         if (controlID == this._host.padMap[n][21])
         {
            this._host.padHome[cyc] = controlValue;
            this._host.keyP = this._host.padHome[cyc];
         }
      }

      public function NavigateMenu():void
      {
         var oldBox:int = 0;
         var browsed:int = 0;
         oldBox = this._host.foc;
         browsed = 0;
         if (this._host.optDevice <= 1 && this._host.padConnected[1] == 0)
         {
            this.MapKeysToGamepad(1);
         }
         if (this._host.gotim > 10 && this._host.keytim <= 0)
         {
            if (this._host.screen == 10)
            {
               if (this._host.padUp[1] > 0.3)
               {
                  if (oldBox >= 4 && oldBox <= 9)
                  {
                     this._host.foc = oldBox - 3;
                  }
               }
               if (this._host.padDown[1] > 0.3)
               {
                  if (oldBox <= 6)
                  {
                     this._host.foc = oldBox + 3;
                  }
               }
               if (this._host.padLeft[1] > 0.3)
               {
                  this._host.foc = oldBox - 1;
               }
               if (this._host.padRight[1] > 0.3)
               {
                  this._host.foc = oldBox + 1;
               }
               if (this._host.foc < 1)
               {
                  this._host.foc = 1;
               }
               if (this._host.foc > this._host.no_feds)
               {
                  this._host.foc = this._host.no_feds;
               }
               browsed = 1;
            }
            if (this._host.screen == 11)
            {
               if (this._host.padUp[1] > 0.3)
               {
                  if (oldBox >= 4 && oldBox <= 18)
                  {
                     this._host.foc = oldBox - 3;
                  }
                  if (oldBox >= 19)
                  {
                     this._host.foc = oldBox - 1;
                  }
               }
               if (this._host.padDown[1] > 0.3)
               {
                  if (oldBox <= 15)
                  {
                     this._host.foc = oldBox + 3;
                  }
                  if (oldBox >= 16 && oldBox <= 18)
                  {
                     this._host.foc = 19;
                  }
                  if (oldBox >= 19)
                  {
                     this._host.foc = oldBox + 1;
                  }
               }
               if (this._host.padLeft[1] > 0.3)
               {
                  if (oldBox <= 18)
                  {
                     this._host.foc = oldBox - 1;
                  }
                  if (oldBox >= 19 && oldBox <= 24)
                  {
                     this._host.foc = (oldBox - 18) * 3;
                  }
                  if (oldBox >= 25)
                  {
                     this._host.foc = oldBox - 6;
                  }
               }
               if (this._host.padRight[1] > 0.3)
               {
                  if (oldBox <= 18)
                  {
                     this._host.foc = oldBox + 1;
                  }
                  if (oldBox == 3 || oldBox == 6 || oldBox == 9 || oldBox == 12 || oldBox == 15 || oldBox == 18)
                  {
                     this._host.foc = 18 + oldBox / 3;
                  }
                  if (oldBox >= 19)
                  {
                     this._host.foc = oldBox + 6;
                  }
               }
               if (this._host.foc < 1)
               {
                  this._host.foc = 1;
               }
               if (this._host.foc > this._host.no_boxes)
               {
                  this._host.foc = this._host.no_boxes;
               }
               browsed = 1;
            }
            if (this._host.screen == 13)
            {
               this._host.offsetX = 0;
               this._host.offsetY = 0;
               if (this._host.padUp[1] > 0.3)
               {
                  this._host.offsetY = -80;
               }
               if (this._host.padDown[1] > 0.3)
               {
                  this._host.offsetY = 80;
               }
               if (this._host.padLeft[1] > 0.3)
               {
                  this._host.offsetX = -150;
               }
               if (this._host.padRight[1] > 0.3)
               {
                  this._host.offsetX = 150;
               }
               if (this._host.offsetX != 0 || this._host.offsetY != 0)
               {
                  this._host.foc = this.FindNewOption(oldBox, this._host.offsetX, this._host.offsetY);
               }
               browsed = 1;
            }
            if (this._host.screen == 14 && this._host.screenPage == 2)
            {
               this._host.offsetX = 0;
               this._host.offsetY = 0;
               if (this._host.padUp[1] > 0.3)
               {
                  this._host.offsetY = -50;
               }
               if (this._host.padDown[1] > 0.3)
               {
                  this._host.offsetY = 50;
               }
               if (this._host.padLeft[1] > 0.3)
               {
                  this._host.offsetX = -150;
               }
               if (this._host.padRight[1] > 0.3)
               {
                  this._host.offsetX = 150;
               }
               if (this._host.offsetX != 0 || this._host.offsetY != 0)
               {
                  this._host.foc = this.FindNewOption(oldBox, this._host.offsetX, this._host.offsetY);
               }
               browsed = 1;
            }
            if (this._host.screen == 14 && this._host.screenPage != 2)
            {
               this._host.offsetX = 0;
               this._host.offsetY = 0;
               if (this._host.padUp[1] > 0.3)
               {
                  this._host.offsetY = -40;
               }
               if (this._host.padDown[1] > 0.3)
               {
                  this._host.offsetY = 40;
               }
               if (this._host.padLeft[1] > 0.3)
               {
                  this._host.offsetX = -150;
               }
               if (this._host.padRight[1] > 0.3)
               {
                  this._host.offsetX = 150;
               }
               if (this._host.offsetX != 0 || this._host.offsetY != 0)
               {
                  this._host.foc = this.FindNewOption(oldBox, this._host.offsetX, this._host.offsetY);
               }
               browsed = 1;
            }
            if (this._host.screen == 20)
            {
               if (this._host.padUp[1] > 0.3)
               {
                  if (oldBox == 1)
                  {
                     this._host.foc = 2;
                  }
               }
               if (this._host.padDown[1] > 0.3)
               {
                  if (oldBox > 1)
                  {
                     this._host.foc = 1;
                  }
               }
               if (this._host.padLeft[1] > 0.3)
               {
                  if (oldBox == 3)
                  {
                     this._host.foc = 2;
                  }
               }
               if (this._host.padRight[1] > 0.3)
               {
                  if (oldBox == 2)
                  {
                     this._host.foc = 3;
                  }
               }
               browsed = 1;
            }
            if (this._host.screen == 60 && this._host.screenPage == 141)
            {
               this._host.listX = 430;
               if (this._host.optTV > 0)
               {
                  this._host.listX -= 10;
               }
               if (this._host.padUp[1] > 0.3)
               {
                  this._host.foc = oldBox - 1;
                  if (oldBox > 1 && this._host.menuX[oldBox] > this._host.listX * this._host.resX)
                  {
                     this._host.foc = oldBox - 2;
                  }
                  if (oldBox > 1 && this._host.menuX[oldBox] < this._host.listX * this._host.resX && this._host.menuX[oldBox - 1] != this._host.listX * this._host.resX)
                  {
                     this._host.foc = oldBox - 2;
                  }
               }
               if (this._host.padDown[1] > 0.3)
               {
                  this._host.foc = oldBox + 1;
                  if (oldBox > 1 && this._host.menuX[oldBox] < this._host.listX * this._host.resX)
                  {
                     this._host.foc = oldBox + 2;
                  }
                  if (oldBox > 1 && this._host.menuX[oldBox] > this._host.listX * this._host.resX && this._host.menuX[oldBox + 1] != this._host.listX * this._host.resX)
                  {
                     this._host.foc = oldBox + 2;
                  }
               }
               if (this._host.padLeft[1] > 0.3)
               {
                  if (this._host.menuX[oldBox] > this._host.listX * this._host.resX)
                  {
                     this._host.foc = oldBox - 1;
                  }
               }
               if (this._host.padRight[1] > 0.3)
               {
                  if (this._host.menuX[oldBox] < this._host.listX * this._host.resX)
                  {
                     this._host.foc = oldBox + 1;
                  }
               }
               if (this._host.foc < 1)
               {
                  this._host.foc = this._host.no_boxes;
               }
               if (this._host.foc > this._host.no_boxes)
               {
                  this._host.foc = 1;
               }
               browsed = 1;
            }
            if (this._host.screen == 60 && this._host.screenPage >= 1 && this._host.screenPage < 100)
            {
               if (this._host.padUp[1] > 0.3)
               {
                  this._host.foc = oldBox - 1;
               }
               if (this._host.padDown[1] > 0.3)
               {
                  this._host.foc = oldBox + 1;
               }
               if (this._host.foc < 1)
               {
                  this._host.foc = this._host.no_boxes + 3;
               }
               if (this._host.foc > this._host.no_boxes + 3)
               {
                  this._host.foc = 1;
               }
               browsed = 1;
            }
            if (this._host.screen == 60 && this._host.screenPage == -1)
            {
               if (this._host.padUp[1] > 0.3)
               {
                  this._host.foc = oldBox - 1;
               }
               if (this._host.padDown[1] > 0.3)
               {
                  this._host.foc = oldBox + 1;
               }
               if (this._host.foc < 0)
               {
                  this._host.foc = this._host.no_options;
               }
               if (this._host.foc > this._host.no_options)
               {
                  this._host.foc = 0;
               }
               browsed = 1;
            }
            if (this._host.screen == 60 && browsed == 0)
            {
               if (this._host.padUp[1] > 0.3)
               {
                  this._host.foc = oldBox - 1;
               }
               if (this._host.padDown[1] > 0.3)
               {
                  this._host.foc = oldBox + 1;
               }
               if (this._host.foc < 1)
               {
                  this._host.foc = 1;
               }
               if (this._host.foc > this._host.no_boxes)
               {
                  this._host.foc = this._host.no_boxes;
               }
               browsed = 1;
            }
            if (this._host.screen == 71)
            {
               if (this._host.negStage == 3)
               {
                  if (this._host.padUp[1] > 0.3 && oldBox > 1)
                  {
                     this._host.foc = oldBox - 1;
                  }
                  if (this._host.padDown[1] > 0.3 && oldBox < 7)
                  {
                     this._host.foc = oldBox + 1;
                  }
               }
               browsed = 1;
            }
            if (browsed == 0)
            {
               if (this._host.padUp[1] > 0.3)
               {
                  this._host.foc = oldBox - 1;
                  if (oldBox > 1 && this._host.menuX[oldBox] > 300 * this._host.resX)
                  {
                     this._host.foc = oldBox - 2;
                  }
                  if (oldBox > 1 && this._host.menuX[oldBox] < 300 * this._host.resX && this._host.menuX[oldBox - 1] != 300 * this._host.resX)
                  {
                     this._host.foc = oldBox - 2;
                  }
               }
               if (this._host.padDown[1] > 0.3)
               {
                  this._host.foc = oldBox + 1;
                  if (oldBox > 1 && this._host.menuX[oldBox] < 300 * this._host.resX)
                  {
                     this._host.foc = oldBox + 2;
                  }
                  if (oldBox > 1 && this._host.menuX[oldBox] > 300 * this._host.resX && this._host.menuX[oldBox + 1] != 300 * this._host.resX)
                  {
                     this._host.foc = oldBox + 2;
                  }
               }
               if (this._host.padLeft[1] > 0.3)
               {
                  if (this._host.menuX[oldBox] > 300 * this._host.resX)
                  {
                     this._host.foc = oldBox - 1;
                  }
               }
               if (this._host.padRight[1] > 0.3)
               {
                  if (this._host.menuX[oldBox] < 300 * this._host.resX)
                  {
                     this._host.foc = oldBox + 1;
                  }
               }
               if (this._host.foc < 1)
               {
                  this._host.foc = 1;
               }
               if (this._host.foc > this._host.no_boxes)
               {
                  this._host.foc = this._host.no_boxes;
               }
            }
         }
         if (this._host.foc != oldBox)
         {
            this._host.sound = this._host.sClick;
            if (this._host.screen == 13)
            {
               this._host.sound = this._host.sTick;
            }
            if (this._host.screen == 14)
            {
               this._host.sound = this._host.sBrowse;
            }
            this._host.sound.play();
            this._host.keytim = 3;
         }
      }

      public function FindNewOption(cyc:int, searchX:Number, searchY:Number):int
      {
         var newFoc:int = 0;
         var v:int = 0;
         var closestX:Number = NaN;
         var closestY:Number = NaN;
         var distanceX:Number = NaN;
         var distanceY:Number = NaN;
         var optionX:Number = NaN;
         var optionY:Number = NaN;
         var boxType:int = 0;
         var max:int = 0;
         newFoc = cyc;
         v = 0;
         closestX = 9999;
         closestY = 9999;
         distanceX = 0;
         distanceY = 0;
         searchX *= this._host.resX;
         searchY *= this._host.resY;
         optionX = 0;
         optionY = 0;
         boxType = 0;
         max = this._host.no_boxes;
         if (this._host.screen == 13)
         {
            boxType = 1;
            max = this._host.no_boxes;
         }
         if (this._host.screen == 14 && this._host.screenPage == 2)
         {
            boxType = 2;
            max = this._host.no_names;
         }
         if (boxType == 0)
         {
            searchX += this._host.menuBox[cyc].x;
            searchY += this._host.menuBox[cyc].y;
         }
         if (boxType == 1)
         {
            searchX += this._host.cardBox[cyc].x;
            searchY += this._host.cardBox[cyc].y;
         }
         if (boxType == 2)
         {
            searchX += this._host.nameBox[cyc].x;
            searchY += this._host.nameBox[cyc].y;
         }
         if (this._host.screen == 14 && this._host.screenPage == 2 && this._host.no_refs > 0)
         {
            if (this._host.nameBox[cyc].y == this._host.nameBox[this._host.no_wrestlers].y && searchY > this._host.nameBox[cyc].y)
            {
               newFoc = this._host.no_wrestlers + 1;
            }
            if (this._host.nameBox[cyc].y == this._host.nameBox[this._host.no_wrestlers + 1].y && searchY < this._host.nameBox[cyc].y)
            {
               newFoc = this._host.no_wrestlers;
            }
         }
         if (this._host.screen == 14 && this._host.screenPage == 3 && this._host.no_boxes > 2)
         {
            if (cyc == 2 && searchY > this._host.menuBox[cyc].y)
            {
               newFoc = 3;
            }
            if (cyc >= 3 && cyc <= 4 && searchY < this._host.menuBox[cyc].y)
            {
               newFoc = 2;
            }
         }
         if (newFoc == cyc && searchX >= 0 && searchX <= this._host.screenWidth && searchY >= 0 && searchY <= this._host.screenHeight)
         {
            for (v = 1; v <= max; v++)
            {
               if (v != cyc)
               {
                  if (boxType == 0)
                  {
                     optionX = Number(this._host.menuBox[v].x);
                     optionY = Number(this._host.menuBox[v].y);
                  }
                  if (boxType == 1)
                  {
                     optionX = Number(this._host.cardBox[v].x);
                     optionY = Number(this._host.cardBox[v].y);
                  }
                  if (boxType == 2)
                  {
                     optionX = Number(this._host.nameBox[v].x);
                     optionY = Number(this._host.nameBox[v].y);
                  }
                  distanceY = Math.abs(searchY - optionY);
                  if (distanceY < closestY)
                  {
                     closestY = distanceY;
                  }
               }
            }
            for (v = 1; v <= max; v++)
            {
               if (v != cyc)
               {
                  if (boxType == 0)
                  {
                     optionX = Number(this._host.menuBox[v].x);
                     optionY = Number(this._host.menuBox[v].y);
                  }
                  if (boxType == 1)
                  {
                     optionX = Number(this._host.cardBox[v].x);
                     optionY = Number(this._host.cardBox[v].y);
                  }
                  if (boxType == 2)
                  {
                     optionX = Number(this._host.nameBox[v].x);
                     optionY = Number(this._host.nameBox[v].y);
                  }
                  distanceX = Math.abs(searchX - optionX);
                  distanceY = Math.abs(searchY - optionY);
                  if (distanceY == closestY && distanceX < closestX)
                  {
                     newFoc = v;
                     closestX = distanceX;
                  }
               }
            }
         }
         trace("Closest option to " + searchX + "x" + searchY + " is " + newFoc);
         return newFoc;
      }

      public function ButtonPressed(port:int):int
      {
         var button:int = 0;
         button = 0;
         if (this._host.padButtonA[port] > 0 || this._host.padButtonS[port] > 0 || this._host.padButtonZ[port] > 0)
         {
            button = 1;
         }
         if (this._host.padButtonX[port] > 0 && this._host.cExit == 0)
         {
            button = 1;
         }
         if (this._host.padStart[port] > 0)
         {
            button = 1;
         }
         return button;
      }

      public function ButtonBrowse(port:int, stick:int):int
      {
         var browse:int = 0;
         browse = 0;
         if (this._host.padButtonA[port] > 0 || this._host.padButtonS[port] > 0 && this._host.padConnected[1] == 0)
         {
            browse = -1;
         }
         if (this._host.padButtonZ[port] > 0 || this._host.padButtonX[port] > 0 && this._host.padConnected[1] == 0)
         {
            browse = 1;
         }
         if (stick > 0)
         {
            if (this._host.padRightStickX[port] < -0.25 || this._host.padRightStickY[port] < -0.25)
            {
               browse = -1;
            }
            if (this._host.padRightStickX[port] > 0.25 || this._host.padRightStickY[port] > 0.25)
            {
               browse = 1;
            }
         }
         if (this._host.padStart[port] > 0)
         {
            browse = 1;
         }
         return browse;
      }

      public function LoadControlDiagram(page:int):void
      {
         trace("Loading control diagram");
         this._host.gControlDiagram = new XboxDiagram();
         this._host.addChild(this._host.gControlDiagram);
         this._host.gControlDiagram.gotoAndStop(page);
         this._host.gControlDiagram.scaleX = this._host.resX;
         this._host.gControlDiagram.scaleY = this._host.resY;
         this._host.gControlDiagram.x = 0;
         this._host.gControlDiagram.y = 0;
         this._host.controlTim = 100;
      }

      public function LoadVirtualControls():void
      {
         trace("Loading virtual controls");
         this._host.buttonResX = this._host.resX;
         this._host.buttonResY = this._host.resY;
         if (this._host.buttonResY > this._host.buttonResX)
         {
            this._host.buttonResY = this._host.buttonResX;
         }
         if (this._host.buttonResX > this._host.buttonResY)
         {
            this._host.buttonResX = this._host.buttonResY;
         }
         if (this._host.optDevice >= 2 && this._host.optDevice <= 4)
         {
            if (this._host.optButtonSize == 0 && this._host.screenSize >= 5)
            {
               this._host.buttonResX *= 0.75;
               this._host.buttonResY *= 0.75;
            }
            if (this._host.screenSize >= 5 && this._host.screenDeviceWidth / this._host.screenDeviceHeight < 1.4)
            {
               this._host.buttonResY *= 0.9;
            }
         }
         for (this._host.cyc = 1; this._host.cyc <= 4; ++this._host.cyc)
         {
            this._host.gDirection[this._host.cyc] = new DPad();
            this._host.addChild(this._host.gDirection[this._host.cyc]);
            this._host.gDirection[this._host.cyc].scaleX = this._host.buttonResX;
            this._host.gDirection[this._host.cyc].scaleY = this._host.buttonResX;
            this._host.gDirection[this._host.cyc].x = 110 * this._host.buttonResX;
            this._host.gDirection[this._host.cyc].y = this._host.screenHeight - 105 * this._host.buttonResX;
            this._host.gDirection[this._host.cyc].gotoAndStop(1);
            this._host.gDirection[this._host.cyc].alpha = 0;
         }
         this._host.gDirection[2].rotation = 90;
         this._host.gDirection[3].rotation = 180;
         this._host.gDirection[4].rotation = 270;
         for (this._host.cyc = 1; this._host.cyc <= 6; ++this._host.cyc)
         {
            this._host.gButton[this._host.cyc] = new Buttons();
            this._host.addChild(this._host.gButton[this._host.cyc]);
            this._host.gButton[this._host.cyc].scaleX = this._host.buttonResX;
            this._host.gButton[this._host.cyc].scaleY = this._host.buttonResY;
            this._host.gButton[this._host.cyc].gotoAndStop(this._host.cyc);
            this._host.gButton[this._host.cyc].alpha = 0;
         }
         this._host.gButton[5].x = this._host.screenWidth - 55 * this._host.buttonResX;
         this._host.gButton[5].y = this._host.screenHeight - 53 * this._host.buttonResY;
         this._host.gButton[4].x = this._host.gButton[5].x - 75 * this._host.buttonResX;
         this._host.gButton[4].y = this._host.gButton[5].y;
         this._host.gButton[3].x = this._host.gButton[4].x - 75 * this._host.buttonResX;
         this._host.gButton[3].y = this._host.gButton[5].y;
         this._host.gButton[2].x = this._host.gButton[5].x - 37 * this._host.buttonResX;
         this._host.gButton[2].y = this._host.gButton[5].y - 75 * this._host.buttonResY;
         this._host.gButton[1].x = this._host.gButton[2].x - 75 * this._host.buttonResX;
         this._host.gButton[1].y = this._host.gButton[2].y;
         this._host.gButton[6].x = this._host.gButton[5].x + 29 * this._host.buttonResX;
         this._host.gButton[6].y = this._host.gButton[2].y;
      }

      public function VirtualInput(cyc:int):void
      {
         var padX:int = 0;
         var padY:int = 0;
         var touchX:int = 0;
         var touchY:int = 0;
         var buttonX:int = 0;
         var buttonY:int = 0;
         this._host.cLeft = 0;
         this._host.cRight = 0;
         this._host.cUp = 0;
         this._host.cDown = 0;
         this._host.keyA = 0;
         this._host.keyS = 0;
         this._host.keyZ = 0;
         this._host.keyX = 0;
         this._host.keySpace = 0;
         this._host.keyCtrl = 0;
         this._host.keyShift = 0;
         padX = int(this._host.gDirection[1].x);
         padY = int(this._host.gDirection[1].y);
         touchX = 0;
         touchY = 0;
         for (this._host.count = 1; this._host.count <= 4; ++this._host.count)
         {
            this._host.gDirection[this._host.count].alpha = 0.5;
         }
         if (this._host.cTouch[1] > 0)
         {
            touchX = int(this._host.cTouchX[1]);
            touchY = int(this._host.cTouchY[1]);
            this._host.rangeX = 30 * this._host.buttonResX;
            this._host.rangeY = 30 * this._host.buttonResY;
            if (touchX >= padX - this._host.rangeX && touchX <= padX + this._host.rangeX)
            {
               if (touchY >= padY - 100 * this._host.buttonResY && touchY <= padY - 15 * this._host.buttonResY)
               {
                  this._host.cUp = 1;
                  this._host.gDirection[1].alpha = 1;
               }
               if (touchY >= padY + 15 * this._host.buttonResY && touchY <= padY + 100 * this._host.buttonResY)
               {
                  this._host.cDown = 1;
                  this._host.gDirection[3].alpha = 1;
               }
            }
            if (touchY >= padY - this._host.rangeY && touchY <= padY + this._host.rangeY)
            {
               if (touchX >= padX + 15 * this._host.buttonResX && touchX <= padX + 100 * this._host.buttonResX)
               {
                  this._host.cRight = 1;
                  this._host.gDirection[2].alpha = 1;
               }
               if (touchX >= padX - 100 * this._host.buttonResX && touchX <= padX - 15 * this._host.buttonResX)
               {
                  this._host.cLeft = 1;
                  this._host.gDirection[4].alpha = 1;
               }
            }
            this._host.spacing = 45 * this._host.buttonResX;
            this._host.range = 32 * this._host.buttonResY;
            if (this._host.ReachedCord(touchX, touchY, padX + this._host.spacing, padY - this._host.spacing, this._host.range))
            {
               this._host.cUp = 1;
               this._host.gDirection[1].alpha = 1;
               this._host.cRight = 1;
               this._host.gDirection[2].alpha = 1;
            }
            if (this._host.ReachedCord(touchX, touchY, padX + this._host.spacing, padY + this._host.spacing, this._host.range))
            {
               this._host.cRight = 1;
               this._host.gDirection[2].alpha = 1;
               this._host.cDown = 1;
               this._host.gDirection[3].alpha = 1;
            }
            if (this._host.ReachedCord(touchX, touchY, padX - this._host.spacing, padY + this._host.spacing, this._host.range))
            {
               this._host.cLeft = 1;
               this._host.gDirection[4].alpha = 1;
               this._host.cDown = 1;
               this._host.gDirection[3].alpha = 1;
            }
            if (this._host.ReachedCord(touchX, touchY, padX - this._host.spacing, padY - this._host.spacing, this._host.range))
            {
               this._host.cUp = 1;
               this._host.gDirection[1].alpha = 1;
               this._host.cLeft = 1;
               this._host.gDirection[4].alpha = 1;
            }
         }
         for (this._host.t = 2; this._host.t <= 3; ++this._host.t)
         {
            touchX = int(this._host.cTouchX[this._host.t]);
            touchY = int(this._host.cTouchY[this._host.t]);
            for (this._host.count = 1; this._host.count <= 6; ++this._host.count)
            {
               if (this._host.t == 2)
               {
                  this._host.gButton[this._host.count].alpha = 0.5;
               }
               if (this._host.cTouch[this._host.t] > 0)
               {
                  buttonX = int(this._host.gButton[this._host.count].x);
                  buttonY = int(this._host.gButton[this._host.count].y);
                  if (this._host.count == 6)
                  {
                     this._host.range = 25 * this._host.buttonResX;
                  }
                  else
                  {
                     this._host.range = 40 * this._host.buttonResX;
                  }
                  if (this._host.ReachedCord(touchX, touchY, buttonX, buttonY, this._host.range))
                  {
                     this._host.gButton[this._host.count].alpha = 1;
                     if (this._host.count == 1)
                     {
                        this._host.keyA = 1;
                     }
                     if (this._host.count == 2)
                     {
                        this._host.keyS = 1;
                     }
                     if (this._host.count == 3)
                     {
                        this._host.keyZ = 1;
                     }
                     if (this._host.count == 4)
                     {
                        this._host.keyX = 1;
                     }
                     if (this._host.count == 5)
                     {
                        this._host.keySpace = 1;
                     }
                     if (this._host.count == 6)
                     {
                        this._host.keyCtrl = 1;
                     }
                  }
               }
            }
         }
         if (this._host.cTouch[2] > 0)
         {
            touchX = int(this._host.cTouchX[2]);
            touchY = int(this._host.cTouchY[2]);
            if (this._host.ReachedCord(touchX, touchY, (this._host.gButton[1].x + this._host.gButton[3].x) / 2, (this._host.gButton[1].y + this._host.gButton[3].y) / 2, 15 * this._host.buttonResX))
            {
               this._host.keyA = 1;
               this._host.gButton[1].alpha = 1;
               this._host.keyZ = 1;
               this._host.gButton[3].alpha = 1;
            }
         }
      }

      public function GamepadLogic():void
      {
         trace("optGamepad before logic = " + this._host.optGamepad);
         if (this._host.optControl >= 2)
         {
            if (this._host.optGamepad == 0)
            {
               this._host.optGamepad = 1;
            }
         }
         else if (this._host.optGamepad > 0)
         {
            this._host.optGamepad = 0;
         }
         if (this._host.padConnected[1] > 0 && this._host.optGamepad < 0)
         {
            this._host.optGamepad = 0;
         }
         if (this._host.padConnected[1] == 0)
         {
            this._host.optGamepad = -1;
         }
         if (this._host.optDevice == 5)
         {
            this._host.optGamepad = 1;
         }
         if (this._host.optGamepad <= 0 && this._host.optControl > 1)
         {
            this._host.optControl = 1;
         }
         if (this._host.optGamepad > 0)
         {
            this._host.optTextInput = 2;
         }
         else
         {
            this._host.optTextInput = 1;
         }
         trace("optGamepad after logic = " + this._host.optGamepad);
      }

      public function AssignControls():void
      {
         if (this._host.optControl > 0 && this._host.matchPlayer > 0)
         {
            this._host.pControl[this._host.matchPlayer] = 1;
            if (this._host.optGamepad > 0)
            {
               this._host.pGamepad[this._host.matchPlayer] = 1;
            }
            if (this._host.matchTeams == 2 && this._host.pRole[this._host.matchPlayer] == 1)
            {
               this._host.teamLegal[this._host.pTeam[this._host.matchPlayer]] = this._host.matchPlayer;
            }
            if (this._host.optGamepad > 0 && this._host.optControl >= 3)
            {
               this._host.optMultiplayer = this._host.optControl - 2;
            }
            else
            {
               this._host.optMultiplayer = 0;
            }
            if (this._host.optDevice <= 1)
            {
               if (this._host.optDevice >= 2 && this._host.padConnected[1] > 0)
               {
                  if (this._host.optMultiplayer == 0 || this._host.padConnected[2] > 0)
                  {
                     this._host.pGamepad[this._host.matchPlayer] = 1;
                  }
               }
               if (this._host.optMultiplayer > 0 && this._host.padConnected[1] > 0 && this._host.padConnected[2] == 0)
               {
                  this._host.pGamepad[this._host.matchPlayer] = 0;
                  this._host.v = this._host.IncludeHuman();
                  this._host.pControl[this._host.v] = 1;
                  this._host.pGamepad[this._host.v] = 1;
                  trace("Assigning keys to P" + this._host.matchPlayer + " and gamepad to P" + this._host.v);
               }
            }
            if (this._host.optMultiplayer > 0 && this._host.padConnected[1] > 0)
            {
               for (this._host.port = 2; this._host.port <= 4; ++this._host.port)
               {
                  this._host.v = this._host.IncludeHuman();
                  if (this._host.padConnected[this._host.port] > 0 && this._host.v > 0)
                  {
                     this._host.pControl[this._host.v] = 1;
                     this._host.pGamepad[this._host.v] = this._host.port;
                     trace("Including P" + this._host.v + " at port " + this._host.port);
                  }
               }
            }
         }
      }

      public function MapKeysToGamepad(port:int):void
      {
         this._host.padUp[port] = this._host.cUp;
         this._host.padDown[port] = this._host.cDown;
         this._host.padLeft[port] = this._host.cLeft;
         this._host.padRight[port] = this._host.cRight;
         this._host.padButtonA[port] = this._host.keyA;
         this._host.padButtonS[port] = this._host.keyS;
         this._host.padButtonZ[port] = this._host.keyZ;
         this._host.padButtonX[port] = this._host.keyX;
         if (this._host.screen == 50)
         {
            this._host.padRightStickX[port] = this._host.keySpace;
         }
         this._host.padStart[port] = this._host.keyEnter;
         this._host.padLeftShoulder[port] = this._host.keyShift;
         this._host.padRightShoulder[port] = this._host.keyCtrl;
      }

      public function GamepadInput(cyc:int, port:int):void
      {
         if (port == 0)
         {
            this.MapKeysToGamepad(port);
         }
         if (this._host.pRun[cyc] >= 0)
         {
            this._host.pTX[cyc] = this._host.pX[cyc];
            this._host.pTZ[cyc] = this._host.pZ[cyc];
         }
         this._host.pFollow[cyc] = 5;
         if (this._host.padButtonZ[port] > 0 && this._host.pRun[cyc] < 3)
         {
            this._host.pRun[cyc] = 3;
            if (this._host.pRunUp[cyc] == 0)
            {
               this._host.pAccel[cyc] = 0.5;
            }
         }
         if (this._host.pDashTim[cyc] > 0)
         {
            this._host.pDashTim[cyc] = this._host.pDashTim[cyc] - 1;
         }
         if (this._host.pRun[cyc] >= 0)
         {
            if (this.DirPressed(cyc))
            {
               this._host.angle = this.RequestAngle(cyc);
               this._host.pTX[cyc] = this._host.pX[cyc] + this._host.AdvanceX(this._host.angle, 20);
               this._host.pTZ[cyc] = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.angle, 20);
               if (this._host.pDashState[cyc] > -1000 && this._host.pDashState[cyc] < 0 && this._host.pDashTim[cyc] > 0)
               {
                  if (this._host.AngleDistance(this._host.angle, Math.abs(this._host.pDashState[cyc])) <= 45)
                  {
                     this._host.pDashState[cyc] = Math.abs(this._host.pDashState[cyc]) + 1000;
                     this._host.pDashTim[cyc] = 10;
                  }
               }
               if (this._host.pDashState[cyc] <= 0)
               {
                  this._host.pDashState[cyc] = this._host.angle;
                  this._host.pDashTim[cyc] = 10;
               }
            }
            else
            {
               this._host.v = this._host.pFoc[cyc];
               if (this._host.pRun[cyc] > 0 && (this._host.pAnim[cyc] == 0 || this._host.pAnim[cyc] == 10))
               {
                  if (this._host.v > 0)
                  {
                     this._host.pTX[cyc] = this._host.pX[this._host.v];
                     this._host.pTZ[cyc] = this._host.pZ[this._host.v];
                  }
                  else
                  {
                     this._host.pTX[cyc] = this._host.pX[cyc] + this._host.AdvanceX(this._host.pA[cyc], 20);
                     this._host.pTZ[cyc] = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.pA[cyc], 20);
                  }
               }
               if (this._host.pDashState[cyc] > 0 && this._host.pDashTim[cyc] > 0)
               {
                  this._host.pDashState[cyc] = -this._host.pDashState[cyc];
                  this._host.pDashTim[cyc] = 10;
               }
               if (this._host.pDashTim[cyc] <= 0)
               {
                  this._host.pDashState[cyc] = 0;
               }
            }
         }
         if (this._host.padButtonA[port] > 0)
         {
            if (this.DirPressed(cyc))
            {
               this._host.pAttack[cyc] = 1;
            }
            else
            {
               this._host.pAttack[cyc] = 2;
            }
            if (this._host.padButtonZ[port] > 0)
            {
               this._host.pAttack[cyc] = 3;
            }
         }
         if (this._host.padButtonS[port] > 0)
         {
            this._host.pGrapple[cyc] = 1;
         }
         if (this._host.padButtonX[port] > 0)
         {
            if (this._host.pPickUp[cyc] == 0)
            {
               this._host.pPickUp[cyc] = 1;
            }
            if (this._host.pCarrying[cyc] > 0)
            {
               this._host.pPickUp[cyc] = -1;
            }
         }
         this._host.padTaunt[port] = 0;
         if (this._host.padRightStickX[port] > 0.3 || this._host.padRightStickY[port] > 0.3 || this._host.padRightStickX[port] < -0.3 || this._host.padRightStickY[port] < -0.3)
         {
            this._host.padTaunt[port] = 1;
         }
         if (this._host.padTaunt[port] > 0)
         {
            this._host.TriggerTaunt(cyc, 0);
            this._host.pPin[cyc] = 1;
         }
         if (this._host.pSwitchTim[cyc] > 0)
         {
            this._host.pSwitchTim[cyc] = this._host.pSwitchTim[cyc] - 1;
         }
         this._host.padSwitch[port] = 0;
         if (this._host.padLeftShoulder[port] > 0)
         {
            this._host.padSwitch[port] = -1;
         }
         if (this._host.padRightShoulder[port] > 0)
         {
            this._host.padSwitch[port] = 1;
         }
         if (this._host.padSwitch[port] != 0 && this._host.pSwitchTim[cyc] <= 15 && Boolean(this._host.FocViable(cyc)))
         {
            // Suppress target-switch when using Shift as an optional off-hand chord (Shift + A/S/X)
            if (!(this._host.keyShift > 0 && (this._host.keyA > 0 || this._host.keyS > 0 || this._host.keyX > 0)))
            {
               this.SwitchFocus(cyc, this._host.padSwitch[port]);
            }
         }
         if (this._host.screen == 50 && this._host.pControl[cyc] > 0)
         {
            this.handleDualHandControls(cyc);
         }
      }

      private function handleDualHandControls(cyc:int):void
      {
         var dh:DualHandItemService = this._host.GetDualHand() as DualHandItemService;
         if (dh == null) return;

         var guardHeld:Boolean = (this._host.keyD > 0) || (this._host.keyShift > 0 && this._host.keyS > 0);
         dh.setLeftGuard(cyc, guardHeld);

         // Q or R: Cross-chest hand swap (Left <-> Right)
         if (this._host.keyQ > 0 || this._host.keyR > 0)
         {
            this._host.keyQ = 0;
            this._host.keyR = 0;
            if (dh.swapHands(cyc))
            {
               if (this._host.sSwing != null) this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.3);
               this._host.ReattachDualWeapons(cyc);
            }
         }

         // C (or Shift+X): Drop ONLY Left-Hand item cleanly
         if (this._host.keyC > 0 || (this._host.keyShift > 0 && this._host.keyX > 0))
         {
            this._host.keyC = 0;
            this._host.DropHandWeapon(cyc, DualHandItemService.HAND_LEFT, -1);
         }

         // E (or Shift+A): Off-Hand Strike / Whiff Cancel / Sprint-Release Throw / Mid-Air Catch
         if (this._host.keyE > 0 || (this._host.keyShift > 0 && this._host.keyA > 0))
         {
            this._host.keyE = 0;
            var isRun:Boolean = (this._host.pRunUp[cyc] > 0 || this._host.keyZ > 0 || this._host.pRun[cyc] >= 3);
            var act:String = dh.triggerOffHandAction(cyc, isRun);
            if (act == DualHandItemService.ACTION_SPRINT_THROW)
            {
               var thrownId:int = dh.getLeftItem(cyc);
               this._host.DropHandWeapon(cyc, DualHandItemService.HAND_LEFT, -1);
               if (thrownId > 0)
               {
                  // Launch along wrestler facing at sprint velocity without breaking stride!
                  this._host.weapX[thrownId] = this._host.pX[cyc] + this._host.AdvanceX(this._host.pA[cyc], 14 * this._host.pScale[cyc]);
                  this._host.weapZ[thrownId] = this._host.pZ[cyc] + this._host.AdvanceZ(this._host.pA[cyc], 14 * this._host.pScale[cyc]);
                  this._host.weapY[thrownId] = this._host.pY[cyc] + 22 * this._host.pScale[cyc];
                  this._host.weapTravelA[thrownId] = this._host.pA[cyc];
                  this._host.weapTravel[thrownId] = 2.8 + (this._host.pStat[cyc][2] / 75);
                  this._host.weapGravity[thrownId] = 1.6;
                  this._host.weapTurn[thrownId] = 12;
                  if (this._host.sSwing != null) this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.4);
               }
            }
            else if (act == DualHandItemService.ACTION_WHIFF_CANCEL)
            {
               // Cancel missed main-hand recovery immediately & visibly swing Left-Hand item!
               this._host.pAttack[cyc] = 0;
               this._host.ChangeAnim(cyc, 1001);
               this._host.pAnimTim[cyc] = 100;
               if (this._host.sSwing != null) this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.35);
            }
            else if (act == DualHandItemService.ACTION_LEFT_STRIKE)
            {
               // Trigger visible Left-Hand strike animation!
               this._host.ChangeAnim(cyc, 1001);
               this._host.pAnimTim[cyc] = 100;
               if (this._host.sSwing != null) this._host.ProduceSound(this._host.sSwing, this._host.pX[cyc], this._host.pZ[cyc], 0.3);
            }
            else if (act == DualHandItemService.ACTION_CATCH)
            {
               // Empty Left Hand: attempt mid-air catch of any flying weapon nearby!
               for (var w:int = 1; w <= int(this._host.no_weaps); w++)
               {
                  if (int(this._host.weapHolder[w]) == 0 && (Number(this._host.weapGravity[w]) != 0 || Number(this._host.weapTravel[w]) > 0.5))
                  {
                     if (this._host.GetDistance(this._host.pX[cyc], this._host.pZ[cyc], this._host.weapX[w], this._host.weapZ[w]) < 34)
                     {
                        this._host.AcquireWeaponToHand(cyc, w, true);
                        break;
                     }
                  }
               }
            }
         }
      }

      public function GetAnalog(port:int):Number
      {
         var analog:Number = NaN;
         analog = 1;
         if (port > 0)
         {
            if (Math.abs(this._host.padLeftStickX[port]) != 0 || Math.abs(this._host.padLeftStickY[port]) != 0)
            {
               if (Math.abs(this._host.padLeftStickX[port]) > Math.abs(this._host.padLeftStickY[port]))
               {
                  analog = Math.abs(this._host.padLeftStickX[port]);
               }
               else
               {
                  analog = Math.abs(this._host.padLeftStickY[port]);
               }
               trace("Detecting analog movement of " + analog);
            }
         }
         return analog;
      }

      public function LoadKeyPrompts():void
      {
         trace("Loading key prompts");
         if (this._host.pGamepad[this._host.matchPlayer] > 0)
         {
            this._host.no_keys = 11;
         }
         else
         {
            this._host.no_keys = 15;
         }
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_keys; ++this._host.cyc)
         {
            if (this._host.pGamepad[this._host.matchPlayer] > 0)
            {
               this._host.gKey[this._host.cyc] = new ButtonPrompts();
            }
            else
            {
               this._host.gKey[this._host.cyc] = new KeyPrompts();
            }
            this._host.addChild(this._host.gKey[this._host.cyc]);
            this._host.gKey[this._host.cyc].scaleX = this._host.resX;
            this._host.gKey[this._host.cyc].scaleY = this._host.resY;
            this._host.gKey[this._host.cyc].gotoAndStop(this._host.cyc);
            this._host.gKey[this._host.cyc].alpha = 0;
            if (this._host.pGamepad[this._host.matchPlayer] > 0)
            {
               if (this._host.cyc > 1 && this._host.cyc < 11)
               {
                  this._host.gKey[this._host.cyc].scaleX *= 0.9;
                  this._host.gKey[this._host.cyc].scaleY *= 0.9;
               }
               if (this._host.cyc == 9)
               {
                  this._host.gKey[this._host.cyc].gotoAndStop(10);
               }
               if (this._host.cyc == 10)
               {
                  this._host.gKey[this._host.cyc].gotoAndStop(12);
               }
               if (this._host.cyc == 11)
               {
                  this._host.gKey[this._host.cyc].gotoAndStop(14);
               }
            }
         }
         if (this._host.pGamepad[this._host.matchPlayer] > 0)
         {
            this._host.gKey[1].x = 70 * this._host.resX;
            this._host.gKey[1].y = 330 * this._host.resY;
            this._host.gKey[2].x = 170 * this._host.resX;
            this._host.gKey[2].y = 355 * this._host.resY;
            this._host.gKey[3].x = 555 * this._host.resX;
            this._host.gKey[3].y = 250 * this._host.resY;
            this._host.gKey[4].x = 430 * this._host.resX;
            this._host.gKey[4].y = 330 * this._host.resY;
            this._host.gKey[5].x = 485 * this._host.resX;
            this._host.gKey[5].y = 295 * this._host.resY;
            this._host.gKey[6].x = 485 * this._host.resX;
            this._host.gKey[6].y = 365 * this._host.resY;
            this._host.gKey[7].x = 540 * this._host.resX;
            this._host.gKey[7].y = 330 * this._host.resY;
            this._host.gKey[8].x = 65 * this._host.resX;
            this._host.gKey[8].y = 225 * this._host.resY;
            this._host.gKey[9].x = 65 * this._host.resX;
            this._host.gKey[9].y = 150 * this._host.resY;
            this._host.gKey[10].x = 300 * this._host.resX;
            this._host.gKey[10].y = 345 * this._host.resY;
            this._host.gKey[11].x = 555 * this._host.resX;
            this._host.gKey[11].y = 150 * this._host.resY;
         }
         else
         {
            this._host.gKey[1].x = 515 * this._host.resX;
            this._host.gKey[1].y = 320 * this._host.resY;
            this._host.gKey[2].x = 565 * this._host.resX;
            this._host.gKey[2].y = 345 * this._host.resY;
            this._host.gKey[3].x = 515 * this._host.resX;
            this._host.gKey[3].y = 370 * this._host.resY;
            this._host.gKey[4].x = 465 * this._host.resX;
            this._host.gKey[4].y = 345 * this._host.resY;
            this._host.gKey[5].x = 115 * this._host.resX;
            this._host.gKey[5].y = 320 * this._host.resY;
            this._host.gKey[6].x = 170 * this._host.resX;
            this._host.gKey[6].y = 320 * this._host.resY;
            this._host.gKey[7].x = 125 * this._host.resX;
            this._host.gKey[7].y = 370 * this._host.resY;
            this._host.gKey[8].x = 180 * this._host.resX;
            this._host.gKey[8].y = 370 * this._host.resY;
            this._host.gKey[9].x = 300 * this._host.resX;
            this._host.gKey[9].y = 345 * this._host.resY;
            this._host.gKey[10].x = 45 * this._host.resX;
            this._host.gKey[10].y = 320 * this._host.resY;
            this._host.gKey[11].x = 55 * this._host.resX;
            this._host.gKey[11].y = 370 * this._host.resY;
            this._host.gKey[12].x = 45 * this._host.resX;
            this._host.gKey[12].y = 200 * this._host.resY;
            this._host.gKey[13].x = 45 * this._host.resX;
            this._host.gKey[13].y = 100 * this._host.resY;
            this._host.gKey[14].x = 565 * this._host.resX;
            this._host.gKey[14].y = 200 * this._host.resY;
            this._host.gKey[15].x = 565 * this._host.resX;
            this._host.gKey[15].y = 100 * this._host.resY;
         }
      }

      public function DisplayKeyPrompts():void
      {
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_keys; ++this._host.cyc)
         {
            if (this._host.gKey[this._host.cyc].alpha < 0.5)
            {
               this._host.gKey[this._host.cyc].alpha += 0.01;
            }
            if (this._host.gKey[this._host.cyc].alpha >= 0.5)
            {
               this._host.gKey[this._host.cyc].alpha = 0.5;
               this._host.port = this._host.pGamepad[this._host.matchPlayer];
               if (this._host.port > 0)
               {
                  if (Math.abs(this._host.padLeftStickX[this._host.port]) + Math.abs(this._host.padLeftStickY[this._host.port]) > 0.3)
                  {
                     if (this._host.cyc == 2)
                     {
                        this._host.gKey[this._host.cyc].alpha = 1;
                        if (this._host.keyMessageTim <= 0 && this._host.keyMessage != "Double-tap to dash")
                        {
                           this._host.keyMessage = "Double-tap to dash";
                           this._host.keyMessageTim = 100;
                        }
                     }
                  }
                  else if (this._host.cyc == 1)
                  {
                     if (this._host.padUp[this._host.port] != 0 || this._host.padDown[this._host.port] != 0 || this._host.padLeft[this._host.port] != 0 || this._host.padRight[this._host.port] != 0)
                     {
                        this._host.gKey[this._host.cyc].alpha = 1;
                        if (this._host.keyMessageTim <= 0 && this._host.keyMessage != "Double-tap to dash")
                        {
                           this._host.keyMessage = "Double-tap to dash";
                           this._host.keyMessageTim = 100;
                        }
                     }
                  }
                  if (this._host.cyc == 3 && Math.abs(this._host.padRightStickX[this._host.port]) + Math.abs(this._host.padRightStickY[this._host.port]) > 0.3)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Taunt / Pin / Referee";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 4 && this._host.padButtonA[this._host.port] != 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Attack";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 5 && this._host.padButtonS[this._host.port] != 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Grapple";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 6 && this._host.padButtonZ[this._host.port] != 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Run";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 7 && this._host.padButtonX[this._host.port] != 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Pick Up";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.padButtonA[this._host.port] != 0 && this._host.padButtonZ[this._host.port] != 0)
                  {
                     this._host.keyMessage = "Big Attack";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 8 && this._host.padLeftShoulder[this._host.port] + this._host.padRightShoulder[this._host.port] != 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Switch target";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 9 && this._host.padLeftTrigger[this._host.port] + this._host.padRightTrigger[this._host.port] != 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Switch character";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 10 && this._host.padStart[this._host.port] + this._host.padSelect[this._host.port] != 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Pause";
                     this._host.keyMessageTim = 100;
                  }
               }
               else
               {
                  if (this._host.cyc == 1 && this._host.cUp > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                  }
                  if (this._host.cyc == 2 && this._host.cRight > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                  }
                  if (this._host.cyc == 3 && this._host.cDown > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                  }
                  if (this._host.cyc == 4 && this._host.cLeft > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                  }
                  if (this._host.cUp > 0 || this._host.cRight > 0 || this._host.cDown > 0 || this._host.cLeft > 0)
                  {
                     if (this._host.keyMessageTim <= 0 && this._host.keyMessage != "Double-tap to dash")
                     {
                        this._host.keyMessage = "Double-tap to dash";
                        this._host.keyMessageTim = 100;
                     }
                  }
                  if (this._host.cyc == 5 && this._host.keyA > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Attack (Low)";
                     this._host.keyMessageTim = 100;
                     if (this._host.cUp > 0 || this._host.cRight > 0 || this._host.cDown > 0 || this._host.cLeft > 0)
                     {
                        this._host.keyMessage = "Attack (High)";
                     }
                  }
                  if (this._host.cyc == 6 && this._host.keyS > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Grapple";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 7 && this._host.keyZ > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Charge";
                     this._host.keyMessageTim = 100;
                     if (this._host.cUp > 0 || this._host.cRight > 0 || this._host.cDown > 0 || this._host.cLeft > 0)
                     {
                        this._host.keyMessage = "Run";
                     }
                     if (this._host.keyA > 0)
                     {
                        this._host.keyMessage = "Big Attack";
                     }
                  }
                  if (this._host.cyc == 8 && this._host.keyX > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Pick Up / Drop";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 9 && this._host.keySpace > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Taunt / Pin / Referee";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 10 && this._host.keyShift > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Switch target";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 11 && this._host.keyCtrl > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Switch target";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 12 && this._host.keyTab > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Switch character";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 13 && this._host.cExit > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Quit / Skip";
                     this._host.keyMessageTim = 100;
                  }
                  if (this._host.cyc == 14 && this._host.keyP > 0)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.keyMessage = "Pause";
                     this._host.keyMessageTim = 100;
                  }
               }
               if (this._host.cyc == this._host.no_keys && this._host.cClick > 0)
               {
                  if (Math.abs(this._host.gKey[this._host.cyc].x - this._host.cMouseX) < 25 * this._host.resX && Math.abs(this._host.gKey[this._host.cyc].y - this._host.cMouseY) < 25 * this._host.resY)
                  {
                     this._host.gKey[this._host.cyc].alpha = 1;
                     this._host.ProduceSound(this._host.sClick, 0, 0, 1);
                     this._host.optKeyPrompts = 0;
                     this._host.keyMessageTim = 0;
                     for (this._host.count = 1; this._host.count <= this._host.no_keys; this._host.gKey[this._host.count].alpha = 0, ++this._host.count)
                     {
                     }
                  }
               }
            }
         }
         if (this._host.keyMessageTim > 0)
         {
            this._host.tY = 25;
            if (this._host.entDisplay > 0 && this._host.matchRated > 0)
            {
               this._host.tY += 35;
            }
            this._host.DisplayText(9, this._host.keyMessage, this._host.screenWidth / 2, this._host.tY * this._host.resY, 1, this._host.fontComic, 20, 1, 65433, 0, this._host.keyMessageTim);
            this._host.keyMessageTim -= 5;
         }
      }
   }
}
