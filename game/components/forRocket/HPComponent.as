package game.components.forRocket
{
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.EntityComponent;
   import game.builders.RocketBuilder;
   import game.components.EngineComponent;
   import game.components.gui.UIComponent;
   import game.events.GameEvent;
   import info.RocketInfo;
   import info.parts.PartStats;
   import info.unlocks.UnlockKeys;
   
   public class HPComponent extends EntityComponent
   {
      
      protected var _maxHP:Number;
      
      protected var _hp:Number;
      
      protected var _rep:Number;
      
      protected var _armor:Number;
      
      protected var _dmgToFuel:Number;
      
      protected var _state:int = 0;
      
      protected var _dispatchEvent:Boolean = true;
      
      public function HPComponent(param1:Boolean = true)
      {
         super();
         this._dispatchEvent = param1;
         this._maxHP = 1;
         this._hp = 1;
         this._armor = 0;
         this._rep = 0;
         this._dmgToFuel = RocketInfo.info.parts.getStat(PartStats.DMG_TO_FUEL,0);
      }
      
      public function get hp() : Number
      {
         return this._hp;
      }
      
      public function setHPtoZero() : void
      {
         this.destroy();
      }
      
      public function get maxHP() : Number
      {
         return this._maxHP;
      }
      
      public function getMaxHP() : Number
      {
         return this._maxHP;
      }
      
      public function init(param1:Number, param2:int = 0, param3:Number = 0, param4:Boolean = true) : void
      {
         this._maxHP = param1;
         this._hp = this._maxHP;
         this._armor = param2;
         this._rep = param3;
         this._dispatchEvent = param4;
      }
      
      public function autoRepair() : void
      {
         this._hp += this._rep;
         if(this._hp > this._maxHP)
         {
            this._hp = this._maxHP;
         }
      }
      
      public function set armor(param1:Number) : void
      {
         this._armor = param1;
      }
      
      public function get armor() : Number
      {
         return this._armor;
      }
      
      public function set maxHP(param1:Number) : void
      {
         this._maxHP = param1;
         if(this._hp > this._maxHP)
         {
            this._hp = this._maxHP;
         }
         this._updateHPBar();
      }
      
      public function addHP(param1:Number) : void
      {
         this._hp += param1;
         if(this._hp > this._maxHP)
         {
            this._hp = this._maxHP;
         }
         this._updateHPBar();
      }
      
      public function destroy() : void
      {
         this._hp = 0;
         if(this._dispatchEvent)
         {
            this._dispatchEvent = false;
            owner.eventDispatcher.dispatchEvent(new GameEvent(GameEvent.DESTOYED));
         }
      }
      
      private function _updateHPBar() : void
      {
         var _loc1_:UIComponent = PBE.lookupComponentByName("game","ui") as UIComponent;
         if(_loc1_)
         {
            _loc1_.updateRocketHealth();
         }
      }
      
      public function applyDamage(param1:Number, param2:int = 0) : void
      {
         var _loc3_:EngineComponent = null;
         param1 -= this._armor;
         if(param1 <= 0)
         {
            return;
         }
         this._hp -= param1;
         if(this._dmgToFuel > 0)
         {
            _loc3_ = PBE.lookupComponentByName("Rocket","Engine") as EngineComponent;
            if(_loc3_)
            {
               _loc3_.fuel += param1 * this._dmgToFuel;
            }
         }
         switch(this._state)
         {
            case 0:
               if(this._hp < this._maxHP * 0.7)
               {
                  RocketBuilder.setAllPartsDamaged(0.6);
                  ++this._state;
               }
               break;
            case 1:
               if(this._hp < this._maxHP * 0.3)
               {
                  RocketBuilder.setAllPartsDamaged(0.3);
                  ++this._state;
               }
         }
         this._updateHPBar();
         if(this._hp <= 0)
         {
            if(param2 == 1)
            {
               RocketInfo.info.unlocks.unlock(UnlockKeys.UP_ARMR);
            }
            this.destroy();
         }
      }
      
      public function applyTrueDamage(param1:Number) : void
      {
         if(param1 <= 0)
         {
            return;
         }
         this._hp -= param1;
         switch(this._state)
         {
            case 0:
               if(this._hp < this._maxHP * 0.6)
               {
                  RocketBuilder.setAllPartsDamaged(0.6);
                  ++this._state;
               }
               break;
            case 1:
               if(this._hp < this._maxHP * 0.3)
               {
                  RocketBuilder.setAllPartsDamaged(0.3);
                  ++this._state;
               }
         }
         this._updateHPBar();
         if(this._hp <= 0)
         {
            this._hp = 0;
            this.destroy();
         }
      }
   }
}

