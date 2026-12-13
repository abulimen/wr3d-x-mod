package wr3d.match
{
   /**
    * Legendary-tier (optLevel >= 6) WWE Match Psychology ("Work vs. Shoot") & Live Crowd Control service.
    *
    * 1. 5-Phase Pacing Arc: OPENING(0) -> HEAT(1) -> HOPE_SPOT(2) -> FALSE_FINISH(3) -> CLIMAX(4).
    * 2. Cold-Finisher Adrenaline Kickouts: blocks cheap 30-second pins in OPENING/HEAT while victim has >12% HP.
    * 3. Work vs. Shoot: backstage feuds & shoot incidents build shootHeat, triggering sandbagged lifts
    *    and unscripted aggressive Shoot mode.
    * 4. Live Crowd Control (approved bonus): hears "Boring!" chants from AudioEngine and immediately
    *    signals TacticalAI to audible a high-risk aerial/comeback spot to wake the fans up.
    */
   public class MatchPsychologyService implements IMatchPsychologyService
   {
      public static const LEGENDARY_LEVEL:int = 6;

      public static const PHASE_OPENING:int = 0;
      public static const PHASE_HEAT:int = 1;
      public static const PHASE_HOPE_SPOT:int = 2;
      public static const PHASE_FALSE_FINISH:int = 3;
      public static const PHASE_CLIMAX:int = 4;

      private var _host:Object;
      private var _pacingPhase:int = 0;
      private var _matchTicks:int = 0;
      private var _kayfabeIntegrity:Number = 100;
      private var _shootHeat:Array;
      private var _crowdBoredTimer:int = 0;

      public function MatchPsychologyService(host:Object)
      {
         this._host = host;
         this.resetMatch();
      }

      public function isEnabled():Boolean
      {
         return this._host != null && int(this._host.optLevel) >= LEGENDARY_LEVEL;
      }

      public function resetMatch():void
      {
         this._pacingPhase = PHASE_OPENING;
         this._matchTicks = 0;
         this._kayfabeIntegrity = 100;
         this._crowdBoredTimer = 0;
         this._shootHeat = [];

         // Seed starting shootHeat from backstage feuds/enemies
         var n:int = this._host != null && int(this._host.no_wrestlers) > 0 ? int(this._host.no_wrestlers) : 2;
         for (var i:int = 1; i <= n; i++)
         {
            this._shootHeat[i] = 0;
            if (this._host != null && this._host.pChar != null && this._host.charRelationship != null)
            {
               var cA:int = int(this._host.pChar[i]);
               var relA:Array = cA > 0 ? this._host.charRelationship[cA] : null;
               if (relA != null)
               {
                  for (var j:int = 1; j <= n; j++)
                  {
                     if (i == j)
                     {
                        continue;
                     }
                     var cB:int = int(this._host.pChar[j]);
                     if (cB > 0 && (int(relA[4]) == cB || int(relA[6]) == cB))
                     {
                        this._shootHeat[i] = 40;
                     }
                  }
               }
            }
         }
      }

      public function tickMatch():void
      {
         if (!this.isEnabled())
         {
            return;
         }
         this._matchTicks++;
         if (this._crowdBoredTimer > 0)
         {
            this._crowdBoredTimer--;
         }

         // Compute lowest active wrestler HP ratio & entertainment score
         var optLen:Number = this._host.optLength > 0 ? Number(this._host.optLength) : 2;
         var maxHp:Number = optLen * 5000;
         var minHpRatio:Number = 1.0;
         var n:int = int(this._host.no_wrestlers) > 0 ? int(this._host.no_wrestlers) : 2;
         if (this._host.pHealth != null)
         {
            for (var i:int = 1; i <= n; i++)
            {
               var r:Number = Number(this._host.pHealth[i]) / maxHp;
               if (r < minHpRatio)
               {
                  minHpRatio = r;
               }
            }
         }
         var ent:Number = Number(this._host.entScore);
         var drama:Number = (this._matchTicks / 15.0) + (ent / 120.0) + (1.0 - minHpRatio) * 65.0;

         var nextPhase:int = PHASE_OPENING;
         if (drama >= 120 || minHpRatio <= 0.25)
         {
            nextPhase = PHASE_CLIMAX;
         }
         else if (drama >= 85 || minHpRatio <= 0.42)
         {
            nextPhase = PHASE_FALSE_FINISH;
         }
         else if (drama >= 50 || minHpRatio <= 0.65)
         {
            nextPhase = PHASE_HOPE_SPOT;
         }
         else if (drama >= 20)
         {
            nextPhase = PHASE_HEAT;
         }

         if (nextPhase > this._pacingPhase)
         {
            this._pacingPhase = nextPhase;
         }
      }

      public function getPacingPhase():int
      {
         return this._pacingPhase;
      }

      public function setPacingPhaseForTest(phase:int):void
      {
         this._pacingPhase = phase;
      }

      /**
       * Blocks cheap cold pins/finishers in OPENING/HEAT while the victim still has >12% HP.
       */
      public function shouldForceAdrenalineKickout(victimCyc:int):Boolean
      {
         if (!this.isEnabled() || victimCyc <= 0)
         {
            return false;
         }
         if (this._pacingPhase >= PHASE_HOPE_SPOT)
         {
            return false;
         }
         var optLen:Number = this._host.optLength > 0 ? Number(this._host.optLength) : 2;
         var hpRatio:Number = Number(this._host.pHealth[victimCyc]) / (optLen * 5000);
         return hpRatio > 0.12;
      }

      public function recordShootIncident(actorCyc:int, amount:Number):void
      {
         if (!this.isEnabled() || actorCyc <= 0)
         {
            return;
         }
         var prev:Number = this._shootHeat[actorCyc] != null ? Number(this._shootHeat[actorCyc]) : 0;
         this._shootHeat[actorCyc] = Math.min(100, prev + amount);
         this._kayfabeIntegrity = Math.max(0, this._kayfabeIntegrity - amount * 0.5);
      }

      public function isShooting(actorCyc:int):Boolean
      {
         if (!this.isEnabled() || actorCyc <= 0)
         {
            return false;
         }
         var heat:Number = this._shootHeat[actorCyc] != null ? Number(this._shootHeat[actorCyc]) : 0;
         return heat >= 65 || this._kayfabeIntegrity < 35;
      }

      /**
       * Sandbagging lift penalty (0.65..1.0): rivals who are shooting make themselves dead weight on lifts.
       */
      public function getSandbagLiftPenalty(victimCyc:int):Number
      {
         if (!this.isEnabled() || victimCyc <= 0)
         {
            return 1.0;
         }
         if (!this.isShooting(victimCyc))
         {
            return 1.0;
         }
         var heat:Number = this._shootHeat[victimCyc] != null ? Number(this._shootHeat[victimCyc]) : 65;
         var penalty:Number = 0.22 + ((heat - 65) / 35.0) * 0.13;
         var mult:Number = 1.0 - penalty;
         return mult < 0.65 ? 0.65 : mult;
      }

      /**
       * Live Crowd Control: called by AudioEngine when BoredChant fires!
       */
      public function notifyCrowdBored():void
      {
         if (!this.isEnabled())
         {
            return;
         }
         this._crowdBoredTimer = 150; // ~10 seconds of urgent crowd-wake window
      }

      public function notifyCrowdExcited():void
      {
         this._crowdBoredTimer = 0;
      }

      public function isCrowdBored():Boolean
      {
         return this.isEnabled() && this._crowdBoredTimer > 0;
      }

      public function shouldAudibleHighRiskForBoredCrowd(aiCyc:int):Boolean
      {
         return this.isEnabled() && aiCyc > 0 && this._crowdBoredTimer > 0;
      }
   }
}
