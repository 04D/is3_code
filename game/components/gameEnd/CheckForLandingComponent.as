package game.components.gameEnd
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import flash.display.MovieClip;
   import game.builders.RocketBuilder;
   import game.events.GameEvent;
   import lib.messages.LandCountMov;
   import upg_ach_game.BGE;
   
   public class CheckForLandingComponent extends TickedComponent
   {
      
      protected var _count:int;
      
      protected var _state:int;
      
      protected var _maxState:int;
      
      protected var _mov:LandCountMov;
      
      protected var _startDelay:int;
      
      public function CheckForLandingComponent(param1:MovieClip)
      {
         super();
         this._count = 0;
         this._state = 0;
         this._maxState = 4;
         this._mov = new LandCountMov();
         this._mov.scaleX = 2;
         this._mov.scaleY = 2;
         this._mov.x = 280;
         this._mov.y = 210;
         this._mov.visible = false;
         param1.addChild(this._mov);
         this._startDelay = 25;
         this._mov.visible = false;
         this._mov.stop();
         this._count = -this._startDelay;
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         this._mov.visible = false;
         if(this._mov.parent)
         {
            this._mov.parent.removeChild(this._mov);
         }
         this._mov = null;
      }
      
      override public function onTick(param1:Number) : void
      {
         super.onTick(param1);
         var _loc2_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         if(!_loc2_)
         {
            BGE.log("ERROR: spatial in Rocket is not found by CheckForEndingComponent");
         }
         if(_loc2_.linearVelocity.length < 0.5)
         {
            ++this._count;
            if(this._state == 0)
            {
               if(this._count > 0)
               {
                  this._state = 1;
                  this._mov.visible = true;
               }
            }
            else
            {
               this._mov.gotoAndStop(this._count);
               if(this._count == this._mov.totalFrames)
               {
                  this._count = -this._startDelay;
                  owner.eventDispatcher.dispatchEvent(new GameEvent(GameEvent.LANDED));
                  owner.removeComponent(this);
                  RocketBuilder.onLanding();
               }
            }
         }
         else
         {
            this._state = 0;
            this._count = -this._startDelay;
            this._mov.visible = false;
            this._mov.gotoAndStop(1);
         }
      }
   }
}

