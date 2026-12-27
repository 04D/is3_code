package game.components
{
   import Box2D.Common.Math.b2Vec2;
   import com.pblabs.box2D.Box2DManagerComponent;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import flash.geom.Point;
   import game.components.forRocket.GravArrowsComponent;
   
   public class GravitationComponent extends TickedComponent
   {
      
      protected var _dir:int;
      
      protected var _power:Number;
      
      protected var _radius:int;
      
      public function GravitationComponent(param1:Number, param2:int, param3:int = 1)
      {
         super();
         this._dir = param3;
         this._power = param1;
         this._radius = param2;
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:Point = null;
         var _loc3_:Point = null;
         var _loc4_:b2Vec2 = null;
         var _loc6_:Box2DManagerComponent = null;
         var _loc7_:Number = NaN;
         var _loc8_:GravArrowsComponent = null;
         var _loc9_:String = null;
         super.onTick(param1);
         var _loc5_:Box2DSpatialComponent = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         if(_loc5_)
         {
            _loc2_ = _loc5_.position;
         }
         _loc5_ = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         if(_loc5_)
         {
            _loc3_ = _loc5_.position;
            if(this._dir > 0)
            {
               _loc3_.x -= _loc2_.x;
               _loc3_.y -= _loc2_.y;
            }
            else
            {
               _loc3_.x = _loc2_.x - _loc3_.x;
               _loc3_.y = _loc2_.y - _loc3_.y;
            }
            if(_loc3_.length < this._radius)
            {
               _loc6_ = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
               _loc7_ = _loc3_.length / this._radius;
               if(_loc7_ > 0.5)
               {
                  _loc3_.normalize((2 - 2 * _loc7_) * this._power * 0.3);
               }
               else
               {
                  _loc3_.normalize(this._power * 0.3 + (1 - 2 * _loc7_) * this._power * 0.7);
               }
               _loc4_ = new b2Vec2(_loc3_.x,_loc3_.y);
               _loc8_ = PBE.lookupComponentByName("Rocket","gravAr") as GravArrowsComponent;
               if(_loc8_)
               {
                  if(this._dir > 0)
                  {
                     _loc8_.registerInfo(2 - _loc7_,Math.atan2(-_loc3_.y,-_loc3_.x) * 180 / Math.PI,"out");
                  }
                  else
                  {
                     _loc8_.registerInfo(2 - _loc7_,Math.atan2(_loc3_.y,_loc3_.x) * 180 / Math.PI,"in");
                  }
               }
               if(_loc6_.world.m_lock)
               {
                  PBE.processManager.schedule(0,this,this._applyGravity,_loc5_,_loc4_);
               }
               else
               {
                  _loc5_.body.ApplyForce(_loc4_,_loc5_.body.GetWorldCenter());
               }
            }
         }
      }
      
      protected function _applyGravity(param1:Box2DSpatialComponent, param2:b2Vec2) : void
      {
         if(!param1.owner || !param1.body)
         {
            return;
         }
         param1.body.ApplyForce(param2,param1.body.GetWorldCenter());
      }
   }
}

