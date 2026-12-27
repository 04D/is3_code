package game.events
{
   import flash.events.Event;
   
   public class GameEvent extends Event
   {
      
      public static const FUEL_OVER:String = "fuel_over";
      
      public static const BOOSETRS_OVER:String = "boosetrs_over";
      
      public static const CAMERA_READY:String = "camera_ready";
      
      public static const LANDED:String = "landed";
      
      public static const DESTOYED:String = "destroyed";
      
      public function GameEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

