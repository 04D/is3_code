package game.components
{
   import com.bglabs.engine.sound.SoundManager;
   import com.bglabs.particle.StardusParticlesRenderer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.Level;
   import game.builders.RocketBuilder;
   import info.RocketInfo;
   import info.parts.PartStats;
   import info.parts.PartsManager;
   import lib.sounds.EngineSnd;
   import settings.GameSettings;
   import upg_ach_game.BGE;
   
   public class HeadEngineComponent extends EngineComponent
   {
      
      public function HeadEngineComponent()
      {
         super();
      }
      
      override protected function initStats() : void
      {
         var _loc1_:PartsManager = null;
         _loc1_ = RocketInfo.info.parts;
         _maxFuel = _loc1_.getStatValue(PartStats.H_FUEL);
         _fuelCost = _loc1_.getStatValue(PartStats.FUEL_COST,1);
         _spaceCost = _fuelCost * 0.5 * _loc1_.getStatValue(PartStats.SOLAR,1);
         _power = _loc1_.getStatValue(PartStats.H_POWER);
         _fuel = _maxFuel;
         _air_resist = _loc1_.getStatValue(PartStats.AIR_RESIST);
         _shock_resist = _loc1_.getStatValue(PartStats.SHOCK_RESIST,1);
         _fuelCostBuffCount = 0;
         _fuelCostBuff = _fuelCost - 100 / (100 / _fuelCost - 100 + RocketInfo.info.parts.getStatValue(PartStats.SPEED_UP_FC,0) + 100);
      }
      
      override protected function initFlameImages() : void
      {
         var _loc2_:MovieClip = null;
         _sound = SoundManager.instance.add(new EngineSnd(),SoundManager.SFX,0,int.MAX_VALUE);
         _sound.stop();
         _flames = new Vector.<MovieClip>();
         _particles = new Vector.<StardusParticlesRenderer>();
         var _loc1_:int = 1;
         _loc2_ = RocketBuilder.headImg.engineHolder.engine.fire;
         if(_loc2_)
         {
            _flames.push(_loc2_);
            if(GameSettings.particlesOn)
            {
               RocketBuilder.createFireParticle(owner,_particles,"headFire",RocketBuilder.headImg.parent.globalToLocal(_loc2_.parent.localToGlobal(new Point(_loc2_.x,_loc2_.y + _loc2_.height))));
            }
            _loc2_ = RocketBuilder.headImg.engineHolder.engine["fire" + _loc1_.toString()];
            while(_loc2_)
            {
               _flames.push(_loc2_);
               if(GameSettings.particlesOn)
               {
                  RocketBuilder.createFireParticle(owner,_particles,"headFire" + String(_loc1_),RocketBuilder.headImg.parent.globalToLocal(_loc2_.parent.localToGlobal(new Point(_loc2_.x,_loc2_.y + _loc2_.height))));
               }
               _loc1_++;
               _loc2_ = RocketBuilder.headImg.engineHolder.engine["fire" + _loc1_.toString()];
            }
         }
         else
         {
            BGE.log("WARNING: fire not found in head engine");
         }
         if(_isWorking && Level.instance.level != Level.SPACE)
         {
            particlesOn();
         }
         else
         {
            _loc1_ = 0;
            while(_loc1_ < _particles.length)
            {
               _particles[_loc1_].stopAllEmiters();
               _loc1_++;
            }
         }
      }
   }
}

