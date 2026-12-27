package game.components.forGround
{
   import com.pblabs.box2D.CollisionEvent;
   import com.pblabs.engine.entity.EntityComponent;
   
   public class ObjectStoppintComponent extends EntityComponent
   {
      
      public function ObjectStoppintComponent()
      {
         super();
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         owner.eventDispatcher.addEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
      }
      
      private function onCollision(param1:CollisionEvent) : void
      {
         if(Boolean(param1.collidee) && Boolean(param1.collidee.owner) && Boolean(param1.collidee.owner.lookupComponentByName("hmove")))
         {
            param1.collidee.owner.removeComponent(param1.collidee.owner.lookupComponentByName("hmove"));
         }
         else if(Boolean(param1.collider) && Boolean(param1.collider.owner) && Boolean(param1.collider.owner.lookupComponentByName("hmove")))
         {
            param1.collidee.owner.removeComponent(param1.collider.owner.lookupComponentByName("hmove"));
         }
      }
      
      override protected function onRemove() : void
      {
         owner.eventDispatcher.removeEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
         super.onRemove();
      }
   }
}

