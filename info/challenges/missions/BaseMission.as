package info.challenges.missions
{
   import com.bglabs.data.UserData;
   import com.bglabs.data.XMLData;
   import com.pblabs.engine.PBE;
   import game.components.gui.UIComponent;
   import info.GameStatistic;
   import info.RocketInfo;
   import info.challenges.tasks.TaskList;
   import lib.messages.MissionCompleteMsgMov;
   import upg_ach_game.player.statistic.Stat;
   
   public class BaseMission
   {
      
      protected var _descr:String;
      
      protected var _shopDescr:String;
      
      protected var _levels:Vector.<int>;
      
      protected var _rewards:Vector.<int>;
      
      protected var _id:String;
      
      protected var _checkStat:String;
      
      protected var _currentMission:int;
      
      protected var _isComplete:Boolean;
      
      protected var _callback:Function;
      
      protected var _list:TaskList;
      
      protected var _rewardStat:String;
      
      protected var _rewardVals:Vector.<int>;
      
      protected var _unlockStat:String;
      
      protected var _unlockValue:int;
      
      public function BaseMission(param1:XMLData)
      {
         super();
         this.init(param1);
         this._currentMission = 0;
         this._isComplete = false;
      }
      
      public function init(param1:XMLData) : void
      {
         this._id = param1.name;
         this._descr = param1.getParam("desc","");
         this._checkStat = param1.getParam("stat","");
         this._levels = this._toVector(param1.getParam("lvls","0"));
         this._rewards = this._toVector(param1.getParam("rewards","0"));
         this._unlockStat = param1.getParam("unlockStat","");
         this._unlockValue = param1.getParam("unlockValue",0);
         this._rewardStat = param1.getParam("rewardStat","feul");
         this._rewardVals = this._toVector(param1.getParam("rewardVal","4.4.4.5.5.5.6.6.6.7.8.10.10.10.10"));
         this._shopDescr = param1.getParam("shopDescr",this._descr);
      }
      
      public function getShopDescription() : String
      {
         if(this._currentMission < this._levels.length)
         {
            return this._shopDescr.replace("@",String(this._levels[this._currentMission]));
         }
         return this._descr;
      }
      
      public function getChance() : int
      {
         return 60 - this._currentMission * 3;
      }
      
      public function canBeSelected() : Boolean
      {
         var _loc1_:Stat = null;
         if(this._unlockStat != "")
         {
            _loc1_ = RocketInfo.statistic.getStatByName(this._unlockStat);
            if(_loc1_)
            {
               if(_loc1_.getValue() > this._unlockValue && this._currentMission < this._levels.length)
               {
                  return true;
               }
               return false;
            }
            return false;
         }
         return this._currentMission < this._levels.length;
      }
      
      public function submit() : void
      {
         if(this._isComplete)
         {
            RocketInfo.statistic.sendVar(GameStatistic.MONEY,this._rewards[this._currentMission]);
            RocketInfo.statistic.sendVar(GameStatistic.MISSSION_DONE,1);
            RocketInfo.info.parts.addStat(this._rewardStat,this._rewardVals[this._currentMission]);
            ++this._currentMission;
         }
         RocketInfo.statistic.removeCallback(this._checkStat,this.check);
      }
      
      public function prepair() : void
      {
         this._isComplete = false;
         RocketInfo.statistic.addCallback(this._checkStat,this.check);
      }
      
      public function save() : void
      {
         UserData.instance.setData(this._id,this._currentMission);
      }
      
      public function load() : void
      {
         this._currentMission = UserData.instance.getData(this._id,0);
         var _loc1_:int = 0;
         while(_loc1_ < this._currentMission)
         {
            RocketInfo.info.parts.addStat(this._rewardStat,this._rewardVals[_loc1_]);
            _loc1_++;
         }
      }
      
      public function createTaskList() : TaskList
      {
         this._list = new TaskList("Mission");
         this._list.addTask("d",this._descr);
         this._list.addTask("p","Progress: 0/" + String(this._levels[this._currentMission]));
         return this._list;
      }
      
      public function check(param1:Number) : void
      {
         var _loc2_:UIComponent = null;
         if(param1 >= this._levels[this._currentMission])
         {
            this._list.updateTask("p","Progress: " + String(this._levels[this._currentMission]) + "/" + String(this._levels[this._currentMission]));
            this._list.setComplete(true);
            this._isComplete = true;
            _loc2_ = PBE.lookupComponentByName("game","ui") as UIComponent;
            if(_loc2_)
            {
               _loc2_.addMessage(new MissionCompleteMsgMov());
            }
            RocketInfo.statistic.removeCallback(this._checkStat,this.check);
            if(this._callback != null)
            {
               this._callback(this);
            }
            return;
         }
         if(this._id == "chl_ace" && RocketInfo.statistic._hit.getValue() > 0)
         {
            this._list.setFailed();
            RocketInfo.statistic.removeCallback(this._checkStat,this.check);
            if(this._callback != null)
            {
               this._callback(this);
            }
         }
         else
         {
            this._list.updateTask("p","Progress: " + String(param1) + "/" + String(this._levels[this._currentMission]));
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
      
      public function get id() : String
      {
         return this._id;
      }
      
      public function get isComplete() : Boolean
      {
         return this._isComplete;
      }
      
      public function get descr() : String
      {
         return this._descr;
      }
      
      public function get reward() : int
      {
         return this._rewards[this._currentMission];
      }
      
      public function get level() : int
      {
         return this._levels[this._currentMission];
      }
      
      public function clearList() : void
      {
         this._list = null;
      }
      
      public function getStatReward() : int
      {
         if(this._currentMission < this._rewardVals.length)
         {
            return this._rewardVals[this._currentMission];
         }
         return 0;
      }
   }
}

