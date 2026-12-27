package info
{
   import com.bglabs.data.UserData;
   import com.bglabs.engine.sound.SoundManager;
   import flash.utils.Dictionary;
   import info.challenges.missions.MissionsManager;
   import info.checkpoints.ChechpointsManager;
   import info.parts.PartStats;
   import info.parts.PartsManager;
   import info.unlocks.UnlockManager;
   import settings.GameSettings;
   import upg_ach_game.BGE;
   import upg_ach_game.player.PlayerInfo;
   
   public class RocketInfo extends PlayerInfo
   {
      
      private static var _info:RocketInfo;
      
      public var parts:PartsManager;
      
      public var checkpt:ChechpointsManager;
      
      public var missions:MissionsManager;
      
      public var unlocks:UnlockManager;
      
      public var hiddenUpgrades:Dictionary;
      
      public var ingHelp:IngameHelpManager;
      
      public var moneyForTime:Number;
      
      public var moneyForHeight:Number;
      
      public var moneyForCheckpoints:Number;
      
      public var moneyForAchievements:Number;
      
      public var moneyGathered:Number;
      
      public var moneyMisc:Number;
      
      public function RocketInfo()
      {
         super();
      }
      
      public static function get info() : RocketInfo
      {
         if(!_info)
         {
            _info = RocketInfo(BGE.playerInfo);
         }
         return _info;
      }
      
      public static function get statistic() : GameStatistic
      {
         return GameStatistic(BGE.playerInfo.statictic);
      }
      
      public static function submitAll() : void
      {
      }
      
      public function get moneyTotal() : Number
      {
         return this.moneyForTime + this.moneyForHeight + this.moneyForCheckpoints + this.moneyForAchievements + this.moneyGathered + this.moneyMisc;
      }
      
      override public function load() : void
      {
         if(this.unlocks)
         {
            this.unlocks.load();
         }
         else
         {
            this.unlocks = new UnlockManager();
         }
         if(this.parts)
         {
            this.parts.load();
         }
         else
         {
            this.parts = new PartsManager();
         }
         this.parts.addStat(PartStats.GATHER_POWER,5);
         PartsManager.instance = this.parts;
         if(this.checkpt)
         {
            this.checkpt.load();
         }
         else
         {
            this.checkpt = new ChechpointsManager();
         }
         super.load();
         this.parts.loadMisc();
         if(this.missions)
         {
            this.missions.load();
         }
         else
         {
            this.missions = new MissionsManager();
         }
         if(this.ingHelp)
         {
            this.ingHelp.load();
         }
         else
         {
            this.ingHelp = new IngameHelpManager();
         }
         GameSettings.mouseControll = UserData.instance.getData("mouse_c",false);
         GameSettings.particlesOn = UserData.instance.getData("part_on",true);
         SoundManager.instance.load();
      }
      
      override public function save() : void
      {
         this.unlocks.save();
         this.parts.save();
         this.checkpt.save();
         this.missions.save();
         this.ingHelp.save();
         SoundManager.instance.save();
         UserData.instance.setData("mouse_c",GameSettings.mouseControll);
         UserData.instance.setData("part_on",GameSettings.particlesOn);
         super.save();
      }
   }
}

