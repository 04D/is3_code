package info.parts
{
   import com.bglabs.data.UserData;
   import com.bglabs.data.XMLData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import settings.GameSettings;
   import settings.XmlLinks;
   import upg_ach_game.BGE;
   
   public class PartsManager
   {
      
      public static var instance:PartsManager;
      
      protected var _unlocked:Dictionary;
      
      public var head:BasePart;
      
      public var body:BasePart;
      
      public var engines:BasePart;
      
      public var fins:BasePart;
      
      public var boosters:BasePart;
      
      public var misc:Vector.<BasePart>;
      
      public var defaultParts:Dictionary;
      
      protected var _partsByType:Dictionary;
      
      protected var _totalStats:Dictionary;
      
      public function PartsManager()
      {
         super();
         this.init();
         this.load();
      }
      
      internal function addToDefault(param1:BasePart) : void
      {
         this.defaultParts[param1.type] = param1;
      }
      
      internal function installDefault(param1:String) : void
      {
         if(this.defaultParts[param1])
         {
            this.install(BasePart(this.defaultParts[param1]));
         }
      }
      
      public function isInstalled(param1:BasePart) : Boolean
      {
         var _loc2_:int = 0;
         switch(param1.type)
         {
            case PartTypes.HEAD:
               if(this.head == param1)
               {
                  return true;
               }
               return false;
            case PartTypes.BODY:
               if(this.body == param1)
               {
                  return true;
               }
               return false;
            case PartTypes.ENGINES:
               if(this.engines == param1)
               {
                  return true;
               }
               return false;
            case PartTypes.FINS:
               if(this.fins == param1)
               {
                  return true;
               }
               return false;
            case PartTypes.BOOSTERS:
               if(this.boosters == param1)
               {
                  return true;
               }
               return false;
            case PartTypes.MISC2:
            case PartTypes.MISC:
               _loc2_ = 0;
               while(_loc2_ < this.misc.length)
               {
                  if(this.misc[_loc2_] == param1)
                  {
                     return true;
                  }
                  _loc2_++;
               }
               return false;
            default:
               return true;
         }
      }
      
      public function install(param1:BasePart) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         switch(param1.type)
         {
            case PartTypes.HEAD:
               if(this.head)
               {
                  this._removeStats(this.head);
               }
               this.head = param1;
               this._addStats(this.head);
               break;
            case PartTypes.BODY:
               if(this.body)
               {
                  this._removeStats(this.body);
               }
               this.body = param1;
               this._addStats(this.body);
               break;
            case PartTypes.ENGINES:
               if(this.engines)
               {
                  this._removeStats(this.engines);
               }
               this.engines = param1;
               this._addStats(this.engines);
               break;
            case PartTypes.FINS:
               if(this.fins)
               {
                  this._removeStats(this.fins);
               }
               this.fins = param1;
               this._addStats(this.fins);
               break;
            case PartTypes.BOOSTERS:
               if(this.boosters)
               {
                  this._removeStats(this.boosters);
               }
               this.boosters = param1;
               this._addStats(this.boosters);
               break;
            case PartTypes.MISC2:
            case PartTypes.MISC:
               if(this.getStat(PartStats.SLOTS) + param1.getStat(PartStats.SLOTS) <= this.getStat(PartStats.MAX_SLOTS))
               {
                  this.misc.push(param1);
                  this._addStats(param1);
                  break;
               }
               return false;
         }
         return true;
      }
      
      public function uninstallMiscByName(param1:String) : void
      {
         var _loc2_:* = int(this.misc.length - 1);
         while(_loc2_ >= 0)
         {
            if(this.misc[_loc2_].imageSub.search(param1) > -1)
            {
               this.uninstall(this.misc[_loc2_]);
            }
            _loc2_--;
         }
      }
      
      public function uninstallMiscByStat(param1:String) : void
      {
         var _loc2_:* = int(this.misc.length - 1);
         while(_loc2_ >= 0)
         {
            if(this.misc[_loc2_].getStat(PartStats.RADAR,Number.MIN_VALUE) > Number.MIN_VALUE)
            {
               this.uninstall(this.misc[_loc2_]);
            }
            _loc2_--;
         }
      }
      
      public function uninstallAllMisc() : void
      {
         while(this.misc.length > 0)
         {
            this._removeStats(this.misc.pop());
         }
      }
      
      public function uninstall(param1:BasePart) : Boolean
      {
         var _loc2_:int = 0;
         switch(param1.type)
         {
            case PartTypes.HEAD:
               if(this.head == param1)
               {
                  this.installDefault(param1.type);
                  break;
               }
               return false;
            case PartTypes.BODY:
               if(this.body == param1)
               {
                  this.installDefault(param1.type);
                  break;
               }
               return false;
            case PartTypes.ENGINES:
               if(this.engines == param1)
               {
                  this.installDefault(param1.type);
                  break;
               }
               return false;
            case PartTypes.FINS:
               if(this.fins == param1)
               {
                  this.installDefault(param1.type);
                  break;
               }
               return false;
            case PartTypes.BOOSTERS:
               if(this.boosters == param1)
               {
                  this.installDefault(param1.type);
                  break;
               }
               return false;
            case PartTypes.MISC2:
            case PartTypes.MISC:
               _loc2_ = 0;
               while(_loc2_ < this.misc.length)
               {
                  if(this.misc[_loc2_] == param1)
                  {
                     this._removeStats(param1);
                     this.misc.splice(_loc2_,1);
                     return true;
                  }
                  _loc2_++;
               }
         }
         return true;
      }
      
      public function getStat(param1:String, param2:Number = 0) : Number
      {
         if(this._totalStats[param1])
         {
            return this._totalStats[param1];
         }
         return param2;
      }
      
      public function getStatValue(param1:String, param2:Number = 0) : Number
      {
         if(this._totalStats[param1])
         {
            return this.calcStat(param1,this._totalStats[param1]);
         }
         return param2;
      }
      
      protected function calcStat(param1:String, param2:Number) : Number
      {
         switch(param1)
         {
            case PartStats.AIR_RESIST:
               return GameSettings.MIN_AIR_RESIST + (GameSettings.MAX_AIR_RESIST - GameSettings.MIN_AIR_RESIST) * param2 / (100 + param2);
            case PartStats.SHOCK_RESIST:
               return 100 / (100 + param2);
            case PartStats.WIND_RES:
               return 100 / (100 + param2);
            case PartStats.B_POWER:
               return param2 * this.getStat(PartStats.BOOSTER_MOD,1);
            case PartStats.FUEL:
               return param2 * this.getStat(PartStats.FUEL_MOD,1);
            case PartStats.B_FUEL_COST:
               return 100 / (100 + param2);
            case PartStats.SOLAR:
               return 100 / (100 + param2);
            case PartStats.FUEL_COST:
               return 100 / (100 + param2);
            case PartStats.REFUELING:
               return 1 + param2 * 0.01;
            case PartStats.REPAIR:
               return 1 + param2 * 0.01;
            case PartStats.DISCOUNT:
               return 1 - param2 * 0.01;
            case PartStats.WEIGHT:
               return param2 * this.getStat(PartStats.WEIGHT_MOD,1);
            case PartStats.GATHER:
               return param2 * this.getStat(PartStats.GATHER_MOD,1);
            case PartStats.GATHER_POWER:
               return param2 * this.getStat(PartStats.GATHER_MOD,1);
            case PartStats.HP:
               return param2 * this.getStatValue(PartStats.HP_MOD,1);
            case PartStats.HP_MOD:
               return 100 / (100 + param2);
            case PartStats.GATES_CH:
               if(param2 < 0)
               {
                  return 100 / (100 - param2);
               }
               return 1 + 2 * param2 / (100 + param2);
            case PartStats.OBST_CH:
               return 100 / (100 + param2);
            case PartStats.OBST_CH_IN:
               return 1 + 2 * param2 / (100 + param2);
            case PartStats.UFO_CH:
               return 1 + 2 * param2 / (100 + param2);
            case PartStats.SHTORM_CH:
               return 1 + 2 * param2 / (100 + param2);
            case PartStats.FUEL_CH:
               if(param2 < 0)
               {
                  return 100 / (100 - param2);
               }
               return 1 + 2 * param2 / (100 + param2);
            case PartStats.GIFT_CH:
               if(param2 < 0)
               {
                  return 100 / (100 - param2);
               }
               return 1 + 2 * param2 / (100 + param2);
            case PartStats.BFUEL_CH:
               return 1 + 2 * param2 / (100 + param2);
            default:
               return param2;
         }
      }
      
      protected function _removeStats(param1:BasePart) : void
      {
         var _loc3_:String = null;
         var _loc2_:Dictionary = param1.getListOfStats();
         for(_loc3_ in _loc2_)
         {
            this._totalStats[_loc3_] -= _loc2_[_loc3_];
            if(this._totalStats[_loc3_] < 0)
            {
               BGE.log("ERROR stat after decreasing is < 0 id=" + _loc3_);
            }
            if(this._totalStats[_loc3_] <= 0)
            {
               delete this._totalStats[_loc3_];
            }
         }
      }
      
      public function addStat(param1:String, param2:Number) : void
      {
         if(this._totalStats[param1])
         {
            this._totalStats[param1] += param2;
         }
         else
         {
            this._totalStats[param1] = param2;
         }
      }
      
      protected function _addStats(param1:BasePart) : void
      {
         var _loc3_:String = null;
         var _loc2_:Dictionary = param1.getListOfStats();
         for(_loc3_ in _loc2_)
         {
            if(this._totalStats[_loc3_])
            {
               this._totalStats[_loc3_] += Number(_loc2_[_loc3_]);
            }
            else
            {
               this._totalStats[_loc3_] = Number(_loc2_[_loc3_]);
            }
         }
      }
      
      public function getPartsList(param1:String) : Vector.<BasePart>
      {
         if(this._partsByType[param1] == null)
         {
            this._partsByType[param1] = new Vector.<BasePart>();
         }
         return Vector.<BasePart>(this._partsByType[param1]);
      }
      
      public function insertStatsInfo(param1:MovieClip) : void
      {
         var _loc2_:TextField = null;
         var _loc3_:String = null;
         for(_loc3_ in this._totalStats)
         {
            _loc2_ = param1.getChildByName(_loc3_) as TextField;
            if(_loc2_)
            {
               if(_loc3_ == PartStats.AIR_RESIST)
               {
                  _loc2_.text = String(int(this.getStatValue(_loc3_) * 10000) / 10000);
               }
               else
               {
                  _loc2_.text = String(int(this.getStatValue(_loc3_) * 100) / 100);
               }
            }
         }
      }
      
      protected function init() : void
      {
         var _loc3_:XMLData = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         this._unlocked = new Dictionary();
         this.misc = new Vector.<BasePart>();
         this._partsByType = new Dictionary();
         this._totalStats = new Dictionary();
         this.defaultParts = new Dictionary();
         var _loc1_:XMLData = new XMLData(new XML(new XmlLinks.PartsXML()));
         var _loc2_:int = int(_loc1_.lenght);
         var _loc8_:int = 0;
         while(_loc8_ < _loc2_)
         {
            _loc3_ = _loc1_.getTableAt(_loc8_);
            _loc4_ = _loc3_.getParam("type");
            if(_loc4_ == null)
            {
               BGE.log("ERROR: no type for the parts list in parts.xml");
            }
            _loc5_ = _loc3_.getParam("shop_img");
            _loc6_ = _loc3_.getParam("sub_shop_img","");
            if(_loc5_ == null)
            {
               BGE.log("ERROR: no shop_image for the parts list in parts.xml");
            }
            _loc7_ = int(_loc3_.lenght);
            _loc9_ = 0;
            while(_loc9_ < _loc7_)
            {
               this.getPartsList(_loc4_).push(BasePart.create(_loc3_.getTableAt(_loc9_),_loc4_,_loc5_,_loc6_,this));
               _loc9_++;
            }
            _loc8_++;
         }
      }
      
      public function save() : void
      {
         var _loc1_:Vector.<BasePart> = null;
         var _loc2_:int = 0;
         var _loc4_:BasePart = null;
         for each(_loc1_ in this._partsByType)
         {
            for each(_loc4_ in _loc1_)
            {
               _loc4_.save();
            }
         }
         UserData.instance.setData("inst_" + PartTypes.HEAD,this.head._name);
         UserData.instance.setData("inst_" + PartTypes.BODY,this.body._name);
         UserData.instance.setData("inst_" + PartTypes.FINS,this.fins._name);
         UserData.instance.setData("inst_" + PartTypes.ENGINES,this.engines._name);
         UserData.instance.setData("inst_" + PartTypes.BOOSTERS,this.boosters._name);
         _loc2_ = 0;
         while(_loc2_ < 12)
         {
            UserData.instance.setData("inst_" + PartTypes.MISC + "_" + _loc2_.toString(),"");
            UserData.instance.setData("inst_" + PartTypes.MISC2 + "_" + _loc2_.toString(),"");
            _loc2_++;
         }
         var _loc3_:int = 0;
         while(_loc3_ < this.misc.length)
         {
            UserData.instance.setData("inst_" + this.misc[_loc3_].type + "_" + _loc3_.toString(),this.misc[_loc3_]._name);
            _loc3_++;
         }
      }
      
      public function load() : void
      {
         var _loc1_:Vector.<BasePart> = null;
         var _loc2_:String = null;
         var _loc3_:BasePart = null;
         this._unlocked = new Dictionary();
         this._totalStats = new Dictionary();
         this.head = null;
         this.body = null;
         this.fins = null;
         this.engines = null;
         this.boosters = null;
         this.misc = new Vector.<BasePart>();
         for each(_loc1_ in this._partsByType)
         {
            for each(_loc3_ in _loc1_)
            {
               _loc3_.load();
            }
         }
         _loc2_ = UserData.instance.getData("inst_" + PartTypes.HEAD,"");
         if(_loc2_ == "" && _loc2_ != "0")
         {
            this.installDefault(PartTypes.HEAD);
         }
         else
         {
            this.install(this._searchPartByNameAndType(_loc2_,PartTypes.HEAD));
         }
         _loc2_ = UserData.instance.getData("inst_" + PartTypes.BODY,"");
         if(_loc2_ == "" && _loc2_ != "0")
         {
            this.installDefault(PartTypes.BODY);
         }
         else
         {
            this.install(this._searchPartByNameAndType(_loc2_,PartTypes.BODY));
         }
         _loc2_ = UserData.instance.getData("inst_" + PartTypes.FINS,"");
         if(_loc2_ == "" && _loc2_ != "0")
         {
            this.installDefault(PartTypes.FINS);
         }
         else
         {
            this.install(this._searchPartByNameAndType(_loc2_,PartTypes.FINS));
         }
         _loc2_ = UserData.instance.getData("inst_" + PartTypes.ENGINES,"");
         if(_loc2_ == "" && _loc2_ != "0")
         {
            this.installDefault(PartTypes.ENGINES);
         }
         else
         {
            this.install(this._searchPartByNameAndType(_loc2_,PartTypes.ENGINES));
         }
         _loc2_ = UserData.instance.getData("inst_" + PartTypes.BOOSTERS,"");
         if(_loc2_ == "" && _loc2_ != "0")
         {
            this.installDefault(PartTypes.BOOSTERS);
         }
         else
         {
            this.install(this._searchPartByNameAndType(_loc2_,PartTypes.BOOSTERS));
         }
      }
      
      public function loadMisc() : void
      {
         this._loadMisc(PartTypes.MISC);
         this._loadMisc(PartTypes.MISC2);
      }
      
      private function _loadMisc(param1:String) : void
      {
         var _loc2_:String = null;
         var _loc3_:BasePart = null;
         var _loc4_:int = 0;
         while(_loc4_ < 12)
         {
            _loc2_ = UserData.instance.getData("inst_" + param1 + "_" + _loc4_.toString(),"");
            _loc3_ = this._searchPartByNameAndType(_loc2_,param1);
            if(_loc3_)
            {
               this.install(_loc3_);
            }
            _loc4_++;
         }
      }
      
      public function unlockPart(param1:String) : void
      {
         this._unlocked[param1] = true;
      }
      
      public function isUnlocked(param1:String) : Boolean
      {
         if(this._unlocked[param1])
         {
            return true;
         }
         return false;
      }
      
      protected function _searchPartByNameAndType(param1:String, param2:String) : BasePart
      {
         var _loc3_:Vector.<BasePart> = this.getPartsList(param2);
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            if(_loc3_[_loc5_]._name == param1)
            {
               return _loc3_[_loc5_];
            }
            _loc5_++;
         }
         return null;
      }
   }
}

