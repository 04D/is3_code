package info.upgrades
{
   import com.bglabs.data.XMLData;
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import info.GameStatistic;
   import info.RocketInfo;
   import info.parts.PartsManager;
   import upg_ach_game.BGE;
   import upg_ach_game.player.upgrades.Upgrade;
   
   public class XMLUpgrade extends Upgrade
   {
      
      protected var _stats:Dictionary;
      
      public function XMLUpgrade()
      {
         super();
      }
      
      public static function create(param1:XMLData) : XMLUpgrade
      {
         var _loc2_:XMLUpgrade = new XMLUpgrade();
         _loc2_.initFromXML(param1);
         return _loc2_;
      }
      
      protected function initFromXML(param1:XMLData) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:XMLData = null;
         _name = param1.name;
         _levels = new Vector.<int>();
         var _loc2_:int = int(param1.lenght);
         this._stats = new Dictionary();
         name = param1.getParam("name","noname");
         _description = param1.getParam("descr","nodescrd");
         _loc3_ = param1.getParam("stat","");
         if(_loc3_ == "")
         {
            BGE.log("ERROR: stat is not set for upgrade " + _name);
         }
         while(_loc3_ != "")
         {
            this._stats[_loc3_] = new Vector.<Number>();
            _loc3_ = param1.getParam("stat" + _loc4_.toString(),"");
         }
         var _loc6_:Vector.<int> = this._toVector(param1.getParam("cost","0"));
         var _loc7_:int = 0;
         while(_loc7_ < _loc2_)
         {
            _loc5_ = param1.getTableAt(_loc7_);
            _levels.push(_loc6_[_loc7_]);
            _loc4_ = 0;
            for(_loc3_ in this._stats)
            {
               this._getValuesVector(_loc3_).push(_loc5_.getParam("data" + _loc4_.toString(),0));
               _loc4_++;
            }
            _loc7_++;
         }
      }
      
      override public function activate(param1:DisplayObjectContainer, param2:Function = null) : void
      {
         super.activate(param1,param2);
         if(_image)
         {
            _image.costTxt.mouseEnabled = false;
            this._updateCostField();
         }
      }
      
      protected function _updateCostField() : void
      {
         var _loc1_:int = upgradeCost();
         if(_loc1_ > 0)
         {
            _image.costTxt.text = String(_loc1_);
         }
         else
         {
            _image.costTxt.text = "MAX";
         }
      }
      
      protected function _getValuesVector(param1:String) : Vector.<Number>
      {
         if(this._stats[param1])
         {
            return Vector.<Number>(this._stats[param1]);
         }
         return null;
      }
      
      override protected function updateValues() : void
      {
         var _loc1_:String = null;
         this._updateCostField();
         if(_curLevel > 0)
         {
            for(_loc1_ in this._stats)
            {
               PartsManager.instance.addStat(_loc1_,this._getValuesVector(_loc1_)[_curLevel] - this._getValuesVector(_loc1_)[_curLevel - 1]);
            }
         }
         else
         {
            for(_loc1_ in this._stats)
            {
               PartsManager.instance.addStat(_loc1_,this._getValuesVector(_loc1_)[_curLevel]);
            }
         }
      }
      
      override protected function setValues() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this._stats)
         {
            PartsManager.instance.addStat(_loc1_,this._getValuesVector(_loc1_)[_curLevel]);
         }
      }
      
      override public function onClickLevelUp(param1:MouseEvent) : void
      {
         var _loc2_:int = upgradeCost();
         if(_loc2_ > 0)
         {
            if(BGE.playerInfo.statictic.upgradeResuorse.getValue() >= _loc2_)
            {
               levelUp();
               BGE.playerInfo.statictic.upgradeResuorse.setValue(-_loc2_);
               onLevelUp();
               if(_callback != null)
               {
                  _callback();
               }
               BGE.sounds.buyClick();
               RocketInfo.info.statictic.sendVar(GameStatistic.MONEY_SPENT,_loc2_);
               RocketInfo.info.statictic.sendVar(GameStatistic.UPGR,1);
               return;
            }
            BGE.sounds.noMoneyBuyClick();
         }
      }
      
      protected function _toVector(param1:String) : Vector.<int>
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Vector.<int> = new Vector.<int>();
         var _loc3_:Array = param1.split(".");
         _loc5_ = int(_loc3_.length);
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc2_[_loc4_] = int(_loc3_[_loc4_]);
            _loc4_++;
         }
         return _loc2_;
      }
   }
}

