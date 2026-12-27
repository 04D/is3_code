package game.components
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.CollisionEvent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.EntityComponent;
   import game.builders.RocketBuilder;
   import game.components.forRocket.HPComponent;
   import game.components.misc.INamed;
   import info.GameStatistic;
   import lib.sounds.HitSnd;
   import upg_ach_game.BGE;
   
   public class DamaginComponent extends EntityComponent
   {
      
      public var damageMod:Number = 1;
      
      public function DamaginComponent(param1:Number = 1)
      {
         super();
         this.damageMod = param1;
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
         SoundManager.instance.add(new HitSnd(),SoundManager.SFX);
         if(this.damageMod == 0)
         {
            return;
         }
         var _loc3_:Number = param1.contactPoint.velocity.Length() * this.damageMod;
         if(_loc3_ < 0.5)
         {
            return;
         }
         BGE.playerInfo.statictic.sendVar(GameStatistic.HIT,1);
         var _loc4_:HPComponent = PBE.lookupComponentByName("Rocket","HP") as HPComponent;
         if(_loc4_)
         {
            _loc4_.applyDamage(_loc3_,1);
         }
         var _loc5_:String = _loc2_.name();
         RocketBuilder.damagePart(_loc2_.name(),_loc3_);
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         owner.eventDispatcher.addEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
      }
      
      override protected function onRemove() : void
      {
         owner.eventDispatcher.removeEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
         super.onRemove();
      }
   }
}

