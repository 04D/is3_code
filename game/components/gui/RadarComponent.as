package game.components.gui
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import flash.geom.Point;
   import game.components.forRocket.ArrowsComponent;
   
   public class RadarComponent extends TickedComponent
   {
      
      public static var objects:Vector.<RadarObject>;
      
      protected var _power:int;
      
      protected var _maxDist:int;
      
      public var displayArrows:Boolean;
      
      public function RadarComponent(param1:int)
      {
         super();
         this._power = param1;
         this._maxDist = 500 + this._power;
         objects = new Vector.<RadarObject>();
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:Point = null;
         var _loc3_:Point = null;
         var _loc5_:ArrowsComponent = null;
         var _loc6_:UIComponent = null;
         var _loc7_:* = 0;
         super.onTick(param1);
         var _loc4_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         if(this.displayArrows)
         {
            _loc5_ = PBE.lookupComponentByName("Rocket","arrows") as ArrowsComponent;
            _loc5_.resetArrows();
         }
         if(this._power > 0)
         {
            _loc6_ = PBE.lookupComponentByName("game","ui") as UIComponent;
            _loc6_.clearRadar();
         }
         if(_loc4_)
         {
            _loc3_ = _loc4_.position;
            _loc7_ = int(objects.length - 1);
            while(_loc7_ >= 0)
            {
               _loc2_ = new Point(objects[_loc7_].position.x - _loc3_.x,objects[_loc7_].position.y - _loc3_.y);
               if(this._power > 0 && _loc2_.length < this._maxDist)
               {
                  _loc2_.normalize(50 * _loc2_.length / this._maxDist);
                  _loc6_.addObjToRadar(objects[_loc7_].type,_loc2_);
               }
               _loc7_--;
            }
            objects.length = 0;
         }
      }
   }
}

