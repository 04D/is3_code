package upg_ach_game.player
{
   import com.bglabs.data.UserData;
   import upg_ach_game.BGE;
   import upg_ach_game.player.avchievements.AchievementManager;
   import upg_ach_game.player.statistic.Statistic;
   import upg_ach_game.player.upgrades.UpgradeManager;
   
   public class PlayerInfo
   {
      
      public var statictic:Statistic;
      
      public var upgrades:UpgradeManager;
      
      public var ach:AchievementManager;
      
      public function PlayerInfo()
      {
         super();
      }
      
      public function load() : void
      {
         if(this.statictic)
         {
            this.statictic.load();
         }
         else
         {
            this.statictic = BGE.constructor.statistic;
         }
         if(this.upgrades)
         {
            this.upgrades.load();
         }
         else
         {
            this.upgrades = BGE.constructor.upgradeManager;
         }
         if(this.ach)
         {
            this.ach.load();
         }
         else
         {
            this.ach = BGE.constructor.achievementManager;
         }
         this.ach.initStat(this.statictic);
      }
      
      public function save() : void
      {
         UserData.instance.setData("newgame",false);
         this.statictic.save();
         this.upgrades.save();
         this.ach.save();
         UserData.instance.save();
      }
   }
}

