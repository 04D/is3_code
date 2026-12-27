package info.challenges.tasks
{
   import com.bglabs.engine.sound.SoundManager;
   import img.gui.game.TaskListImg;
   import lib.sounds.MissionCompleteSnd;
   import lib.sounds.MissionFailedSnd;
   
   public class TaskList
   {
      
      public var bg:TaskListImg;
      
      protected var _tasks:Vector.<Task>;
      
      protected var offset:int = 25;
      
      public function TaskList(param1:String)
      {
         super();
         this.bg = new TaskListImg();
         this.bg.nameTxt.text = param1;
         this._tasks = new Vector.<Task>();
      }
      
      public function addTask(param1:String, param2:String) : void
      {
         var _loc3_:Task = this._get(param1);
         if(!_loc3_)
         {
            _loc3_ = new Task();
            _loc3_.id = param1;
            this.bg.addChild(_loc3_.bg);
            this._tasks.push(_loc3_);
         }
         _loc3_.setText(param2);
         this._lineupTasks();
      }
      
      protected function _get(param1:String) : Task
      {
         var _loc2_:int = int(this._tasks.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._tasks[_loc3_].id == param1)
            {
               return this._tasks[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      protected function _lineupTasks() : void
      {
         var _loc1_:Number = 10;
         var _loc2_:int = int(this._tasks.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this._tasks[_loc3_].bg.y = _loc1_;
            _loc1_ += this.offset;
            _loc3_++;
         }
      }
      
      public function setFailed() : void
      {
         this.removeTasks();
         SoundManager.instance.add(new MissionFailedSnd(),SoundManager.SFX);
         this.bg.gotoAndPlay("failed");
      }
      
      public function removeTasks() : void
      {
         var _loc1_:* = int(this._tasks.length - 1);
         while(_loc1_ >= 0)
         {
            this.bg.removeChild(this._tasks[_loc1_].bg);
            _loc1_--;
         }
         this._tasks.length = 0;
      }
      
      public function setComplete(param1:Boolean) : void
      {
         if(param1)
         {
            SoundManager.instance.add(new MissionCompleteSnd(),SoundManager.SFX);
            this.bg.complete.gotoAndPlay("on");
            this.bg.gotoAndStop(1);
         }
         else
         {
            this.bg.complete.gotoAndPlay("off");
         }
      }
      
      public function updateTask(param1:String, param2:String) : void
      {
         this._get(param1).setText(param2);
      }
   }
}

