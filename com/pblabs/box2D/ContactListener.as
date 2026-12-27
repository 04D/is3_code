package com.pblabs.box2D
{
   import Box2D.Collision.b2ContactPoint;
   import Box2D.Dynamics.Contacts.b2ContactResult;
   import Box2D.Dynamics.b2ContactListener;
   import flash.utils.Dictionary;
   
   public class ContactListener extends b2ContactListener
   {
      
      private var shape1Dictionary:Dictionary = new Dictionary();
      
      public function ContactListener()
      {
         super();
      }
      
      override public function Add(param1:b2ContactPoint) : void
      {
         var _loc2_:Box2DSpatialComponent = param1.shape1.m_userData as Box2DSpatialComponent;
         var _loc3_:Box2DSpatialComponent = param1.shape2.m_userData as Box2DSpatialComponent;
         if(!this.shape1Dictionary[_loc2_])
         {
            this.shape1Dictionary[_loc2_] = 0;
         }
         if(!this.shape1Dictionary[_loc3_])
         {
            this.shape1Dictionary[_loc3_] = 0;
         }
         if(_loc2_.owner)
         {
            _loc2_.owner.eventDispatcher.dispatchEvent(new CollisionEvent(CollisionEvent.COLLISION_EVENT,param1));
         }
         if(_loc3_.owner)
         {
            _loc3_.owner.eventDispatcher.dispatchEvent(new CollisionEvent(CollisionEvent.COLLISION_EVENT,param1));
         }
         ++this.shape1Dictionary[_loc2_];
         ++this.shape1Dictionary[_loc3_];
      }
      
      override public function Persist(param1:b2ContactPoint) : void
      {
      }
      
      override public function Remove(param1:b2ContactPoint) : void
      {
         var _loc2_:Box2DSpatialComponent = param1.shape1.m_userData as Box2DSpatialComponent;
         var _loc3_:Box2DSpatialComponent = param1.shape2.m_userData as Box2DSpatialComponent;
         --this.shape1Dictionary[_loc2_];
         --this.shape1Dictionary[_loc3_];
         if(_loc2_.owner)
         {
            _loc2_.owner.eventDispatcher.dispatchEvent(new CollisionEvent(CollisionEvent.COLLISION_STOPPED_EVENT,param1));
         }
         if(_loc3_.owner)
         {
            _loc3_.owner.eventDispatcher.dispatchEvent(new CollisionEvent(CollisionEvent.COLLISION_STOPPED_EVENT,param1));
         }
      }
      
      override public function Result(param1:b2ContactResult) : void
      {
      }
   }
}

