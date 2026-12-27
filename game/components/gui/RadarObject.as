package game.components.gui
{
   import flash.geom.Point;
   
   public class RadarObject
   {
      
      public static const MONEY:int = 1;
      
      public static const FUEL:int = 2;
      
      public static const REPAIR:int = 3;
      
      public static const OBSTACLE:int = 4;
      
      public static const SPEED_UP:int = 5;
      
      public static const UFO:int = 6;
      
      public static const GIFT:int = 7;
      
      public static const UNKNOWN:int = 10;
      
      public static const SHOCK:int = 12;
      
      public var type:int;
      
      public var position:Point;
      
      public function RadarObject()
      {
         super();
      }
   }
}

