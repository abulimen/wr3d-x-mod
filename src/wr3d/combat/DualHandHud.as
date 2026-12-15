package wr3d.combat
{
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.text.AntiAliasType;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;

   /**
    * Compact in-match Dual-Hand Item & Grip Stamina HUD pill.
    * Shows [L] / [R] held item names + Grip Stamina bar next to BodyDamageHud,
    * auto-hiding when both hands are empty and Grip Stamina is full.
    */
   public class DualHandHud extends Sprite
   {
      private var _bg:Shape;
      private var _gripFill:Shape;
      private var _leftTf:TextField;
      private var _rightTf:TextField;

      public function DualHandHud()
      {
         super();
         this.mouseEnabled = false;
         this.mouseChildren = false;

         this._bg = new Shape();
         this._bg.graphics.beginFill(0x0A0B10, 0.86);
         this._bg.graphics.lineStyle(1, 0x2E3548, 0.9);
         this._bg.graphics.drawRect(0, 0, 128, 28);
         this._bg.graphics.endFill();
         this.addChild(this._bg);

         this._leftTf = this.makeTf(0xF5B324);
         this._leftTf.x = 4;
         this._leftTf.y = 2;
         this.addChild(this._leftTf);

         this._rightTf = this.makeTf(0xF4F5F7);
         this._rightTf.x = 4;
         this._rightTf.y = 12;
         this.addChild(this._rightTf);

         var track:Shape = new Shape();
         track.graphics.beginFill(0xFFFFFF, 0.14);
         track.graphics.drawRect(4, 23, 120, 3);
         track.graphics.endFill();
         this.addChild(track);

         this._gripFill = new Shape();
         this._gripFill.x = 4;
         this._gripFill.y = 23;
         this.addChild(this._gripFill);
      }

      private function makeTf(col:uint):TextField
      {
         var tf:TextField = new TextField();
         tf.selectable = false;
         tf.mouseEnabled = false;
         tf.antiAliasType = AntiAliasType.ADVANCED;
         tf.autoSize = TextFieldAutoSize.LEFT;
         tf.defaultTextFormat = new TextFormat("_sans", 8, col, true);
         return tf;
      }

      private function itemLabel(host:Object, wId:int):String
      {
         if (wId <= 0) return "--";
         if (host && host.weapName && host.weapType && host.weapName[host.weapType[wId]])
         {
            return String(host.weapName[host.weapType[wId]]).substr(0, 14);
         }
         return "ITEM";
      }

      public function update(host:Object, dh:DualHandItemService, cyc:int):void
      {
         if (dh == null || cyc <= 0)
         {
            this.visible = false;
            return;
         }
         var lId:int = dh.getLeftItem(cyc);
         var rId:int = dh.getRightItem(cyc);
         var grip:Number = dh.getGripStamina(cyc);

         if (lId == 0 && rId == 0 && grip >= 99.5)
         {
            this.visible = false;
            return;
         }
         this.visible = true;
         this._leftTf.text = "L: " + this.itemLabel(host, lId) + (dh.isLeftGuarding(cyc) ? " [GUARD]" : "");
         this._rightTf.text = "R: " + this.itemLabel(host, rId) + (dh.isBusLocked(cyc) ? " [2H]" : "");

         this._gripFill.graphics.clear();
         var col:uint = (grip > 50) ? 0x22C55E : ((grip > 25) ? 0xF5B324 : 0xE11924);
         this._gripFill.graphics.beginFill(col, 1);
         this._gripFill.graphics.drawRect(0, 0, Math.max(2, 120 * (grip / 100)), 3);
         this._gripFill.graphics.endFill();
      }
   }
}
