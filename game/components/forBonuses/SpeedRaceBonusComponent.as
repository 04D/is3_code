package game.components.forBonuses
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.CollisionEvent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.EntityComponent;
   import game.builders.BonusBuilder;
   import game.components.EntityDestroyerComponent;
   import game.components.forRocket.BuffData;
   import game.components.forRocket.BuffsComponent;
   import game.components.misc.INamed;
   import lib.sounds.RaceAccSnd;
   import lib.sounds.RaceBrkSnd;
   import settings.GameSettings;
   
   public class SpeedRaceBonusComponent extends EntityComponent
   {
      
      public var type:int;
      
      public function SpeedRaceBonusComponent()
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
         var _loc2_:INamed = param1.contactPoint.shape1 as INamed;
         if(!_loc2_)
         {
            _loc2_ = param1.contactPoint.shape2 as INamed;
            if(!_loc2_)
            {
               return;
            }
         }
         var _loc3_:BuffsComponent = PBE.lookupComponentByName("Rocket","buffs") as BuffsComponent;
         switch(this.type)
         {
            case BonusBuilder.SP_RACE_SPEED_UP:
               _loc3_.addBuff(new BuffData(GameSettings.SP_RACE_UP_BONUS_POWER,GameSettings.SP_RACE_UP_BONUS_TIME,BuffData.SPEED_BUFF));
               SoundManager.instance.add(new RaceAccSnd(),SoundManager.SFX);
               break;
            case BonusBuilder.SP_RACE_SPEED_DOWN:
               _loc3_.addBuff(new BuffData(-GameSettings.SP_RACE_DOWN_BONUS_POWER,int(GameSettings.SP_RACE_DOWN_BONUS_TIME * 0.5),BuffData.SPEED_DEBUFF));
               SoundManager.instance.add(new RaceBrkSnd(),SoundManager.SFX);
         }
         var _loc4_:EntityDestroyerComponent = PBE.lookupComponentByName("game","destroyer") as EntityDestroyerComponent;
         if(_loc4_)
         {
            _loc4_.addEntity(owner.name);
         }
         owner.eventDispatcher.removeEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
         owner.removeComponent(this);
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         owner.eventDispatcher.removeEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
      }
   }
}

