package wr3d.physics
{
   /**
    * Height + Body-Build Weight & Momentum Physics Service.
    *
    * Combines BOTH height (pScale) and body build (charBuild 1..5) into a true mass index so:
    * - Big, tough, fresh wrestlers resist knockdowns from smaller attackers' running/big strikes
    *   (staying standing / unfazed unless weakened).
    * - Flying attacks (especially missile/front dropkicks 1304, 1305) carry much higher knockdown odds.
    * - Smaller wrestlers struggle to lift/carry bigger wrestlers unless they have high Strength.
    * - Bigger (tall + heavy) wrestlers climb slower, botch springboards more often, and deal
    *   massive bonus damage when they land top-rope diving attacks.
    */
   public class WeightPhysicsService implements IWeightPhysicsService
   {
      private var _host:Object;

      public function WeightPhysicsService(host:Object)
      {
         this._host = host;
      }

      /**
       * Combined height + body-build mass index (~0.70 cruiserweight, ~1.00 average, ~1.45+ towering giant).
       */
      public function getWrestlerMass(cyc:int):Number
      {
         if (cyc <= 0)
         {
            return 1.0;
         }
         var heightScale:Number = (this._host.pScale != null && Number(this._host.pScale[cyc]) > 0)
            ? Number(this._host.pScale[cyc])
            : 1.0;
         var build:Number = 3;
         if (this._host.pChar != null && this._host.charBuild != null)
         {
            var cId:int = int(this._host.pChar[cyc]);
            if (cId > 0 && Number(this._host.charBuild[cId]) > 0)
            {
               build = Number(this._host.charBuild[cId]);
            }
         }
         var buildFactor:Number = 0.80 + (build - 1) * 0.11;
         return heightScale * buildFactor;
      }

      /**
       * Probability (0.05..1.0) that a big/running or flying strike knocks the victim down.
       * - Fresh big & tough defenders stay standing / unfazed against smaller attackers' ground strikes.
       * - Weakened defenders fall reliably.
       * - Flying attacks (and especially dropkicks 1304/1305) knock down much more reliably.
       */
      public function getStrikeKnockdownChance(attackerCyc:int, victimCyc:int, animId:int, isFlying:Boolean):Number
      {
         if (attackerCyc <= 0 || victimCyc <= 0)
         {
            return 0.75;
         }
         var attMass:Number = this.getWrestlerMass(attackerCyc);
         var vicMass:Number = this.getWrestlerMass(victimCyc);
         var optLen:Number = this._host.optLength > 0 ? Number(this._host.optLength) : 2;
         var vicHpRatio:Number = Number(this._host.pHealth[victimCyc]) / (optLen * 5000);
         if (vicHpRatio < 0)
         {
            vicHpRatio = 0;
         }
         if (vicHpRatio > 1)
         {
            vicHpRatio = 1;
         }
         var vicTough:Number = (this._host.pStat != null && this._host.pStat[victimCyc] != null)
            ? Number(this._host.pStat[victimCyc][6])
            : 75;
         var attStr:Number = (this._host.pStat != null && this._host.pStat[attackerCyc] != null)
            ? Number(this._host.pStat[attackerCyc][2])
            : 75;

         // Base knockdown probability starts from how weakened the victim is
         var chance:Number = 0.50 + (1.0 - vicHpRatio) * 0.55;

         // Mass advantage/disadvantage (scales with victim freshness: weakened giants fall reliably)
         var massRatio:Number = attMass / (vicMass > 0.1 ? vicMass : 1.0);
         if (massRatio < 0.95)
         {
            var sizeDeficit:Number = 1.0 - massRatio;
            chance -= sizeDeficit * (0.20 + vicHpRatio * 0.95);
         }
         else if (massRatio > 1.05)
         {
            chance += (massRatio - 1.0) * 0.35;
         }

         // Toughness vs Strength when defender is still healthy
         if (vicTough > attStr && vicHpRatio > 0.35)
         {
            chance -= ((vicTough - attStr) / 100.0) * 0.45 * vicHpRatio;
         }

         // Flying attacks carry real aerial momentum; dropkicks (1304, 1305) carry extra knockback!
         if (isFlying)
         {
            chance += 0.48;
            if (animId == 1304 || animId == 1305)
            {
               chance += 0.22;
            }
         }

         if (chance < 0.08)
         {
            chance = 0.08;
         }
         if (chance > 1.0)
         {
            chance = 1.0;
         }
         return chance;
      }

      /**
       * Multiplier (0.45..1.15) on lift/carry success when lifterCyc tries to lift targetCyc.
       * Smaller wrestlers struggle heavily against bigger targets UNLESS they have high Strength (>= 85).
       */
      public function getSizeLiftMultiplier(lifterCyc:int, targetCyc:int):Number
      {
         if (lifterCyc <= 0 || targetCyc <= 0)
         {
            return 1.0;
         }
         var lifterMass:Number = this.getWrestlerMass(lifterCyc);
         var targetMass:Number = this.getWrestlerMass(targetCyc);
         if (targetMass <= lifterMass)
         {
            return 1.0;
         }
         var massGap:Number = (targetMass - lifterMass) / targetMass; // e.g. ~0.35 for small vs giant
         var lifterStr:Number = (this._host.pStat != null && this._host.pStat[lifterCyc] != null)
            ? Number(this._host.pStat[lifterCyc][2])
            : 75;

         // High Strength (>= 80) offsets the size gap (94 Str neutralizes ~88% of the penalty)
         var strOffset:Number = lifterStr > 72 ? ((lifterStr - 72) / 22.0) * 0.88 : 0;
         if (strOffset > 0.88)
         {
            strOffset = 0.88;
         }
         var penalty:Number = massGap * 1.15 * (1.0 - strOffset);
         var mult:Number = 1.0 - penalty;
         return mult < 0.45 ? 0.45 : (mult > 1.0 ? 1.0 : mult);
      }

      /**
       * Climb transition slowdown multiplier (1.0 normal -> up to 1.65x slower for tall/heavy giants).
       */
      public function getClimbSlowdownMultiplier(cyc:int):Number
      {
         var mass:Number = this.getWrestlerMass(cyc);
         if (mass <= 1.05)
         {
            return 1.0;
         }
         var slow:Number = 1.0 + (mass - 1.05) * 1.25;
         return slow > 1.70 ? 1.70 : slow;
      }

      /**
       * Chance (0..0.40) of botching/stumbling on a springboard or top-rope balance for heavy/tall wrestlers.
       */
      public function getSpringboardFailChance(cyc:int):Number
      {
         var mass:Number = this.getWrestlerMass(cyc);
         if (mass <= 1.10)
         {
            return 0;
         }
         var agi:Number = (this._host.pStat != null && this._host.pStat[cyc] != null)
            ? Number(this._host.pStat[cyc][4])
            : 70;
         var raw:Number = (mass - 1.10) * 0.75;
         if (agi >= 75)
         {
            raw *= 0.55;
         }
         return raw > 0.40 ? 0.40 : raw;
      }

      /**
       * Aerial dive/splash damage multiplier (1.0 normal -> up to 1.55x for tall/heavy giants).
       */
      public function getAerialDamageMultiplier(cyc:int):Number
      {
         var mass:Number = this.getWrestlerMass(cyc);
         if (mass <= 1.02)
         {
            return 1.0;
         }
         var mult:Number = 1.0 + (mass - 1.02) * 0.95;
         return mult > 1.55 ? 1.55 : mult;
      }
   }
}
