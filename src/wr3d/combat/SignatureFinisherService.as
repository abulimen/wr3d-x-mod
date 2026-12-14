package wr3d.combat
{
   import flash.net.SharedObject;

   /**
    * WWE 2K-style Signature Move & Finisher Move system.
    *
    * Per-character configuration (editable in Moves -> Signature & Finisher):
    * - Signature Type: TYPE_GRAPPLE (0) or TYPE_ATTACK (1) + chosen move ID
    * - Finisher Type:  TYPE_GRAPPLE (0) or TYPE_ATTACK (1) + chosen move ID
    *
    * Mode Criteria:
    * - Signature Mode unlocks at >= 750 Momentum (75% of pHeat).
    *   Executing your Signature deals 1.35x damage and immediately awards +1 Finisher slot.
    * - Finisher Mode unlocks whenever Stored Finishers >= 1 (earned via Signature or by
    *   reaching 1000 Momentum, which banks +1 Finisher up to 3 max and resets Momentum to 0).
    *   Executing your Finisher deals 1.65x damage and consumes 1 Finisher slot.
    */
   public class SignatureFinisherService implements ISignatureFinisherService
   {
      public static const TYPE_GRAPPLE:int = 0;
      public static const TYPE_ATTACK:int = 1;

      public static const SIGNATURE_THRESHOLD:Number = 750;
      public static const FINISHER_THRESHOLD:Number = 1000;
      public static const MAX_FINISHERS:int = 3;

      private static const SIGNATURE_DMG_MULT:Number = 1.35;
      private static const FINISHER_DMG_MULT:Number = 1.65;

      private var _host:Object;
      // Per-charId persistent config maps
      private var _sigType:Object;
      private var _sigMove:Object;
      private var _finType:Object;
      private var _finMove:Object;

      // Per-match wrestler slot (cyc) runtime state
      private var _sigReady:Array;
      private var _sigConsumedThisBar:Array;
      private var _storedFinishers:Array;

      public function SignatureFinisherService(host:Object)
      {
         this._host = host;
         this._sigType = {};
         this._sigMove = {};
         this._finType = {};
         this._finMove = {};
         this.loadSavedConfigs();
         this.resetMatch();
      }

      public function loadSavedConfigs():void
      {
         try
         {
            var so:SharedObject = SharedObject.getLocal("WR3D_SigFin");
            if (so != null && so.data != null)
            {
               if (so.data.sigType != null) this._sigType = so.data.sigType;
               if (so.data.sigMove != null) this._sigMove = so.data.sigMove;
               if (so.data.finType != null) this._finType = so.data.finType;
               if (so.data.finMove != null) this._finMove = so.data.finMove;
            }
         }
         catch (e:Error)
         {
         }
      }

      public function saveConfigs():void
      {
         try
         {
            var so:SharedObject = SharedObject.getLocal("WR3D_SigFin");
            if (so != null && so.data != null)
            {
               so.data.sigType = this._sigType;
               so.data.sigMove = this._sigMove;
               so.data.finType = this._finType;
               so.data.finMove = this._finMove;
               so.flush();
            }
         }
         catch (e:Error)
         {
         }
      }

      public function resetMatch():void
      {
         this._sigReady = [];
         this._sigConsumedThisBar = [];
         this._storedFinishers = [];
      }

      public function setSignatureConfig(charId:int, moveType:int, moveId:int):void
      {
         if (charId <= 0)
         {
            return;
         }
         this._sigType[charId] = (moveType == TYPE_ATTACK) ? TYPE_ATTACK : TYPE_GRAPPLE;
         this._sigMove[charId] = moveId;
      }

      public function setFinisherConfig(charId:int, moveType:int, moveId:int):void
      {
         if (charId <= 0)
         {
            return;
         }
         this._finType[charId] = (moveType == TYPE_ATTACK) ? TYPE_ATTACK : TYPE_GRAPPLE;
         this._finMove[charId] = moveId;
      }

      public function getSignatureType(charId:int):int
      {
         if (this._sigType.hasOwnProperty(charId))
         {
            return int(this._sigType[charId]);
         }
         return TYPE_GRAPPLE; // Default Signature for all wrestlers = Grapple Move
      }

      public function getSignatureMove(charId:int):int
      {
         if (this._sigMove.hasOwnProperty(charId) && int(this._sigMove[charId]) > 0)
         {
            return int(this._sigMove[charId]);
         }
         if (this.getSignatureType(charId) == TYPE_ATTACK)
         {
            if (this._host != null && this._host.charAttack != null && this._host.charAttack[charId] != null)
            {
               return int(this._host.charAttack[charId][3]); // Big Attack default
            }
            return 1081;
         }
         if (this._host != null && this._host.charMove != null && this._host.charMove[charId] != null)
         {
            var pickCombo:int = int(this._host.charMove[charId][10]); // Grapple + Pick (Pick + Centre)
            if (pickCombo > 0)
            {
               return pickCombo;
            }
            return int(this._host.charMove[charId][9]);
         }
         return 220;
      }

      public function getFinisherType(charId:int):int
      {
         if (this._finType.hasOwnProperty(charId))
         {
            return int(this._finType[charId]);
         }
         return TYPE_GRAPPLE; // Default Finisher = Front Grapple
      }

      public function getFinisherMove(charId:int):int
      {
         if (this._finMove.hasOwnProperty(charId) && int(this._finMove[charId]) > 0)
         {
            return int(this._finMove[charId]);
         }
         if (this.getFinisherType(charId) == TYPE_ATTACK)
         {
            if (this._host != null && this._host.charAttack != null && this._host.charAttack[charId] != null)
            {
               return int(this._host.charAttack[charId][4]); // Running Attack default
            }
            return 1104;
         }
         if (this._host != null && this._host.charMove != null && this._host.charMove[charId] != null)
         {
            return int(this._host.charMove[charId][15]); // Finisher slot default
         }
         return 225;
      }

      public function tickWrestler(cyc:int):void
      {
         if (cyc <= 0 || this._host == null || this._host.pHeat == null)
         {
            return;
         }
         var heat:Number = Number(this._host.pHeat[cyc]);
         var inSpecial:Boolean = this._host.pSpecial != null && Number(this._host.pSpecial[cyc]) > 0;

         // Criteria 1: Reaching 750 Momentum (approaching Finisher) unlocks Signature Mode
         // Signature does NOT set pSpecial, so it remains counterable like a normal move!
         if (heat >= SIGNATURE_THRESHOLD && !inSpecial && !this._sigReady[cyc] && !this._sigConsumedThisBar[cyc])
         {
            this._sigReady[cyc] = true;
         }
         if (heat < SIGNATURE_THRESHOLD * 0.5)
         {
            this._sigConsumedThisBar[cyc] = false;
            this._sigReady[cyc] = false;
         }
         if (inSpecial)
         {
            this._sigReady[cyc] = false;
         }
      }

      public function isSignatureReady(cyc:int):Boolean
      {
         return cyc > 0 && Boolean(this._sigReady[cyc]);
      }

      public function isFinisherReady(cyc:int):Boolean
      {
         if (cyc <= 0)
         {
            return false;
         }
         if (this._host != null && this._host.pSpecial != null && Number(this._host.pSpecial[cyc]) > 0)
         {
            return true;
         }
         return this.getStoredFinishers(cyc) >= 1;
      }

      public function getStoredFinishers(cyc:int):int
      {
         if (cyc <= 0 || this._storedFinishers[cyc] == null)
         {
            return 0;
         }
         return int(this._storedFinishers[cyc]);
      }

      public function getMomentumRatio(cyc:int):Number
      {
         if (cyc <= 0 || this._host == null || this._host.pHeat == null)
         {
            return 0;
         }
         var r:Number = Number(this._host.pHeat[cyc]) / FINISHER_THRESHOLD;
         return r < 0 ? 0 : (r > 1 ? 1 : r);
      }

      private function charIdFor(cyc:int):int
      {
         if (this._host == null || this._host.pChar == null)
         {
            return 0;
         }
         return int(this._host.pChar[cyc]);
      }

      public function shouldTriggerSignatureOnInput(cyc:int, inputType:int):Boolean
      {
         if (!this.isSignatureReady(cyc))
         {
            return false;
         }
         return this.getSignatureType(this.charIdFor(cyc)) == inputType;
      }

      public function shouldTriggerFinisherOnInput(cyc:int, inputType:int):Boolean
      {
         if (!this.isFinisherReady(cyc))
         {
            return false;
         }
         return this.getFinisherType(this.charIdFor(cyc)) == inputType;
      }

      /**
       * Consumes Signature Mode, boosts Momentum to 935 (so a short taunt reaches 1000 Finisher!),
       * keeps pSpecial unchanged (counterable like a normal move), and returns 1.35x damage multiplier.
       */
      public function consumeSignature(cyc:int):Number
      {
         if (!this.isSignatureReady(cyc))
         {
            return 1.0;
         }
         this._sigReady[cyc] = false;
         this._sigConsumedThisBar[cyc] = true;
         if (this._host != null && this._host.pHeat != null && Number(this._host.pHeat[cyc]) < 935)
         {
            this._host.pHeat[cyc] = 935;
         }
         return SIGNATURE_DMG_MULT;
      }

      /**
       * Consumes Finisher (either native pSpecial or stored finisher slot) and returns 1.65x damage multiplier.
       */
      public function consumeFinisher(cyc:int):Number
      {
         if (!this.isFinisherReady(cyc))
         {
            return 1.0;
         }
         if (this.getStoredFinishers(cyc) > 0)
         {
            this._storedFinishers[cyc] = int(this._storedFinishers[cyc]) - 1;
         }
         return FINISHER_DMG_MULT;
      }
   }
}
