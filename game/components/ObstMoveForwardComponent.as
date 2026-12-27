package game.components
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.components.TickedComponent;
   import engineItems.Tools;
   import flash.geom.Point;
   
   public class ObstMoveForwardComponent extends TickedComponent
   {
      
      protected var _speed:Number;
      
      public function ObstMoveForwardComponent(param1:Number)
      {
         super();
         this._speed = param1;
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:Box2DSpatialComponent = null;
         var _loc3_:Number = NaN;
         var _loc4_:Point = null;
         var _loc5_:Point = null;
         super.onTick(param1);
         if(owner)
         {
            _loc2_ = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
            if(_loc2_)
            {
               _loc3_ = _loc2_.rotation;
               _loc4_ = Point.polar(this._speed,_loc3_ * Tools.TO_RADIANS);
               _loc5_ = _loc2_.linearVelocity;
               _loc5_.x += _loc4_.x;
               _loc5_.y += _loc4_.y;
               _loc2_.linearVelocity = _loc5_;
            }
         }
      }
   }
}

