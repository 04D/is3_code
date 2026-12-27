package game.components
{
   import com.pblabs.box2D.CollisionEvent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.EntityComponent;
   import game.components.forRocket.HPComponent;
   
   public class ShockComponent extends EntityComponent
   {
      
      public var power:int;
      
      public function ShockComponent(param1:int = 0)
      {
         super();
         this.power = param1;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         owner.eventDispatcher.addEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
      }
      
      private function onCollision(param1:CollisionEvent) : void
      {
         var _loc2_:EngineComponent = null;
         var _loc3_:HPComponent = null;
         if(param1.collidee.owner.name == "Rocket")
         {
            _loc2_ = param1.collidee.owner.lookupComponentByName("Engine") as EngineComponent;
         }
         else
         {
            if(param1.collider.owner.name != "Rocket")
            {
               return;
            }
            _loc2_ = param1.collider.owner.lookupComponentByName("Engine") as EngineComponent;
         }
         if(_loc2_)
         {
            _loc3_ = PBE.lookupComponentByName("Rocket","HP") as HPComponent;
            if(_loc3_)
            {
               _loc3_.applyTrueDamage(int(this.power * _loc2_.shock_resist));
            }
            _loc2_.turnOffByTimer(this.power);
         }
      }
      
      override protected function onRemove() : void
      {
         owner.eventDispatcher.removeEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
         super.onRemove();
      }
   }
}

