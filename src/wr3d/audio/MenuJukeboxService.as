package wr3d.audio
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.TimerEvent;
   import flash.filesystem.File;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.net.URLRequest;
   import flash.utils.Timer;

   /**
    * Seamless crossfading WWE 2K26 Menu Jukebox.
    * Always starts with NXT ("All Out Life") as the main theme, then shuffles
    * through the remaining tracks in an endless no-repeat loop with 3.5s crossfades.
    */
   public class MenuJukeboxService
   {
      private static const CROSSFADE_MS:Number = 3500;
      private static const TICK_MS:int = 50;

      private static const TRACK_FILES:Array = [
         "music_2k26/01_nxt_all_out_life.mp3",
         "music_2k26/02_raw_skillet_legendary.mp3",
         "music_2k26/03_smackdown_nobody_better.mp3",
         "music_2k26/04_smackdown_acdc_are_you_ready.mp3"
      ];

      private var _available:Boolean;
      private var _playing:Boolean;
      private var _hasStartedOnce:Boolean;
      private var _masterVol:Number;

      private var _currentIdx:int;
      private var _shuffleBag:Array;

      private var _currentSound:Sound;
      private var _currentChannel:SoundChannel;
      private var _nextSound:Sound;
      private var _nextChannel:SoundChannel;

      private var _crossfading:Boolean;
      private var _fadeProgress:Number;
      private var _fadeInInitial:Boolean;
      private var _timer:Timer;

      public function MenuJukeboxService()
      {
         this._playing = false;
         this._hasStartedOnce = false;
         this._masterVol = 0.75;
         this._currentIdx = -1;
         this._shuffleBag = [];
         this._crossfading = false;
         this._fadeProgress = 0;
         this._fadeInInitial = false;
         this._available = this.checkTracksAvailable();

         this._timer = new Timer(TICK_MS);
         this._timer.addEventListener(TimerEvent.TIMER, this.onTick);
      }

      private function checkTracksAvailable():Boolean
      {
         try
         {
            var f:File = File.applicationDirectory.resolvePath(TRACK_FILES[0]);
            return f != null && f.exists;
         }
         catch (e:Error)
         {
            return false;
         }
         return false;
      }

      public function isAvailable():Boolean
      {
         return this._available;
      }

      public function isPlaying():Boolean
      {
         return this._playing;
      }

      public function startOrContinue(vol:Number):Boolean
      {
         if (!this._available)
         {
            return false;
         }
         this._masterVol = this.clampVol(vol);
         if (this._playing)
         {
            this.applyVolumes();
            return true;
         }

         this._playing = true;
         var startIdx:int;
         if (!this._hasStartedOnce)
         {
            // Main background music ALWAYS starts with NXT (track 0)
            this._hasStartedOnce = true;
            startIdx = 0;
            this.refillShuffleBag(0, false);
         }
         else
         {
            startIdx = this.popNextTrack();
         }

         this.playTrackNow(startIdx, true);
         if (!this._timer.running)
         {
            this._timer.start();
         }
         return true;
      }

      public function setVolume(vol:Number):void
      {
         this._masterVol = this.clampVol(vol);
         if (this._playing)
         {
            this.applyVolumes();
         }
      }

      public function stop():void
      {
         this._playing = false;
         this._crossfading = false;
         this._fadeInInitial = false;
         if (this._timer.running)
         {
            this._timer.stop();
         }
         this.stopChannel(this._currentChannel);
         this.stopChannel(this._nextChannel);
         this._currentChannel = null;
         this._nextChannel = null;
         this._currentSound = null;
         this._nextSound = null;
      }

      private function clampVol(v:Number):Number
      {
         if (isNaN(v)) return 0.75;
         if (v < 0) return 0;
         if (v > 1) return 1;
         return v;
      }

      private function refillShuffleBag(excludeFirst:int, includeAll:Boolean):void
      {
         var pool:Array = [];
         for (var i:int = 0; i < TRACK_FILES.length; i++)
         {
            if (!includeAll && i == 0)
            {
               continue;
            }
            pool.push(i);
         }
         // Fisher-Yates shuffle
         for (var k:int = pool.length - 1; k > 0; k--)
         {
            var j:int = int(Math.floor(Math.random() * (k + 1)));
            var tmp:int = int(pool[k]);
            pool[k] = pool[j];
            pool[j] = tmp;
         }
         // Avoid repeating the track that just played back-to-back
         if (pool.length > 1 && int(pool[0]) == excludeFirst)
         {
            var swapTmp:int = int(pool[0]);
            pool[0] = pool[pool.length - 1];
            pool[pool.length - 1] = swapTmp;
         }
         this._shuffleBag = pool;
      }

      private function popNextTrack():int
      {
         if (this._shuffleBag.length == 0)
         {
            this.refillShuffleBag(this._currentIdx, true);
         }
         return int(this._shuffleBag.shift());
      }

      private function loadSoundForIndex(idx:int):Sound
      {
         var f:File = File.applicationDirectory.resolvePath(TRACK_FILES[idx]);
         if (f == null || !f.exists)
         {
            return null;
         }
         var s:Sound = new Sound();
         s.addEventListener(IOErrorEvent.IO_ERROR, this.onSoundError);
         s.load(new URLRequest(f.url));
         return s;
      }

      private function playTrackNow(idx:int, smoothFadeIn:Boolean):void
      {
         this.stopChannel(this._currentChannel);
         this._currentChannel = null;
         this._currentSound = this.loadSoundForIndex(idx);
         this._currentIdx = idx;
         if (this._currentSound == null)
         {
            return;
         }
         var initialVol:Number = smoothFadeIn ? 0.01 : this._masterVol;
         this._currentChannel = this._currentSound.play(0, 0, new SoundTransform(initialVol));
         if (this._currentChannel != null)
         {
            this._currentChannel.addEventListener(Event.SOUND_COMPLETE, this.onCurrentComplete);
         }
         this._crossfading = false;
         this._fadeInInitial = smoothFadeIn;
         this._fadeProgress = 0;
      }

      private function beginCrossfadeToNext():void
      {
         if (this._crossfading || !this._playing)
         {
            return;
         }
         var nextIdx:int = this.popNextTrack();
         var sNext:Sound = this.loadSoundForIndex(nextIdx);
         if (sNext == null)
         {
            return;
         }
         this.stopChannel(this._nextChannel);
         this._nextSound = sNext;
         this._nextChannel = this._nextSound.play(0, 0, new SoundTransform(0));
         if (this._nextChannel != null)
         {
            this._nextChannel.addEventListener(Event.SOUND_COMPLETE, this.onNextComplete);
         }
         this._currentIdx = nextIdx;
         this._crossfading = true;
         this._fadeInInitial = false;
         this._fadeProgress = 0;
      }

      private function onTick(e:TimerEvent):void
      {
         if (!this._playing)
         {
            return;
         }

         // Smooth initial fade-in (~1.2s)
         if (this._fadeInInitial && this._currentChannel != null)
         {
            this._fadeProgress += TICK_MS / 1200;
            if (this._fadeProgress >= 1)
            {
               this._fadeProgress = 1;
               this._fadeInInitial = false;
            }
            this._currentChannel.soundTransform = new SoundTransform(this._masterVol * this._fadeProgress);
            return;
         }

         // Active crossfade between outgoing (_currentChannel) and incoming (_nextChannel)
         if (this._crossfading)
         {
            this._fadeProgress += TICK_MS / CROSSFADE_MS;
            if (this._fadeProgress >= 1)
            {
               this.finishCrossfade();
            }
            else
            {
               this.applyVolumes();
            }
            return;
         }

         // Monitor remaining duration to trigger seamless 3.5s crossfade before track ends
         if (this._currentSound != null && this._currentChannel != null)
         {
            var totalLen:Number = this._currentSound.length;
            if (totalLen > 12000 && this._currentSound.bytesLoaded >= this._currentSound.bytesTotal && this._currentSound.bytesTotal > 0)
            {
               var remaining:Number = totalLen - this._currentChannel.position;
               if (remaining <= CROSSFADE_MS)
               {
                  this.beginCrossfadeToNext();
               }
            }
         }
      }

      private function finishCrossfade():void
      {
         this.stopChannel(this._currentChannel);
         this._currentSound = this._nextSound;
         this._currentChannel = this._nextChannel;
         this._nextSound = null;
         this._nextChannel = null;
         this._crossfading = false;
         this._fadeProgress = 0;
         if (this._currentChannel != null)
         {
            this._currentChannel.removeEventListener(Event.SOUND_COMPLETE, this.onNextComplete);
            this._currentChannel.addEventListener(Event.SOUND_COMPLETE, this.onCurrentComplete);
            this._currentChannel.soundTransform = new SoundTransform(this._masterVol);
         }
      }

      private function applyVolumes():void
      {
         if (this._crossfading)
         {
            // Equal-power smooth cosine crossfade (no loudness dip in the middle!)
            var t:Number = this._fadeProgress;
            var outGain:Number = Math.cos(t * Math.PI * 0.5);
            var inGain:Number = Math.sin(t * Math.PI * 0.5);
            if (this._currentChannel != null)
            {
               this._currentChannel.soundTransform = new SoundTransform(this._masterVol * outGain);
            }
            if (this._nextChannel != null)
            {
               this._nextChannel.soundTransform = new SoundTransform(this._masterVol * inGain);
            }
         }
         else if (this._currentChannel != null)
         {
            this._currentChannel.soundTransform = new SoundTransform(this._masterVol);
         }
      }

      private function onCurrentComplete(e:Event):void
      {
         if (!this._playing)
         {
            return;
         }
         if (this._crossfading)
         {
            this.finishCrossfade();
         }
         else
         {
            this.playTrackNow(this.popNextTrack(), true);
         }
      }

      private function onNextComplete(e:Event):void
      {
         if (this._playing && !this._crossfading)
         {
            this.playTrackNow(this.popNextTrack(), true);
         }
      }

      private function onSoundError(e:IOErrorEvent):void
      {
         // Silently ignore missing track error and fall back gracefully
      }

      private function stopChannel(ch:SoundChannel):void
      {
         if (ch != null)
         {
            ch.removeEventListener(Event.SOUND_COMPLETE, this.onCurrentComplete);
            ch.removeEventListener(Event.SOUND_COMPLETE, this.onNextComplete);
            ch.stop();
         }
      }
   }
}
