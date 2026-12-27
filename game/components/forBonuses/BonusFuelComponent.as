package game.components.forBonuses
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import flash.geom.Point;
   import game.builders.RocketBuilder;
   import game.components.BoosterComponent;
   import game.components.EngineComponent;
   import info.GameStatistic;
   import info.RocketInfo;
   import info.parts.PartStats;
   import lib.sounds.BonusFuelSnd;
   import upg_ach_game.BGE;
   
   public class BonusFuelComponent extends BonusComponent
   {
      
      protected var _power:int;
      
      public function BonusFuelComponent(param1:int)
      {
         super();
         this._power = param1;
      }
      
      override public function activate() : void
      {
         var _loc4_:GameStatistic = null;
         SoundManager.instance.add(new BonusFuelSnd(),SoundManager.SFX);
         var _loc1_:EngineComponent = PBE.lookupComponentByName("Rocket","Engine") as EngineComponent;
         if(_loc1_)
         {
            _loc1_.fuel += this._power;
            _loc4_ = RocketInfo.statistic;
            _loc4_.sendVar(sendStat,1);
            _loc4_.sendVar(GameStatistic.F_FUEL_GATHERED,1);
            _loc4_.sendVar(GameStatistic.TOTAL_GATHERED,1);
         }
         else
         {
            BGE.log("WARNING: rocket engine not found");
         }
         var _loc2_:Number = RocketInfo.info.parts.getStat(PartStats.BOOST_REFUEL,0);
         if(_loc2_ == 0)
         {
            return;
         }
         var _loc3_:BoosterComponent = PBE.lookupComponentByName("Rocket","Boosters") as BoosterComponent;
         if(_loc3_)
         {
            _loc3_.fuel += this._power * _loc2_;
         }
      }
      
      override public function onTick(param1:Number) : void
      {
         if(RocketBuilder.headDestroyed)
         {
            return;
         }
         var _loc2_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:Point = _loc2_.position;
         if(owner)
         {
            _loc2_ = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
            var _loc4_:Point = _loc2_.position;
            _loc3_.offset(-_loc4_.x,-_loc4_.y);
            if(_loc3_.length < f_radius)
            {
               _loc3_.normalize(f_power);
               _loc4_.x += _loc3_.x;
               _loc4_.y += _loc3_.y;
               _loc2_.position = _loc4_;
            }
            return;
         }
      }
   }
}

