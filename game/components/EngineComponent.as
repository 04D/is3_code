package game.components
{
   import Box2D.Common.Math.b2Vec2;
   import com.bglabs.engine.sound.SoundHandler;
   import com.bglabs.engine.sound.SoundManager;
   import com.bglabs.particle.StardusParticlesRenderer;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.components.TickedComponent;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.Level;
   import game.builders.GameBuilder;
   import game.builders.RocketBuilder;
   import game.components.forRocket.HPComponent;
   import game.events.GameEvent;
   import info.RocketInfo;
   import info.parts.PartStats;
   import info.parts.PartsManager;
   import lib.sounds.EngineOffSnd;
   import lib.sounds.EngineOnSnd;
   import lib.sounds.EngineSnd;
   import settings.GameSettings;
   
   public class EngineComponent extends TickedComponent
   {
      
      protected var _fuel:Number;
      
      protected var _maxFuel:int;
      
      protected var _fuelCost:Number;
      
      protected var _spaceCost:Number;
      
      protected var _fuelCostBuffCount:int = 0;
      
      protected var _fuelCostBuff:Number = 0;
      
      protected var _power:Number;
      
      protected var _air_resist:Number;
      
      protected var _shock_resist:Number;
      
      protected var _flames:Vector.<MovieClip>;
      
      protected var _particles:Vector.<StardusParticlesRenderer>;
      
      protected var _sound:SoundHandler;
      
      protected var _isWorking:Boolean;
      
      protected var _controllOn:Boolean;
      
      protected var _shutdownTimer:int = 0;
      
      public function EngineComponent()
      {
         super();
         this.initStats();
         this._isWorking = false;
      }
      
      override public function onTick(param1:Number) : void
      {
         super.onTick(param1);
         if(!owner)
         {
            return;
         }
         var _loc2_:Box2DSpatialComponent = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         this._update(_loc2_);
      }
      
      protected function _update(param1:Box2DSpatialComponent) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Point = null;
         var _loc4_:Point = null;
         var _loc5_:HPComponent = null;
         if(this._shutdownTimer > 0)
         {
            --this._shutdownTimer;
            return;
         }
         if(this._shutdownTimer == 0 && this._controllOn)
         {
            this._shutdownTimer = -1;
            this.turnON();
            return;
         }
         if(this._isWorking)
         {
            _loc5_ = owner.lookupComponentByName("HP") as HPComponent;
            if(_loc5_)
            {
               _loc5_.autoRepair();
            }
            this.fuel -= this._fuelCost;
            if(this._fuel <= 0)
            {
               this._fuel == 0;
               this.turtOFF();
               owner.eventDispatcher.dispatchEvent(new GameEvent(GameEvent.FUEL_OVER));
               return;
            }
            _loc2_ = param1.rotation;
            _loc3_ = Point.polar(this._power,(_loc2_ - 90) * Math.PI / 180);
            param1.body.ApplyForce(new b2Vec2(_loc3_.x,_loc3_.y),param1.body.GetWorldPoint(new b2Vec2(0,param1.size.y * 0.5 - 10)));
            _loc4_ = param1.linearVelocity;
            if(_loc4_.length > GameSettings.MAX_SPEED)
            {
               _loc4_.normalize(GameSettings.MAX_SPEED);
               param1.linearVelocity = _loc4_;
            }
         }
      }
      
      public function turnOffByTimer(param1:int) : void
      {
         this._shutdownTimer = Math.max(this._shutdownTimer,int(param1 * this._shock_resist));
         this.turtOFF();
      }
      
      public function controllOn() : void
      {
         if(this._fuel <= 0)
         {
            return;
         }
         this._controllOn = true;
         if(!this._isWorking && this._shutdownTimer == -1)
         {
            this.turnON();
         }
      }
      
      public function controllOff() : void
      {
         this._controllOn = false;
         if(this._isWorking)
         {
            this.turtOFF();
         }
      }
      
      public function turnON() : void
      {
         if(this._fuel <= 0)
         {
            return;
         }
         if(!this._isWorking)
         {
            SoundManager.instance.add(new EngineOnSnd(),SoundManager.SFX);
            this._isWorking = true;
            this.flameOn();
            this._sound.play();
         }
      }
      
      public function turtOFF() : void
      {
         if(this._isWorking)
         {
            SoundManager.instance.add(new EngineOffSnd(),SoundManager.SFX);
            this._isWorking = false;
            this.flameOff();
         }
         this._sound.stop();
      }
      
      protected function initStats() : void
      {
         var _loc1_:PartsManager = RocketInfo.info.parts;
         this._maxFuel = _loc1_.getStatValue(PartStats.FUEL);
         this._fuelCost = _loc1_.getStatValue(PartStats.FUEL_COST,1);
         this._spaceCost = this._fuelCost * 0.5;
         this._power = _loc1_.getStatValue(PartStats.POWER);
         this._fuel = this._maxFuel;
         this._air_resist = _loc1_.getStatValue(PartStats.AIR_RESIST,GameSettings.MIN_AIR_RESIST);
         this._shock_resist = _loc1_.getStatValue(PartStats.SHOCK_RESIST,1);
         this._fuelCostBuffCount = 0;
         this._fuelCostBuff = this._fuelCost - 100 / (100 / this._fuelCost - 100 + RocketInfo.info.parts.getStatValue(PartStats.SPEED_UP_FC,0) + 100);
      }
      
      public function resetFuelCost() : void
      {
         var _loc1_:PartsManager = RocketInfo.info.parts;
         this._fuelCost = _loc1_.getStatValue(PartStats.FUEL_COST,1);
         this._fuelCostBuffCount = 0;
         this._fuelCostBuff = this._fuelCost - 100 / (100 / this._fuelCost - 100 + RocketInfo.info.parts.getStatValue(PartStats.SPEED_UP_FC,0) + 100);
      }
      
      public function changeFuelBuffCount(param1:int) : void
      {
         if(param1 == 0)
         {
            return;
         }
         if(param1 > 0 && this._fuelCostBuffCount == 0)
         {
            this._fuelCost -= this._fuelCostBuff;
         }
         this._fuelCostBuffCount += param1;
         if(param1 < 0 && this._fuelCostBuffCount == 0)
         {
            this._fuelCost += this._fuelCostBuff;
         }
      }
      
      protected function initFlameImages() : void
      {
         var _loc1_:MovieClip = null;
         this._sound = SoundManager.instance.add(new EngineSnd(),SoundManager.SFX,0,int.MAX_VALUE);
         this._sound.stop();
         this._flames = new Vector.<MovieClip>();
         this._particles = new Vector.<StardusParticlesRenderer>();
         var _loc2_:Number = 0.5;
         var _loc3_:int = 1;
         if(RocketBuilder.bodyImg.fire)
         {
            _loc1_ = RocketBuilder.bodyImg.fire;
            this._flames.push(_loc1_);
            if(GameSettings.particlesOn)
            {
               RocketBuilder.createFireParticle(owner,this._particles,"bodyFire",RocketBuilder.bodyImg.parent.globalToLocal(_loc1_.parent.localToGlobal(new Point(_loc1_.x,_loc1_.y + _loc1_.height * _loc2_))));
            }
            _loc1_ = RocketBuilder.bodyImg["fire" + _loc3_.toString()];
            while(_loc1_)
            {
               this._flames.push(_loc1_);
               if(GameSettings.particlesOn)
               {
                  RocketBuilder.createFireParticle(owner,this._particles,"bodyFire" + String(_loc3_),RocketBuilder.bodyImg.parent.globalToLocal(_loc1_.parent.localToGlobal(new Point(_loc1_.x,_loc1_.y + _loc1_.height * _loc2_))));
               }
               _loc3_++;
               _loc1_ = RocketBuilder.bodyImg["fire" + _loc3_.toString()];
            }
         }
         _loc3_ = 1;
         if(Boolean(RocketBuilder.engineImg.left) && Boolean(RocketBuilder.engineImg.left.fire))
         {
            _loc1_ = RocketBuilder.engineImg.left.fire;
            this._flames.push(_loc1_);
            if(GameSettings.particlesOn)
            {
               RocketBuilder.createFireParticle(owner,this._particles,"engFireL",RocketBuilder.engineImg.parent.globalToLocal(_loc1_.parent.localToGlobal(new Point(_loc1_.x,_loc1_.y + _loc1_.height * _loc2_))));
            }
            _loc1_ = RocketBuilder.engineImg.left["fire" + _loc3_.toString()];
            while(_loc1_)
            {
               this._flames.push(_loc1_);
               if(GameSettings.particlesOn)
               {
                  RocketBuilder.createFireParticle(owner,this._particles,"engFireL" + String(_loc3_),RocketBuilder.engineImg.parent.globalToLocal(_loc1_.parent.localToGlobal(new Point(_loc1_.x,_loc1_.y + _loc1_.height * _loc2_))));
               }
               _loc3_++;
               _loc1_ = RocketBuilder.engineImg.left["fire" + _loc3_.toString()];
            }
         }
         _loc3_ = 1;
         if(Boolean(RocketBuilder.engineImg.right) && Boolean(RocketBuilder.engineImg.right.fire))
         {
            _loc1_ = RocketBuilder.engineImg.right.fire;
            this._flames.push(_loc1_);
            if(GameSettings.particlesOn)
            {
               RocketBuilder.createFireParticle(owner,this._particles,"engFireR",RocketBuilder.engineImg.parent.globalToLocal(_loc1_.parent.localToGlobal(new Point(_loc1_.x,_loc1_.y + _loc1_.height * _loc2_))));
            }
            _loc1_ = RocketBuilder.engineImg.right["fire" + _loc3_.toString()];
            while(_loc1_)
            {
               this._flames.push(_loc1_);
               if(GameSettings.particlesOn)
               {
                  RocketBuilder.createFireParticle(owner,this._particles,"engFireR" + String(_loc3_),RocketBuilder.engineImg.parent.globalToLocal(_loc1_.parent.localToGlobal(new Point(_loc1_.x,_loc1_.y + _loc1_.height * _loc2_))));
               }
               _loc3_++;
               _loc1_ = RocketBuilder.engineImg.right["fire" + _loc3_.toString()];
            }
         }
         this.particlesOff();
      }
      
      public function removeFlame(param1:MovieClip) : void
      {
         var _loc2_:* = 0;
         var _loc3_:StardusParticlesRenderer = null;
         this._sound.clear();
         this._sound = null;
         _loc2_ = int(this._flames.length - 1);
         while(_loc2_ >= 0)
         {
            if(this._flames[_loc2_] == param1)
            {
               this._flames.splice(_loc2_,1);
               return;
            }
            _loc2_--;
         }
         _loc2_ = 0;
         _loc3_ = owner.lookupComponentByName("bodyFire") as StardusParticlesRenderer;
         while(_loc3_)
         {
            owner.removeComponent(_loc3_);
            _loc2_++;
            _loc3_ = owner.lookupComponentByName("bodyFire" + String(_loc2_)) as StardusParticlesRenderer;
         }
         _loc2_ = 0;
         _loc3_ = owner.lookupComponentByName("engFireL") as StardusParticlesRenderer;
         while(_loc3_)
         {
            owner.removeComponent(_loc3_);
            _loc2_++;
            _loc3_ = owner.lookupComponentByName("engFireL" + String(_loc2_)) as StardusParticlesRenderer;
         }
         _loc2_ = 0;
         _loc3_ = owner.lookupComponentByName("engFireR") as StardusParticlesRenderer;
         while(_loc3_)
         {
            owner.removeComponent(_loc3_);
            _loc2_++;
            _loc3_ = owner.lookupComponentByName("engFireR" + String(_loc2_)) as StardusParticlesRenderer;
         }
      }
      
      protected function flameOn() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._flames.length)
         {
            this._flames[_loc1_].gotoAndPlay("on");
            _loc1_++;
         }
         this.particlesOn();
      }
      
      protected function flameOff() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._flames.length)
         {
            this._flames[_loc1_].gotoAndStop("off");
            _loc1_++;
         }
         this.particlesOff();
      }
      
      public function particlesOn() : void
      {
         var _loc1_:int = 0;
         if(Level.instance.level != Level.SPACE)
         {
            _loc1_ = 0;
            while(_loc1_ < this._particles.length)
            {
               this._particles[_loc1_].startAllEmiters();
               _loc1_++;
            }
         }
      }
      
      public function particlesOff() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._particles.length)
         {
            this._particles[_loc1_].stopAllEmiters();
            _loc1_++;
         }
      }
      
      public function setFuelCost(param1:Number) : void
      {
         this._fuelCost = param1;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         this.initFlameImages();
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         this.turtOFF();
         var _loc1_:int = 0;
         while(_loc1_ < this._flames.length)
         {
            this._flames[_loc1_] = null;
            _loc1_++;
         }
         if(!GameBuilder.particles)
         {
            GameBuilder.particles = new Vector.<StardusParticlesRenderer>();
         }
         _loc1_ = 0;
         while(_loc1_ < this._particles.length)
         {
            GameBuilder.particles.push(this._particles[_loc1_]);
            this._particles[_loc1_] = null;
            _loc1_++;
         }
         this._particles.length = 0;
         this._particles = null;
         this._flames = null;
      }
      
      public function get isWorking() : Boolean
      {
         return this._isWorking;
      }
      
      public function get isControllOn() : Boolean
      {
         return this._controllOn;
      }
      
      public function get fuelPercent() : Number
      {
         return this._fuel / this._maxFuel;
      }
      
      public function get fuel() : Number
      {
         return this._fuel;
      }
      
      public function set fuel(param1:Number) : void
      {
         if(param1 > this._maxFuel)
         {
            this._fuel = this._maxFuel;
         }
         else
         {
            this._fuel = param1;
         }
      }
      
      public function set maxFuel(param1:Number) : void
      {
         this._maxFuel = param1;
         this._fuel = this._maxFuel;
      }
      
      public function get power() : Number
      {
         return this._power;
      }
      
      public function set power(param1:Number) : void
      {
         this._power = param1;
      }
      
      public function get shutdownTimer() : int
      {
         return this._shutdownTimer;
      }
      
      public function get shock_resist() : Number
      {
         return this._shock_resist;
      }
   }
}

