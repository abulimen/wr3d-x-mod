package wr3d.ui
{
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import wr3d.combat.ILimbDamageService;
   import wr3d.combat.ISignatureFinisherService;
   import wr3d.combat.LimbDamageService;

   /**
    * WWE 2K-style Match HUD Card:
    * - Bold uppercase wrestler name bar + top-left red injury debuff squares
    * - Beveled Health Bar with recoverable-damage trail & Green->Yellow->Orange->Red fill
    * - Hexagonal Signature/Finisher badge + thin Momentum bar + 3 slanted yellow Finisher slots
    * - Integrated 6-zone anatomical body silhouette with live white-gold hit/submission highlight
    */
   public class Wwe2kHud extends Sprite
   {
      private static const COLOR_HEALTHY_SIL:uint = 0x565D68;
      private static const COLOR_YELLOW:uint = 0xF1C40F;
      private static const COLOR_ORANGE:uint = 0xE67E22;
      private static const COLOR_RED_SOLID:uint = 0xE74C3C;
      private static const COLOR_RED_BRIGHT:uint = 0xFF2A2A;
      private static const COLOR_RED_DARK:uint = 0x8E1010;
      private static const COLOR_HIGHLIGHT:uint = 0xFFF59D;
      private static const COLOR_TAPE:uint = 0x00E5FF;

      private var _nameTf:TextField;
      private var _statusTf:TextField;
      private var _pulseTick:int = 0;
      private var _trailRatio:Number = 1.0;

      public function Wwe2kHud()
      {
         super();
         this.mouseEnabled = false;
         this.mouseChildren = false;

         this._nameTf = new TextField();
         this._nameTf.selectable = false;
         this._nameTf.mouseEnabled = false;
         this._nameTf.x = 4;
         this._nameTf.y = 0;
         this._nameTf.width = 148;
         this._nameTf.height = 16;
         this._nameTf.defaultTextFormat = new TextFormat("_sans", 11, 0xFFFFFF, true);
         this.addChild(this._nameTf);

         this._statusTf = new TextField();
         this._statusTf.selectable = false;
         this._statusTf.mouseEnabled = false;
         this._statusTf.x = 58;
         this._statusTf.y = -15;
         this._statusTf.width = 120;
         this._statusTf.height = 15;
         this._statusTf.defaultTextFormat = new TextFormat("_sans", 9, 0xFFE066, true);
         this.addChild(this._statusTf);
      }

      private function zoneFillColor(limbSvc:ILimbDamageService, cyc:int, zone:int):uint
      {
         var highlighted:Boolean = limbSvc.isZoneHighlighted(cyc, zone);
         if (highlighted && ((this._pulseTick >> 1) & 1) == 0)
         {
            return COLOR_HIGHLIGHT;
         }
         if (limbSvc.isZoneInjured(cyc, zone))
         {
            return ((this._pulseTick >> 2) & 1) == 0 ? COLOR_RED_BRIGHT : COLOR_RED_DARK;
         }
         var sev:int = limbSvc.getZoneSeverity(cyc, zone);
         if (sev >= 3) return COLOR_RED_SOLID;
         if (sev == 2) return COLOR_ORANGE;
         if (sev == 1) return COLOR_YELLOW;
         return COLOR_HEALTHY_SIL;
      }

      private function zoneLineColor(limbSvc:ILimbDamageService, cyc:int, zone:int):uint
      {
         if (limbSvc.isZoneHighlighted(cyc, zone))
         {
            return 0xFFFFFF;
         }
         if (limbSvc.getZoneTape(cyc, zone) > 0)
         {
            return COLOR_TAPE;
         }
         return 0xD0D7DE;
      }

      private function drawSlantedSlot(g:Graphics, x:Number, y:Number, w:Number, h:Number, fillColor:uint, alpha:Number):void
      {
         var skew:Number = 4;
         g.beginFill(fillColor, alpha);
         g.moveTo(x + skew, y);
         g.lineTo(x + w + skew, y);
         g.lineTo(x + w, y + h);
         g.lineTo(x, y + h);
         g.lineTo(x + skew, y);
         g.endFill();
      }

      private function drawHexagon(g:Graphics, cx:Number, cy:Number, r:Number, fillColor:uint, borderColor:uint):void
      {
         g.lineStyle(1.4, borderColor, 0.95);
         g.beginFill(fillColor, 0.92);
         for (var i:int = 0; i < 6; i++)
         {
            var ang:Number = (Math.PI / 3) * i - Math.PI / 6;
            var px:Number = cx + Math.cos(ang) * r;
            var py:Number = cy + Math.sin(ang) * r;
            if (i == 0) g.moveTo(px, py);
            else g.lineTo(px, py);
         }
         g.endFill();
      }

      public function update(
         wrestlerName:String,
         hpRatio:Number,
         limbSvc:ILimbDamageService,
         sigFin:ISignatureFinisherService,
         cyc:int
      ):void
      {
         this._pulseTick++;
         if (hpRatio < 0) hpRatio = 0;
         if (hpRatio > 1) hpRatio = 1;

         // Smooth recoverable damage trail behind health bar
         if (this._trailRatio > hpRatio)
         {
            this._trailRatio -= 0.008;
            if (this._trailRatio < hpRatio) this._trailRatio = hpRatio;
         }
         else
         {
            this._trailRatio = hpRatio;
         }

         this._nameTf.text = (wrestlerName != null ? wrestlerName.toUpperCase() : "");

         var sigReady:Boolean = sigFin != null && sigFin.isSignatureReady(cyc);
         var finReady:Boolean = sigFin != null && sigFin.isFinisherReady(cyc);
         var finCount:int = sigFin != null ? sigFin.getStoredFinishers(cyc) : 0;
         var momRatio:Number = sigFin != null ? sigFin.getMomentumRatio(cyc) : 0;

         if (finReady)
         {
            this._statusTf.text = "FINISHER x" + finCount;
         }
         else if (sigReady)
         {
            this._statusTf.text = "SIGNATURE READY";
         }
         else
         {
            this._statusTf.text = "";
         }

         var g:Graphics = this.graphics;
         g.clear();

         // 1. Main dark beveled HUD card backing (190 x 48)
         g.lineStyle(1, 0x2F3744, 0.95);
         g.beginFill(0x141820, 0.88);
         g.drawRect(0, 0, 190, 48);
         g.endFill();

         // Subtle blue-slate top header gradient bar behind name
         g.lineStyle(0, 0, 0);
         g.beginFill(0x1E2E46, 0.78);
         g.drawRect(1, 1, 152, 14);
         g.endFill();

         // 2. Top-left red debuff/injury icon squares (above name bar, like Undertaker '14 screenshot)
         if (limbSvc != null)
         {
            var badgeX:Number = 0;
            var injuredParts:Array = [
               limbSvc.isZoneInjured(cyc, LimbDamageService.ZONE_HEAD),
               limbSvc.isZoneInjured(cyc, LimbDamageService.ZONE_TORSO),
               limbSvc.hasAnyArmInjury(cyc),
               limbSvc.hasAnyLegInjury(cyc)
            ];
            for (var b:int = 0; b < 4; b++)
            {
               if (injuredParts[b])
               {
                  g.lineStyle(1, 0xFFAAAA, 0.9);
                  g.beginFill(0xA81818, 0.95);
                  g.drawRect(badgeX, -15, 13, 13);
                  g.endFill();
                  g.lineStyle(0, 0, 0);
                  g.beginFill(0xFFFFFF, 0.95);
                  if (b == 0) g.drawCircle(badgeX + 6.5, -8.5, 3.2);
                  else if (b == 1) g.drawRect(badgeX + 3.5, -12, 6, 7);
                  else if (b == 2) g.drawRect(badgeX + 2.5, -9.5, 8, 2.5);
                  else g.drawRect(badgeX + 4.5, -12.5, 4, 8);
                  g.endFill();
                  badgeX += 15;
               }
            }
         }

         // 3. Health Bar (x=4, y=16, w=146, h=9)
         var barW:Number = 146;
         g.lineStyle(1, 0x3A4556, 1);
         g.beginFill(0x0B0E14, 0.95);
         g.drawRect(4, 16, barW, 9);
         g.endFill();

         // Recoverable damage trail
         if (this._trailRatio > hpRatio)
         {
            g.lineStyle(0, 0, 0);
            g.beginFill(0x3D4652, 0.9);
            g.drawRect(5, 17, (barW - 2) * this._trailRatio, 7);
            g.endFill();
         }

         // Main health bar fill (Green -> Yellow -> Orange -> Red)
         var hpColor:uint = 0x2ECC71;
         if (hpRatio < 0.15) hpColor = 0xE74C3C;
         else if (hpRatio < 0.35) hpColor = 0xE67E22;
         else if (hpRatio < 0.60) hpColor = 0xF1C40F;

         var fillW:Number = (barW - 2) * hpRatio;
         if (fillW > 0)
         {
            g.lineStyle(0, 0, 0);
            g.beginFill(hpColor, 1.0);
            g.drawRect(5, 17, fillW, 7);
            g.endFill();
            // Crisp white right-edge indicator pip (just like WWE 2K!)
            g.beginFill(0xFFFFFF, 0.95);
            g.drawRect(5 + fillW - 1.5, 17, 1.5, 7);
            g.endFill();
         }

         // 4. Lower section: Hexagonal Special Badge + Momentum bar + 3 Slanted Yellow Finisher Slots
         var hexColor:uint = finReady ? 0xD4AC0D : (sigReady ? 0x00B4D8 : 0x1F5673);
         var hexBorder:uint = finReady ? 0xFFF176 : (sigReady ? 0x80EDFF : 0x5FA8D3);
         this.drawHexagon(g, 16, 36.5, 9, hexColor, hexBorder);

         // Thin Momentum Bar (x=30, y=29, w=120, h=4)
         g.lineStyle(0.8, 0x2D3848, 1);
         g.beginFill(0x0D1117, 0.95);
         g.drawRect(30, 29, 120, 4);
         g.endFill();
         if (momRatio > 0)
         {
            g.lineStyle(0, 0, 0);
            g.beginFill(sigReady ? 0x00E5FF : 0x58A6FF, 1.0);
            g.drawRect(30.5, 29.5, 119 * momRatio, 3);
            g.endFill();
         }

         // 3 Slanted Yellow Finisher Slots (x=30, y=36, 3 slots of 36px each)
         g.lineStyle(0.8, 0x2D3848, 0.95);
         for (var f:int = 0; f < 3; f++)
         {
            var sx:Number = 30 + f * 39;
            var filled:Boolean = (f < finCount);
            this.drawSlantedSlot(g, sx, 36, 34, 8, filled ? 0xFFD60A : 0x1A1F29, filled ? 1.0 : 0.95);
         }

         // 5. Integrated 6-Zone Anatomical Body Silhouette on right edge (x=154..188, y=4..46)
         if (limbSvc != null)
         {
            var ox:Number = 156;
            // 0: HEAD
            g.lineStyle(1.1, this.zoneLineColor(limbSvc, cyc, LimbDamageService.ZONE_HEAD), 1);
            g.beginFill(this.zoneFillColor(limbSvc, cyc, LimbDamageService.ZONE_HEAD), 1);
            g.drawCircle(ox + 16, 8, 4.5);
            g.endFill();

            // 1: TORSO
            g.lineStyle(1.1, this.zoneLineColor(limbSvc, cyc, LimbDamageService.ZONE_TORSO), 1);
            g.beginFill(this.zoneFillColor(limbSvc, cyc, LimbDamageService.ZONE_TORSO), 1);
            g.drawRoundRect(ox + 10.5, 14, 11, 14, 2.5, 2.5);
            g.endFill();

            // 2: LEFT ARM
            g.lineStyle(1.1, this.zoneLineColor(limbSvc, cyc, LimbDamageService.ZONE_LEFT_ARM), 1);
            g.beginFill(this.zoneFillColor(limbSvc, cyc, LimbDamageService.ZONE_LEFT_ARM), 1);
            g.drawRoundRect(ox + 5, 14.5, 4.5, 13, 2, 2);
            g.endFill();

            // 3: RIGHT ARM
            g.lineStyle(1.1, this.zoneLineColor(limbSvc, cyc, LimbDamageService.ZONE_RIGHT_ARM), 1);
            g.beginFill(this.zoneFillColor(limbSvc, cyc, LimbDamageService.ZONE_RIGHT_ARM), 1);
            g.drawRoundRect(ox + 22.5, 14.5, 4.5, 13, 2, 2);
            g.endFill();

            // 4: LEFT LEG
            g.lineStyle(1.1, this.zoneLineColor(limbSvc, cyc, LimbDamageService.ZONE_LEFT_LEG), 1);
            g.beginFill(this.zoneFillColor(limbSvc, cyc, LimbDamageService.ZONE_LEFT_LEG), 1);
            g.drawRoundRect(ox + 10.5, 29, 4.8, 15, 2, 2);
            g.endFill();

            // 5: RIGHT LEG
            g.lineStyle(1.1, this.zoneLineColor(limbSvc, cyc, LimbDamageService.ZONE_RIGHT_LEG), 1);
            g.beginFill(this.zoneFillColor(limbSvc, cyc, LimbDamageService.ZONE_RIGHT_LEG), 1);
            g.drawRoundRect(ox + 16.7, 29, 4.8, 15, 2, 2);
            g.endFill();
         }
      }
   }
}
