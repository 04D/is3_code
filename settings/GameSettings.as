package settings
{
   import flash.geom.Point;
   
   public class GameSettings
   {
      
      public static var maxSkyHeight:int;
      
      public static var maxSpaceHeight:int;
      
      public static var maxMarsHeight:int;
      
      public static var feetSize:Number;
      
      public static var mouseControll:Boolean;
      
      public static const SANTA_SPEED:int = 100;
      
      public static const SANTA_CHANCE:int = 40;
      
      public static const SANTA_RAND_WIDTH:Number = 400;
      
      public static const SANTA_RAND_HEIGHT:Point = new Point(-10000,-13000);
      
      public static const SHOW_START_COMICS:Boolean = true;
      
      public static const SHOW_END_COMICS:Boolean = true;
      
      public static const MAX_SPEED:int = 1250;
      
      public static const CAMERA_ZOOM_MOD:int = 1000;
      
      public static const PX_TO_FT:int = 5;
      
      public static const MONEY_PER_FEET:Number = 0.0007;
      
      public static const MONEY_FOR_HEIGHT_MOD:Number = 0.5;
      
      public static const MONEY_FOR_HEIGHT_SPACE_MOD:Number = 0;
      
      public static const GIFT_REWARD:int = 5;
      
      public static const GIFTS_TO_COMPLETE:int = 1000;
      
      public static const OBSTACLE_SPAWN_DISTANCE:int = 2;
      
      public static const PART_WIDTH:Number = 1000;
      
      public static const PART_HEIGHT:Number = 1000;
      
      public static const DECOR_PARTS_MOD:Number = 1;
      
      public static const OBST_PARTS_MOD:Number = 0.7;
      
      public static const GAME_WIDTH:Number = 600;
      
      public static const GAME_HEIGHT:Number = 540;
      
      public static const SCENE_WIDTH:Number = 600;
      
      public static const SCENE_HEIGHT:Number = 600;
      
      public static const LAYER_BG:int = 1;
      
      public static const LAYER_GROUND:int = 4;
      
      public static const LAYER_DECOR_FAR:int = 2;
      
      public static const LAYER_DECOR_NEAR:int = 10;
      
      public static const LAYER_DECOR_FRONT:int = 100;
      
      public static const LAYER_LAUNCHER:int = 5;
      
      public static const LAYER_BONUSES:int = 15;
      
      public static const LAYER_ROCKET:int = 20;
      
      public static const LAYER_PARTICLES:int = 22;
      
      public static const LAYER_EFFECTS:int = 25;
      
      public static const LAYER_OBJECT:int = 50;
      
      public static const LAYER_SHORM:int = 40;
      
      public static const LAYER_WIND:int = 41;
      
      public static const LAYER_ARROWS:int = 42;
      
      public static const LAYER_LINES:int = 45;
      
      public static const SPACE_RES_MOD:Number = 0.4;
      
      public static const ANGULAR_DAMPING:Number = 1;
      
      public static const MIN_LINEAR_DAMPING:Number = 0.005;
      
      public static const MIN_AIR_RESIST:Number = 0.962;
      
      public static const MAX_AIR_RESIST:Number = 0.99;
      
      public static const HEAD_CENTER_OFFSET:Number = 0.2;
      
      public static const CAMERA_Y_OFFSET:Number = 30;
      
      public static const CAMERA_X_OFFSET:Number = -15;
      
      public static const DELETE_DISTANCE:int = OBSTACLE_SPAWN_DISTANCE * PART_WIDTH * OBST_PARTS_MOD;
      
      public static const ROCKET_POSITION_OFFSET_Y:int = 195;
      
      public static const GROUND_OFFSET:int = 290;
      
      public static const SP_RACE_UP_BONUS_POWER:Number = 15;
      
      public static const SP_RACE_DOWN_BONUS_POWER:Number = 20;
      
      public static const SP_RACE_UP_BONUS_TIME:int = 150;
      
      public static const SP_RACE_DOWN_BONUS_TIME:int = 60;
      
      public static const SOUNDS_DIST:int = 1000;
      
      public static var particlesOn:Boolean = true;
      
      public static var isMusicMuted:Boolean = false;
      
      public function GameSettings()
      {
         super();
      }
   }
}

