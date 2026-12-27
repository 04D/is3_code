package screen.shop
{
   import com.bglabs.engine.sound.SoundManager;
   import engineItems.Tools;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import img.gui.CellImg;
   import info.GameStatistic;
   import info.RocketInfo;
   import info.parts.BasePart;
   import info.parts.PartTypes;
   import info.unlocks.UnlockKeys;
   import lib.sounds.InstallSnd;
   import upg_ach_game.BGE;
   import upg_ach_game.player.statistic.Stat;
   
   public class Cell
   {
      
      public static const MONEY:int = 0;
      
      public static const SLOTS:int = 1;
      
      public static const ROCKET:int = 2;
      
      public static const DEVICE:int = 3;
      
      public static const STATS:int = 4;
      
      public static const UPGR:int = 5;
      
      public static const SLOTS_CHECK:int = 6;
      
      public static const NO_SLOTS:int = 7;
      
      public var bg:CellImg;
      
      public var item:BasePart;
      
      protected var callback:Function;
      
      protected var callbackOver:Function;
      
      protected var callbackOut:Function;
      
      public function Cell(param1:BasePart, param2:Function, param3:Function = null, param4:Function = null, param5:Function = null, param6:Function = null)
      {
         var _loc9_:int = 0;
         super();
         var _loc7_:Boolean = param1.isOpen();
         this.bg = new CellImg();
         this.item = param1;
         if(_loc7_)
         {
            this.callback = param2;
            this.callbackOver = param3;
            this.callbackOut = param4;
            this.bg.closed.visible = false;
            this.bg.hidden.visible = false;
         }
         else
         {
            this.callback = null;
            this.bg.cost.visible = false;
            if(this.item.unlockKey.substr(0,6) == "unl_pt")
            {
               _loc9_ = int(RocketInfo.info.missions.unlockInfo[this.item.unlockKey]);
               _loc9_ = _loc9_ - RocketInfo.statistic.giftsTotal.getValue();
               this.bg.closed.numTxt.text = String(_loc9_);
               this.bg.hidden.visible = false;
            }
            else
            {
               this.bg.closed.numTxt.visible = false;
               this.bg.closed.visible = false;
            }
            this.callbackOver = param5;
            this.callbackOut = param6;
         }
         var _loc8_:MovieClip = this.item.createShopImage();
         _loc8_.stop();
         this._removePoints(_loc8_);
         if(_loc8_.left)
         {
            _loc8_.left.stop();
            this._removePoints(_loc8_.left);
         }
         if(_loc8_.right)
         {
            _loc8_.right.stop();
            this._removePoints(_loc8_.right);
         }
         Tools.adjustImage(_loc8_,50,50);
         _loc8_.mouseEnabled = false;
         this.bg.addChildAt(_loc8_,1);
         this.bg.installed.gotoAndStop("is_off");
         this.bg.installed.mouseEnabled = false;
         if(this.item.bought)
         {
            this.bg.cost.visible = false;
            if(RocketInfo.info.parts.isInstalled(this.item))
            {
               this.bg.installed.gotoAndStop("is_on");
               this.bg.addEventListener(MouseEvent.CLICK,this.onUninstall);
            }
            else
            {
               this.bg.addEventListener(MouseEvent.CLICK,this.onInstall);
            }
         }
         else if(_loc7_)
         {
            this.bg.cost.costTxt.text = this.item.price.toString();
            this.bg.addEventListener(MouseEvent.CLICK,this.onBuy);
         }
         this.bg.addEventListener(MouseEvent.MOUSE_OVER,this.onOver);
         this.bg.addEventListener(MouseEvent.MOUSE_OUT,this.onOut);
      }
      
      private function onOut(param1:MouseEvent) : void
      {
         if(this.callbackOut != null)
         {
            this.callbackOut();
         }
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         if(this.callbackOver != null)
         {
            this.callbackOver(this.item,this.bg.x,this.bg.y);
         }
      }
      
      protected function _removePoints(param1:MovieClip) : void
      {
         var _loc2_:int = 0;
         var _loc3_:MovieClip = param1.getChildByName("point" + String(_loc2_)) as MovieClip;
         while(_loc3_)
         {
            param1.removeChild(_loc3_);
            _loc2_++;
            _loc3_ = param1.getChildByName("point" + String(_loc2_)) as MovieClip;
         }
      }
      
      protected function _removeListeners() : void
      {
         this.bg.removeEventListener(MouseEvent.CLICK,this.onInstall);
         this.bg.removeEventListener(MouseEvent.CLICK,this.onUninstall);
         this.bg.removeEventListener(MouseEvent.CLICK,this.onBuy);
         this.bg.removeEventListener(MouseEvent.MOUSE_OVER,this.onOver);
         this.bg.removeEventListener(MouseEvent.MOUSE_OUT,this.onOut);
      }
      
      private function onBuy(param1:MouseEvent = null) : void
      {
         var _loc2_:Stat = null;
         if(RocketInfo.info.statictic.upgradeResuorse.getValue() >= this.item.price)
         {
            if(this.item.type == PartTypes.MISC || this.item.type == PartTypes.MISC2)
            {
               RocketInfo.info.unlocks.unlock(UnlockKeys.UP_SLOTS);
               this.callback(UPGR);
            }
            if(this.item.type == PartTypes.BOOSTERS)
            {
               RocketInfo.info.unlocks.unlock(UnlockKeys.UP_BOOST);
               this.callback(UPGR);
            }
            if(this.item.type == PartTypes.HEAD || this.item.type == PartTypes.MISC || this.item.type == PartTypes.MISC2)
            {
               this.callback(SLOTS_CHECK);
            }
            BGE.sounds.buyClick();
            this.bg.cost.visible = false;
            RocketInfo.info.statictic.upgradeResuorse.setValue(-this.item.price);
            RocketInfo.info.statictic.sendVar(GameStatistic.MONEY_SPENT,this.item.price);
            if(this.item.type == PartTypes.MISC || this.item.type == PartTypes.MISC2)
            {
               RocketInfo.info.statictic.sendVar("misc",1);
               _loc2_ = RocketInfo.statistic.getStatByName("st_misc");
               if(_loc2_.getValue() >= 10)
               {
                  RocketInfo.info.unlocks.unlock("unl_upSlots");
               }
            }
            else
            {
               RocketInfo.info.statictic.sendVar(this.item.type,1);
            }
            this.item.bought = true;
            this.callback(MONEY);
            this.bg.removeEventListener(MouseEvent.CLICK,this.onBuy);
            this.bg.addEventListener(MouseEvent.CLICK,this.onInstall);
            this.onInstall();
         }
         else
         {
            BGE.sounds.noMoneyBuyClick();
         }
      }
      
      private function onInstall(param1:MouseEvent = null) : void
      {
         if(this.item.imageSub.search("radar") > -1)
         {
            RocketInfo.info.parts.uninstallMiscByName("radar");
         }
         if(this.item.imageSub.search("h_engine") > -1)
         {
            RocketInfo.info.parts.uninstallMiscByName("h_engine");
         }
         if(this.item.imageSub.search("Mod_") > -1)
         {
            RocketInfo.info.parts.uninstallMiscByName("Mod_");
         }
         var _loc2_:Boolean = RocketInfo.info.parts.install(this.item);
         if(this.item.type == PartTypes.MISC || this.item.type == PartTypes.MISC2)
         {
            if(_loc2_)
            {
               SoundManager.instance.add(new InstallSnd(),SoundManager.SFX);
               this.callback(DEVICE);
            }
            else
            {
               BGE.sounds.noMoneyBuyClick();
               this.callback(NO_SLOTS);
            }
         }
         else
         {
            SoundManager.instance.add(new InstallSnd(),SoundManager.SFX);
            this.callback(ROCKET);
         }
         if(this.item.type == PartTypes.HEAD || this.item.type == PartTypes.MISC || this.item.type == PartTypes.MISC2)
         {
            this.callback(SLOTS_CHECK);
         }
         this.callback(STATS);
         this.callback(SLOTS);
      }
      
      private function onUninstall(param1:MouseEvent = null) : void
      {
         RocketInfo.info.parts.uninstall(this.item);
         if(this.item.type == PartTypes.MISC || this.item.type == PartTypes.MISC2)
         {
            this.callback(DEVICE);
         }
         else
         {
            this.callback(ROCKET);
         }
         this.callback(STATS);
         this.callback(SLOTS);
      }
      
      public function destroy() : void
      {
         this._removeListeners();
         this.callback = null;
         this.item = null;
         if(this.bg.parent)
         {
            this.bg.parent.removeChild(this.bg);
         }
      }
      
      public function get x() : Number
      {
         return this.bg.x;
      }
      
      public function set x(param1:Number) : void
      {
         this.bg.x = param1;
      }
      
      public function get y() : Number
      {
         return this.bg.y;
      }
      
      public function set y(param1:Number) : void
      {
         this.bg.y = param1;
      }
   }
}

