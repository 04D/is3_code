package game.components
{
   import Box2D.Common.Math.b2Vec2;
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import engineItems.Tools;
   import game.components.forRocket.WindArrowsComponent;
   import info.RocketInfo;
   import info.parts.PartStats;
   import lib.sounds.WindSnd;
   import lib.sounds.WindSnd2;
   import lib.sounds.WindSnd3;
   import lib.sounds.WindSnd4;
   
   public class WindComponent extends TickedComponent
   {
      
      public static const DELAY_MOD:int = 30;
      
      public static const MIN_DELAY:int = 45;
      
      public static const MIN_DUR:int = 180;
      
      public static const DUR_MOD:int = 60;
      
      protected var _minPower:Number;
      
      protected var _maxPower:Number;
      
      protected var _duration:int;
      
      protected var _delay:int;
      
      public var power:Number;
      
      public var powerMod:Number;
      
      protected var lastJ:int;
      
      public function WindComponent()
      {
         super();
         this.power = 0;
         this._minPower = 0;
         this._maxPower = 0;
         this.lastJ = -1;
         this._delay = 120;
         this.powerMod = RocketInfo.info.parts.getStatValue(PartStats.WIND_RES,1);
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc4_:WindArrowsComponent = null;
         var _loc5_:Number = NaN;
         super.onTick(param1);
         if(this._delay > 0)
         {
            --this._delay;
            return;
         }
         var _loc2_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         if(!_loc2_ || _loc2_.position.y > -1000)
         {
            return;
         }
         if(this._delay == 0)
         {
            _loc3_ = int(-_loc2_.position.y / 5000);
            if(_loc3_ < 0)
            {
               _loc3_ = 0;
            }
            if(_loc3_ != this.lastJ)
            {
               this.lastJ = _loc3_;
               this.updateWindValues(_loc3_);
            }
            _loc4_ = PBE.lookupComponentByName("Rocket","windAr") as WindArrowsComponent;
            if(!(this._minPower > 0 && this._maxPower > 0))
            {
               WindArrowsComponent.hide();
               this._delay = 1000 + int(Math.random() * DELAY_MOD) + MIN_DELAY;
               return;
            }
            this._duration = int(Math.random() * DUR_MOD) + MIN_DUR;
            this.power = this.powerMod * (Math.random() * (this._maxPower - this._minPower) + this._minPower);
            if(Math.random() < 0.5)
            {
               this.power = -this.power;
            }
            if(_loc4_)
            {
               _loc4_.updateWind(this.power);
            }
            switch(int(Math.random() * 4))
            {
               case 0:
                  SoundManager.instance.add(new WindSnd(),SoundManager.SFX);
                  break;
               case 1:
                  SoundManager.instance.add(new WindSnd2(),SoundManager.SFX);
                  break;
               case 2:
                  SoundManager.instance.add(new WindSnd3(),SoundManager.SFX);
                  break;
               case 3:
                  SoundManager.instance.add(new WindSnd4(),SoundManager.SFX);
            }
            this._delay = -1;
         }
         if(this._duration > 0)
         {
            --this._duration;
            if(this.power != 0)
            {
               _loc5_ = Tools.modifyAngle(_loc2_.rotation,-90);
               if(_loc5_ < 0)
               {
                  _loc5_ += this.power;
               }
               else
               {
                  _loc5_ -= this.power;
               }
               _loc2_.rotation = _loc5_ + 90;
            }
         }
         else
         {
            WindArrowsComponent.hide();
            this._delay = int(Math.random() * DELAY_MOD) + MIN_DELAY;
         }
      }
      
      protected function updateWindValues(param1:int) : void
      {
         if(param1 == 0)
         {
            this._minPower = 0;
            this._maxPower = 0;
            return;
         }
         if(param1 < 3)
         {
            this._minPower = 0.4;
            this._maxPower = 0.5;
            return;
         }
         if(param1 < 6)
         {
            this._minPower = 0.5;
            this._maxPower = 0.6;
            return;
         }
         this._minPower = 0.6;
         this._maxPower = 0.7;
      }
      
      protected function _applyWind(param1:Box2DSpatialComponent) : void
      {
         if(Boolean(param1.owner) && Boolean(param1.body))
         {
            param1.body.ApplyForce(new b2Vec2(this.power,0),param1.body.GetWorldCenter());
         }
      }
   }
}

