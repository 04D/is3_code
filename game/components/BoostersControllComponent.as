package game.components
{
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.engine.core.InputKey;
   import flash.events.MouseEvent;
   import settings.GameSettings;
   
   public class BoostersControllComponent extends TickedComponent
   {
      
      private var _mouseDown:Boolean = false;
      
      protected var _mouseControll:Boolean = false;
      
      public function BoostersControllComponent()
      {
         super();
         updatePriority = 2;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         this._mouseControll = GameSettings.mouseControll;
         if(this._mouseControll)
         {
            PBE.inputManager.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
            PBE.inputManager.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         }
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         if(this._mouseControll)
         {
            PBE.inputManager.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
            PBE.inputManager.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         }
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:BoosterComponent = PBE.nameManager.lookupComponentByName("Rocket","Boosters") as BoosterComponent;
         if(!_loc2_)
         {
            return;
         }
         if(this._mouseControll)
         {
            if(this._mouseDown)
            {
            }
         }
         else if(PBE.isKeyDown(InputKey.UP) || PBE.isKeyDown(InputKey.W))
         {
            _loc2_.controllOn();
         }
         else
         {
            _loc2_.controllOff();
         }
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         var _loc2_:BoosterComponent = PBE.nameManager.lookupComponentByName("Rocket","Boosters") as BoosterComponent;
         if(_loc2_)
         {
            _loc2_.controllOff();
         }
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         var _loc2_:BoosterComponent = PBE.nameManager.lookupComponentByName("Rocket","Boosters") as BoosterComponent;
         if(_loc2_)
         {
            _loc2_.controllOn();
         }
      }
   }
}

