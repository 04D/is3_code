package game.components.forBonuses
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import flash.geom.Point;
   import game.builders.RocketBuilder;
   import game.components.gui.UIComponent;
   import info.GameStatistic;
   import info.RocketInfo;
   import lib.sounds.BonusMoneySnd;
   
   public class BonusMoneyComponent extends BonusComponent
   {
      
      protected var _power:int;
      
      public function BonusMoneyComponent(param1:int)
      {
         super();
         this._power = param1;
      }
      
      override public function activate() : void
      {
         var _loc1_:UIComponent = PBE.lookupComponentByName("game","ui") as UIComponent;
         if(_loc1_)
         {
            _loc1_.addMoney(this._power);
         }
         var _loc2_:GameStatistic = RocketInfo.statistic;
         _loc2_.sendVar(sendStat,1);
         _loc2_.sendVar(GameStatistic.MONEY_FOR_PICKUPS,this._power);
         _loc2_.sendVar(GameStatistic.MONEY_GATHERED,1);
         _loc2_.sendVar(GameStatistic.TOTAL_GATHERED,1);
         SoundManager.instance.add(new BonusMoneySnd(),SoundManager.SFX);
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
            if(_loc3_.length < radius)
            {
               _loc3_.normalize(power);
               _loc4_.x += _loc3_.x;
               _loc4_.y += _loc3_.y;
               _loc2_.position = _loc4_;
            }
            return;
         }
      }
   }
}

