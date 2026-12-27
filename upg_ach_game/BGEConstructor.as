package upg_ach_game
{
   import flash.display.MovieClip;
   import upg_ach_game.game.AchMessenger;
   import upg_ach_game.game.BaseGame;
   import upg_ach_game.game.BaseLevel;
   import upg_ach_game.player.PlayerInfo;
   import upg_ach_game.player.avchievements.Achievement;
   import upg_ach_game.player.avchievements.AchievementManager;
   import upg_ach_game.player.statistic.Statistic;
   import upg_ach_game.player.upgrades.Upgrade;
   import upg_ach_game.player.upgrades.UpgradeManager;
   import upg_ach_game.screens.AchievementsScreenTemplate;
   import upg_ach_game.screens.EndComicsScreenTemplate;
   import upg_ach_game.screens.GameScreenTemplate;
   import upg_ach_game.screens.LevelEndScreen;
   import upg_ach_game.screens.LevelWinScreen;
   import upg_ach_game.screens.MainMenuScreenTemplate;
   import upg_ach_game.screens.StartComicsScreenTemplate;
   import upg_ach_game.screens.UpgradesScreenTemplate;
   
   public class BGEConstructor
   {
      
      public function BGEConstructor()
      {
         super();
      }
      
      public function get upgradesVector() : Vector.<Upgrade>
      {
         return new Vector.<Upgrade>();
      }
      
      public function get achievementsVector() : Vector.<Achievement>
      {
         return new Vector.<Achievement>();
      }
      
      public function get upgradeManager() : UpgradeManager
      {
         return new UpgradeManager();
      }
      
      public function get achievementManager() : AchievementManager
      {
         return new AchievementManager();
      }
      
      public function get statistic() : Statistic
      {
         return new Statistic();
      }
      
      public function get playerInfo() : PlayerInfo
      {
         return new PlayerInfo();
      }
      
      public function messenger() : AchMessenger
      {
         return new AchMessenger();
      }
      
      public function game(param1:MovieClip) : BaseGame
      {
         return new BaseGame(param1);
      }
      
      public function level(param1:int = 1) : BaseLevel
      {
         return new BaseLevel(param1);
      }
      
      public function get achievementsScreen() : AchievementsScreenTemplate
      {
         return new AchievementsScreenTemplate();
      }
      
      public function get gameScreen() : GameScreenTemplate
      {
         return new GameScreenTemplate();
      }
      
      public function get levelWinScreen() : LevelWinScreen
      {
         return new LevelWinScreen();
      }
      
      public function get levelEndScreen() : LevelEndScreen
      {
         return new LevelEndScreen();
      }
      
      public function get mainMenuScreen() : MainMenuScreenTemplate
      {
         return new MainMenuScreenTemplate();
      }
      
      public function get startComicsScreen() : StartComicsScreenTemplate
      {
         return new StartComicsScreenTemplate();
      }
      
      public function get endComicsScreen() : EndComicsScreenTemplate
      {
         return new EndComicsScreenTemplate();
      }
      
      public function get upgradesScreen() : UpgradesScreenTemplate
      {
         return new UpgradesScreenTemplate();
      }
   }
}

