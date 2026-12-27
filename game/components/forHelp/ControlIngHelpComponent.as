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
   import lib.ingHelp.ControllHelpMov;
   import settings.GameSettings;
   
   public class ControlIngHelpComponent extends TickedComponent
   {
      
      public var leftPressed:Boolean;
      
      public var rightPressed:Boolean;
      
      public var downPressed:Boolean;
      
      protected var _helpMovie:ControllHelpMov;
      
      protected var _passedAll:Boolean;
      
      protected var _shown:Boolean;
      
      public function ControlIngHelpComponent()
      {
         super();
         this.leftPressed = false;
         this.rightPressed = false;
         this.downPressed = false;
         this._shown = false;
         this._passedAll = false;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         var _loc1_:DisplayObjectRenderer = new DisplayObjectRenderer();
         _loc1_.scene = PBE.scene;
         _loc1_.layerIndex = GameSettings.LAYER_ARROWS;
         this._helpMovie = new ControllHelpMov();
         this._helpMovie.stop();
         _loc1_.displayObject = this._helpMovie;
         _loc1_.positionProperty = new PropertyReference("@Spatial.position");
         owner.addComponent(_loc1_,"helpImg");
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
         if(this._passedAll)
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
         if(PBE.isKeyDown(InputKey.LEFT) || PBE.isKeyDown(InputKey.A))
         {
            if(!this.leftPressed)
            {
               this._helpMovie.doneLeft.play();
               this.leftPressed = true;
            }
            this._helpMovie.passed_left.play();
         }
         if(PBE.isKeyDown(InputKey.RIGHT) || PBE.isKeyDown(InputKey.D))
         {
            if(!this.rightPressed)
            {
               this._helpMovie.doneRight.play();
               this.rightPressed = true;
            }
            this._helpMovie.passed_right.play();
         }
         if(PBE.isKeyDown(InputKey.DOWN) || PBE.isKeyDown(InputKey.S))
         {
            if(!this.downPressed)
            {
               this._helpMovie.doneDown.play();
               this.downPressed = true;
            }
            this._helpMovie.passed_down.play();
         }
         if(this.leftPressed && this.rightPressed && this.downPressed)
         {
            this._passedAll = true;
            RocketInfo.info.ingHelp.data[IngameHelpManager.CONTROL] = true;
            this._helpMovie.gotoAndPlay("close");
            this._helpMovie.addEventListener(Event.COMPLETE,this._removeHelpImage);
         }
      }
      
      protected function _removeHelpImage(param1:Event) : void
      {
         var _loc2_:DisplayObjectRenderer = owner.lookupComponentByName("helpImg") as DisplayObjectRenderer;
         if(_loc2_)
         {
            owner.removeComponent(_loc2_);
         }
         this._helpMovie.removeEventListener(Event.COMPLETE,this._removeHelpImage);
      }
   }
}

