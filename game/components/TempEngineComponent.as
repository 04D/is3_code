package game.components
{
   import com.bglabs.engine.sound.SoundManager;
   import com.bglabs.particle.StardusParticlesRenderer;
   import flash.display.MovieClip;
   import info.parts.PartStats;
   import info.parts.PartsManager;
   import lib.sounds.EngineSnd;
   
   public class TempEngineComponent extends EngineComponent
   {
      
      public function TempEngineComponent()
      {
         super();
      }
      
      override protected function initStats() : void
      {
         _maxFuel = 1000000;
         _fuelCost = 1;
         _power = PartsManager.instance.getStatValue(PartStats.H_POWER) * 1.5;
         _fuel = _maxFuel;
         _air_resist = PartsManager.instance.getStatValue(PartStats.AIR_RESIST);
         _shock_resist = PartsManager.instance.getStatValue(PartStats.SHOCK_RESIST);
      }
      
      override protected function initFlameImages() : void
      {
         _flames = new Vector.<MovieClip>();
         _particles = new Vector.<StardusParticlesRenderer>();
         _sound = SoundManager.instance.add(new EngineSnd(),SoundManager.SFX,0,int.MAX_VALUE);
         _sound.stop();
      }
   }
}

