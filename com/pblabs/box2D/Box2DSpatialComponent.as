package com.pblabs.box2D
{
   import Box2D.Collision.Shapes.b2MassData;
   import Box2D.Collision.Shapes.b2Shape;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Dynamics.b2Body;
   import Box2D.Dynamics.b2BodyDef;
   import com.pblabs.engine.PBUtil;
   import com.pblabs.engine.core.ObjectType;
   import com.pblabs.engine.debug.Logger;
   import com.pblabs.engine.entity.EntityComponent;
   import com.pblabs.rendering2D.IMobileSpatialObject2D;
   import com.pblabs.rendering2D.IScene2D;
   import com.pblabs.rendering2D.RayHitInfo;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Box2DSpatialComponent extends EntityComponent implements IMobileSpatialObject2D
   {
      
      private var _manager:Box2DManagerComponent = null;
      
      private var _collisionType:ObjectType = null;
      
      private var _collidesWithTypes:ObjectType = null;
      
      private var _size:Point = new Point(10,10);
      
      private var _canMove:Boolean = true;
      
      private var _canRotate:Boolean = true;
      
      private var _linearVelocity:Point = new Point(0,0);
      
      private var _angularVelocity:Number = 0;
      
      private var _canSleep:Boolean = true;
      
      private var _collisionShapes:Array = null;
      
      private var _collidesContinuously:Boolean = false;
      
      private var _body:b2Body = null;
      
      private var _bodyDef:b2BodyDef = new b2BodyDef();
      
      public function Box2DSpatialComponent()
      {
         super();
      }
      
      public function get spatialManager() : Box2DManagerComponent
      {
         return this._manager;
      }
      
      public function set spatialManager(param1:Box2DManagerComponent) : void
      {
         if(this._body)
         {
            Logger.warn(this,"set Manager","The manager can only be set before the component is registered.");
            return;
         }
         this._manager = param1;
      }
      
      public function get manager() : Box2DManagerComponent
      {
         Logger.warn(this,"get manager","manager is deprecated; switch to spatialManager.");
         return this.spatialManager;
      }
      
      public function set manager(param1:Box2DManagerComponent) : void
      {
         this.spatialManager = param1;
         Logger.warn(this,"set manager","manager is deprecated; switch to spatialManager.");
      }
      
      public function get body() : b2Body
      {
         return this._body;
      }
      
      public function get objectMask() : ObjectType
      {
         return this._collidesWithTypes;
      }
      
      public function get worldExtents() : Rectangle
      {
         return new Rectangle(this.position.x - this.size.x * 0.5,this.position.y - this.size.y * 0.5,this.size.x,this.size.y);
      }
      
      public function castRay(param1:Point, param2:Point, param3:ObjectType, param4:RayHitInfo) : Boolean
      {
         return false;
      }
      
      public function pointOccupied(param1:Point, param2:ObjectType, param3:IScene2D) : Boolean
      {
         return this.worldExtents.containsPoint(param1);
      }
      
      public function get collisionType() : ObjectType
      {
         return this._collisionType;
      }
      
      public function set collisionType(param1:ObjectType) : void
      {
         this._collisionType = param1;
         if(this._body)
         {
            this.buildCollisionShapes();
         }
      }
      
      public function get collidesWithTypes() : ObjectType
      {
         return this._collidesWithTypes;
      }
      
      public function set collidesWithTypes(param1:ObjectType) : void
      {
         this._collidesWithTypes = param1;
         if(this._body)
         {
            this.buildCollisionShapes();
         }
      }
      
      public function get position() : Point
      {
         var _loc1_:b2Vec2 = null;
         if(this._body)
         {
            _loc1_ = this._body.GetPosition();
            return new Point(_loc1_.x * this._manager.scale,_loc1_.y * this._manager.scale);
         }
         return new Point(this._bodyDef.position.x,this._bodyDef.position.y);
      }
      
      public function set position(param1:Point) : void
      {
         var _loc2_:b2Vec2 = new b2Vec2(param1.x,param1.y);
         this._bodyDef.position = _loc2_;
         if(this._body)
         {
            _loc2_.Multiply(this._manager.inverseScale);
            this._body.SetXForm(_loc2_,this._body.GetAngle());
         }
      }
      
      public function get rotation() : Number
      {
         var _loc1_:Number = this._bodyDef.angle;
         if(this._body)
         {
            _loc1_ = this._body.GetAngle();
         }
         return PBUtil.getDegreesFromRadians(_loc1_);
      }
      
      public function set rotation(param1:Number) : void
      {
         var _loc2_:Number = PBUtil.getRadiansFromDegrees(param1);
         this._bodyDef.angle = _loc2_;
         if(this._body)
         {
            this._body.SetXForm(this._body.GetPosition(),_loc2_);
         }
      }
      
      public function get size() : Point
      {
         return this._size;
      }
      
      public function set size(param1:Point) : void
      {
         this._size = param1;
         if(this._body)
         {
            this.buildCollisionShapes();
         }
      }
      
      public function get linearVelocity() : Point
      {
         var _loc1_:b2Vec2 = null;
         if(this._body)
         {
            _loc1_ = this._body.GetLinearVelocity();
            this._linearVelocity.x = _loc1_.x * this._manager.scale;
            this._linearVelocity.y = _loc1_.y * this._manager.scale;
         }
         return this._linearVelocity;
      }
      
      public function set linearVelocity(param1:Point) : void
      {
         var _loc2_:b2Vec2 = null;
         this._linearVelocity = param1;
         if(this._body)
         {
            _loc2_ = new b2Vec2(param1.x * this._manager.inverseScale,param1.y * this._manager.inverseScale);
            this._body.SetLinearVelocity(_loc2_);
         }
      }
      
      public function get angularVelocity() : Number
      {
         var _loc1_:Number = NaN;
         if(this._body)
         {
            _loc1_ = this._body.GetAngularVelocity();
            this._angularVelocity = PBUtil.getDegreesFromRadians(_loc1_);
         }
         return this._angularVelocity;
      }
      
      public function set angularVelocity(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         this._angularVelocity = param1;
         if(this._body)
         {
            _loc2_ = PBUtil.getRadiansFromDegrees(param1);
            this._body.SetAngularVelocity(_loc2_);
         }
      }
      
      public function get canMove() : Boolean
      {
         return this._canMove;
      }
      
      public function set canMove(param1:Boolean) : void
      {
         this._canMove = param1;
         if(this._body)
         {
            this.updateMass();
         }
      }
      
      public function get canRotate() : Boolean
      {
         return this._canRotate;
      }
      
      public function set canRotate(param1:Boolean) : void
      {
         this._canRotate = param1;
         if(this._body)
         {
            this.updateMass();
         }
      }
      
      public function get canSleep() : Boolean
      {
         return this._canSleep;
      }
      
      public function set canSleep(param1:Boolean) : void
      {
         this._canSleep = param1;
         this._bodyDef.allowSleep = param1;
         if(this._body)
         {
            this._body.AllowSleeping(param1);
         }
      }
      
      public function get collidesContinuously() : Boolean
      {
         if(this._body)
         {
            return this._body.IsBullet();
         }
         return this._bodyDef.isBullet;
      }
      
      public function set collidesContinuously(param1:Boolean) : void
      {
         this._bodyDef.isBullet = param1;
         if(this._body)
         {
            this._body.SetBullet(param1);
         }
      }
      
      public function get collisionShapes() : Array
      {
         return this._collisionShapes;
      }
      
      public function set collisionShapes(param1:Array) : void
      {
         this._collisionShapes = param1;
         if(this._body)
         {
            this.buildCollisionShapes();
         }
      }
      
      public function buildCollisionShapes() : void
      {
         var _loc2_:b2Shape = null;
         var _loc3_:CollisionShape = null;
         if(!this._body)
         {
            Logger.warn(this,"buildCollisionShapes","Cannot build collision shapes prior to registration.");
            return;
         }
         var _loc1_:b2Shape = this._body.GetShapeList();
         while(_loc1_)
         {
            _loc2_ = _loc1_.m_next;
            this._body.DestroyShape(_loc1_);
            _loc1_ = _loc2_;
         }
         if(this._collisionShapes)
         {
            for each(_loc3_ in this._collisionShapes)
            {
               this._body.CreateShape(_loc3_.createShape(this));
            }
         }
         this.updateMass();
      }
      
      public function updateMass() : void
      {
         var _loc1_:b2MassData = null;
         this._body.SetMassFromShapes();
         if(!this._canMove || !this._canRotate)
         {
            _loc1_ = new b2MassData();
            _loc1_.center = this._body.GetLocalCenter();
            if(this._canMove)
            {
               _loc1_.mass = this._body.GetMass();
            }
            else
            {
               _loc1_.mass = 0;
            }
            if(this._canRotate)
            {
               _loc1_.I = this._body.GetInertia();
            }
            else
            {
               _loc1_.I = 0;
            }
            this._body.SetMass(_loc1_);
         }
      }
      
      override protected function onAdd() : void
      {
         if(!this._manager)
         {
            Logger.warn(this,"onAdd","A Box2DSpatialComponent cannot be registered without a manager.");
            return;
         }
         this._bodyDef.position.Multiply(this._manager.inverseScale);
         this._manager.add(this._bodyDef,this,function(param1:b2Body):void
         {
            _body = param1;
            _body.SetUserData(this);
            _bodyDef.position.Multiply(_manager.scale);
            linearVelocity = _linearVelocity;
            angularVelocity = _angularVelocity;
            buildCollisionShapes();
         });
      }
      
      override protected function onRemove() : void
      {
         this._manager.remove(this._body);
         this._body = null;
      }
   }
}

