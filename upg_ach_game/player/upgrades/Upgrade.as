package upg_ach_game.player.upgrades
{
   import com.bglabs.data.UserData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import upg_ach_game.BGE;
   
   public class Upgrade
   {
      
      protected var _levels:Vector.<int>;
      
      protected var _curLevel:int;
      
      protected var _name:String;
      
      protected var _description:String;
      
      public var name:String;
      
      protected var _image:MovieClip;
      
      protected var _callback:Function;
      
      protected var _callbackOver:Function;
      
      protected var _callbackOut:Function;
      
      public function Upgrade()
      {
         super();
         this._levels = new Vector.<int>();
         this._levels.push(0);
      }
      
      public function getImage() : MovieClip
      {
         return this._image;
      }
      
      public function activateOverOut(param1:Function = null, param2:Function = null) : void
      {
         if(!this._image)
         {
            return;
         }
         if(param1 != null)
         {
            this._image.addEventListener(MouseEvent.MOUSE_OVER,this.onOver);
            this._callbackOver = param1;
         }
         if(param2 != null)
         {
            this._image.addEventListener(MouseEvent.MOUSE_OUT,this.onOut);
            this._callbackOut = param2;
         }
      }
      
      public function deactivateOverOut() : void
      {
         this._callbackOut = null;
         this._callbackOver = null;
         if(this._image)
         {
            this._image.removeEventListener(MouseEvent.MOUSE_OVER,this.onOver);
            this._image.removeEventListener(MouseEvent.MOUSE_OUT,this.onOut);
         }
      }
      
      public function activate(param1:DisplayObjectContainer, param2:Function = null) : void
      {
         if(!this._image)
         {
            this._image = MovieClip(param1.getChildByName(this._name));
         }
         if(this._image)
         {
            this._image.gotoAndStop(this._curLevel + 1);
            this._image.buyBtn.addEventListener(MouseEvent.CLICK,this.onClickLevelUp);
         }
         this._callback = param2;
      }
      
      public function deactivate() : void
      {
         if(this._image)
         {
            this._image.buyBtn.removeEventListener(MouseEvent.CLICK,this.onClickLevelUp);
            this._image = null;
         }
         this._callback = null;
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
            this.setValues();
         }
         else
         {
            ++this._curLevel;
            this.updateValues();
         }
         if(this._image)
         {
            this._image.gotoAndStop(this._curLevel + 1);
         }
      }
      
      public function onClickLevelUp(param1:MouseEvent) : void
      {
         var _loc2_:int = this.upgradeCost();
         if(_loc2_ > 0)
         {
            if(BGE.playerInfo.statictic.upgradeResuorse.getValue() >= _loc2_)
            {
               this.levelUp();
               BGE.playerInfo.statictic.upgradeResuorse.setValue(-_loc2_);
               this.onLevelUp();
               if(this._callback != null)
               {
                  this._callback();
               }
               BGE.sounds.buyClick();
               return;
            }
            BGE.sounds.noMoneyBuyClick();
         }
      }
      
      protected function onOut(param1:MouseEvent) : void
      {
         if(this._callbackOut != null)
         {
            this._callbackOut();
         }
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         if(this._callbackOver != null)
         {
            this._callbackOver(this);
         }
      }
      
      public function save() : void
      {
         UserData.instance.setData(this._name,this._curLevel);
      }
      
      public function load() : void
      {
         this.levelUp(UserData.instance.getData(this._name,0));
      }
      
      protected function setValues() : void
      {
      }
      
      protected function updateValues() : void
      {
      }
      
      protected function onLevelUp() : void
      {
      }
      
      public function get description() : String
      {
         return this._description;
      }
   }
}

