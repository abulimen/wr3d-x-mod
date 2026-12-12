package
{
   public class GameVer
   {
       
      
      public var gamever:String;
      
      public function GameVer()
      {
         super();
         gamever = "INIMEG YB DOM";
      }
      
      public function getVer() : String
      {
         return revString(gamever);
      }
      
      private function revString(input:String) : String
      {
         var reversed:String = "";
         var i:int = input.length - 1;
         while(i >= 0)
         {
            reversed += input.charAt(i);
            i--;
         }
         return reversed;
      }
   }
}
