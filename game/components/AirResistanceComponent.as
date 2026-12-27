package game.components
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.components.TickedComponent;
   import flash.geom.Point;
   import settings.GameSettings;
   
   public class AirResistanceComponent extends TickedComponent
   {
      
      public var _resist:Number;
      
      public var _inSpace:Boolean = false;
      
      protected const ROTATION:Number = 8;
      
      public function AirResistanceComponent(param1:Number)
      {
         super();
         this._resist = param1;
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc3_:Point = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc2_:Box2DSpatialComponent = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         if(_loc2_)
         {
            _loc3_ = _loc2_.linearVelocity;
            _loc4_ = _loc3_.length;
            if(this._inSpace)
            {
               _loc3_.normalize(_loc4_ * this._resist);
            }
            else
            {
               _loc5_ = (_loc3_.y + _loc4_) / (2 * _loc4_);
               _loc3_.normalize(_loc4_ * (this._resist + _loc5_ * (GameSettings.MAX_AIR_RESIST - this._resist)));
            }
            _loc2_.linearVelocity = _loc3_;
         }
      }
   }
}

