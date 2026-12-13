package wr3d.combat
{
   /**
    * 6-zone anatomical body damage, injury, and athletic-tape service.
    *
    * Zones:
    *   0 = HEAD
    *   1 = TORSO (ribs / back)
    *   2 = LEFT_ARM (shoulder / arm)
    *   3 = RIGHT_ARM (shoulder / arm)
    *   4 = LEFT_LEG (knee / ankle / leg)
    *   5 = RIGHT_LEG (knee / ankle / leg)
    *
    * Key invariants:
    * - Arm injuries reduce strike power and breakout strength, NEVER blocking running or causing leg collapses.
    * - Leg injuries block running (unless taped), slow movement (capped at >= 0.62), and weaken heavy lifts (>= 0.55).
    * - Formal injuries deal proportional health loss (~14% of max health) instead of halving pHealth or wiping pHP.
    * - Athletic tape masks 70% of a zone's mechanical penalty until targeted hits/submissions shred it to 0.
    */
   public class LimbDamageService implements ILimbDamageService
   {
      public static const ZONE_HEAD:int = 0;
      public static const ZONE_TORSO:int = 1;
      public static const ZONE_LEFT_ARM:int = 2;
      public static const ZONE_RIGHT_ARM:int = 3;
      public static const ZONE_LEFT_LEG:int = 4;
      public static const ZONE_RIGHT_LEG:int = 5;
      public static const ZONE_COUNT:int = 6;

      private static const ZONE_LABELS:Array = ["HEAD", "BACK", "L-ARM", "R-ARM", "L-LEG", "R-LEG"];

      private static const MOVE_SPEED_FLOOR:Number = 0.62;
      private static const LIFT_SUCCESS_FLOOR:Number = 0.55;
      private static const STRIKE_POWER_FLOOR:Number = 0.60;
      private static const BREAKOUT_FLOOR:Number = 0.60;
      private static const TAPE_MASK_RATIO:Number = 0.70;

      private var _host:Object;
      private var _zoneHp:Array;
      private var _zoneInjured:Array;
      private var _zoneTape:Array;

      public function LimbDamageService(host:Object)
      {
         this._host = host;
         this._zoneHp = [];
         this._zoneInjured = [];
         this._zoneTape = [];
      }

      private function ensureWrestler(cyc:int):void
      {
         if (cyc <= 0)
         {
            return;
         }
         if (this._zoneHp[cyc] == null)
         {
            this.resetWrestler(cyc);
         }
      }

      public function resetAll(maxWrestlers:int):void
      {
         this._zoneHp = [];
         this._zoneInjured = [];
         this._zoneTape = [];
         for (var i:int = 1; i <= maxWrestlers; i++)
         {
            this.resetWrestler(i);
         }
      }

      public function resetWrestler(cyc:int):void
      {
         if (cyc <= 0)
         {
            return;
         }
         this._zoneHp[cyc] = [100, 100, 100, 100, 100, 100];
         this._zoneInjured[cyc] = [false, false, false, false, false, false];
         this._zoneTape[cyc] = [0, 0, 0, 0, 0, 0];
      }

      public function getZoneHealth(cyc:int, zone:int):Number
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return 100;
         }
         this.ensureWrestler(cyc);
         return Number(this._zoneHp[cyc][zone]);
      }

      public function isZoneInjured(cyc:int, zone:int):Boolean
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return false;
         }
         this.ensureWrestler(cyc);
         return Boolean(this._zoneInjured[cyc][zone]);
      }

      public function hasAnyLegInjury(cyc:int):Boolean
      {
         return this.isZoneInjured(cyc, ZONE_LEFT_LEG) || this.isZoneInjured(cyc, ZONE_RIGHT_LEG);
      }

      public function hasAnyArmInjury(cyc:int):Boolean
      {
         return this.isZoneInjured(cyc, ZONE_LEFT_ARM) || this.isZoneInjured(cyc, ZONE_RIGHT_ARM);
      }

      public function getZoneTape(cyc:int, zone:int):Number
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return 0;
         }
         this.ensureWrestler(cyc);
         return Number(this._zoneTape[cyc][zone]);
      }

      public function applyTape(cyc:int, zone:int, amount:Number):void
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return;
         }
         this.ensureWrestler(cyc);
         var clamped:Number = amount;
         if (clamped < 0)
         {
            clamped = 0;
         }
         if (clamped > 100)
         {
            clamped = 100;
         }
         this._zoneTape[cyc][zone] = clamped;
      }

      /**
       * Effective zone integrity (0..1) factoring in formal injury and athletic tape masking.
       */
      private function effectiveZoneIntegrity(cyc:int, zone:int):Number
      {
         this.ensureWrestler(cyc);
         var hpRatio:Number = Number(this._zoneHp[cyc][zone]) / 100.0;
         if (this._zoneInjured[cyc][zone])
         {
            hpRatio *= 0.65;
         }
         var rawLoss:Number = 1.0 - hpRatio;
         if (rawLoss < 0)
         {
            rawLoss = 0;
         }
         var tape:Number = Number(this._zoneTape[cyc][zone]);
         if (tape > 0)
         {
            var tapeFactor:Number = (tape / 100.0) * TAPE_MASK_RATIO;
            rawLoss *= (1.0 - tapeFactor);
         }
         var effective:Number = 1.0 - rawLoss;
         return effective < 0 ? 0 : (effective > 1 ? 1 : effective);
      }

      public function applyZoneDamage(cyc:int, zone:int, amount:Number, isSubmission:Boolean = false):void
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT || amount <= 0)
         {
            return;
         }
         this.ensureWrestler(cyc);
         var tape:Number = Number(this._zoneTape[cyc][zone]);
         if (tape > 0)
         {
            var tapeDrain:Number = isSubmission ? amount * 1.15 : amount * 0.45;
            tape -= tapeDrain;
            if (tape < 0)
            {
               tape = 0;
            }
            this._zoneTape[cyc][zone] = tape;
         }
         var hp:Number = Number(this._zoneHp[cyc][zone]) - amount;
         if (hp < 0)
         {
            hp = 0;
         }
         this._zoneHp[cyc][zone] = hp;
      }

      /**
       * Applies a formal injury to the specified zone.
       * Deals a proportional health chunk (14% of max health) instead of halving pHealth or zeroing pHP.
       * Returns true if this zone injury should trigger an immediate knockdown (Head or Leg only).
       */
      public function applyZoneInjury(cyc:int, zone:int):Boolean
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return false;
         }
         this.ensureWrestler(cyc);
         this._zoneInjured[cyc][zone] = true;
         if (Number(this._zoneHp[cyc][zone]) > 25)
         {
            this._zoneHp[cyc][zone] = 25;
         }
         // Sync legacy pInjured code for compatibility with commentary / career / selling hooks
         if (this._host.pInjured != null)
         {
            this._host.pInjured[cyc] = this.mapZoneToLegacyInjury(zone);
         }
         // Proportional health reduction (~14% of max match health), never wiping the entire bar
         if (this._host.pHealth != null)
         {
            var optLen:Number = this._host.optLength > 0 ? Number(this._host.optLength) : 2;
            var maxHealth:Number = optLen * 5000;
            var chunk:Number = maxHealth * 0.14;
            var newHealth:Number = Number(this._host.pHealth[cyc]) - chunk;
            if (newHealth < maxHealth * 0.05)
            {
               newHealth = maxHealth * 0.05;
            }
            this._host.pHealth[cyc] = newHealth;
         }
         // Only Head or Leg injuries force an immediate knockdown; Arm/Torso injuries keep wrestler standing
         return (zone == ZONE_HEAD || zone == ZONE_LEFT_LEG || zone == ZONE_RIGHT_LEG);
      }

      public function mapImpactYToZone(impactY:Number, sideHint:int = 0):int
      {
         if (impactY >= 23)
         {
            return ZONE_HEAD;
         }
         if (impactY >= 12)
         {
            if (sideHint < 0)
            {
               return ZONE_LEFT_ARM;
            }
            if (sideHint > 0)
            {
               return ZONE_RIGHT_ARM;
            }
            return ZONE_TORSO;
         }
         return sideHint > 0 ? ZONE_RIGHT_LEG : ZONE_LEFT_LEG;
      }

      public function mapLegacyInjuryToZone(legacyCode:int):int
      {
         if (legacyCode >= 1 && legacyCode <= 3)
         {
            return ZONE_HEAD;
         }
         if (legacyCode == 4)
         {
            return ZONE_LEFT_ARM;
         }
         if (legacyCode >= 5 && legacyCode <= 8)
         {
            return ZONE_TORSO;
         }
         if (legacyCode == 9)
         {
            return ZONE_LEFT_LEG;
         }
         if (legacyCode == 10)
         {
            return ZONE_RIGHT_LEG;
         }
         return ZONE_TORSO;
      }

      public function mapZoneToLegacyInjury(zone:int):int
      {
         if (zone == ZONE_HEAD)
         {
            return 1;
         }
         if (zone == ZONE_LEFT_ARM || zone == ZONE_RIGHT_ARM)
         {
            return 4;
         }
         if (zone == ZONE_TORSO)
         {
            return 6;
         }
         if (zone == ZONE_LEFT_LEG)
         {
            return 9;
         }
         if (zone == ZONE_RIGHT_LEG)
         {
            return 10;
         }
         return 6;
      }

      public function canRun(cyc:int):Boolean
      {
         if (cyc <= 0)
         {
            return true;
         }
         this.ensureWrestler(cyc);
         // Only an untaped formal leg injury blocks running. Arm/Torso/Head injuries NEVER block running.
         if (this._zoneInjured[cyc][ZONE_LEFT_LEG] && Number(this._zoneTape[cyc][ZONE_LEFT_LEG]) <= 0)
         {
            return false;
         }
         if (this._zoneInjured[cyc][ZONE_RIGHT_LEG] && Number(this._zoneTape[cyc][ZONE_RIGHT_LEG]) <= 0)
         {
            return false;
         }
         return true;
      }

      public function getMoveSpeedMultiplier(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 1.0;
         }
         var legIntegrity:Number = (this.effectiveZoneIntegrity(cyc, ZONE_LEFT_LEG) + this.effectiveZoneIntegrity(cyc, ZONE_RIGHT_LEG)) * 0.5;
         var mult:Number = MOVE_SPEED_FLOOR + (1.0 - MOVE_SPEED_FLOOR) * legIntegrity;
         return mult < MOVE_SPEED_FLOOR ? MOVE_SPEED_FLOOR : (mult > 1.0 ? 1.0 : mult);
      }

      public function getLiftSuccessMultiplier(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 1.0;
         }
         var legIntegrity:Number = (this.effectiveZoneIntegrity(cyc, ZONE_LEFT_LEG) + this.effectiveZoneIntegrity(cyc, ZONE_RIGHT_LEG)) * 0.5;
         var torsoIntegrity:Number = this.effectiveZoneIntegrity(cyc, ZONE_TORSO);
         var combined:Number = legIntegrity * 0.65 + torsoIntegrity * 0.35;
         var mult:Number = LIFT_SUCCESS_FLOOR + (1.0 - LIFT_SUCCESS_FLOOR) * combined;
         return mult < LIFT_SUCCESS_FLOOR ? LIFT_SUCCESS_FLOOR : (mult > 1.0 ? 1.0 : mult);
      }

      public function getStrikePowerMultiplier(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 1.0;
         }
         var armIntegrity:Number = (this.effectiveZoneIntegrity(cyc, ZONE_LEFT_ARM) + this.effectiveZoneIntegrity(cyc, ZONE_RIGHT_ARM)) * 0.5;
         var mult:Number = STRIKE_POWER_FLOOR + (1.0 - STRIKE_POWER_FLOOR) * armIntegrity;
         return mult < STRIKE_POWER_FLOOR ? STRIKE_POWER_FLOOR : (mult > 1.0 ? 1.0 : mult);
      }

      public function getSubmissionBreakoutMultiplier(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 1.0;
         }
         var armIntegrity:Number = (this.effectiveZoneIntegrity(cyc, ZONE_LEFT_ARM) + this.effectiveZoneIntegrity(cyc, ZONE_RIGHT_ARM)) * 0.5;
         var torsoIntegrity:Number = this.effectiveZoneIntegrity(cyc, ZONE_TORSO);
         var combined:Number = armIntegrity * 0.60 + torsoIntegrity * 0.40;
         var mult:Number = BREAKOUT_FLOOR + (1.0 - BREAKOUT_FLOOR) * combined;
         return mult < BREAKOUT_FLOOR ? BREAKOUT_FLOOR : (mult > 1.0 ? 1.0 : mult);
      }

      /**
       * Returns HUD severity level: 0=green (>=70), 1=yellow (40..69), 2=orange (15..39), 3=red (<15 or injured).
       */
      public function getZoneSeverity(cyc:int, zone:int):int
      {
         if (cyc <= 0 || zone < 0 || zone >= ZONE_COUNT)
         {
            return 0;
         }
         this.ensureWrestler(cyc);
         if (this._zoneInjured[cyc][zone])
         {
            return 3;
         }
         var hp:Number = Number(this._zoneHp[cyc][zone]);
         if (hp >= 70)
         {
            return 0;
         }
         if (hp >= 40)
         {
            return 1;
         }
         if (hp >= 15)
         {
            return 2;
         }
         return 3;
      }

      public function getInjuredSummaryLabel(cyc:int):String
      {
         if (cyc <= 0)
         {
            return "";
         }
         this.ensureWrestler(cyc);
         var parts:Array = [];
         for (var z:int = 0; z < ZONE_COUNT; z++)
         {
            if (this._zoneInjured[cyc][z])
            {
               parts.push(ZONE_LABELS[z]);
            }
         }
         return parts.join(" ");
      }
   }
}
