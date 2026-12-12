package wr3d.math
{
   /**
    * Pure stateless angle, trigonometry, and directional projection utilities
    * extracted from MainTimeline.
    */
   public class AngleMath
   {
      public static const PI:Number = 3.141592653589793;

      public static function LookAngle(sourceX:Number, sourceZ:Number, targetX:Number, targetZ:Number):int
      {
         var distanceX:Number = targetX - sourceX;
         var distanceZ:Number = sourceZ - targetZ;
         var angle:Number = 180 / PI * Math.atan2(distanceZ, distanceX);
         return int(CleanAngle(Math.round(angle + 90)));
      }

      public static function CleanAngle(angle:Number):Number
      {
         while (angle < 0 || angle >= 360)
         {
            if (angle >= 360)
            {
               angle -= 360;
            }
            if (angle < 0)
            {
               angle += 360;
            }
         }
         return angle;
      }

      public static function PursueAngle(currentAngle:Number, targetAngle:Number, transition:int):Number
      {
         CleanAngle(currentAngle);
         CleanAngle(targetAngle);
         if (targetAngle > currentAngle + 180)
         {
            targetAngle -= 360;
         }
         if (targetAngle < currentAngle - 180)
         {
            targetAngle += 360;
         }
         if (transition < 1)
         {
            transition = 1;
         }
         var angleChange:Number = (targetAngle - currentAngle) / transition;
         currentAngle += angleChange;
         if (currentAngle >= targetAngle - 0.5 && currentAngle <= targetAngle + 0.5)
         {
            currentAngle = targetAngle;
         }
         return CleanAngle(currentAngle);
      }

      public static function AngleTurn(currentAngle:Number, targetAngle:Number):Number
      {
         CleanAngle(currentAngle);
         CleanAngle(targetAngle);
         if (targetAngle > currentAngle + 180)
         {
            targetAngle -= 360;
         }
         if (targetAngle < currentAngle - 180)
         {
            targetAngle += 360;
         }
         var angleChange:Number = targetAngle - currentAngle;
         if (angleChange < 0)
         {
            angleChange = -1;
         }
         if (angleChange > 0)
         {
            angleChange = 1;
         }
         if (currentAngle >= targetAngle - 0.5 && currentAngle <= targetAngle + 0.5)
         {
            angleChange = 0;
         }
         return angleChange;
      }

      public static function AngleDistance(currentAngle:Number, targetAngle:Number):Number
      {
         CleanAngle(currentAngle);
         CleanAngle(targetAngle);
         if (targetAngle > currentAngle + 180)
         {
            targetAngle -= 360;
         }
         if (targetAngle < currentAngle - 180)
         {
            targetAngle += 360;
         }
         return Math.abs(targetAngle - currentAngle);
      }

      public static function SnapAngle(baseAngle:Number, angle:Number):Number
      {
         var snap:Number = angle;
         if (AngleDistance(angle, baseAngle + 0) <= 45)
         {
            snap = baseAngle + 0;
         }
         if (AngleDistance(angle, baseAngle + 90) <= 45)
         {
            snap = baseAngle + 90;
         }
         if (AngleDistance(angle, baseAngle + 180) <= 45)
         {
            snap = baseAngle + 180;
         }
         if (AngleDistance(angle, baseAngle + 270) <= 45)
         {
            snap = baseAngle + 270;
         }
         return snap;
      }

      public static function AdvanceX(angle:Number, distance:Number):Number
      {
         return Math.cos((angle - 90) * (PI / 180)) * distance;
      }

      public static function AdvanceY(angle:Number, distance:Number):Number
      {
         return Math.sin((angle - 90) * (PI / 180)) * distance;
      }

      public static function AdvanceZ(angle:Number, distance:Number):Number
      {
         return Math.sin((angle - 90) * (PI / 180)) * -distance;
      }

      public static function AngleEdgeX(baseX:Number, baseZ:Number, topX:Number, topZ:Number, currentZ:Number):Number
      {
         var maxDistance:Number = MathUtils.GetDifference(baseZ, topZ);
         var currentDistance:Number = MathUtils.GetDifference(currentZ, topZ);
         var factor:Number = currentDistance / maxDistance;
         var maxCut:Number = topX - baseX;
         return topX - maxCut * factor;
      }

      public static function AngleEdgeZ(baseX:Number, baseZ:Number, topX:Number, topZ:Number, currentX:Number):Number
      {
         var maxDistance:Number = MathUtils.GetDifference(baseX, topX);
         var currentDistance:Number = MathUtils.GetDifference(currentX, topX);
         var factor:Number = currentDistance / maxDistance;
         var maxCut:Number = topZ - baseZ;
         return topZ - maxCut * factor;
      }
   }
}
