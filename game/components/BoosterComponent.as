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
   import info.RocketInfo;
   import info.parts.PartStats;
   import info.parts.PartsManager;
   import lib.sounds.BoosterOffSnd;
   import lib.sounds.BoosterOnSnd;
   import lib.sounds.BoostersSnd;
   import settings.GameSettings;
   
   public class BoosterComponent extends TickedComponent
   {
      
      protected var _fuel:Number;
      
      protected var _maxFuel:int;
      
      protected var _fuelCost:Number;
      
      protected var _power:Number;
      
      protected var _shock_resist:Number;
      
      protected var _flames:Vector.<MovieClip>;
      
      protected var _particles:Vector.<StardusParticlesRenderer>;
      
      protected var _isWorking:Boolean;
      
      protected var _controllOn:Boolean;
      
      protected var _shutdownTimer:int;
      
      protected var _heat:Number;
      
      protected var _maxHeat:Number;
      
      protected var _heatDescr:Number;
      
      protected var _overheated:Boolean;
      
      protected var _sound:SoundHandler;
      
      public function BoosterComponent()
      {
         super();
         updatePriority = 1;
         this.initStats();
      }
      
      public function get fuelPercent() : Number
      {
         return this._fuel / this._maxFuel;
      }
      
      public function get heatPercent() : Number
      {
         return this._heat / this._maxHeat;
      }
      
      override public function onTick(param1:Number) : void
      {
         this._update();
      }
      
      protected function _update() : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Point = null;
         if(!this._isWorking && this._heat > 0)
         {
            this.heat -= this._heatDescr;
            if(this._heat == 0 && this._overheated)
            {
               this._overheated = false;
               if(this._controllOn)
               {
                  this.turnON();
               }
            }
         }
         if(!owner)
         {
            return;
         }
         var _loc1_:Box2DSpatialComponent = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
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
            this.fuel -= this._fuelCost;
            ++this.heat;
            if(this._fuel == 0)
            {
               this.turnOFF();
               return;
            }
            if(this._fuel > this._maxFuel)
            {
               this._fuel = this._maxFuel;
            }
            _loc2_ = _loc1_.rotation;
            _loc3_ = Point.polar(this._power,(_loc2_ - 90) * Math.PI / 180);
            _loc1_.body.ApplyForce(new b2Vec2(_loc3_.x,_loc3_.y),_loc1_.body.GetWorldPoint(new b2Vec2(0,_loc1_.size.y * 0.5 - 10)));
            if(this._heat >= this._maxHeat)
            {
               this._overheated = true;
               this.turnOFF();
            }
         }
      }
      
      public function turnOffByTimer(param1:int) : void
      {
         this._shutdownTimer += int(param1 * this._shock_resist);
      }
      
      public function controllOn() : void
      {
         if(this._fuel <= 0 || this._overheated)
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
            this.turnOFF();
         }
      }
      
      public function turnON() : void
      {
         if(this._fuel <= 0 || this._overheated || this._isWorking)
         {
            return;
         }
         SoundManager.instance.add(new BoosterOnSnd(),SoundManager.SFX);
         this._isWorking = true;
         this.flameOn();
         this._sound.restart();
         this._sound.play();
      }
      
      public function turnOFF() : void
      {
         if(this._isWorking)
         {
            SoundManager.instance.add(new BoosterOffSnd(),SoundManager.SFX);
            this._isWorking = false;
            this.flameOff();
         }
         this._sound.stop();
      }
      
      protected function initStats() : void
      {
         var _loc1_:PartsManager = RocketInfo.info.parts;
         this._maxFuel = _loc1_.getStatValue(PartStats.B_FUEL);
         this._fuel = this._maxFuel;
         this._fuelCost = _loc1_.getStatValue(PartStats.B_FUEL_COST,1);
         this._power = _loc1_.getStatValue(PartStats.B_POWER);
         this._shock_resist = _loc1_.getStatValue(PartStats.SHOCK_RESIST);
         this._maxHeat = _loc1_.getStatValue(PartStats.HEAT);
         this._heat = 0;
         this._heatDescr = this._maxHeat / 30;
         this._overheated = false;
         this._isWorking = false;
      }
      
      public function resetFuelCost() : void
      {
         this._fuelCost = RocketInfo.info.parts.getStatValue(PartStats.B_FUEL_COST,1);
      }
      
      public function updateParticlesPosition() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         if(GameSettings.particlesOn && Boolean(RocketBuilder.boostersImg))
         {
            _loc2_ = 0;
            while(_loc2_ < this._particles.length)
            {
               if(this._particles[_loc2_].name.length == 10)
               {
                  if(this._particles[_loc2_].name == "boostFireL")
                  {
                     _loc1_ = RocketBuilder.boostersImg.left.fire;
                     this._particles[_loc2_].emitterOffset = RocketBuilder.boostersImg.parent.globalToLocal(RocketBuilder.boostersImg.left.localToGlobal(new Point(_loc1_.x,_loc1_.y + _loc1_.height)));
                  }
                  else
                  {
                     _loc1_ = RocketBuilder.boostersImg.right.fire;
                     this._particles[_loc2_].emitterOffset = RocketBuilder.boostersImg.parent.globalToLocal(RocketBuilder.boostersImg.right.localToGlobal(new Point(_loc1_.x,_loc1_.y + _loc1_.height)));
                  }
               }
               else if(this._particles[_loc2_].name.substring(0,10) == "boostFireL")
               {
                  _loc1_ = RocketBuilder.boostersImg.left["fire" + this._particles[_loc2_].name.substring(10,100)];
                  RocketBuilder.boostersImg.parent.globalToLocal(RocketBuilder.boostersImg.left.localToGlobal(new Point(_loc1_.x,_loc1_.y + _loc1_.height)));
               }
               else
               {
                  _loc1_ = RocketBuilder.boostersImg.right["fire" + this._particles[_loc2_].name.substring(10,100)];
                  RocketBuilder.boostersImg.parent.globalToLocal(RocketBuilder.boostersImg.right.localToGlobal(new Point(_loc1_.x,_loc1_.y + _loc1_.height)));
               }
               _loc2_++;
            }
         }
      }
      
      protected function initFlameImages() : void
      {
         var _loc2_:MovieClip = null;
         this._sound = SoundManager.instance.add(new BoostersSnd(),SoundManager.SFX,0,int.MAX_VALUE);
         this._sound.stop();
         this._flames = new Vector.<MovieClip>();
         this._particles = new Vector.<StardusParticlesRenderer>();
         var _loc1_:int = 1;
         if(RocketBuilder.boostersImg)
         {
            if(Boolean(RocketBuilder.boostersImg.left) && Boolean(RocketBuilder.boostersImg.left.fire))
            {
               _loc2_ = RocketBuilder.boostersImg.left.fire;
               this._flames.push(_loc2_);
               if(GameSettings.particlesOn)
               {
                  RocketBuilder.createFireParticle(owner,this._particles,"boostFireL",RocketBuilder.boostersImg.parent.globalToLocal(RocketBuilder.boostersImg.left.localToGlobal(new Point(_loc2_.x,_loc2_.y + _loc2_.height))));
               }
               while(RocketBuilder.boostersImg.left["fire" + _loc1_.toString()])
               {
                  _loc2_ = RocketBuilder.boostersImg.left["fire" + _loc1_.toString()];
                  this._flames.push(_loc2_);
                  if(GameSettings.particlesOn)
                  {
                     RocketBuilder.createFireParticle(owner,this._particles,"boostFireL" + String(_loc1_),RocketBuilder.boostersImg.parent.globalToLocal(RocketBuilder.boostersImg.left.localToGlobal(new Point(_loc2_.x,_loc2_.y + _loc2_.height))));
                  }
                  _loc1_++;
               }
            }
            _loc1_ = 1;
            if(Boolean(RocketBuilder.boostersImg.right) && Boolean(RocketBuilder.boostersImg.right.fire))
            {
               _loc2_ = RocketBuilder.boostersImg.right.fire;
               this._flames.push(_loc2_);
               if(GameSettings.particlesOn)
               {
                  RocketBuilder.createFireParticle(owner,this._particles,"boostFireR",RocketBuilder.boostersImg.parent.globalToLocal(RocketBuilder.boostersImg.right.localToGlobal(new Point(_loc2_.x,_loc2_.y + _loc2_.height))));
               }
               while(RocketBuilder.boostersImg.right["fire" + _loc1_.toString()])
               {
                  _loc2_ = RocketBuilder.boostersImg.right["fire" + _loc1_.toString()];
                  this._flames.push(_loc2_);
                  if(GameSettings.particlesOn)
                  {
                     RocketBuilder.createFireParticle(owner,this._particles,"boostFireR" + String(_loc1_),RocketBuilder.boostersImg.parent.globalToLocal(RocketBuilder.boostersImg.right.localToGlobal(new Point(_loc2_.x,_loc2_.y + _loc2_.height))));
                  }
                  _loc1_++;
               }
            }
         }
         this.flameOff();
      }
      
      public function removeFlame(param1:MovieClip) : void
      {
         this._sound.clear();
         this._sound = null;
         var _loc2_:* = int(this._flames.length - 1);
         while(_loc2_ >= 0)
         {
            if(this._flames[_loc2_] == param1)
            {
               this._flames.splice(_loc2_,1);
               return;
            }
            _loc2_--;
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
         if(Level.instance.level != Level.SPACE)
         {
            _loc1_ = 0;
            while(_loc1_ < this._particles.length)
            {
               this._particles[_loc1_].stopAllEmiters();
               _loc1_++;
            }
         }
      }
      
      public function setMaxFuel(param1:Number) : void
      {
         this._maxFuel = param1;
         this._fuel = this._maxFuel;
      }
      
      public function switchToHeadMod() : void
      {
         this._fuelCost *= 0.8;
         this._power *= 0.8;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         this.initFlameImages();
      }
      
      override protected function onRemove() : void
      {
         var _loc1_:int = 0;
         super.onRemove();
         this.turnOFF();
         if(this._flames)
         {
            _loc1_ = 0;
            while(_loc1_ < this._flames.length)
            {
               this._flames[_loc1_] = null;
               _loc1_++;
            }
         }
         if(!GameBuilder.particles)
         {
            GameBuilder.particles = new Vector.<StardusParticlesRenderer>();
         }
         if(this._particles)
         {
            _loc1_ = 0;
            while(_loc1_ < this._particles.length)
            {
               GameBuilder.particles.push(this._particles[_loc1_]);
               this._particles[_loc1_] = null;
               _loc1_++;
            }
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
      
      public function get fuel() : Number
      {
         return this._fuel;
      }
      
      public function set fuel(param1:Number) : void
      {
         this._fuel = param1;
         if(this._fuel < 0)
         {
            this._fuel = 0;
         }
         else if(this._fuel > this._maxFuel)
         {
            this._fuel = this._maxFuel;
         }
      }
      
      public function get heat() : Number
      {
         return this._heat;
      }
      
      public function set heat(param1:Number) : void
      {
         this._heat = param1;
         if(this._heat > this._maxHeat)
         {
            this._heat = this._maxHeat;
         }
         else if(this._heat < 0)
         {
            this._heat = 0;
         }
      }
   }
}

