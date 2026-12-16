package wr3d.render
{
   /**
    * WWE 2K26-style Trauma-Driven Broadcast Camera Shake Service.
    *
    * Uses squared trauma (shake = trauma^2) with smooth organic multi-harmonic oscillation
    * and directional bias (lateral punch for strikes, heavy vertical thud for falls & slams).
    * Applied strictly as a render-time offset to scene.camera without mutating camX/camY/camZ.
    */
   public class CameraShakeService implements ICameraShakeService
   {
      private static const MAX_POS_X:Number = 4.2;
      private static const MAX_POS_Y:Number = 5.4;
      private static const MAX_POS_Z:Number = 2.6;
      private static const MAX_LOOK_X:Number = 2.4;
      private static const MAX_LOOK_Y:Number = 3.2;
      private static const TRAUMA_DECAY:Number = 0.055;

      private var _host:Object;
      private var _trauma:Number;
      private var _verticalBias:Number;
      private var _phase:Number;
      private var _offsetX:Number;
      private var _offsetY:Number;
      private var _offsetZ:Number;
      private var _lookOffsetX:Number;
      private var _lookOffsetY:Number;

      public function CameraShakeService(host:Object)
      {
         this._host = host;
         this.reset();
      }

      public function reset():void
      {
         this._trauma = 0;
         this._verticalBias = 0.5;
         this._phase = 0;
         this._offsetX = 0;
         this._offsetY = 0;
         this._offsetZ = 0;
         this._lookOffsetX = 0;
         this._lookOffsetY = 0;
      }

      public function isEnabled():Boolean
      {
         if (!this._host)
         {
            return false;
         }
         if (this._host.optCameraShake != null && int(this._host.optCameraShake) <= 0)
         {
            return false;
         }
         if (this._host.screen != null && int(this._host.screen) != 50)
         {
            return false;
         }
         return true;
      }

      public function addTrauma(amount:Number, verticalBias:Number = 0.5):void
      {
         if (!this.isEnabled() || isNaN(amount) || amount <= 0)
         {
            return;
         }
         if (verticalBias < 0) verticalBias = 0;
         if (verticalBias > 1) verticalBias = 1;
         // Blend directional bias toward the stronger incoming impact
         if (amount >= this._trauma * 0.5)
         {
            this._verticalBias = verticalBias;
         }
         this._trauma += amount;
         if (this._trauma > 1.0)
         {
            this._trauma = 1.0;
         }
      }

      public function onStrikeImpact(damage:Number, isHeavy:Boolean = false, isWeapon:Boolean = false):void
      {
         var base:Number = 0.14;
         if (damage > 0)
         {
            base = 0.12 + Math.min(0.28, damage / 1400.0);
         }
         if (isHeavy)
         {
            base += 0.14;
         }
         if (isWeapon)
         {
            base += 0.18;
         }
         this.addTrauma(Math.min(0.62, base), 0.25);
      }

      public function onFallImpact(fallStrength:Number, weightScale:Number = 1.0):void
      {
         var str:Number = isNaN(fallStrength) ? 1.0 : Math.max(0.5, fallStrength);
         var wt:Number = isNaN(weightScale) ? 1.0 : Math.max(0.75, Math.min(1.5, weightScale));
         var amount:Number = Math.min(0.58, (0.16 + str * 0.055) * wt);
         this.addTrauma(amount, 0.85);
      }

      public function onSlamImpact(level:int, isFinisher:Boolean = false, onObject:Boolean = false):void
      {
         var lv:Number = Math.max(1, Math.min(10, level));
         var amount:Number = 0.24 + lv * 0.048;
         if (onObject)
         {
            amount += 0.24;
         }
         if (isFinisher)
         {
            amount = Math.max(amount + 0.22, 0.88);
         }
         this.addTrauma(Math.min(1.0, amount), 0.82);
      }

      public function onFurnitureBreak():void
      {
         this.addTrauma(0.68, 0.78);
      }

      public function tick():void
      {
         if (!this.isEnabled() || this._trauma <= 0.001)
         {
            this._trauma = 0;
            this._offsetX = 0;
            this._offsetY = 0;
            this._offsetZ = 0;
            this._lookOffsetX = 0;
            this._lookOffsetY = 0;
            return;
         }

         var shake:Number = this._trauma * this._trauma;
         this._phase += 1.35 + shake * 0.65;

         // Multi-harmonic organic broadcast camera tremor (crisp impact jolt, smooth settle)
         var nx:Number = Math.sin(this._phase * 2.13) * 0.65 + Math.cos(this._phase * 4.71) * 0.35;
         var ny:Number = Math.sin(this._phase * 2.89 + 1.1) * 0.70 + Math.cos(this._phase * 5.37) * 0.30;
         var nz:Number = Math.cos(this._phase * 1.97 + 2.3) * 0.60 + Math.sin(this._phase * 3.83) * 0.40;

         var horizWeight:Number = 1.25 - this._verticalBias * 0.65;
         var vertWeight:Number = 0.45 + this._verticalBias * 0.85;

         this._offsetX = nx * MAX_POS_X * shake * horizWeight;
         this._offsetY = ny * MAX_POS_Y * shake * vertWeight;
         this._offsetZ = nz * MAX_POS_Z * shake;
         this._lookOffsetX = nx * MAX_LOOK_X * shake * horizWeight;
         this._lookOffsetY = ny * MAX_LOOK_Y * shake * vertWeight;

         this._trauma -= TRAUMA_DECAY;
         if (this._trauma < 0)
         {
            this._trauma = 0;
         }
      }

      public function getTrauma():Number
      {
         return this._trauma;
      }

      public function getOffsetX():Number
      {
         return this._offsetX;
      }

      public function getOffsetY():Number
      {
         return this._offsetY;
      }

      public function getOffsetZ():Number
      {
         return this._offsetZ;
      }

      public function getLookOffsetX():Number
      {
         return this._lookOffsetX;
      }

      public function getLookOffsetY():Number
      {
         return this._lookOffsetY;
      }
   }
}
