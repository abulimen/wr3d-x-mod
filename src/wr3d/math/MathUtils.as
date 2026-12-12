package wr3d.math
{
   import flash.filesystem.File;

   /**
    * Pure stateless math, randomness, array, and file-check utilities
    * extracted from MainTimeline.
    */
   public class MathUtils
   {
      public static function Rnd(min:int, max:int):int
      {
         var returner:int = Math.round(Math.random() * (max - min));
         return returner + min;
      }

      public static function RndOr(optionA:Number, optionB:Number):Number
      {
         if (Math.round(Math.random()) == 0)
         {
            return optionA;
         }
         return optionB;
      }

      public static function RandomDecimal(min:Number, max:Number):Number
      {
         var returner:Number = Math.random() * (max - min);
         return returner + min;
      }

      public static function RndDec(min:Number, max:Number):Number
      {
         var returner:Number = Math.random() * (max - min);
         return returner + min;
      }

      public static function FindHighest(numA:Number, numB:Number):Number
      {
         if (numB > numA)
         {
            return numB;
         }
         return numA;
      }

      public static function FindLowest(numA:Number, numB:Number):Number
      {
         if (numB < numA)
         {
            return numB;
         }
         return numA;
      }

      public static function GetDifference(numA:Number, numB:Number):Number
      {
         if (numB >= numA)
         {
            return numB - numA;
         }
         return numA - numB;
      }

      public static function GetDistance(sourceX:Number, sourceY:Number, destX:Number, destY:Number):Number
      {
         var diffX:Number = Math.abs(destX - sourceX);
         var diffY:Number = Math.abs(destY - sourceY);
         if (diffX > diffY)
         {
            return diffX;
         }
         return diffY;
      }

      public static function GetCentre(numA:Number, numB:Number):Number
      {
         return (numA + numB) / 2;
      }

      public static function Reached(current:Number, target:Number, range:Number):Boolean
      {
         var satisfied:Boolean = false;
         if (current >= target - range && current <= target + range)
         {
            satisfied = true;
         }
         return satisfied;
      }

      public static function ReachedCord(sX:Number, sY:Number, tX:Number, tY:Number, range:Number):Boolean
      {
         var satisfied:Boolean = false;
         if (sX >= tX - range && sX <= tX + range && sY >= tY - range && sY <= tY + range)
         {
            satisfied = true;
         }
         return satisfied;
      }

      public static function SmoothTransition(currentValue:Number, targetValue:Number, transition:int):Number
      {
         if (transition < 1)
         {
            transition = 1;
         }
         var valueChange:Number = (targetValue - currentValue) / transition;
         currentValue += valueChange;
         if (currentValue >= targetValue - 0.1 && currentValue <= targetValue + 0.1)
         {
            currentValue = targetValue;
         }
         return currentValue;
      }

      public static function PercentOf(num:Number, percent:Number):Number
      {
         return num / 100 * percent;
      }

      public static function GetPercent(numA:Number, numB:Number):Number
      {
         return numA / numB * 100;
      }

      public static function RoundOff(num:Number, degree:int):Number
      {
         return Math.round(num / degree) * degree;
      }

      public static function DecimalPlace(num:Number, places:int):Number
      {
         return Math.round(num * places) / places;
      }

      public static function FindInArray(array:Array, val:*):int
      {
         var found:int = 0;
         for (var i:int = 0; i <= array.length - 1; ++i)
         {
            if (array[i] == val)
            {
               found = 1;
            }
         }
         return found;
      }

      public static function RndArray(array:Array, min:int):*
      {
         return array[Rnd(min, array.length - 1)];
      }

      public static function FileExists(path:String):int
      {
         var fileCheck:File = File.applicationDirectory.resolvePath(path);
         if (fileCheck.exists)
         {
            return 1;
         }
         return 0;
      }

      public static function PursueInt(currentValue:int, targetValue:int, transition:int, min:int):int
      {
         var speeder:int = Math.round((targetValue - currentValue) / transition);
         if (min >= 10)
         {
            speeder = int(RoundOff(speeder, 10));
         }
         if (min >= 100)
         {
            speeder = int(RoundOff(speeder, 100));
         }
         if (min >= 1000)
         {
            speeder = int(RoundOff(speeder, 1000));
         }
         if (currentValue < targetValue && speeder < min)
         {
            speeder = min;
         }
         if (currentValue > targetValue && speeder > -min)
         {
            speeder = -min;
         }
         currentValue += speeder;
         if (currentValue > targetValue - min && currentValue < targetValue + min)
         {
            currentValue = targetValue;
         }
         return currentValue;
      }
   }
}
