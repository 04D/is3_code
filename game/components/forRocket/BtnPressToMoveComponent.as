package game.components.forRocket
{
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.core.InputKey;
   import com.pblabs.engine.entity.EntityComponent;
   import flash.events.KeyboardEvent;
   import game.components.gui.UIComponent;
   
   public class BtnPressToMoveComponent extends EntityComponent
   {
      
      public var power:Number = 14;
      
      public var delay:int = 0;
      
      public var maxDelay:int = 15;
      
      public function BtnPressToMoveComponent()
      {
         super();
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         PBE.inputManager.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:HPComponent = null;
         var _loc3_:UIComponent = null;
         var _loc4_:BuffsComponent = null;
         if(param1.keyCode == InputKey.SPACE.keyCode)
         {
            _loc2_ = PBE.lookupComponentByName("Rocket","HP") as HPComponent;
            _loc3_ = PBE.lookupComponentByName("game","ui") as UIComponent;
            _loc4_ = PBE.lookupComponentByName("Rocket","buffs") as BuffsComponent;
            if(Boolean(_loc2_) && Boolean(_loc3_) && Boolean(_loc4_))
            {
               _loc4_.addBuff(new BuffData(this.power,this.maxDelay,BuffData.BTN_SPEED_BUFF));
               _loc2_.applyTrueDamage(Math.max(_loc2_.maxHP * 0.05,1));
               _loc3_.updateRocketHealth();
            }
         }
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         PBE.inputManager.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
      }
   }
}

