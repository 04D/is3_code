package com.pblabs.box2D
{
   import Box2D.Collision.Shapes.b2Shape;
   import Box2D.Collision.b2AABB;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Dynamics.b2Body;
   import Box2D.Dynamics.b2BodyDef;
   import Box2D.Dynamics.b2DebugDraw;
   import Box2D.Dynamics.b2World;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.core.ITickedObject;
   import com.pblabs.engine.core.ObjectType;
   import com.pblabs.engine.debug.Logger;
   import com.pblabs.engine.entity.EntityComponent;
   import com.pblabs.rendering2D.BasicSpatialManager2D;
   import com.pblabs.rendering2D.ISpatialManager2D;
   import com.pblabs.rendering2D.ISpatialObject2D;
   import com.pblabs.rendering2D.RayHitInfo;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Box2DManagerComponent extends EntityComponent implements ITickedObject, ISpatialManager2D
   {
      
      public static var _world:b2World;
      
      protected var _otherItems:BasicSpatialManager2D = new BasicSpatialManager2D();
      
      protected var _scale:Number = 30;
      
      protected var _allowSleep:Boolean = true;
      
      protected var _worldBounds:Rectangle = new Rectangle(-500000,-500000,1000000,1000000);
      
      protected var _gravity:Point = new Point(0,9.81);
      
      public function Box2DManagerComponent()
      {
         super();
      }
      
      public function get scale() : Number
      {
         return this._scale;
      }
      
      public function set scale(param1:Number) : void
      {
         this._scale = param1;
      }
      
      public function get inverseScale() : Number
      {
         return 1 / this._scale;
      }
      
      public function get world() : b2World
      {
         return _world;
      }
      
      public function get allowSleep() : Boolean
      {
         return this._allowSleep;
      }
      
      public function set allowSleep(param1:Boolean) : void
      {
         if(_world)
         {
            Logger.warn(this,"AllowSleep","This property cannot be changed once the world has been created!");
            return;
         }
         this._allowSleep = param1;
      }
      
      public function get gravity() : Point
      {
         return this._gravity;
      }
      
      public function set gravity(param1:Point) : void
      {
         this._gravity = param1;
         if(_world)
         {
            _world.SetGravity(new b2Vec2(param1.x,param1.y));
         }
      }
      
      public function get worldBounds() : Rectangle
      {
         return this._worldBounds;
      }
      
      public function set worldBounds(param1:Rectangle) : void
      {
         if(_world)
         {
            Logger.warn(this,"WorldBounds","This property cannot be changed once the world has been created!");
            return;
         }
         this._worldBounds = param1;
      }
      
      override protected function onAdd() : void
      {
         PBE.processManager.addTickedObject(this);
         this.createWorld();
      }
      
      override protected function onRemove() : void
      {
         var _loc2_:b2Body = null;
         var _loc1_:b2Body = _world.GetBodyList();
         if(_world.m_lock)
         {
            PBE.processManager.schedule(0,this,this.onRemove);
         }
         else
         {
            while(_loc1_)
            {
               _loc2_ = _loc1_.GetNext();
               _world.DestroyBody(_loc1_);
               _loc1_ = _loc2_;
            }
            PBE.processManager.removeTickedObject(this);
         }
      }
      
      public function add(param1:b2BodyDef, param2:* = null, param3:Function = null) : void
      {
         var _loc4_:b2Body = null;
         if(!_world)
         {
            throw new Error("World not initialized.");
         }
         if(_world.m_lock)
         {
            PBE.processManager.schedule(0,param2,this.add,param1,param2,param3);
         }
         else
         {
            _loc4_ = _world.CreateBody(param1);
            if(param3 != null)
            {
               param3.apply(param2,[_loc4_]);
            }
         }
      }
      
      public function remove(param1:b2Body) : void
      {
         if(_world)
         {
            if(_world.m_lock)
            {
               PBE.processManager.schedule(0,this,this.remove,param1);
            }
            else
            {
               _world.DestroyBody(param1);
            }
         }
      }
      
      public function setDebugDrawer(param1:b2DebugDraw) : void
      {
         param1.m_drawScale = this._scale;
         _world.SetDebugDraw(param1);
      }
      
      public function onTick(param1:Number) : void
      {
         _world.Step(param1,10);
      }
      
      public function onInterpolateTick(param1:Number) : void
      {
      }
      
      public function addSpatialObject(param1:ISpatialObject2D) : void
      {
         this._otherItems.addSpatialObject(param1);
      }
      
      public function removeSpatialObject(param1:ISpatialObject2D) : void
      {
         this._otherItems.removeSpatialObject(param1);
      }
      
      public function queryRectangle(param1:Rectangle, param2:ObjectType, param3:Array) : Boolean
      {
         var _loc8_:b2Shape = null;
         var _loc9_:Box2DSpatialComponent = null;
         var _loc4_:b2AABB = new b2AABB();
         _loc4_.lowerBound = b2Vec2.Make(param1.topLeft.x / this.scale,param1.topLeft.y / this.scale);
         _loc4_.upperBound = b2Vec2.Make(param1.bottomRight.x / this.scale,param1.bottomRight.y / this.scale);
         var _loc5_:Array = new Array(1024);
         var _loc6_:int = _world.Query(_loc4_,_loc5_,1024);
         var _loc7_:int = 0;
         if(_loc6_ > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < 1024)
            {
               if(!_loc5_[_loc7_])
               {
                  break;
               }
               _loc8_ = _loc5_[_loc7_] as b2Shape;
               _loc9_ = _loc8_.GetBody().GetUserData() as Box2DSpatialComponent;
               if(PBE.objectTypeManager.doTypesOverlap(_loc9_.collisionType,param2) || param2 == null)
               {
                  param3.push(_loc9_);
               }
               _loc7_++;
            }
         }
         _loc7_ += this._otherItems.queryRectangle(param1,param2,param3) ? 1 : 0;
         return _loc7_ != 0;
      }
      
      public function queryCircle(param1:Point, param2:Number, param3:ObjectType, param4:Array) : Boolean
      {
         var _loc5_:Rectangle = new Rectangle(param1.x - param2 / 2,param1.y - param2 / 2,param2,param2);
         return this.queryRectangle(_loc5_,param3,param4);
      }
      
      public function castRay(param1:Point, param2:Point, param3:ObjectType, param4:RayHitInfo) : Boolean
      {
         return this._otherItems.castRay(param1,param2,param3,param4);
      }
      
      public function getObjectsUnderPoint(param1:Point, param2:Array, param3:ObjectType = null) : Boolean
      {
         var _loc6_:ISpatialObject2D = null;
         var _loc4_:Array = new Array();
         if(!this.queryCircle(param1,0.01,param3,_loc4_))
         {
            return false;
         }
         var _loc5_:Boolean = false;
         for each(_loc6_ in _loc4_)
         {
            if(_loc6_.pointOccupied(param1,param3,PBE.scene))
            {
               param2.push(_loc6_);
               _loc5_ = true;
            }
         }
         return _loc5_;
      }
      
      private function createWorld() : void
      {
         var _loc1_:b2AABB = new b2AABB();
         _loc1_.lowerBound.Set(this._worldBounds.x / this._scale,this._worldBounds.y / this._scale);
         _loc1_.upperBound.Set((this._worldBounds.x + this._worldBounds.width) / this._scale,(this._worldBounds.y + this._worldBounds.height) / this._scale);
         if(!_world)
         {
            _world = new b2World(_loc1_,new b2Vec2(this._gravity.x,this._gravity.y),this._allowSleep);
         }
         _world.SetContactFilter(new ContactFilter());
         _world.SetContactListener(new ContactListener());
      }
   }
}

