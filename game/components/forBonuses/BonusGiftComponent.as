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
   
   public class BonusGiftComponent extends BonusComponent
   {
      
      protected var _power:int;
      
      protected var _isUfo:Boolean;
      
      public function BonusGiftComponent(param1:int, param2:Boolean = false)
      {
         super();
         this._power = param1;
         this._isUfo = param2;
      }
      
      override public function activate() : void
      {
         var _loc2_:int = 0;
         var _loc3_:UIComponent = null;
         var _loc1_:GameStatistic = RocketInfo.statistic;
         _loc1_.sendVar(sendStat,1);
         if(moneyForGift > 0)
         {
            _loc2_ = this._power * moneyForGift;
            _loc3_ = PBE.lookupComponentByName("game","ui") as UIComponent;
            if(_loc3_)
            {
               _loc3_.addMoney(_loc2_);
            }
            _loc1_.sendVar(GameStatistic.MONEY_FOR_PICKUPS,_loc2_);
         }
         _loc1_.sendVar(GameStatistic.GIFT_GATHERED,this._power);
         _loc1_.sendVar(GameStatistic.TOTAL_GATHERED,1);
         SoundManager.instance.add(new BonusMoneySnd(),SoundManager.SFX);
         if(this._isUfo)
         {
            _loc1_.sendVar(GameStatistic.GIFT_STOLEN,this._power);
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

