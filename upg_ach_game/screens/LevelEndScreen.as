package upg_ach_game.screens
{
   import img.gui.LevelEndWindow;
   import upg_ach_game.BGE;
   
   public class LevelEndScreen extends BasicScreen
   {
      
      public function LevelEndScreen()
      {
         super();
         _window = new LevelEndWindow();
         addChild(_window);
      }
      
      override public function onShow() : void
      {
         BGE.playerInfo.save();
         super.onShow();
      }
   }
}

