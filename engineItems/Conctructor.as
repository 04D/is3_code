package engineItems
{
   import com.bglabs.data.XMLData;
   import info.GameStatistic;
   import info.RocketInfo;
   import info.achievements.MyAchMessanger;
   import info.achievements.XMLAchievement;
   import info.upgrades.HiddenXMLUpgrade;
   import info.upgrades.XMLUpgrade;
   import screen.GameScreen;
   import screen.MainMenuScreen;
   import screen.ShopScreen;
   import settings.XmlLinks;
   import upg_ach_game.BGEConstructor;
   import upg_ach_game.game.AchMessenger;
   import upg_ach_game.player.PlayerInfo;
   import upg_ach_game.player.avchievements.Achievement;
   import upg_ach_game.player.statistic.Statistic;
   import upg_ach_game.player.upgrades.Upgrade;
   import upg_ach_game.screens.GameScreenTemplate;
   import upg_ach_game.screens.MainMenuScreenTemplate;
   import upg_ach_game.screens.UpgradesScreenTemplate;
   
   public class Conctructor extends BGEConstructor
   {
      
      public function Conctructor()
      {
         super();
      }
      
      override public function get statistic() : Statistic
      {
         return new GameStatistic();
      }
      
      override public function get achievementsVector() : Vector.<Achievement>
      {
         var _loc1_:XMLData = new XMLData(new XML(new XmlLinks.achievementsXML()));
         var _loc2_:Vector.<Achievement> = new Vector.<Achievement>();
         var _loc3_:int = int(_loc1_.lenght);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_.push(new XMLAchievement(_loc1_.getTableAt(_loc4_)));
            _loc4_++;
         }
         return _loc2_;
      }
      
      override public function get upgradesVector() : Vector.<Upgrade>
      {
         var _loc4_:XMLData = null;
         var _loc1_:XMLData = new XMLData(new XML(new XmlLinks.upgradesXML()));
         var _loc2_:Vector.<Upgrade> = new Vector.<Upgrade>();
         var _loc3_:int = int(_loc1_.lenght);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = _loc1_.getTableAt(_loc5_);
            if(_loc4_.getParam("hidden",0) == 0)
            {
               _loc2_.push(XMLUpgrade.create(_loc4_));
            }
            else
            {
               _loc2_.push(HiddenXMLUpgrade.create(_loc4_));
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      override public function get upgradesScreen() : UpgradesScreenTemplate
      {
         return new ShopScreen();
      }
      
      override public function get gameScreen() : GameScreenTemplate
      {
         return new GameScreen();
      }
      
      override public function get mainMenuScreen() : MainMenuScreenTemplate
      {
         return new MainMenuScreen();
      }
      
      override public function get playerInfo() : PlayerInfo
      {
         return new RocketInfo();
      }
      
      override public function messenger() : AchMessenger
      {
         return new MyAchMessanger();
      }
   }
}

