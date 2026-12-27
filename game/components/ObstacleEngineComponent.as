package game.components
{
   import Box2D.Common.Math.b2Vec2;
   import com.pblabs.box2D.Box2DManagerComponent;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import engineItems.Tools;
   import flash.geom.Point;
   import upg_ach_game.BGE;
   
   public class ObstacleEngineComponent extends TickedComponent
   {
      
      public var desiredHeight:Number;
      
      public var stabilize:Number = 0;
      
      public var power:Number = -1;
      
      public function ObstacleEngineComponent()
      {
         super();
      }
      
      public function initStats() : void
      {
         var _loc1_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         if(!_loc1_)
         {
            return;
         }
         if(_loc1_.world.m_lock)
         {
            PBE.processManager.schedule(0,this,this._initStats,_loc1_.gravity);
         }
         else
         {
            this._initStats(_loc1_.gravity);
         }
      }
      
      public function _initStats(param1:Point) : void
      {
         if(!owner)
         {
            return;
         }
         var _loc2_:Box2DSpatialComponent = Box2DSpatialComponent(owner.lookupComponentByName("Spatial"));
         if(_loc2_)
         {
            this.desiredHeight = _loc2_.position.y;
            this.power = _loc2_.body.GetMass() * param1.y;
            _loc2_.body.m_linearDamping = 0.1;
         }
         else
         {
            BGE.log("ERROR: spatial not found in ObstacleEngineComponent.initStats");
         }
      }
      
      override public function onTick(param1:Number) : void
      {
         if(!owner)
         {
            PBE.processManager.removeTickedObject(this);
            return;
         }
         var _loc2_:Box2DSpatialComponent = Box2DSpatialComponent(owner.lookupComponentByName("Spatial"));
         var _loc3_:Point = _loc2_.position;
         if(_loc3_.y > this.desiredHeight)
         {
            this.power * 1.2;
         }
         if(_loc3_.y < this.desiredHeight)
         {
            this.power * 0.8;
         }
         var _loc4_:Number = Tools.modifyAngle(_loc2_.rotation);
         if(this.stabilize > 0 && _loc4_ != 0)
         {
            if(_loc4_ >= -this.stabilize && _loc4_ <= this.stabilize)
            {
               _loc4_ = 0;
            }
            else if(_loc4_ < 0)
            {
               _loc4_ += this.stabilize;
            }
            else
            {
               _loc4_ -= this.stabilize;
            }
            _loc2_.rotation = _loc4_;
         }
         var _loc5_:Point = Point.polar(this.power,-90 * Math.PI / 180);
         var _loc6_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         if(_loc6_.world.m_lock)
         {
            PBE.processManager.schedule(0,this,this._applyForce,new b2Vec2(_loc5_.x,_loc5_.y),_loc2_);
         }
         else
         {
            _loc2_.body.ApplyForce(new b2Vec2(_loc5_.x,_loc5_.y),_loc2_.body.GetWorldCenter());
         }
      }
      
      protected function _applyForce(param1:b2Vec2, param2:Box2DSpatialComponent) : void
      {
         if(Boolean(param2.owner) && Boolean(param2.body))
         {
            param2.body.ApplyForce(param1,param2.body.GetWorldCenter());
         }
      }
   }
}

