package game.components
{
   import assets.HeadEngineHolderImg;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.engine.entity.IEntity;
   import game.builders.RocketBuilder;
   import game.components.gui.UIComponent;
   import upg_ach_game.BGE;
   
   public class ChangingEnginesComponent extends TickedComponent
   {
      
      public function ChangingEnginesComponent()
      {
         super();
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         this.init();
      }
      
      public function init() : void
      {
         if(RocketBuilder.headImg)
         {
            RocketBuilder.headImg.engineHolder.play();
         }
         else
         {
            owner.removeComponent(this);
         }
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc3_:IEntity = null;
         var _loc4_:EngineComponent = null;
         var _loc5_:UIComponent = null;
         super.onTick(param1);
         if(!RocketBuilder.headImg)
         {
            if(owner)
            {
               owner.removeComponent(this);
            }
            return;
         }
         var _loc2_:HeadEngineHolderImg = RocketBuilder.headImg.engineHolder;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc3_ = PBE.lookupEntity("Rocket") as IEntity;
            if(!_loc3_)
            {
               BGE.log("ERROR: Entity not found");
               owner.removeComponent(this);
               return;
            }
            _loc4_ = _loc3_.lookupComponentByName("Engine") as EngineComponent;
            if(_loc4_)
            {
               _loc3_.removeComponent(_loc4_);
            }
            _loc3_.addComponent(new HeadEngineComponent(),"Engine");
            _loc5_ = PBE.lookupComponentByName("game","ui") as UIComponent;
            if(_loc5_)
            {
               _loc5_.showFuelPanel();
            }
            if(owner)
            {
               owner.removeComponent(this);
            }
            else
            {
               PBE.processManager.removeTickedObject(this);
            }
         }
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
      }
   }
}

