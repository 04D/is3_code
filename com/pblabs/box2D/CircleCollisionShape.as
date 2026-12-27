package com.pblabs.box2D
{
   import Box2D.Collision.Shapes.b2CircleDef;
   import Box2D.Collision.Shapes.b2ShapeDef;
   import Box2D.Common.Math.b2Vec2;
   import flash.geom.Point;
   
   public class CircleCollisionShape extends CollisionShape
   {
      
      private var _radius:Number = 1;
      
      private var _offset:Point = new Point(0,0);
      
      public function CircleCollisionShape()
      {
         super();
      }
      
      public function get radius() : Number
      {
         return this._radius;
      }
      
      public function set radius(param1:Number) : void
      {
         this._radius = param1;
         if(_parent)
         {
            _parent.buildCollisionShapes();
         }
      }
      
      public function get offset() : Point
      {
         return this._offset;
      }
      
      public function set offset(param1:Point) : void
      {
         this._offset = param1;
         if(_parent)
         {
            _parent.buildCollisionShapes();
         }
      }
      
      override protected function doCreateShape() : b2ShapeDef
      {
         var _loc1_:Point = new Point(_parent.size.x * 0.5,_parent.size.y * 0.5);
         var _loc2_:Number = _parent.spatialManager.inverseScale;
         var _loc3_:b2CircleDef = new b2CircleDef();
         _loc3_.radius = this._radius * _loc2_ * (_loc1_.x > _loc1_.y ? _loc1_.x : _loc1_.y);
         _loc3_.localPosition = new b2Vec2(this._offset.x,this._offset.y);
         return _loc3_;
      }
   }
}

