package game.components.gameEnd
{
   import com.bglabs.engine.sound.SoundHandler;
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.engine.core.InputKey;
   import flash.display.MovieClip;
   import game.builders.RocketBuilder;
   import game.components.HeadEngineComponent;
   import lib.messages.EndCountMov;
   import lib.sound.SelfdestructAlarmSnd;
   
   public class CheckForEndingComponent extends TickedComponent
   {
      
      protected var _count:int;
      
      protected var _state:int;
      
      protected var _maxState:int;
      
      protected var _mov:EndCountMov;
      
      protected var _msg:MovieClip;
      
      protected var _startDelay:int;
      
      protected var _alarmSound:SoundHandler;
      
      public function CheckForEndingComponent(param1:MovieClip)
      {
         super();
         this._count = 0;
         this._state = 0;
         this._maxState = 4;
         this._mov = new EndCountMov();
         this._mov.scaleX = 2;
         this._mov.scaleY = 2;
         this._mov.x = 280;
         this._mov.y = 210;
         this._mov.visible = false;
         param1.addChild(this._mov);
         this._startDelay = 3;
         this._mov.mouseEnabled = false;
         this._mov.tabEnabled = false;
         this._mov.stop();
         this._count = -this._startDelay;
         this._msg = param1.msgEndFuel;
         this._msg.visible = true;
         this._msg.mouseEnabled = false;
         this._msg.tabEnabled = false;
         this._alarmSound = SoundManager.instance.add(new SelfdestructAlarmSnd(),SoundManager.SFX,0,int.MAX_VALUE);
         this._alarmSound.stop();
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         this._alarmSound.clear();
         this._alarmSound = null;
         this._mov.gotoAndStop(1);
         if(this._mov.parent)
         {
            this._mov.parent.removeChild(this._mov);
         }
         this._mov = null;
      }
      
      override public function onTick(param1:Number) : void
      {
         super.onTick(param1);
         var _loc2_:HeadEngineComponent = PBE.lookupComponentByName("Rocket","Engine") as HeadEngineComponent;
         if(Boolean(_loc2_) && _loc2_.fuel <= 0)
         {
            if(this._msg.currentFrame == 1)
            {
               this._msg.gotoAndPlay("show");
            }
         }
         else if(this._msg.currentFrame != 1)
         {
            this._msg.play();
         }
         if(PBE.inputManager.isKeyDown(InputKey.SPACE.keyCode))
         {
            ++this._count;
            if(this._state == 0)
            {
               if(this._count > 0)
               {
                  this._state = 1;
                  this._mov.visible = true;
                  this._alarmSound.play();
               }
            }
            else
            {
               this._mov.gotoAndStop(this._count);
               if(this._count == this._mov.totalFrames)
               {
                  this._msg.gotoAndStop(1);
                  this._count = -this._startDelay;
                  this._alarmSound.stop();
                  owner.removeComponent(this);
                  RocketBuilder.fullRocketDestroy();
               }
            }
         }
         else
         {
            this._state = 0;
            this._count = -this._startDelay;
            this._mov.visible = false;
            this._mov.gotoAndStop(1);
            this._alarmSound.stop();
            this._alarmSound.restart();
         }
      }
   }
}

