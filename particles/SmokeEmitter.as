package particles
{
   import com.bglabs.display.BitmapHolder;
   import com.bglabs.particle.StardusEmitter;
   import idv.cjcat.stardust.common.actions.Age;
   import idv.cjcat.stardust.common.actions.DeathLife;
   import idv.cjcat.stardust.common.actions.ScaleCurve;
   import idv.cjcat.stardust.common.clocks.Clock;
   import idv.cjcat.stardust.common.initializers.Life;
   import idv.cjcat.stardust.common.initializers.Scale;
   import idv.cjcat.stardust.common.math.UniformRandom;
   import idv.cjcat.stardust.twoD.actions.Damping;
   import idv.cjcat.stardust.twoD.actions.Move;
   import idv.cjcat.stardust.twoD.display.Circle;
   import idv.cjcat.stardust.twoD.initializers.DisplayObjectClass;
   import idv.cjcat.stardust.twoD.initializers.Omega;
   import idv.cjcat.stardust.twoD.initializers.Position;
   import idv.cjcat.stardust.twoD.initializers.Velocity;
   import idv.cjcat.stardust.twoD.zones.SectorZone;
   import lib.effects.SmokeImg;
   
   public class SmokeEmitter extends StardusEmitter
   {
      
      private static const LIFE_VAR:Number = 10;
      
      private static const SCALE_AVG:Number = 1;
      
      private static const SCALE_VAR:Number = 0.4;
      
      private static const GROWING_TIME:Number = 5;
      
      private static const SHRINKING_TIME:Number = 10;
      
      private static const SPEED_AVG:Number = 10;
      
      private static const SPEED_VAR:Number = 8;
      
      private static const OMEGA_AVG:Number = 0;
      
      private static const OMEGA_VAR:Number = 5;
      
      private static const DAMPING:Number = 0.1;
      
      public function SmokeEmitter(param1:Clock, param2:Number = 20)
      {
         super(param1);
         addInitializer(new Position(singlePoint));
         addInitializer(new DisplayObjectClass(Circle));
         addInitializer(new DisplayObjectClass(BitmapHolder,[new SmokeImg(1,1)]));
         addInitializer(new Life(new UniformRandom(param2,LIFE_VAR)));
         addInitializer(new Scale(new UniformRandom(SCALE_AVG,SCALE_VAR)));
         addInitializer(new Velocity(new SectorZone(0,0,2.5,5,60,120)));
         addInitializer(new Omega(new UniformRandom(OMEGA_AVG,OMEGA_VAR)));
         addAction(new Age());
         addAction(new DeathLife());
         addAction(new Damping(DAMPING));
         addAction(new ScaleCurve(GROWING_TIME,SHRINKING_TIME));
         addAction(new Move());
      }
   }
}

