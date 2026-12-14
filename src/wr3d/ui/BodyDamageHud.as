package wr3d.ui
{
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import wr3d.combat.ILimbDamageService;
   import wr3d.combat.LimbDamageService;

   /**
    * Compact WWE 2K-style 6-zone wrestler body-damage silhouette HUD widget.
    * Attached onto each health meter clip (meter[1] and meter[2]) to show:
    * - Per-zone damage color ramp (Green -> Yellow -> Orange -> Flashing Red)
    * - Cyan outline when a zone has active athletic tape
    * - Crisp callout label (e.g. "L-ARM", "R-LEG") when a zone is formally injured
    */
   public class BodyDamageHud extends Sprite
   {
      private static const COLOR_GREEN:uint = 0x2ECC71;
      private static const COLOR_YELLOW:uint = 0xF1C40F;
      private static const COLOR_ORANGE:uint = 0xE67E22;
      private static const COLOR_RED_SOLID:uint = 0xE74C3C;
      private static const COLOR_RED_BRIGHT:uint = 0xFF2A2A;
      private static const COLOR_RED_DARK:uint = 0x8E1010;
      private static const COLOR_TAPE_OUTLINE:uint = 0x00E5FF;
      private static const COLOR_FLASH_OUTLINE:uint = 0xFFFF66;
      private static const COLOR_BORDER:uint = 0x111111;

      private var _label:TextField;
      private var _pulseTick:int = 0;

      public function BodyDamageHud()
      {
         super();
         this.mouseEnabled = false;
         this.mouseChildren = false;

         this._label = new TextField();
         this._label.selectable = false;
         this._label.mouseEnabled = false;
         this._label.x = 34;
         this._label.y = 8;
         this._label.width = 96;
         this._label.height = 18;
         var tf:TextFormat = new TextFormat("_sans", 10, 0xFF4444, true);
         this._label.defaultTextFormat = tf;
         this._label.text = "";
         this.addChild(this._label);
      }

      private function colorForSeverity(severity:int, injured:Boolean):uint
      {
         if (injured)
         {
            return ((this._pulseTick >> 2) & 1) == 0 ? COLOR_RED_BRIGHT : COLOR_RED_DARK;
         }
         if (severity >= 3)
         {
            return COLOR_RED_SOLID;
         }
         if (severity == 2)
         {
            return COLOR_ORANGE;
         }
         if (severity == 1)
         {
            return COLOR_YELLOW;
         }
         return COLOR_GREEN;
      }

      private function applyZoneLineStyle(g:Graphics, svc:ILimbDamageService, cyc:int, zone:int):void
      {
         var flash:int = svc.getZoneFlash(cyc, zone);
         if (flash > 0)
         {
            var flashCol:uint = ((flash & 1) == 0) ? 0xFFFFFF : COLOR_FLASH_OUTLINE;
            g.lineStyle(2.4, flashCol, 1);
            return;
         }
         var col:uint = svc.getZoneTape(cyc, zone) > 0 ? COLOR_TAPE_OUTLINE : COLOR_BORDER;
         g.lineStyle(1.2, col, 1);
      }

      public function update(svc:ILimbDamageService, cyc:int):void
      {
         if (svc == null || cyc <= 0)
         {
            this.visible = false;
            return;
         }
         this.visible = true;
         this._pulseTick++;

         var g:Graphics = this.graphics;
         g.clear();

         // Subtle dark backing pill behind silhouette
         g.beginFill(0x000000, 0.55);
         g.drawRoundRect(0, 0, 32, 34, 6, 6);
         g.endFill();

         // 0: HEAD (top center circle)
         this.applyZoneLineStyle(g, svc, cyc, LimbDamageService.ZONE_HEAD);
         g.beginFill(this.colorForSeverity(svc.getZoneSeverity(cyc, LimbDamageService.ZONE_HEAD), svc.isZoneInjured(cyc, LimbDamageService.ZONE_HEAD)), 1);
         g.drawCircle(16, 6, 3.8);
         g.endFill();

         // 1: TORSO / BACK (center chest)
         this.applyZoneLineStyle(g, svc, cyc, LimbDamageService.ZONE_TORSO);
         g.beginFill(this.colorForSeverity(svc.getZoneSeverity(cyc, LimbDamageService.ZONE_TORSO), svc.isZoneInjured(cyc, LimbDamageService.ZONE_TORSO)), 1);
         g.drawRoundRect(11.5, 11, 9, 10, 2, 2);
         g.endFill();

         // 2: LEFT ARM
         this.applyZoneLineStyle(g, svc, cyc, LimbDamageService.ZONE_LEFT_ARM);
         g.beginFill(this.colorForSeverity(svc.getZoneSeverity(cyc, LimbDamageService.ZONE_LEFT_ARM), svc.isZoneInjured(cyc, LimbDamageService.ZONE_LEFT_ARM)), 1);
         g.drawRoundRect(6.5, 11.5, 3.8, 10, 2, 2);
         g.endFill();

         // 3: RIGHT ARM
         this.applyZoneLineStyle(g, svc, cyc, LimbDamageService.ZONE_RIGHT_ARM);
         g.beginFill(this.colorForSeverity(svc.getZoneSeverity(cyc, LimbDamageService.ZONE_RIGHT_ARM), svc.isZoneInjured(cyc, LimbDamageService.ZONE_RIGHT_ARM)), 1);
         g.drawRoundRect(21.7, 11.5, 3.8, 10, 2, 2);
         g.endFill();

         // 4: LEFT LEG
         this.applyZoneLineStyle(g, svc, cyc, LimbDamageService.ZONE_LEFT_LEG);
         g.beginFill(this.colorForSeverity(svc.getZoneSeverity(cyc, LimbDamageService.ZONE_LEFT_LEG), svc.isZoneInjured(cyc, LimbDamageService.ZONE_LEFT_LEG)), 1);
         g.drawRoundRect(11.2, 22, 4.1, 10.5, 2, 2);
         g.endFill();

         // 5: RIGHT LEG
         this.applyZoneLineStyle(g, svc, cyc, LimbDamageService.ZONE_RIGHT_LEG);
         g.beginFill(this.colorForSeverity(svc.getZoneSeverity(cyc, LimbDamageService.ZONE_RIGHT_LEG), svc.isZoneInjured(cyc, LimbDamageService.ZONE_RIGHT_LEG)), 1);
         g.drawRoundRect(16.7, 22, 4.1, 10.5, 2, 2);
         g.endFill();

         svc.tickZoneFlashes(cyc);

         var summary:String = svc.getInjuredSummaryLabel(cyc);
         if (summary != "")
         {
            this._label.text = summary + " INJ";
            this._label.visible = true;
         }
         else
         {
            this._label.text = "";
            this._label.visible = false;
         }
      }
   }
}
