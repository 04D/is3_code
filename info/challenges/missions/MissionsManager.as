package info.challenges.missions
{
   import com.bglabs.data.UserData;
   import com.bglabs.data.XMLData;
   import flash.utils.Dictionary;
   import info.challenges.tasks.TaskList;
   import settings.XmlLinks;
   
   public class MissionsManager
   {
      
      public var missions:Vector.<BaseMission>;
      
      public var selectedMission:BaseMission;
      
      public var unlockInfo:Dictionary;
      
      public function MissionsManager()
      {
         super();
         this._init();
         this.load();
      }
      
      protected function _init() : void
      {
         var _loc1_:XMLData = null;
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:XMLData = null;
         var _loc6_:String = null;
         this.missions = new Vector.<BaseMission>();
         this.unlockInfo = new Dictionary();
         _loc5_ = new XMLData(new XML(new XmlLinks.UnlocksXML()));
         _loc3_ = int(_loc5_.lenght);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc1_ = _loc5_.getTableAt(_loc4_);
            _loc6_ = _loc1_.getParam("key","nokey");
            this.unlockInfo[_loc6_] = int(_loc1_.getParam("num",0));
            _loc4_++;
         }
         _loc5_ = new XMLData(new XML(new XmlLinks.MissionsXML()));
         _loc3_ = int(_loc5_.lenght);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            this.missions.push(new BaseMission(_loc5_.getTableAt(_loc4_)));
            _loc4_++;
         }
      }
      
      public function save() : void
      {
         var _loc1_:* = int(this.missions.length - 1);
         while(_loc1_ >= 0)
         {
            this.missions[_loc1_].save();
            _loc1_--;
         }
         if(this.selectedMission)
         {
            UserData.instance.setData("cur_mis",this.selectedMission.id);
         }
         else
         {
            UserData.instance.setData("cur_mis","none");
         }
      }
      
      public function load() : void
      {
         var _loc1_:* = int(this.missions.length - 1);
         while(_loc1_ >= 0)
         {
            this.missions[_loc1_].load();
            _loc1_--;
         }
         this.selectRandomMission();
      }
      
      public function getMissionById(param1:String) : BaseMission
      {
         var _loc2_:* = int(this.missions.length - 1);
         while(_loc2_ >= 0)
         {
            if(this.missions[_loc2_].id == param1)
            {
               return this.missions[_loc2_];
            }
            _loc2_--;
         }
         return null;
      }
      
      public function getChallengeById(param1:String) : BaseMission
      {
         if(param1 == "")
         {
            return null;
         }
         var _loc2_:* = int(this.missions.length - 1);
         while(_loc2_ >= 0)
         {
            if(this.missions[_loc2_].id == param1)
            {
               return this.missions[_loc2_];
            }
            _loc2_--;
         }
         return null;
      }
      
      public function selectRandomMission() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Vector.<BaseMission> = new Vector.<BaseMission>();
         var _loc4_:int = 0;
         _loc3_ = int(this.missions.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            if(this.missions[_loc2_].canBeSelected())
            {
               _loc1_.push(this.missions[_loc2_]);
               _loc4_ += this.missions[_loc2_].getChance();
            }
            _loc2_++;
         }
         _loc3_ = int(_loc1_.length);
         if(_loc3_ > 0)
         {
            _loc5_ = Math.random() * _loc4_;
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               if(_loc5_ <= _loc1_[_loc2_].getChance())
               {
                  this.selectedMission = _loc1_[_loc2_];
                  break;
               }
               _loc5_ -= _loc1_[_loc2_].getChance();
               _loc2_++;
            }
         }
         else
         {
            this.selectedMission = null;
         }
      }
      
      public function prepair() : void
      {
         if(this.selectedMission)
         {
            this.selectedMission.prepair();
         }
      }
      
      public function createTaskList() : TaskList
      {
         if(this.selectedMission)
         {
            return this.selectedMission.createTaskList();
         }
         return null;
      }
      
      public function submit() : void
      {
         if(this.selectedMission)
         {
            this.selectedMission.submit();
         }
      }
   }
}

