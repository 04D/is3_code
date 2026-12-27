package game.components.forBonuses
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import flash.geom.Point;
   import game.builders.RocketBuilder;
   import game.components.forRocket.HPComponent;
   import game.components.gui.UIComponent;
   import info.GameStatistic;
   import info.RocketInfo;
   import lib.sounds.RepairSnd;
   
   public class BonusRepairComponent extends BonusComponent
   {
      
      protected var _power:int;
      
      public function BonusRepairComponent(param1:int)
      {
         super();
         this._power = param1;
      }
      
      override public function activate() : void
      {
         var _loc3_:GameStatistic = null;
         SoundManager.instance.add(new RepairSnd(),SoundManager.SFX);
         var _loc1_:HPComponent = PBE.lookupComponentByName("Rocket","HP") as HPComponent;
         if(_loc1_)
         {
            _loc1_.addHP(this._power);
            _loc3_ = RocketInfo.statistic;
            _loc3_.sendVar(sendStat,1);
            _loc3_.sendVar(GameStatistic.TOTAL_GATHERED,1);
         }
         var _loc2_:UIComponent = PBE.lookupComponentByName("game","ui") as UIComponent;
         if(_loc2_)
         {
            _loc2_.updateRocketHealth();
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
            if(_loc3_.length < oth_radius)
            {
               _loc3_.normalize(oth_power);
               _loc4_.x += _loc3_.x;
               _loc4_.y += _loc3_.y;
               _loc2_.position = _loc4_;
            }
            return;
         }
      }
   }
}

