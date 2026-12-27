package engineItems
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   
   public class Tools
   {
      
      public static const TO_RADIANS:Number = Math.PI / 180;
      
      public static const TO_DEGREES:Number = 180 / Math.PI;
      
      public function Tools()
      {
         super();
      }
      
      public static function adjustImage(param1:MovieClip, param2:Number, param3:Number, param4:Boolean = false) : void
      {
         var _loc6_:Number = NaN;
         var _loc5_:Rectangle = param1.getBounds(param1);
         if(_loc5_.width > _loc5_.height)
         {
            _loc6_ = param2 / _loc5_.width;
         }
         else
         {
            _loc6_ = param3 / _loc5_.height;
         }
         if(!param4 && _loc6_ > 1)
         {
            param1.x = -_loc5_.x - _loc5_.width * 0.5;
            param1.y = -_loc5_.y - _loc5_.height * 0.5;
            return;
         }
         param1.width *= _loc6_;
         param1.height *= _loc6_;
         param1.x = (-_loc5_.x - _loc5_.width * 0.5) * _loc6_;
         param1.y = (-_loc5_.y - _loc5_.height * 0.5) * _loc6_;
      }
      
      public static function lenght(param1:Number, param2:Number) : Number
      {
         return Math.sqrt(param1 * param1 + param2 * param2);
      }
      
      public static function modifyAngle(param1:Number, param2:Number = 0) : Number
      {
         param1 = (param1 + param2) % 360;
         if(param1 > 180)
         {
            param1 -= 360;
         }
         if(param1 < -180)
         {
            param1 += 360;
         }
         return param1;
      }
      
      public static function clearAllChildren(param1:DisplayObjectContainer) : void
      {
         while(param1.numChildren > 0)
         {
            param1.removeChildAt(0);
         }
      }
   }
}

