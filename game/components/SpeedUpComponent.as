package game.components
{
   import Box2D.Common.Math.b2Vec2;
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.forRocket.BuffData;
   import game.components.forRocket.BuffsComponent;
   import info.GameStatistic;
   import info.RocketInfo;
   import info.parts.PartStats;
   import lib.sounds.SpeedUpSnd;
   import upg_ach_game.BGE;
   
   public class SpeedUpComponent extends TickedComponent
   {
      
      public static const WIDTH:int = 100;
      
      public static const HEIGHT:int = 180;
      
      public static const POWER:Number = 15;
      
      public static const TIME:int = 600;
      
      protected var _power:Number;
      
      protected var _time:int;
      
      protected var _wasActivated:Boolean = false;
      
      public function SpeedUpComponent()
      {
         super();
         this._power = POWER;
         this._time = int(TIME * (1 + RocketInfo.info.parts.getStat(PartStats.SPEED_UP,0) / 100));
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:Point = null;
         var _loc3_:Point = null;
         var _loc5_:Number = NaN;
         var _loc6_:DisplayObjectRenderer = null;
         var _loc7_:BuffsComponent = null;
         var _loc8_:SoundComponent = null;
         if(this._wasActivated)
         {
            return;
         }
         if(!owner)
         {
            return;
         }
         var _loc4_:Box2DSpatialComponent = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         if(!_loc4_)
         {
            BGE.log("WARNING: spatial is not found in SpeedUpComponent");
            return;
         }
         _loc2_ = _loc4_.position;
         _loc4_ = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         if(!_loc4_)
         {
            BGE.log("WARNING: rocket spatial is not found in SpeedUpComponent");
            return;
         }
         _loc3_ = _loc4_.position;
         _loc3_.x -= _loc2_.x;
         _loc3_.y -= _loc2_.y + 40;
         if(_loc3_.x > -WIDTH && _loc3_.x < WIDTH && _loc3_.y > -HEIGHT && _loc3_.y < 0)
         {
            RocketInfo.statistic.sendVar(GameStatistic.SPEED_GATES,1);
            this._wasActivated = true;
            _loc6_ = owner.lookupComponentByName("Render") as DisplayObjectRenderer;
            if(_loc6_)
            {
               MovieClip(_loc6_.displayObject).gotoAndPlay("off");
            }
            _loc7_ = PBE.lookupComponentByName("Rocket","buffs") as BuffsComponent;
            if(_loc7_)
            {
               SoundManager.instance.add(new SpeedUpSnd(),SoundManager.SFX);
               _loc8_ = owner.lookupComponentByName("snd") as SoundComponent;
               if(_loc8_)
               {
                  owner.removeComponent(_loc8_);
               }
               _loc7_.addBuff(new BuffData(this._power,this._time,BuffData.VSPEED_BUFF));
               _loc7_.addBuff(new BuffData(this._power * 2,30,BuffData.VSPEED_BUFF));
            }
            else
            {
               BGE.log("ERROR: accel not found SpeedUpComponent");
            }
         }
      }
      
      protected function applyBoost(param1:Box2DSpatialComponent, param2:Number) : void
      {
         if(!param1.owner || !param1.body)
         {
            return;
         }
         param1.body.ApplyForce(new b2Vec2(0,-param2),param1.body.GetWorldCenter());
      }
   }
}

