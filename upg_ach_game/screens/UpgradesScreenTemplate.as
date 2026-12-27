package upg_ach_game.screens
{
   import img.gui.UpgradesWindow;
   import upg_ach_game.BGE;
   import upg_ach_game.game.AchMessenger;
   
   public class UpgradesScreenTemplate extends BasicScreen
   {
      
      protected var _messenger:AchMessenger;
      
      public function UpgradesScreenTemplate()
      {
         super();
         _window = new UpgradesWindow();
         addChild(_window);
      }
      
      override public function onShow() : void
      {
         super.onShow();
         BGE.playerInfo.upgrades.activate(_window,this.onBuy);
         if(_window.achMessengerHolder)
         {
            this._messenger = BGE.constructor.messenger();
            while(_window.achMessengerHolder.numChildren > 0)
            {
               _window.achMessengerHolder.removeChildAt(0);
            }
            this._messenger.addParent(_window.achMessengerHolder);
            BGE.playerInfo.ach.activateCallback(this._messenger.createAchMessage);
         }
         this.onBuy();
      }
      
      protected function onBuy() : void
      {
         if(_window.resuorseTxt)
         {
            _window.resuorseTxt.text = BGE.playerInfo.statictic.upgradeResuorse.getValue();
         }
      }
      
      override public function onHide() : void
      {
         BGE.playerInfo.upgrades.deactivate();
         if(_window.achMessengerHolder)
         {
            BGE.playerInfo.ach.deactivateCallback();
            this._messenger.removeParent();
            this._messenger = null;
         }
         super.onHide();
      }
      
      override public function onTick(param1:Number) : void
      {
         super.onTick(param1);
         if(this._messenger)
         {
            this._messenger.update();
         }
      }
   }
}

