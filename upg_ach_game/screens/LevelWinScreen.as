package upg_ach_game.screens
{
   import img.gui.LevelWinWindow;
   import upg_ach_game.BGE;
   
   public class LevelWinScreen extends BasicScreen
   {
      
      public function LevelWinScreen()
      {
         super();
         _window = new LevelWinWindow();
      }
      
      override public function onShow() : void
      {
         addChild(_window);
         BGE.playerInfo.save();
         super.onShow();
      }
      
      override public function onHide() : void
      {
         removeChild(_window);
         _window = new LevelWinWindow();
      }
   }
}

