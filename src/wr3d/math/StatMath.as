package wr3d.math
{
   /**
    * Pure stateless character-stat progression math extracted from MainTimeline.
    */
   public class StatMath
   {
      public static function PursueStat(current:int, target:int, limit:int):int
      {
         var increment:int = 0;
         if (current < target)
         {
            increment = 1;
         }
         if (current > target)
         {
            increment = -1;
         }
         if (current < target - 10)
         {
            increment = MathUtils.Rnd(2, 4);
         }
         if (current > target + 10)
         {
            increment = -MathUtils.Rnd(2, 4);
         }
         if (current < target - 20)
         {
            increment = MathUtils.Rnd(3, 6);
         }
         if (current > target + 20)
         {
            increment = -MathUtils.Rnd(3, 6);
         }
         if (current < target - 30)
         {
            increment = MathUtils.Rnd(4, 8);
         }
         if (current > target + 30)
         {
            increment = -MathUtils.Rnd(4, 8);
         }
         if (current < target - 40)
         {
            increment = MathUtils.Rnd(5, 10);
         }
         if (current > target + 40)
         {
            increment = -MathUtils.Rnd(5, 10);
         }
         if (limit > 0)
         {
            if (increment > limit)
            {
               increment = limit;
            }
            if (increment < -limit)
            {
               increment = -limit;
            }
         }
         return increment;
      }
   }
}
