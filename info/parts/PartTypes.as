package info.parts
{
   public class PartTypes
   {
      
      public static const HEAD:String = "head";
      
      public static const BODY:String = "body";
      
      public static const ENGINES:String = "engines";
      
      public static const FINS:String = "fins";
      
      public static const BOOSTERS:String = "boosters";
      
      public static const MISC:String = "misc";
      
      public static const MISC2:String = "misc2";
      
      public function PartTypes()
      {
         super();
      }
      
      public static function getMainStats(param1:String) : Vector.<String>
      {
         var _loc2_:Vector.<String> = new Vector.<String>();
         _loc2_.push(PartStats.WEIGHT);
         switch(param1)
         {
            case HEAD:
               _loc2_.push(PartStats.MAX_SLOTS);
               _loc2_.push(PartStats.HP);
               _loc2_.push(PartStats.H_POWER);
               _loc2_.push(PartStats.H_FUEL);
               break;
            case BODY:
               _loc2_.push(PartStats.FUEL);
               _loc2_.push(PartStats.POWER);
               break;
            case ENGINES:
               _loc2_.push(PartStats.POWER);
               break;
            case FINS:
               _loc2_.push(PartStats.MANUER);
               break;
            case BOOSTERS:
               _loc2_.push(PartStats.B_POWER);
               _loc2_.push(PartStats.B_FUEL);
               break;
            case MISC2:
            case MISC:
               _loc2_.push(PartStats.SLOTS);
         }
         return _loc2_;
      }
      
      public static function getAdditionalStats(param1:String) : Vector.<String>
      {
         var _loc2_:Vector.<String> = new Vector.<String>();
         switch(param1)
         {
            case HEAD:
               _loc2_.push(PartStats.ARMOR);
               break;
            case BODY:
               _loc2_.push(PartStats.HP);
               _loc2_.push(PartStats.ARMOR);
               break;
            case ENGINES:
               _loc2_.push(PartStats.B_FUEL_COST);
               break;
            case FINS:
               _loc2_.push(PartStats.MANUER);
               break;
            case BOOSTERS:
               _loc2_.push(PartStats.B_POWER);
               _loc2_.push(PartStats.B_FUEL);
               break;
            case MISC2:
            case MISC:
               _loc2_.push(PartStats.SLOTS);
         }
         return _loc2_;
      }
   }
}

