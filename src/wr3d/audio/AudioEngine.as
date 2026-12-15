package wr3d.audio
{
   import flash.media.Sound;
   import flash.media.SoundMixer;

   /**
    * Concrete audio, crowd, atmosphere, and music subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving exact audio/crowd behavior.
    */
   public class AudioEngine implements IAudioMixer
   {
      private var _host:Object;
      private var _jukebox:MenuJukeboxService;

      public function AudioEngine(host:Object)
      {
         this._host = host;
         this._jukebox = new MenuJukeboxService();
      }

      public function StopSounds():void
      {
         if (this._jukebox != null && this._jukebox.isPlaying())
         {
            this._jukebox.stop();
         }
         if (this._host.chThemePlaying > 0 && this._host.chTheme != null)
         {
            this._host.chThemePause = this._host.chTheme.position;
         }
         SoundMixer.stopAll();
         if (this._host.chThemePlaying < 0)
         {
            this.StopDeviceSong();
         }
      }

      public function RestoreSounds():void
      {
         if (this._host.chThemePlaying > 0)
         {
            this.PlayTheme(this._host.chThemePlaying, 0, this._host.chThemeVol);
         }
         if (this._host.screen == 50 && this._host.arenaCrowd > 0)
         {
            this._host.chCrowd = this._host.sCrowdLoop.play(0, 99999);
            this._host.crowdTransform.volume = this._host.crowdVol * this._host.crowdSize;
            this._host.chCrowd.soundTransform = this._host.crowdTransform;
         }
         if (this._host.screen == 50 && this._host.arenaAtmos > 0)
         {
            this._host.chAtmos = this._host.sAtmos[this._host.arenaAtmos].play(0, 99999);
            this._host.atmosVol = 0;
            this._host.atmosTransform.volume = this._host.atmosVol;
            this._host.chAtmos.soundTransform = this._host.atmosTransform;
         }
      }

      public function ProduceSound(sound:Sound, soundX:Number, soundZ:Number, vol:Number):void
      {
         var distance:Number = 0;
         if (soundX != 0 || soundZ != 0)
         {
            distance = this._host.GetDistance(soundX, soundZ, this._host.scene.camera.x, this._host.scene.camera.z);
            distance -= 50;
            if (distance < 0)
            {
               distance = 0;
            }
            distance /= 200;
            if (distance > 0.9)
            {
               distance = 0.9;
            }
         }
         if (sound != null)
         {
            this._host.chTransform = sound.play();
            this._host.sTransform.volume = vol * (1 - distance);
            if (this._host.chTransform != null)
            {
               this._host.chTransform.soundTransform = this._host.sTransform;
            }
         }
      }

      public function PainSound(cyc:int, vol:Number):void
      {
         if (this._host.charGender[this._host.pChar[cyc]] == 1 || this._host.charAge[this._host.pChar[cyc]] <= 16)
         {
            this.ProduceSound(this._host.sFemPain[1 + Math.round(Math.random() * 4)], this._host.pX[cyc], this._host.pZ[cyc], vol);
         }
         else
         {
            this.ProduceSound(this._host.sPain[1 + Math.round(Math.random() * 4)], this._host.pX[cyc], this._host.pZ[cyc], vol);
         }
      }

      public function ChokeVoice(cyc:int, vol:Number):void
      {
         if (this._host.charGender[this._host.pChar[cyc]] == 1 || this._host.charAge[this._host.pChar[cyc]] <= 16)
         {
            this.ProduceSound(this._host.sFemChoke, this._host.pX[cyc], this._host.pZ[cyc], vol);
         }
         else
         {
            this.ProduceSound(this._host.sChoke, this._host.pX[cyc], this._host.pZ[cyc], vol);
         }
      }

      public function AgonyVoice(cyc:int, style:int, vol:Number):void
      {
         if (this._host.charGender[this._host.pChar[cyc]] == 1 || this._host.charAge[this._host.pChar[cyc]] <= 16)
         {
            this.ProduceSound(this._host.sFemAgony[style], this._host.pX[cyc], this._host.pZ[cyc], vol);
         }
         else
         {
            this.ProduceSound(this._host.sAgony[style], this._host.pX[cyc], this._host.pZ[cyc], vol);
         }
      }

      public function StepSound(cyc:int, vol:Number):void
      {
         var plat:int = int(this._host.pPlatform[cyc]);
         var stepper:int = 0;
         if (plat > 100 && plat < 1000)
         {
            if (this._host.iType[plat - 100] == 2)
            {
               this.ProduceSound(this._host.sCageStep[this._host.Rnd(1, 2)], this._host.pX[cyc], this._host.pZ[cyc], vol / 2);
            }
            else
            {
               this.ProduceSound(this._host.sItem, this._host.pX[cyc], this._host.pZ[cyc], vol);
            }
            this._host.RockItem(plat - 100, this._host.Rnd(-2, 2), this._host.Rnd(-2, 2));
         }
         else if (plat >= 31 && plat <= 58)
         {
            this.ProduceSound(this._host.sCageStep[this._host.Rnd(1, 2)], this._host.pX[cyc], this._host.pZ[cyc], vol / 2);
            this._host.ShakeCage(plat, 0, 1);
         }
         else
         {
            stepper = 3;
            if (this._host.pGround[cyc] == this._host.ringGround)
            {
               stepper = 1;
            }
            if (vol < 0.1)
            {
               vol = 0.1;
            }
            this.ProduceSound(this._host.sStep[stepper + Math.round(Math.random())], this._host.pX[cyc], this._host.pZ[cyc], vol);
         }
      }

      public function RopeSound(cyc:int, vol:Number):void
      {
         if (this._host.arenaRopes != 0)
         {
            this.ProduceSound(this._host.sRope, this._host.pX[cyc], this._host.pY[cyc], vol);
         }
      }

      public function LoadAtmos():void
      {
         if (this._host.gamMode > 0 && (this._host.matchGimmick != 4 || this._host.gamMode != 1))
         {
            if (this._host.gamAttendance > 0)
            {
               this._host.arenaCrowd = 10 + Math.round(this._host.gamAttendance / 110);
            }
            else
            {
               this._host.arenaCrowd = 0;
            }
            if (this._host.arenaCrowd > 100)
            {
               this._host.arenaCrowd = 100;
            }
         }
         this._host.crowdSize = this._host.arenaCrowd / 100;
         if (this._host.arenaShape == 2)
         {
            this._host.crowdSize /= 2;
         }
         if (this._host.arenaShape <= 0)
         {
            this._host.crowdSize /= 10;
         }
         this._host.crowdVol = 0.25;
         this._host.crowdTarget = this._host.crowdSize;
         if (this._host.arenaCrowd > 0)
         {
            if (this._host.chCrowd != null)
            {
               this._host.chCrowd.stop();
               this._host.chCrowd = null;
            }
            this._host.chCrowd = this._host.sCrowdLoop.play(0, 99999);
            this._host.crowdTransform.volume = this._host.crowdVol * this._host.crowdSize;
            this._host.chCrowd.soundTransform = this._host.crowdTransform;
         }
         this._host.arenaAtmos = 1;
         if (this._host.arenaShape != -1)
         {
            this._host.arenaAtmos = this._host.Rnd(1, 2);
         }
         if (this._host.arenaDecor == this._host.no_decors - 1)
         {
            this._host.arenaAtmos = 3;
         }
         if (this._host.arenaDecor == this._host.no_decors)
         {
            this._host.arenaAtmos = 4;
         }
         if (this._host.arenaAtmos >= 1 && this._host.arenaAtmos <= 2 && this._host.arenaShape > 0 && this._host.arenaCrowd > 0)
         {
            this._host.arenaAtmos = 0;
         }
         if (this._host.arenaAtmos > 0)
         {
            if (this._host.chAtmos != null)
            {
               this._host.chAtmos.stop();
               this._host.chAtmos = null;
            }
            this._host.chAtmos = this._host.sAtmos[this._host.arenaAtmos].play(0, 99999);
            this._host.atmosVol = 0;
            this._host.atmosTransform.volume = this._host.atmosVol;
            this._host.chAtmos.soundTransform = this._host.atmosTransform;
         }
      }

      public function ManageCrowd():void
      {
         var randy:int = int(Math.random() * 500);
         var halfCycle:int = 0;
         if (randy <= 1)
         {
            this._host.crowdTarget = this._host.RndDec(0.05, 1.1);
         }
         if (this._host.crowdTarget > 1)
         {
            this._host.crowdTarget = 1;
         }
         if (this._host.crowdVol < this._host.crowdTarget)
         {
            this._host.crowdVol += 0.0025;
         }
         if (this._host.crowdVol > this._host.crowdTarget)
         {
            this._host.crowdVol -= 0.0025;
         }
         this._host.crowdTransform.volume = this._host.crowdVol * this._host.crowdSize;
         this._host.chCrowd.soundTransform = this._host.crowdTransform;
         randy = int(Math.random() * 2000);
         if (randy == 1)
         {
            this._host.crowdMood = 1;
            this._host.crowdMoodTim = 100 + int(Math.random() * 100);
            trace("YES! mood!");
         }
         if (this._host.crowdMoodTim > 0)
         {
            --this._host.crowdMoodTim;
         }
         randy = int(Math.random() * 20000);
         if (randy >= 1 && randy <= 10)
         {
            this.Pop(0, 10 + randy, 0);
         }
         if (this._host.arenaShape > 0 && this._host.optCrowd > 0)
         {
            this._host.crowdTransition = 100 - 90 * this._host.crowdVol;
            this._host.crowdAnimTim += 1;
            this._host.crowdSpeed = this._host.crowdTransition / 10;
            if (this._host.crowdTransition <= 10)
            {
               this._host.crowdSpeed = 3;
            }
            if (this._host.crowdTransition <= 5)
            {
               this._host.crowdSpeed = 2;
            }
            halfCycle = Math.round(this._host.crowdTransition / this._host.crowdSpeed);
            if (this._host.crowdAnimTim <= halfCycle)
            {
               this._host.crowdFrame = 1;
            }
            else
            {
               this._host.crowdFrame = 3;
            }
            if (this._host.crowdAnimTim >= halfCycle * 2)
            {
               this._host.crowdAnimTim = 0;
            }
            if (this._host.crowdFrame != this._host.crowdOldFrame)
            {
               this._host.arena.gotoAndStop(this._host.crowdFrame, this._host.crowdTransition);
               this._host.crowdOldFrame = this._host.crowdFrame;
            }
         }
      }

      public function ManageAtmos():void
      {
         var randy:int = int(Math.random() * 500);
         if (randy <= 1)
         {
            this._host.atmosTarget = Math.random();
            if (this._host.arenaAtmos <= 2)
            {
               this._host.atmosTarget /= 2;
            }
         }
         if (this._host.atmosVol < this._host.atmosTarget)
         {
            this._host.atmosVol += 0.0025;
         }
         if (this._host.atmosVol > this._host.atmosTarget)
         {
            this._host.atmosVol -= 0.0025;
         }
         this._host.atmosTransform.volume = this._host.atmosVol;
         this._host.chAtmos.soundTransform = this._host.atmosTransform;
      }

      public function Pop(cyc:int, sound:int, minVol:Number):void
      {
         var vol:Number = NaN;
         if (this._host.arenaCrowd > 0 && this._host.screen != 60)
         {
            vol = minVol + Math.random() * (1 - minVol);
            if (cyc > 0)
            {
               vol = vol / 100 * this._host.pPop[cyc];
            }
            if (vol > this._host.crowdVol + 0.1)
            {
               vol = this._host.crowdVol + 0.1;
            }
            vol *= this._host.crowdSize;
            if (sound == -2)
            {
               sound = this._host.Rnd(1, 21);
            }
            if (sound == -1)
            {
               sound = this._host.Rnd(2, 9);
            }
            if (sound == 0)
            {
               sound = this._host.Rnd(2, 7);
            }
            if (cyc > 0 && this._host.charHeel[this._host.pChar[cyc]] != null)
            {
               if (sound == 2 || sound == 3)
               {
                  sound = 2 + this._host.charHeel[this._host.pChar[cyc]];
               }
               if (sound == 4 || sound == 5)
               {
                  sound = 4 + this._host.charHeel[this._host.pChar[cyc]];
               }
               if (sound == 6 || sound == 7)
               {
                  sound = 6 + this._host.charHeel[this._host.pChar[cyc]];
               }
            }
            if (this._host.crowdMoodTim > 0 && sound >= 2 && sound <= 9)
            {
               sound = this._host.crowdMood;
            }
            if (cyc > 0)
            {
               this.ProduceSound(this._host.sCrowd[sound], this._host.pX[cyc], this._host.pZ[cyc], vol);
            }
            else
            {
               this.ProduceSound(this._host.sCrowd[sound], 0, 0, vol);
            }
         }
      }

      public function PickDeviceSong():void
      {
         if (this._host.optDeviceMusic > 0)
         {
            SongPicker.instance.pickSong();
         }
      }

      public function PlayDeviceSong(songID:String, startTim:Number):void
      {
         if (this._host.chThemePlaying < 0)
         {
            this.StopDeviceSong();
         }
         if (this._host.chTheme != null)
         {
            this._host.chTheme.stop();
            this._host.chTheme = null;
         }
         if (this._host.optDeviceMusic > 0)
         {
            SongPicker.instance.playSong(songID, startTim);
            this._host.chThemePlaying = -1;
            this.ChangeMusicVol(1);
         }
      }

      public function StopDeviceSong():void
      {
         if (this._host.optDeviceMusic > 0)
         {
            SongPicker.instance.stopSong();
            if (this._host.chThemePlaying < 0)
            {
               this._host.chThemePlaying = 0;
            }
         }
      }

      public function PlayTheme(theme:int, startTim:int, vol:Number):void
      {
         trace("Playing theme #" + theme);
         if (this._host.chThemePlaying < 0)
         {
            this.StopDeviceSong();
         }
         // Menu background music (theme == 1): run seamless crossfading 2K26 Menu Jukebox!
         if (theme == 1 && this._jukebox != null && this._jukebox.isAvailable())
         {
            if (this._host.chTheme != null)
            {
               this._host.chTheme.stop();
               this._host.chTheme = null;
            }
            this._host.chThemePlaying = 1;
            this._host.chThemeVol = vol;
            this._jukebox.startOrContinue(vol);
            return;
         }
         if (this._jukebox != null && this._jukebox.isPlaying())
         {
            this._jukebox.stop();
         }
         if (this._host.chTheme != null)
         {
            this._host.chTheme.stop();
            this._host.chTheme = null;
         }
         if (theme > 0)
         {
            this._host.chTheme = this._host.sTheme[theme].play(startTim * 1000, 999);
         }
         this._host.chThemePlaying = theme;
         this.ChangeMusicVol(vol);
      }

      public function PlayCharTheme(char:int):void
      {
         if (this._host.optDeviceMusic > 0 && this._host.charDeviceTheme[char] != null && this._host.charDeviceTheme[char] != "")
         {
            this.PlayDeviceSong(this._host.charDeviceTheme[char], this._host.charThemeStart[char]);
         }
         else if (this._host.charTheme[char] > 0)
         {
            this.PlayTheme(this._host.charTheme[char], this._host.charThemeStart[char], 1);
         }
      }

      public function ChangeMusicVol(vol:Number):void
      {
         if (this._jukebox != null && this._jukebox.isPlaying())
         {
            this._jukebox.setVolume(vol);
         }
         if (this._host.chThemePlaying > 0)
         {
            this._host.sTransform.volume = vol;
            if (this._host.chTheme != null)
            {
               this._host.chTheme.soundTransform = this._host.sTransform;
            }
         }
         if (this._host.chThemePlaying < 0 && this._host.optDeviceMusic > 0)
         {
            SongPicker.instance.setVolume(vol);
         }
         this._host.chThemeVol = vol;
      }

      public function StopTheme():void
      {
         if (this._jukebox != null && this._jukebox.isPlaying())
         {
            this._jukebox.stop();
         }
         if (this._host.chThemePlaying < 0)
         {
            this.StopDeviceSong();
         }
         if (this._host.chThemePlaying > 0 && this._host.chTheme != null)
         {
            this._host.chTheme.stop();
            this._host.chTheme = null;
            this._host.chThemePlaying = 0;
         }
      }

      public function RatingReaction(rating:int, vol:Number):void
      {
         if (rating <= 2)
         {
            this.ProduceSound(this._host.sCrowd[3], 0, 0, vol);
            this.ProduceSound(this._host.sCrowd[8], 0, 0, vol / 2);
         }
         if (rating >= 3 && rating <= 4)
         {
            this.ProduceSound(this._host.sCrowd[5], 0, 0, vol);
         }
         if (rating >= 5 && rating <= 6)
         {
            this.ProduceSound(this._host.sCrowd[4], 0, 0, vol);
         }
         if (rating >= 7 && rating <= 8)
         {
            this.ProduceSound(this._host.sCrowd[2], 0, 0, vol);
         }
         if (rating >= 9)
         {
            this.ProduceSound(this._host.sCrowd[6], 0, 0, vol);
            this.ProduceSound(this._host.sCrowd[9], 0, 0, vol);
         }
      }
   }
}
