package upg_ach_game.player.avchievements
{
   import com.bglabs.data.UserData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import upg_ach_game.player.statistic.Statistic;
   
   public class Achievement
   {
      
      protected var _levels:Vector.<int>;
      
      protected var _curLevel:int;
      
      protected var _name:String;
      
      public var description:String;
      
      public var name:String;
      
      protected var _image:MovieClip;
      
      protected var _callback:Function;
      
      protected var _onOver:Function;
      
      protected var _onLeave:Function;
      
      public function Achievement()
      {
         super();
         this._curLevel = 0;
         this._levels = new Vector.<int>();
         this._levels.push(0);
      }
      
      public function initStat(param1:Statistic) : void
      {
      }
      
      public function activate(param1:DisplayObjectContainer) : void
      {
         if(!this._image)
         {
            this._image = MovieClip(param1.getChildByName(this._name));
            if(this._image)
            {
               if(this._image.nameTxt)
               {
                  this._image.nameTxt.text = this.name;
               }
               this._image.gotoAndStop(this._curLevel + 1);
            }
         }
         else
         {
            this._image.gotoAndStop(this._curLevel + 1);
         }
      }
      
      public function deactivate() : void
      {
      }
      
      public function upgradeCost() : int
      {
         if(this._curLevel + 1 < this._levels.length)
         {
            return this._levels[this._curLevel + 1];
         }
         return 0;
      }
      
      protected function levelUp(param1:int = -1) : void
      {
         if(param1 >= 0)
         {
            this._curLevel = param1;
         }
         else
         {
            ++this._curLevel;
         }
         if(this._image)
         {
            this._image.gotoAndStop(this._curLevel + 1);
         }
         this.updateValues();
      }
      
      public function check(param1:Number) : void
      {
         var _loc2_:int = this.upgradeCost();
         if(_loc2_ > 0 && param1 >= _loc2_)
         {
            this.levelUp();
            this.onLevelUp();
            if(this._callback != null)
            {
               this._callback(this);
            }
            return;
         }
      }
      
      public function activateMouseActions(param1:Function = null, param2:Function = null) : void
      {
         if(this._image)
         {
            if(param1 != null)
            {
               this._onOver = param1;
               this._image.addEventListener(MouseEvent.MOUSE_OVER,this.onOverCallback);
            }
            if(param2 != null)
            {
               this._onLeave = param2;
               this._image.addEventListener(MouseEvent.MOUSE_OUT,this.onLeaveCallback);
            }
         }
      }
      
      protected function onOverCallback(param1:MouseEvent) : void
      {
         if(this._onOver != null)
         {
            this._onOver(this,param1);
         }
      }
      
      protected function onLeaveCallback(param1:MouseEvent) : void
      {
         if(this._onLeave != null)
         {
            this._onLeave(this,param1);
         }
      }
      
      public function deactivaMouseActions() : void
      {
         if(this._image)
         {
            if(this._onOver != null)
            {
               this._image.removeEventListener(MouseEvent.MOUSE_OVER,this.onOverCallback);
            }
            if(this._onLeave != null)
            {
               this._image.removeEventListener(MouseEvent.MOUSE_OUT,this.onLeaveCallback);
            }
         }
      }
      
      public function activateCallback(param1:Function) : void
      {
         this._callback = param1;
      }
      
      public function deactivateCallback() : void
      {
         this._callback = null;
      }
      
      public function save() : void
      {
         UserData.instance.setData(this._name,this._curLevel);
      }
      
      public function load() : void
      {
         this.levelUp(UserData.instance.getData(this._name,0));
      }
      
      protected function updateValues() : void
      {
      }
      
      protected function onLevelUp() : void
      {
      }
      
      public function get image() : MovieClip
      {
         return this._image;
      }
      
      public function get id() : String
      {
         return this._name;
      }
      
      public function isComplete() : Boolean
      {
         return this._curLevel == this._levels.length - 1;
      }
   }
}

