package game.components.forHelp
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.engine.core.InputKey;
   import com.pblabs.engine.entity.PropertyReference;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.events.Event;
   import info.IngameHelpManager;
   import info.RocketInfo;
   import lib.ingHelp.BoostHelpMov;
   import settings.GameSettings;
   
   public class BoostersIngHelpComponent extends TickedComponent
   {
      
      protected var _pressed:Boolean;
      
      protected var _shown:Boolean;
      
      protected var _helpMovie:BoostHelpMov;
      
      public function BoostersIngHelpComponent()
      {
         super();
         this._pressed = false;
         this._shown = false;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         var _loc1_:DisplayObjectRenderer = new DisplayObjectRenderer();
         _loc1_.scene = PBE.scene;
         _loc1_.layerIndex = GameSettings.LAYER_ARROWS;
         this._helpMovie = new BoostHelpMov();
         this._helpMovie.stop();
         _loc1_.displayObject = this._helpMovie;
         _loc1_.positionProperty = new PropertyReference("@Spatial.position");
         owner.addComponent(_loc1_,"helpBImg");
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         this._helpMovie.removeEventListener(Event.COMPLETE,this._removeHelpImage);
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:Box2DSpatialComponent = null;
         super.onTick(param1);
         if(this._pressed)
         {
            return;
         }
         if(!this._shown)
         {
            _loc2_ = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
            if(_loc2_)
            {
               if(_loc2_.position.y < -50)
               {
                  this._helpMovie.play();
                  this._shown = true;
               }
            }
         }
         else
         {
            _loc2_ = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
            if(_loc2_)
            {
               if(_loc2_.position.y > 30)
               {
                  this._helpMovie.gotoAndPlay("close");
                  this._shown = false;
               }
            }
         }
         if(PBE.isKeyDown(InputKey.UP) || PBE.isKeyDown(InputKey.W))
         {
            this._pressed = true;
            this._helpMovie.passed_up.play();
            this._helpMovie.gotoAndPlay("close");
            this._helpMovie.addEventListener(Event.COMPLETE,this._removeHelpImage);
            RocketInfo.info.ingHelp.data[IngameHelpManager.BOOSTERS] = true;
         }
      }
      
      protected function _removeHelpImage(param1:Event) : void
      {
         var _loc2_:DisplayObjectRenderer = owner.lookupComponentByName("helpBImg") as DisplayObjectRenderer;
         if(_loc2_)
         {
            owner.removeComponent(_loc2_);
         }
         this._helpMovie.removeEventListener(Event.COMPLETE,this._removeHelpImage);
      }
   }
}

