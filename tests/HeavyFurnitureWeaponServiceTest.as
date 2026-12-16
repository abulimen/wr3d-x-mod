// @require src/wr3d/physics/WeightPhysicsService.as
// @require src/wr3d/combat/LimbDamageService.as
// @require src/wr3d/combat/HeavyFurnitureWeaponService.as
package
{
   import wr3d.combat.HeavyFurnitureWeaponService;
   import wr3d.combat.LimbDamageService;
   import wr3d.physics.WeightPhysicsService;

   public class HeavyFurnitureWeaponServiceTest
   {
      private function assertTrue(cond:Boolean, msg:String):void
      {
         if (!cond) throw new Error("ASSERTION FAILED: " + msg);
      }

      private function assertEqual(actual:*, expected:*, msg:String):void
      {
         if (actual != expected) throw new Error("ASSERTION FAILED: " + msg + " (expected=" + expected + ", actual=" + actual + ")");
      }

      private function makeHost():Object
      {
         var host:Object = {
            no_plays: 2,
            no_items: 3,
            pActive: [0, 1, 1],
            pAnim: [0, 141, 0],
            pAnimTim: [0, 10, 0],
            pAnimFrame: [0, 0, 0],
            pTransition: [0, 0, 0],
            animID: [0, 0, 0, 0, 0, 0, 0, 0, 0, 100],
            pCarrying: [0, 1, 0],
            pGrappler: [0, 0, 0],
            pX: [0, 0, 18],
            pY: [0, 25.5, 25.5],
            pZ: [0, 0, 0],
            pGround: [0, 25.5, 25.5],
            pA: [0, 90, 270],
            pTravel: [0, 0, 0],
            pTravelA: [0, 0, 0],
            pHealth: [0, 5000, 5000],
            pHP: [0, 200, 200],
            pDT: [0, 0, 0],
            pWalkTim: [0, 5, 0],
            pRun: [0, 1, 0],
            pRunUp: [0, 10, 0],
            pScale: [0, 1.15, 0.85],
            pBuild: [0, 4, 1],
            pStat: [null, [0, 90, 94, 80, 80, 90, 95], [0, 75, 52, 80, 90, 75, 70]],
            iType: [0, 5, 16, 14], // 1=Steel Steps(5), 2=Casket(16), 3=Ambulance(14)
            iCarrier: [0, 1, 0, 0],
            iX: [0, 10, -40, 200],
            iY: [0, 38, 25.5, 0],
            iZ: [0, 0, 0, 0],
            iA: [0, 90, 0, 0],
            iGround: [0, 25.5, 25.5, 0],
            iTravel: [0, 0, 0, 0],
            iTravelA: [0, 0, 0, 0],
            iCarryDepth: [0, 14, 14, 14, 14, 17],
            iCarryA: [0, 90, 90, 90, 90, 90],
            Advance: function(c:int, a:Number, s:Number):void { host.pX[c] += s; },
            AdvanceX: function(a:Number, s:Number):Number { return s; },
            AdvanceZ: function(a:Number, s:Number):Number { return 0; },
            ChangeAnim: function(c:int, a:int):void { host.pAnim[c] = a; },
            SellBackFall: function(c:int):void { host.pAnim[c] = 70; },
            AttackViable: function(c:int):int { return 1; }
         };
         var wp:WeightPhysicsService = new WeightPhysicsService(host);
         var ld:LimbDamageService = new LimbDamageService(host);
         ld.resetWrestler(1);
         ld.resetWrestler(2);
         host.GetWeightPhysics = function():WeightPhysicsService { return wp; };
         host.GetLimbDamageService = function():LimbDamageService { return ld; };
         return host;
      }

      public function testStrengthToMassCarryAndLaunchEnvelope():void
      {
         var host:Object = this.makeHost();
         var svc:HeavyFurnitureWeaponService = new HeavyFurnitureWeaponService(host);

         // Powerhouse P1 (Str 94, heavy) can hoist & launch Steel Steps (item 1) and Casket (item 2)
         this.assertTrue(svc.getCarryTier(1, 1) <= HeavyFurnitureWeaponService.TIER_STRAINED, "powerhouse can carry Steel Steps");
         this.assertTrue(svc.canLaunch(1, 1), "powerhouse is strong enough to launch Steel Steps");
         this.assertEqual(svc.getCarryTier(1, 3), HeavyFurnitureWeaponService.TIER_BLOCKED, "Ambulance is never carryable");

         // Cruiserweight P2 (Str 52, small) can only shove Steps and is blocked on Casket, cannot launch Steps
         this.assertEqual(svc.canLaunch(2, 1), false, "weak cruiserweight cannot launch Steel Steps");
         this.assertEqual(svc.getCarryTier(2, 2), HeavyFurnitureWeaponService.TIER_BLOCKED, "weak cruiserweight cannot lift Casket");
      }

      public function testChargingBatteringRamDealsDoubleChairImpactOncePerSwingWithHitstop():void
      {
         var host:Object = this.makeHost();
         var svc:HeavyFurnitureWeaponService = new HeavyFurnitureWeaponService(host);

         // Charge capacitor via sprinting carry
         for (var i:int = 0; i < 6; i++) { svc.tickMatch(); }
         this.assertTrue(svc.getCapacitor(1) > 0.3, "sprinting while carrying charges momentum capacitor");

         this.assertTrue(svc.startRam(1), "starts charging battering-ram attack");
         var hpBefore:Number = host.pHealth[2];
         for (var t:int = 0; t < 10; t++) { svc.tickMatch(); }

         var dmgDealt:Number = hpBefore - host.pHealth[2];
         this.assertTrue(dmgDealt >= 500 && dmgDealt <= 800, "Steel Steps ram hits once for ~2x steel chair damage (got " + dmgDealt + ")");
         this.assertEqual(host.pAnim[2], 70, "victim knocked down by ram");
         this.assertTrue(svc.consumeHitstopTick(), "heavy Steel Steps ram triggers impact hitstop");
      }

      public function testBallisticLaunchHitsVictimAndParityWatchdogClearsOrphans():void
      {
         var host:Object = this.makeHost();
         host.pX[2] = 28;
         var svc:HeavyFurnitureWeaponService = new HeavyFurnitureWeaponService(host);

         this.assertTrue(svc.launchCarried(1), "powerhouse launches Steel Steps as ballistic projectile");
         this.assertEqual(host.pCarrying[1], 0, "carrier hand released on launch");
         this.assertTrue(svc.isProjectileLocked(1), "anti-juggle lock active while Steps fly");

         var hpBefore:Number = host.pHealth[2];
         for (var f:int = 0; f < 25; f++) { svc.tickMatch(); }
         this.assertTrue(host.pHealth[2] < hpBefore - 300, "launched Steel Steps deal heavy impact damage on hit");

         // Test bidirectional parity watchdog clears orphan carry when wrestler is grappled
         host.pCarrying[1] = 1;
         host.iCarrier[1] = 1;
         host.pGrappler[1] = 2;
         svc.reconcileCarryParity();
         this.assertEqual(host.pCarrying[1], 0, "parity watchdog clears pCarrying on grapple interruption");
         this.assertEqual(host.iCarrier[1], 0, "parity watchdog clears iCarrier on grapple interruption");
      }
   }
}
