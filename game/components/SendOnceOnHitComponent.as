package game.components
{
   import com.pblabs.box2D.CollisionEvent;
   import com.pblabs.engine.entity.EntityComponent;
   import game.components.misc.INamed;
   import info.RocketInfo;
   
   public class SendOnceOnHitComponent extends EntityComponent
   {
      
      protected var _stat:String;
      
      protected var _hit:Boolean;
      
      public function SendOnceOnHitComponent(param1:String)
      {
         super();
         this._stat = param1;
         this._hit = false;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         owner.eventDispatcher.addEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
      }
      
      private function onCollision(param1:CollisionEvent) : void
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
         if(this._hit)
         {
         }
         RocketInfo.statistic.sendVar(this._stat,1);
         this._hit = true;
         owner.removeComponent(this);
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         owner.eventDispatcher.removeEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
      }
   }
}

