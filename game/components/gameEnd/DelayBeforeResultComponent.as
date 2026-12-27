package game.components.gameEnd
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import game.components.gui.UIComponent;
   import img.gui.result.ResultAnimMov;
   import lib.sounds.ResultsSnd;
   import upg_ach_game.BGE;
   
   public class DelayBeforeResultComponent extends TickedComponent
   {
      
      protected var _delay:int;
      
      protected var _volumeStep:Number;
      
      protected var resultWindow:ResultAnimMov;
      
      protected var _volume:Number;
      
      public function DelayBeforeResultComponent(param1:int)
      {
         super();
         this._delay = param1;
         this._volume = SoundManager.instance.getGroup(SoundManager.MUSIC).volume;
         this._volumeStep = SoundManager.instance.getGroup(SoundManager.MUSIC).volume / this._delay;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         var _loc1_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:UIComponent = null;
         var _loc3_:Box2DSpatialComponent = null;
         --this._delay;
         if(this._delay > 0)
         {
            SoundManager.instance.setVolume(this._delay * this._volumeStep,SoundManager.MUSIC);
         }
         if(this._delay == 0)
         {
            SoundManager.instance.clear(SoundManager.MUSIC);
            SoundManager.instance.setVolume(this._volume,SoundManager.MUSIC);
            _loc2_ = owner.lookupComponentByName("ui") as UIComponent;
            if(!_loc2_)
            {
               BGE.log("ERROR: ui not found in delay component 1");
               return;
            }
            this.resultWindow = new ResultAnimMov();
            SoundManager.instance.add(new ResultsSnd(),SoundManager.SFX);
            this.resultWindow.x = 300;
            this.resultWindow.y = 270;
            this.resultWindow.window.bonusAnim.visible = false;
            this.resultWindow.window.end.visible = false;
            _loc2_.gameWindow.addChild(this.resultWindow);
         }
         if(this._delay < 0)
         {
            if(this.resultWindow.currentFrame == this.resultWindow.totalFrames)
            {
               _loc2_ = owner.lookupComponentByName("ui") as UIComponent;
               if(!_loc2_)
               {
                  BGE.log("ERROR: ui not found in delay component 2");
                  return;
               }
               this.resultWindow.stop();
               _loc3_ = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
               owner.addComponent(new GameResultComponent(this.resultWindow,Boolean(_loc3_) && _loc3_.position.y > 0),"result");
               owner.removeComponent(this);
            }
            else
            {
               this.resultWindow.nextFrame();
            }
         }
      }
   }
}

