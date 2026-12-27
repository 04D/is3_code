package com.pblabs.box2D
{
   import Box2D.Collision.Shapes.b2PolygonDef;
   import Box2D.Collision.Shapes.b2ShapeDef;
   import Box2D.Common.Math.b2Vec2;
   import flash.geom.Point;
   
   public class PolygonCollisionShape extends CollisionShape
   {
      
      private var _vertices:Array = null;
      
      public function PolygonCollisionShape()
      {
         super();
      }
      
      public function get vertices() : Array
      {
         return this._vertices;
      }
      
      public function set vertices(param1:Array) : void
      {
         this._vertices = param1;
         if(_parent)
         {
            _parent.buildCollisionShapes();
         }
      }
      
      override protected function doCreateShape() : b2ShapeDef
      {
         var _loc1_:Point = new Point(_parent.size.x * 0.5,_parent.size.y * 0.5);
         var _loc2_:Number = _parent.spatialManager.inverseScale;
         var _loc3_:b2PolygonDef = new b2PolygonDef();
         _loc3_.vertexCount = this._vertices.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.vertexCount)
         {
            _loc3_.vertices[_loc4_].Set(this._vertices[_loc4_].x * _loc1_.x * _loc2_,this._vertices[_loc4_].y * _loc1_.y * _loc2_);
            _loc4_++;
         }
         return _loc3_;
      }
      
      override public function resize(param1:Point, param2:Point, param3:Boolean = false) : void
      {
         var _loc5_:b2Vec2 = null;
         var _loc4_:int = int(this._vertices.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = b2Vec2(this._vertices[_loc6_]);
            _loc5_.x = _loc5_.x * param2.x / param1.x;
            _loc5_.y = _loc5_.y * param2.y / param1.y;
            _loc6_++;
         }
         if(param3 && Boolean(_parent))
         {
            _parent.buildCollisionShapes();
         }
      }
      
      override public function resetCenter(param1:Point) : void
      {
         var _loc2_:int = 0;
         var _loc4_:b2Vec2 = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc3_:int = int(this._vertices.length);
         if(_loc3_ == 0)
         {
            return;
         }
         _loc4_ = b2Vec2(this._vertices[0]);
         _loc5_ = _loc4_.x;
         _loc6_ = _loc4_.x;
         _loc7_ = _loc4_.y;
         _loc8_ = _loc4_.y;
         _loc2_ = 1;
         while(_loc2_ < _loc3_)
         {
            _loc4_ = b2Vec2(this._vertices[_loc2_]);
            if(_loc4_.x < _loc5_)
            {
               _loc5_ = _loc4_.x;
            }
            if(_loc4_.x > _loc6_)
            {
               _loc6_ = _loc4_.x;
            }
            if(_loc4_.y < _loc7_)
            {
               _loc7_ = _loc4_.y;
            }
            if(_loc4_.y > _loc8_)
            {
               _loc8_ = _loc4_.y;
            }
            _loc2_++;
         }
         var _loc9_:Number = -(_loc6_ - _loc5_) * 0.5 - _loc5_ + param1.x;
         var _loc10_:Number = -(_loc8_ - _loc7_) * 0.5 - _loc7_ + param1.y;
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _loc4_ = b2Vec2(this._vertices[_loc2_]);
            _loc4_.x += _loc9_;
            _loc4_.y += _loc10_;
            _loc2_++;
         }
      }
      
      override public function shift(param1:Point) : void
      {
         var _loc3_:b2Vec2 = null;
         var _loc2_:int = int(this._vertices.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = b2Vec2(this._vertices[_loc4_]);
            _loc3_.x += param1.x;
            _loc3_.y += param1.y;
            _loc4_++;
         }
      }
      
      override public function get minX() : Number
      {
         var _loc3_:b2Vec2 = null;
         if(this._vertices.length == 0)
         {
            return 0;
         }
         var _loc1_:Number = b2Vec2(this._vertices[0]).x;
         var _loc2_:Number = this._vertices.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = b2Vec2(this._vertices[_loc4_]);
            if(_loc3_.x < _loc1_)
            {
               _loc1_ = _loc3_.x;
            }
            _loc4_++;
         }
         return _loc1_;
      }
      
      override public function get maxX() : Number
      {
         var _loc3_:b2Vec2 = null;
         if(this._vertices.length == 0)
         {
            return 0;
         }
         var _loc1_:Number = b2Vec2(this._vertices[0]).x;
         var _loc2_:Number = this._vertices.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = b2Vec2(this._vertices[_loc4_]);
            if(_loc3_.x > _loc1_)
            {
               _loc1_ = _loc3_.x;
            }
            _loc4_++;
         }
         return _loc1_;
      }
      
      override public function get minY() : Number
      {
         var _loc3_:b2Vec2 = null;
         if(this._vertices.length == 0)
         {
            return 0;
         }
         var _loc1_:Number = b2Vec2(this._vertices[0]).y;
         var _loc2_:Number = this._vertices.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = b2Vec2(this._vertices[_loc4_]);
            if(_loc3_.y < _loc1_)
            {
               _loc1_ = _loc3_.y;
            }
            _loc4_++;
         }
         return _loc1_;
      }
      
      override public function get maxY() : Number
      {
         var _loc3_:b2Vec2 = null;
         if(this._vertices.length == 0)
         {
            return 0;
         }
         var _loc1_:Number = b2Vec2(this._vertices[0]).y;
         var _loc2_:Number = this._vertices.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = b2Vec2(this._vertices[_loc4_]);
            if(_loc3_.y > _loc1_)
            {
               _loc1_ = _loc3_.y;
            }
            _loc4_++;
         }
         return _loc1_;
      }
   }
}

