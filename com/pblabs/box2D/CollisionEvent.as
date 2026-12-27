package com.pblabs.box2D
{
   import Box2D.Collision.b2ContactPoint;
   import flash.events.Event;
   import flash.geom.Point;
   
   public class CollisionEvent extends Event
   {
      
      public static const COLLISION_EVENT:String = "COLLISION_EVENT";
      
      public static const COLLISION_STOPPED_EVENT:String = "COLLISION_STOPPED_EVENT";
      
      public var collider:Box2DSpatialComponent = null;
      
      public var collidee:Box2DSpatialComponent = null;
      
      public var normal:Point = null;
      
      public var contactPoint:b2ContactPoint = null;
      
      public function CollisionEvent(param1:String, param2:b2ContactPoint, param3:Boolean = false, param4:Boolean = false)
      {
         this.collider = param2.shape1.m_userData as Box2DSpatialComponent;
         this.collidee = param2.shape2.m_userData as Box2DSpatialComponent;
         this.normal = new Point(param2.normal.x,param2.normal.y);
         this.contactPoint = param2;
         super(param1,param3,param4);
      }
   }
}

