package upg_ach_game.screens
{
   import com.bglabs.data.UserData;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.core.InputKey;
   import com.pblabs.screens.ScreenManager;
   import flash.events.MouseEvent;
   import img.gui.MainMenuWindow;
   import upg_ach_game.BGE;
   
   public class MainMenuScreenTemplate extends BasicScreen
   {
      
      public function MainMenuScreenTemplate()
      {
         super();
         _window = new MainMenuWindow();
         addChild(_window);
      }
      
      override public function onShow() : void
      {
         super.onShow();
      }
      
      override public function onHide() : void
      {
         super.onHide();
      }
      
      protected function onPlayClick(param1:MouseEvent = null) : void
      {
         BGE.sounds.buttonClick();
         if(UserData.instance.getData("newgame",true))
         {
            ScreenManager.instance.goto(Screens.START_COMICS);
         }
         else
         {
            ScreenManager.instance.goto(Screens.UPGRADES);
         }
      }
      
      override public function activateElements() : void
      {
         super.activateElements();
         if(_window.playBtn)
         {
            _window.playBtn.addEventListener(MouseEvent.CLICK,this.onPlayClick);
         }
         if(_window.deleteBtn)
         {
            _window.deleteBtn.addEventListener(MouseEvent.CLICK,this.onDelClick);
         }
      }
      
      override public function deactivateElements() : void
      {
         super.deactivateElements();
         if(_window.playBtn)
         {
            _window.playBtn.removeEventListener(MouseEvent.CLICK,this.onPlayClick);
         }
         if(_window.deleteBtn)
         {
            _window.deleteBtn.removeEventListener(MouseEvent.CLICK,this.onDelClick);
         }
      }
      
      private function onDelClick(param1:MouseEvent) : void
      {
         UserData.instance.clear();
         BGE.playerInfo.load();
      }
      
      override public function onFrame(param1:Number) : void
      {
         if(PBE.inputManager.keyJustPressed(InputKey.ENTER.keyCode))
         {
            this.onPlayClick();
         }
      }
   }
}

