package wr3d.ai
{
   import wr3d.combat.ILimbDamageService;
   import wr3d.combat.LimbDamageService;

   /**
    * Legendary-tier (optLevel >= 6) Adaptive AI service:
    * 1. Adaptive Immune Repertoire: learns repeated 2-move player sequences (n-grams)
    *    into a bounded top-16 affinity map per opponent, scaling reversal/counter odds
    *    while rewarding fresh offense with novelty bonuses.
    * 2. Adversarial Feints: computes feint-cancel probability based on Skill + inoculation.
    * 3. Body-Part-Aware Limb Targeting: inspects victim's 6-zone LimbDamageService state
    *    and prioritizes weakened, injured, or taped limbs — amplified for Heels and Feud rivals.
    *
    * Strictly disabled on optLevel < 6 so classic difficulties (0..5) remain untouched.
    */
   public class ImmuneRepertoireService implements IImmuneRepertoireService
   {
      public static const LEGENDARY_LEVEL:int = 6;

      public static const FAM_STRIKE:int = 1;
      public static const FAM_FRONT_GRAPPLE:int = 2;
      public static const FAM_REAR_GRAPPLE:int = 3;
      public static const FAM_GROUND:int = 4;
      public static const FAM_AERIAL:int = 5;
      public static const FAM_SUBMISSION:int = 6;

      private static const MAX_ANTIBODIES:int = 16;
      private static const REVERSAL_FLOOR:Number = 0.55;
      private static const NOVELTY_BONUS:Number = 1.12;
      private static const MAX_FEINT_PROB:Number = 0.35;

      private var _host:Object;
      // Per-attacker recent token ring buffer (last 3 tokens: "fam:pos")
      private var _history:Array;
      // Per-defender antibody map: { ngramKey -> Number affinity (0..10) }
      private var _antibodies:Array;
      // Per-defender last observed n-gram key for fast reversal lookup
      private var _lastKey:Array;

      public function ImmuneRepertoireService(host:Object)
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
         this._history = [];
         this._antibodies = [];
         this._lastKey = [];
      }

      private function ensureDefender(defenderCyc:int):Object
      {
         if (this._antibodies[defenderCyc] == null)
         {
            this._antibodies[defenderCyc] = {};
         }
         return this._antibodies[defenderCyc];
      }

      public function recordPlayerAttack(attackerCyc:int, defenderCyc:int, moveFamily:int, posState:int):void
      {
         if (!this.isEnabled() || attackerCyc <= 0 || defenderCyc <= 0)
         {
            return;
         }
         if (this._history[attackerCyc] == null)
         {
            this._history[attackerCyc] = [];
         }
         var buf:Array = this._history[attackerCyc];
         var token:String = moveFamily + ":" + posState;
         buf.push(token);
         if (buf.length > 3)
         {
            buf.shift();
         }

         var map:Object = this.ensureDefender(defenderCyc);
         // Decay all existing antibodies slightly on each new exchange
         for (var k:String in map)
         {
            map[k] = Number(map[k]) * 0.94;
            if (Number(map[k]) < 0.05)
            {
               delete map[k];
            }
         }

         if (buf.length >= 2)
         {
            var key:String = buf[buf.length - 2] + "->" + buf[buf.length - 1];
            var prev:Number = map.hasOwnProperty(key) ? Number(map[key]) : 0;
            var next:Number = prev + 1.4;
            if (next > 10.0)
            {
               next = 10.0;
            }
            map[key] = next;
            this._lastKey[defenderCyc] = key;
            this.pruneMap(map);
         }
      }

      private function pruneMap(map:Object):void
      {
         var keys:Array = [];
         for (var k:String in map)
         {
            keys.push(k);
         }
         if (keys.length <= MAX_ANTIBODIES)
         {
            return;
         }
         // Sort ascending by affinity and evict weakest
         keys.sort(function(a:String, b:String):Number
         {
            return Number(map[a]) - Number(map[b]);
         });
         var excess:int = keys.length - MAX_ANTIBODIES;
         for (var i:int = 0; i < excess; i++)
         {
            delete map[keys[i]];
         }
      }

      /**
       * Multiplier applied to attacker's reversal `chance` (lower = defender reverses more often).
       * High affinity -> down to 0.55x; completely fresh sequence -> 1.12x novelty bonus.
       */
      public function getReversalChanceMultiplier(attackerCyc:int, defenderCyc:int):Number
      {
         if (!this.isEnabled() || attackerCyc <= 0 || defenderCyc <= 0)
         {
            return 1.0;
         }
         var map:Object = this._antibodies[defenderCyc];
         var key:String = this._lastKey[defenderCyc];
         if (map == null || key == null || !map.hasOwnProperty(key))
         {
            return 1.0;
         }
         var aff:Number = Number(map[key]);
         // First time seeing this sequence -> brief novelty bonus for the attacker
         if (aff <= 1.5)
         {
            return NOVELTY_BONUS;
         }
         // Repeated sequence -> scale down attacker's chance (boosts AI reversal odds)
         var excess:Number = (aff - 1.5) / 6.5;
         if (excess > 1.0)
         {
            excess = 1.0;
         }
         var mult:Number = 1.0 - excess * (1.0 - REVERSAL_FLOOR);
         return mult < REVERSAL_FLOOR ? REVERSAL_FLOOR : mult;
      }

      /**
       * Probability (0..0.35) that an AI opponent performs a pre-commit feint to bait reversal mashing.
       */
      public function getFeintProbability(aiCyc:int, targetCyc:int):Number
      {
         if (!this.isEnabled() || aiCyc <= 0 || targetCyc <= 0)
         {
            return 0;
         }
         var skill:Number = 70;
         if (this._host.pStat != null && this._host.pStat[aiCyc] != null)
         {
            skill = Number(this._host.pStat[aiCyc][3]);
         }
         // Base feint chance starts at Skill > 60
         var baseProb:Number = skill > 60 ? ((skill - 60) / 40.0) * 0.16 : 0.02;

         // Inoculated opponents feint more aggressively against predictable players
         var maxAff:Number = 0;
         var map:Object = this._antibodies[aiCyc];
         if (map != null)
         {
            for (var k:String in map)
            {
               if (Number(map[k]) > maxAff)
               {
                  maxAff = Number(map[k]);
               }
            }
         }
         var affBonus:Number = (maxAff / 10.0) * 0.16;
         var total:Number = baseProb + affBonus;
         return total > MAX_FEINT_PROB ? MAX_FEINT_PROB : total;
      }

      private function isHeel(cyc:int):Boolean
      {
         if (this._host.pChar == null || this._host.charHeel == null)
         {
            return false;
         }
         var charId:int = int(this._host.pChar[cyc]);
         return charId > 0 && int(this._host.charHeel[charId]) > 0;
      }

      private function hasFeud(cycA:int, cycB:int):Boolean
      {
         if (this._host.pChar == null || this._host.charRelationship == null)
         {
            return false;
         }
         var cA:int = int(this._host.pChar[cycA]);
         var cB:int = int(this._host.pChar[cycB]);
         if (cA <= 0 || cB <= 0)
         {
            return false;
         }
         var relA:Array = this._host.charRelationship[cA];
         var relB:Array = this._host.charRelationship[cB];
         if (relA != null && (int(relA[4]) == cB || int(relA[6]) == cB))
         {
            return true;
         }
         if (relB != null && (int(relB[4]) == cA || int(relB[6]) == cA))
         {
            return true;
         }
         return false;
      }

      /**
       * How aggressively the AI hunts weakened/injured/taped body parts (0..0.90).
       * Babyfaces target lightly (0.28); Heels hunt ruthlessly (+0.28); Feuds/Rivals add (+0.24).
       */
      public function getLimbTargetingAggression(aiCyc:int, victimCyc:int):Number
      {
         if (!this.isEnabled() || aiCyc <= 0 || victimCyc <= 0)
         {
            return 0;
         }
         var agg:Number = 0.28;
         if (this.isHeel(aiCyc))
         {
            agg += 0.28;
         }
         if (this.hasFeud(aiCyc, victimCyc))
         {
            agg += 0.24;
         }
         return agg > 0.90 ? 0.90 : agg;
      }

      /**
       * Inspects the victim's 6-zone LimbDamageService state and returns the best body zone
       * to target (0..5), or -1 if all zones are still healthy (>= 70% and untaped).
       * Priority: Taped damaged limb > Formally injured limb > Lowest HP damaged limb.
       */
      public function chooseTargetLimb(aiCyc:int, victimCyc:int):int
      {
         if (!this.isEnabled() || aiCyc <= 0 || victimCyc <= 0)
         {
            return -1;
         }
         var limbSvc:ILimbDamageService = this._host.GetLimbDamageService() as ILimbDamageService;
         if (limbSvc == null)
         {
            return -1;
         }
         var bestZone:int = -1;
         var bestScore:Number = 0;
         for (var z:int = 0; z < LimbDamageService.ZONE_COUNT; z++)
         {
            var hp:Number = limbSvc.getZoneHealth(victimCyc, z);
            var injured:Boolean = limbSvc.isZoneInjured(victimCyc, z);
            var tape:Number = limbSvc.getZoneTape(victimCyc, z);
            if (hp >= 70 && !injured && tape <= 0)
            {
               continue;
            }
            var score:Number = (100 - hp);
            if (injured)
            {
               score += 45;
            }
            if (tape > 0)
            {
               // Visible athletic tape acts like a bullseye for smart/heel AI
               score += 60;
            }
            if (score > bestScore)
            {
               bestScore = score;
               bestZone = z;
            }
         }
         return bestZone;
      }

      public function getAntibodyCount(defenderCyc:int):int
      {
         var map:Object = this._antibodies[defenderCyc];
         if (map == null)
         {
            return 0;
         }
         var count:int = 0;
         for (var k:String in map)
         {
            count++;
         }
         return count;
      }

      public function exportTopAntibodies(defenderCyc:int, topK:int = 8):Array
      {
         var map:Object = this._antibodies[defenderCyc];
         if (map == null)
         {
            return [];
         }
         var arr:Array = [];
         for (var k:String in map)
         {
            arr.push({key: k, affinity: Number(map[k])});
         }
         arr.sort(function(a:Object, b:Object):Number
         {
            return Number(b.affinity) - Number(a.affinity);
         });
         if (arr.length > topK)
         {
            arr.length = topK;
         }
         return arr;
      }

      public function importAntibodies(defenderCyc:int, entries:Array, decayFactor:Number = 0.80):void
      {
         if (defenderCyc <= 0 || entries == null)
         {
            return;
         }
         var map:Object = this.ensureDefender(defenderCyc);
         for (var i:int = 0; i < entries.length; i++)
         {
            var e:Object = entries[i];
            if (e != null && e.key != null)
            {
               var decayed:Number = Number(e.affinity) * decayFactor;
               if (decayed >= 0.5)
               {
                  map[String(e.key)] = decayed;
               }
            }
         }
         this.pruneMap(map);
      }
   }
}
