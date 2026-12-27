package game.components.forBonuses
{
   import com.pblabs.box2D.CollisionEvent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import game.components.EntityDestroyerComponent;
   import game.components.misc.INamed;
   
   public class BonusComponent extends TickedComponent
   {
      
      public static var radius:Number;
      
      public static var power:Number;
      
      public static var oth_radius:Number;
      
      public static var oth_power:Number;
      
      public static var f_radius:Number;
      
      public static var f_power:Number;
      
      public static var moneyForGift:Number;
      
      public var sendStat:String = "";
      
      public function BonusComponent()
      {
         super();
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
      
      public function activate() : void
      {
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
         this.activate();
         this.destroyThis();
      }
      
      public function destroyThis() : void
      {
         var _loc1_:EntityDestroyerComponent = PBE.nameManager.lookupComponentByName("game","destroyer") as EntityDestroyerComponent;
         _loc1_.addEntity(owner.name);
         owner.removeComponent(this);
      }
   }
}

