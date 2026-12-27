package upg_ach_game.player.avchievements
{
   import flash.display.DisplayObjectContainer;
   import upg_ach_game.BGE;
   import upg_ach_game.player.statistic.Statistic;
   
   public class AchievementManager
   {
      
      protected var _ach:Vector.<Achievement>;
      
      public function AchievementManager()
      {
         super();
         this._ach = BGE.constructor.achievementsVector;
         this.load();
      }
      
      public function initStat(param1:Statistic) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._ach.length)
         {
            this._ach[_loc2_].initStat(param1);
            _loc2_++;
         }
      }
      
      public function countCompleted() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this._ach.length)
         {
            if(this._ach[_loc2_].isComplete())
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function save() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._ach.length)
         {
            this._ach[_loc1_].save();
            _loc1_++;
         }
      }
      
      public function load() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._ach.length)
         {
            this._ach[_loc1_].load();
            _loc1_++;
         }
      }
      
      public function activate(param1:DisplayObjectContainer) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._ach.length)
         {
            this._ach[_loc2_].activate(param1);
            _loc2_++;
         }
      }
      
      public function deactivate() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._ach.length)
         {
            this._ach[_loc1_].deactivate();
            _loc1_++;
         }
      }
      
      public function activateCallback(param1:Function) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._ach.length)
         {
            this._ach[_loc2_].activateCallback(param1);
            _loc2_++;
         }
      }
      
      public function deactivateCallback() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._ach.length)
         {
            this._ach[_loc1_].deactivateCallback();
            _loc1_++;
         }
      }
      
      public function activateMouseActions(param1:Function = null, param2:Function = null) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < this._ach.length)
         {
            this._ach[_loc3_].activateMouseActions(param1,param2);
            _loc3_++;
         }
      }
      
      public function deactivateMouseActions() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._ach.length)
         {
            this._ach[_loc1_].deactivaMouseActions();
            _loc1_++;
         }
      }
      
      public function getAchievementById(param1:String) : Achievement
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._ach.length)
         {
            if(this._ach[_loc2_].id == param1)
            {
               return this._ach[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
   }
}

