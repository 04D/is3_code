package com.pblabs.rendering2D
{
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.engine.core.ObjectType;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class SimpleSpatialComponent extends TickedComponent implements IMobileSpatialObject2D
   {
      
      public var spriteForPointChecks:DisplayObjectRenderer;
      
      private var _position:Point = new Point(0,0);
      
      private var _rotation:Number = 0;
      
      private var _size:Point = new Point(100,100);
      
      public var velocity:Point = new Point(0,0);
      
      public var angularVelocity:Number = 0;
      
      private var _objectMask:ObjectType;
      
      private var _spatialManager:ISpatialManager2D;
      
      public function SimpleSpatialComponent()
      {
         super();
      }
      
      public function get size() : Point
      {
         return this._size;
      }
      
      public function set size(param1:Point) : void
      {
         this._size = param1;
      }
      
      public function get position() : Point
      {
         return this._position.clone();
      }
      
      public function set position(param1:Point) : void
      {
         this._position.x = param1.x;
         this._position.y = param1.y;
      }
      
      public function set x(param1:Number) : void
      {
         this._position.x = param1;
      }
      
      public function get x() : Number
      {
         return this._position.x;
      }
      
      public function set y(param1:Number) : void
      {
         this._position.y = param1;
      }
      
      public function get y() : Number
      {
         return this._position.y;
      }
      
      public function get rotation() : Number
      {
         return this._rotation;
      }
      
      public function set rotation(param1:Number) : void
      {
         this._rotation = param1;
      }
      
      public function get spatialManager() : ISpatialManager2D
      {
         return this._spatialManager;
      }
      
      public function set spatialManager(param1:ISpatialManager2D) : void
      {
         if(!isRegistered)
         {
            this._spatialManager = param1;
            return;
         }
         if(this._spatialManager)
         {
            this._spatialManager.removeSpatialObject(this);
         }
         this._spatialManager = param1;
         if(this._spatialManager)
         {
            this._spatialManager.addSpatialObject(this);
         }
      }
      
      override public function onTick(param1:Number) : void
      {
         this._position.x += this.velocity.x * param1;
         this._position.y += this.velocity.y * param1;
         this.rotation += this.angularVelocity * param1;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         if(this._spatialManager)
         {
            this._spatialManager.addSpatialObject(this);
         }
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         if(this._spatialManager)
         {
            this._spatialManager.removeSpatialObject(this);
         }
      }
      
      public function get objectMask() : ObjectType
      {
         return this._objectMask;
      }
      
      public function set objectMask(param1:ObjectType) : void
      {
         this._objectMask = param1;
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
         if(!this.spriteForPointChecks || !param3)
         {
            return this.worldExtents.containsPoint(param1);
         }
         return this.spriteForPointChecks.pointOccupied(param3.transformWorldToScreen(param1),param2);
      }
   }
}

