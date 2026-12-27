package com.pblabs.box2D
{
   import Box2D.Collision.Shapes.b2Shape;
   import Box2D.Dynamics.b2ContactFilter;
   
   public class ContactFilter extends b2ContactFilter
   {
      
      public function ContactFilter()
      {
         super();
      }
      
      override public function ShouldCollide(param1:b2Shape, param2:b2Shape) : Boolean
      {
         if(!super.ShouldCollide(param1,param2))
         {
            return false;
         }
         return true;
      }
   }
}

