package info.unlocks.misc
{
   public class UnlockableData
   {
      
      public static const PART:int = 0;
      
      public static const UPGR:int = 1;
      
      public static const MISSION:int = 2;
      
      public static const GROUP:int = 3;
      
      public var data:Object;
      
      public var type:int;
      
      public function UnlockableData(param1:int, param2:Object)
      {
         super();
         this.type = param1;
         this.data = param2;
      }
   }
}

