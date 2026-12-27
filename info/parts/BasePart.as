package info.parts
{
   import com.bglabs.data.UserData;
   import com.bglabs.data.XMLData;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import img.gui.DescriptionPanelImg;
   import info.RocketInfo;
   import info.unlocks.misc.UnlockableData;
   
   public class BasePart
   {
      
      internal var _name:String;
      
      public var name:String;
      
      public var description:String;
      
      public var type:String;
      
      public var bought:Boolean;
      
      public var unlockKey:String;
      
      protected var _price:int;
      
      protected var _shopImageName:String;
      
      public var imageSub:String;
      
      protected var _stats:Dictionary;
      
      protected var _bonusDescr:String;
      
      public function BasePart()
      {
         super();
      }
      
      public static function create(param1:XMLData, param2:String, param3:String, param4:String, param5:PartsManager) : BasePart
      {
         var _loc6_:BasePart = new BasePart();
         _loc6_.initStats(param1,param2,param3,param4,param5);
         return _loc6_;
      }
      
      public function createShopImage() : MovieClip
      {
         var _loc1_:Class = Class(getDefinitionByName(this._shopImageName));
         return MovieClip(new _loc1_());
      }
      
      public function isOpen() : Boolean
      {
         if(this.unlockKey == "")
         {
            return true;
         }
         if(RocketInfo.info.missions.unlockInfo[this.unlockKey])
         {
            if(RocketInfo.info.missions.unlockInfo[this.unlockKey] <= RocketInfo.statistic.giftsTotal.getValue())
            {
               return true;
            }
            return false;
         }
         return !RocketInfo.info.unlocks.isLocked(this.unlockKey);
      }
      
      internal function initStats(param1:XMLData, param2:String, param3:String, param4:String, param5:PartsManager) : void
      {
         var _loc6_:int = int(param1.lenght);
         this.type = param2;
         this._stats = param1.getParamDict();
         if(this._stats["image"] != null)
         {
            this.imageSub = this._stats["image"];
            this._shopImageName = "assets." + param3 + this.imageSub + param4;
         }
         delete this._stats["image"];
         if(this._stats["price"] == null || this._stats["price"] == 0)
         {
            this._price = 0;
            this.bought = true;
            param5.addToDefault(this);
         }
         else
         {
            this._price = this._stats["price"];
            this.bought = false;
         }
         delete this._stats["price"];
         if(this._stats["descr"])
         {
            this.description = this._stats["descr"];
            delete this._stats["descr"];
         }
         if(this._stats["name"])
         {
            this.name = this._stats["name"];
            delete this._stats["name"];
         }
         this._name = "pt_" + param2 + this.imageSub;
         if(this._stats["unlock"])
         {
            this.unlockKey = this._stats["unlock"];
            RocketInfo.info.unlocks.registerUnlockable(this.unlockKey,new UnlockableData(UnlockableData.PART,this));
            delete this._stats["unlock"];
         }
         else
         {
            this.unlockKey = "";
         }
      }
      
      public function getStat(param1:String, param2:Number = 0) : Number
      {
         if(this._stats[param1])
         {
            return this._stats[param1];
         }
         return param2;
      }
      
      public function getListOfStats() : Dictionary
      {
         return this._stats;
      }
      
      public function save() : void
      {
         if(this.bought)
         {
            UserData.instance.setData(this._name,this.bought);
         }
      }
      
      public function load() : void
      {
         if(this._price == 0)
         {
            this.bought = true;
         }
         else
         {
            this.bought = UserData.instance.getData(this._name,false);
         }
      }
      
      public function generateBonusDesc(param1:DescriptionPanelImg) : void
      {
         var _loc2_:Dictionary = null;
         var _loc3_:String = null;
         var _loc4_:Vector.<String> = null;
         var _loc5_:int = 0;
         if(this._bonusDescr == null)
         {
            _loc2_ = new Dictionary();
            for(_loc3_ in this._stats)
            {
               if(_loc3_ != "img_type")
               {
                  _loc2_[_loc3_] = this._stats[_loc3_];
               }
            }
            this._bonusDescr = "";
            param1.bonusTxt.multiline = true;
            param1.bonusTxt.wordWrap = true;
            _loc4_ = PartTypes.getMainStats(this.type);
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc3_ = _loc4_[_loc5_];
               if(_loc2_[_loc3_])
               {
                  this._bonusDescr += PartStats.getDescription(_loc3_,_loc2_[_loc3_]) + " \n";
                  delete _loc2_[_loc3_];
               }
               _loc5_++;
            }
            _loc4_ = PartTypes.getAdditionalStats(this.type);
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc3_ = _loc4_[_loc5_];
               if(_loc2_[_loc3_])
               {
                  this._bonusDescr += PartStats.getDescription(_loc3_,_loc2_[_loc3_]) + " \n";
                  delete _loc2_[_loc3_];
               }
               _loc5_++;
            }
            for(_loc3_ in _loc2_)
            {
               if(_loc2_[_loc3_])
               {
                  this._bonusDescr += PartStats.getDescription(_loc3_,_loc2_[_loc3_]) + " \n";
               }
            }
            _loc2_ = null;
         }
         param1.bonusTxt.htmlText = this._bonusDescr;
      }
      
      public function get price() : int
      {
         return this._price * RocketInfo.info.parts.getStatValue(PartStats.DISCOUNT,1);
      }
   }
}

