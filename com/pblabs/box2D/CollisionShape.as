package com.pblabs.box2D
{
   import Box2D.Collision.Shapes.b2ShapeDef;
   import flash.geom.Point;
   
   public class CollisionShape
   {
      
      protected var _parent:Box2DSpatialComponent = null;
      
      private var _isTrigger:Boolean = false;
      
      private var _density:Number = 1;
      
      private var _friction:Number = 0;
      
      private var _restitution:Number = 0;
      
      public function CollisionShape()
      {
         super();
      }
      
      public function get density() : Number
      {
         return this._density;
      }
      
      public function set density(param1:Number) : void
      {
         this._density = param1;
         if(this._parent)
         {
            this._parent.buildCollisionShapes();
         }
      }
      
      public function get friction() : Number
      {
         return this._friction;
      }
      
      public function set friction(param1:Number) : void
      {
         this._friction = param1;
         if(this._parent)
         {
            this._parent.buildCollisionShapes();
         }
      }
      
      public function get restitution() : Number
      {
         return this._restitution;
      }
      
      public function set restitution(param1:Number) : void
      {
         this._restitution = param1;
         if(this._parent)
         {
            this._parent.buildCollisionShapes();
         }
      }
      
      public function get isTrigger() : Boolean
      {
         return this._isTrigger;
      }
      
      public function set isTrigger(param1:Boolean) : void
      {
         this._isTrigger = param1;
         if(this._parent)
         {
            this._parent.buildCollisionShapes();
         }
      }
      
      public function createShape(param1:Box2DSpatialComponent) : b2ShapeDef
      {
         this._parent = param1;
         var _loc2_:b2ShapeDef = this.doCreateShape();
         _loc2_.friction = this._friction;
         _loc2_.density = this._density;
         _loc2_.restitution = this._restitution;
         _loc2_.isSensor = this._isTrigger;
         _loc2_.userData = param1;
         if(param1.collisionType)
         {
            _loc2_.filter.categoryBits = param1.collisionType.bits;
         }
         if(param1.collidesWithTypes)
         {
            _loc2_.filter.maskBits = param1.collidesWithTypes.bits;
         }
         return _loc2_;
      }
      
      protected function doCreateShape() : b2ShapeDef
      {
         return new b2ShapeDef();
      }
      
      public function resize(param1:Point, param2:Point, param3:Boolean = false) : void
      {
      }
      
      public function get minY() : Number
      {
         return 0;
      }
      
      public function get maxY() : Number
      {
         return 0;
      }
      
      public function get minX() : Number
      {
         return 0;
      }
      
      public function get maxX() : Number
      {
         return 0;
      }
      
      public function shift(param1:Point) : void
      {
      }
      
      public function resetCenter(param1:Point) : void
      {
      }
   }
}

