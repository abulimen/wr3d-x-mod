package wr3d.combat
{
   /**
    * Ground-up Dual-Hand Item & Blueprint 3 Combat Service.
    *
    * Architecture:
    * - Pre-allocated per-wrestler LeftHand (limb 13) and RightHand (limb 10) slots
    * - 2.0-capacity grip budget (1.0 per 1H weapon/prop, 2.0 BUS_LOCK for heavy 2H weapons)
    * - Shared Grip Stamina (0..100) with light vs. heavy weight drain + Off-Hand Fumble
    * - Off-Hand Whiff Cancel (cancel missed main-hand recovery into off-hand strike/throw)
    * - Sprint-Release Throw (hurl left-hand prop at sprint velocity without breaking stride)
    * - Off-Hand Guard / Parry & Empty-Hand Mid-Air Catch
    */
   public class DualHandItemService implements IDualHandItemService
   {
      public static const HAND_NONE:int = 0;
      public static const HAND_RIGHT:int = 1;
      public static const HAND_LEFT:int = 2;

      public static const LIMB_RIGHT_HAND:int = 10;
      public static const LIMB_LEFT_HAND:int = 13;

      public static const ACTION_NONE:String = "none";
      public static const ACTION_LEFT_STRIKE:String = "left_strike";
      public static const ACTION_WHIFF_CANCEL:String = "whiff_cancel";
      public static const ACTION_SPRINT_THROW:String = "sprint_throw";
      public static const ACTION_CATCH:String = "catch";

      private var _host:Object;
      private var _rightItem:Array;
      private var _leftItem:Array;
      private var _busLock:Array;
      private var _gripStamina:Array;
      private var _leftSwingTicks:Array;
      private var _leftGuard:Array;
      private var _swapCooldown:Array;
      private var _lastFumbledItem:Array;

      public function DualHandItemService(host:Object)
      {
         this._host = host;
         this.resetMatch();
      }

      public function resetMatch():void
      {
         this._rightItem = [];
         this._leftItem = [];
         this._busLock = [];
         this._gripStamina = [];
         this._leftSwingTicks = [];
         this._leftGuard = [];
         this._swapCooldown = [];
         this._lastFumbledItem = [];
      }

      private function ensureWrestler(cyc:int):void
      {
         if (this._rightItem[cyc] == null) this._rightItem[cyc] = 0;
         if (this._leftItem[cyc] == null) this._leftItem[cyc] = 0;
         if (this._busLock[cyc] == null) this._busLock[cyc] = false;
         if (this._gripStamina[cyc] == null) this._gripStamina[cyc] = 100;
         if (this._leftSwingTicks[cyc] == null) this._leftSwingTicks[cyc] = 0;
         if (this._leftGuard[cyc] == null) this._leftGuard[cyc] = false;
         if (this._swapCooldown[cyc] == null) this._swapCooldown[cyc] = 0;
         if (this._lastFumbledItem[cyc] == null) this._lastFumbledItem[cyc] = 0;
      }

      public function getRightItem(cyc:int):int
      {
         if (cyc <= 0) return 0;
         this.ensureWrestler(cyc);
         return int(this._rightItem[cyc]);
      }

      public function getLeftItem(cyc:int):int
      {
         if (cyc <= 0) return 0;
         this.ensureWrestler(cyc);
         return int(this._leftItem[cyc]);
      }

      public function getGripStamina(cyc:int):Number
      {
         if (cyc <= 0) return 100;
         this.ensureWrestler(cyc);
         return Number(this._gripStamina[cyc]);
      }

      public function getLeftSwingTicks(cyc:int):int
      {
         if (cyc <= 0) return 0;
         this.ensureWrestler(cyc);
         return int(this._leftSwingTicks[cyc]);
      }

      public function getLastFumbledItem(cyc:int):int
      {
         if (cyc <= 0) return 0;
         this.ensureWrestler(cyc);
         return int(this._lastFumbledItem[cyc]);
      }

      public function isBusLocked(cyc:int):Boolean
      {
         if (cyc <= 0) return false;
         this.ensureWrestler(cyc);
         return Boolean(this._busLock[cyc]);
      }

      public function isLeftGuarding(cyc:int):Boolean
      {
         if (cyc <= 0) return false;
         this.ensureWrestler(cyc);
         return Boolean(this._leftGuard[cyc]) && int(this._leftItem[cyc]) > 0 && int(this._leftSwingTicks[cyc]) <= 0;
      }

      public function getItemGripCost(weaponId:int):Number
      {
         if (!this._host || weaponId <= 0 || !this._host.weapType || !this._host.weapHold)
         {
            return 1.0;
         }
         var wType:int = int(this._host.weapType[weaponId]);
         return (int(this._host.weapHold[wType]) == 2) ? 2.0 : 1.0;
      }

      public function getItemWeight(weaponId:int):Number
      {
         if (!this._host || weaponId <= 0 || !this._host.weapType || !this._host.weapWeight)
         {
            return 1.0;
         }
         var wType:int = int(this._host.weapType[weaponId]);
         var wt:Number = Number(this._host.weapWeight[wType]);
         return (isNaN(wt) || wt <= 0) ? 1.0 : wt;
      }

      public function getUsedBudget(cyc:int):Number
      {
         this.ensureWrestler(cyc);
         if (Boolean(this._busLock[cyc])) return 2.0;
         var used:Number = 0;
         if (int(this._rightItem[cyc]) > 0) used += 1.0;
         if (int(this._leftItem[cyc]) > 0) used += 1.0;
         return used;
      }

      public function getLimbForWeapon(cyc:int, weaponId:int):int
      {
         if (cyc <= 0 || weaponId <= 0) return LIMB_RIGHT_HAND;
         this.ensureWrestler(cyc);
         if (int(this._leftItem[cyc]) == weaponId) return LIMB_LEFT_HAND;
         return LIMB_RIGHT_HAND;
      }

      public function canEquip(cyc:int, weaponId:int):Boolean
      {
         if (cyc <= 0 || weaponId <= 0) return false;
         this.ensureWrestler(cyc);
         if (int(this._rightItem[cyc]) == weaponId || int(this._leftItem[cyc]) == weaponId) return false;
         var cost:Number = this.getItemGripCost(weaponId);
         return (this.getUsedBudget(cyc) + cost) <= 2.001;
      }

      /**
       * Equips a weapon into RightHand first, or LeftHand if RightHand is occupied.
       * Returns HAND_RIGHT, HAND_LEFT, or HAND_NONE if budget is full.
       */
      public function equipItem(cyc:int, weaponId:int, preferLeft:Boolean = false):int
      {
         if (!this.canEquip(cyc, weaponId)) return HAND_NONE;
         var cost:Number = this.getItemGripCost(weaponId);
         if (cost >= 2.0)
         {
            this._rightItem[cyc] = weaponId;
            this._leftItem[cyc] = 0;
            this._busLock[cyc] = true;
            this.syncLegacyHolding(cyc);
            return HAND_RIGHT;
         }
         if (preferLeft && int(this._leftItem[cyc]) == 0)
         {
            this._leftItem[cyc] = weaponId;
            this.syncLegacyHolding(cyc);
            return HAND_LEFT;
         }
         if (int(this._rightItem[cyc]) == 0)
         {
            this._rightItem[cyc] = weaponId;
            this.syncLegacyHolding(cyc);
            return HAND_RIGHT;
         }
         if (int(this._leftItem[cyc]) == 0)
         {
            this._leftItem[cyc] = weaponId;
            this.syncLegacyHolding(cyc);
            return HAND_LEFT;
         }
         return HAND_NONE;
      }

      public function dropHand(cyc:int, hand:int):int
      {
         if (cyc <= 0) return 0;
         this.ensureWrestler(cyc);
         var dropped:int = 0;
         if (hand == HAND_RIGHT || Boolean(this._busLock[cyc]))
         {
            dropped = int(this._rightItem[cyc]);
            this._rightItem[cyc] = 0;
            if (Boolean(this._busLock[cyc]))
            {
               this._leftItem[cyc] = 0;
               this._busLock[cyc] = false;
            }
         }
         else if (hand == HAND_LEFT)
         {
            dropped = int(this._leftItem[cyc]);
            this._leftItem[cyc] = 0;
            this._leftGuard[cyc] = false;
            this._leftSwingTicks[cyc] = 0;
         }
         this.syncLegacyHolding(cyc);
         return dropped;
      }

      public function swapHands(cyc:int):Boolean
      {
         if (cyc <= 0) return false;
         this.ensureWrestler(cyc);
         if (Boolean(this._busLock[cyc])) return false;
         if (int(this._swapCooldown[cyc]) > 0) return false;
         var r:int = int(this._rightItem[cyc]);
         var l:int = int(this._leftItem[cyc]);
         if (r == 0 && l == 0) return false;
         this._rightItem[cyc] = l;
         this._leftItem[cyc] = r;
         this._leftGuard[cyc] = false;
         this._leftSwingTicks[cyc] = 0;
         this._swapCooldown[cyc] = 8;
         this.syncLegacyHolding(cyc);
         return true;
      }

      /**
       * Whiff Cancel is valid when a wrestler is in the late/recovery frames of a
       * main-hand weapon swing (1090/1101) without having landed a hit, and holds an off-hand item.
       */
      public function canWhiffCancel(cyc:int):Boolean
      {
         if (cyc <= 0 || !this._host || !this._host.pAnim || !this._host.pAnimTim) return false;
         this.ensureWrestler(cyc);
         if (int(this._leftItem[cyc]) <= 0 || Boolean(this._busLock[cyc])) return false;
         var anim:int = int(this._host.pAnim[cyc]);
         var animTim:int = int(this._host.pAnimTim[cyc]);
         var landedHit:Boolean = (this._host.pHit != null && int(this._host.pHit[cyc]) > 0);
         var isWeaponSwing:Boolean = (anim == 1090 || anim == 1101);
         return isWeaponSwing && !landedHit && animTim >= 102 && Number(this._gripStamina[cyc]) >= 12;
      }

      /**
       * Executes the Off-Hand Action (E / Shift+A):
       * - If sprinting with Left item -> Sprint-Release Throw (hurls prop at sprint velocity without breaking stride)
       * - If main-hand swing whiffed -> Whiff Cancel into Left-Hand Strike
       * - If standing/walking with Left item -> Independent Left-Hand Strike
       * - If Left hand empty -> Empty-Hand Mid-Air Catch attempt
       */
      public function triggerOffHandAction(cyc:int, isRunning:Boolean):String
      {
         if (cyc <= 0) return ACTION_NONE;
         this.ensureWrestler(cyc);
         if (Boolean(this._busLock[cyc])) return ACTION_NONE;

         var leftId:int = int(this._leftItem[cyc]);
         if (leftId <= 0)
         {
            return ACTION_CATCH;
         }

         if (isRunning)
         {
            this.consumeGripStamina(cyc, 20);
            return ACTION_SPRINT_THROW;
         }

         if (this.canWhiffCancel(cyc))
         {
            this.consumeGripStamina(cyc, 18);
            this._leftSwingTicks[cyc] = 10;
            this._leftGuard[cyc] = false;
            return ACTION_WHIFF_CANCEL;
         }

         if (int(this._leftSwingTicks[cyc]) <= 0)
         {
            this.consumeGripStamina(cyc, 10);
            this._leftSwingTicks[cyc] = 10;
            this._leftGuard[cyc] = false;
            return ACTION_LEFT_STRIKE;
         }
         return ACTION_NONE;
      }

      public function setLeftGuard(cyc:int, active:Boolean):void
      {
         if (cyc <= 0) return;
         this.ensureWrestler(cyc);
         this._leftGuard[cyc] = active && int(this._leftItem[cyc]) > 0 && !Boolean(this._busLock[cyc]);
      }

      public function applyBlockedHit(cyc:int, rawDamage:Number):Number
      {
         if (!this.isLeftGuarding(cyc)) return rawDamage;
         this.consumeGripStamina(cyc, 12);
         if (Number(this._gripStamina[cyc]) <= 0)
         {
            this.triggerOffHandFumble(cyc);
         }
         return rawDamage * 0.45;
      }

      public function triggerOffHandFumble(cyc:int):int
      {
         if (cyc <= 0) return 0;
         this.ensureWrestler(cyc);
         var fumbled:int = this.dropHand(cyc, HAND_LEFT);
         this._lastFumbledItem[cyc] = fumbled;
         return fumbled;
      }

      public function tickWrestler(cyc:int, isRunning:Boolean, hitByHeavyAttack:Boolean):void
      {
         if (cyc <= 0) return;
         this.ensureWrestler(cyc);
         this._lastFumbledItem[cyc] = 0;

         if (int(this._swapCooldown[cyc]) > 0)
         {
            this._swapCooldown[cyc] = int(this._swapCooldown[cyc]) - 1;
         }
         if (int(this._leftSwingTicks[cyc]) > 0)
         {
            this._leftSwingTicks[cyc] = int(this._leftSwingTicks[cyc]) - 1;
         }

         var r:int = int(this._rightItem[cyc]);
         var l:int = int(this._leftItem[cyc]);
         if (r > 0 && l > 0)
         {
            // Dual-wield grip drain scales with combined item weight (light combos stay sustainable!)
            var combinedWeight:Number = this.getItemWeight(r) + this.getItemWeight(l);
            var drain:Number = Math.max(0.15, (combinedWeight - 1.2) * 0.35);
            if (isRunning) drain += 0.25;
            if (Boolean(this._leftGuard[cyc])) drain += 0.35;
            this.consumeGripStamina(cyc, drain);
         }
         else
         {
            // Regenerate Grip Stamina when single-handed or empty-handed
            var regen:Number = isRunning ? 0.4 : 1.0;
            this._gripStamina[cyc] = Math.min(100, Number(this._gripStamina[cyc]) + regen);
         }

         if (l > 0 && (Number(this._gripStamina[cyc]) <= 0 || (hitByHeavyAttack && Number(this._gripStamina[cyc]) < 25)))
         {
            this.triggerOffHandFumble(cyc);
         }
      }

      private function consumeGripStamina(cyc:int, amount:Number):void
      {
         this._gripStamina[cyc] = Math.max(0, Number(this._gripStamina[cyc]) - amount);
      }

      private function syncLegacyHolding(cyc:int):void
      {
         if (!this._host || !this._host.pHolding) return;
         var r:int = int(this._rightItem[cyc]);
         var l:int = int(this._leftItem[cyc]);
         this._host.pHolding[cyc] = (r > 0) ? r : l;
      }
   }
}
