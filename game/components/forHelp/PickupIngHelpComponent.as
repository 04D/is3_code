package game.components.forHelp
{
   import com.pblabs.box2D.CollisionEvent;
   import game.components.misc.INamed;
   
   public class PickupIngHelpComponent extends IngHelpComponent
   {
      
      public function PickupIngHelpComponent(param1:String)
      {
         super(param1);
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         owner.eventDispatcher.addEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         owner.eventDispatcher.removeEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
      }
      
      public function onCollision(param1:CollisionEvent) : void
      {
         var _loc2_:INamed = param1.contactPoint.shape1 as INamed;
         if(!_loc2_)
         {
            _loc2_ = param1.contactPoint.shape2 as INamed;
            if(!_loc2_)
            {
               return;
            }
         }
         setHelpShown();
      }
      
      override protected function onActivation() : void
      {
      }
   }
}

