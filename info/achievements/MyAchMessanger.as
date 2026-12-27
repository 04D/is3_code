package info.achievements
{
   import com.bglabs.engine.sound.SoundManager;
   import lib.messages.ItemUnlockedMov;
   import lib.sounds.AchievementSnd;
   import lib.sounds.NewItemSnd;
   import upg_ach_game.game.AchMessenger;
   import upg_ach_game.player.avchievements.Achievement;
   
   public class MyAchMessanger extends AchMessenger
   {
      
      public function MyAchMessanger()
      {
         super();
         _displayType = TY_UNDER;
      }
      
      override public function createAchMessage(param1:Achievement) : void
      {
         var _loc2_:XMLAchievement = XMLAchievement(param1);
         if(_loc2_._bonus != 0)
         {
            super.createAchMessage(param1);
            SoundManager.instance.add(new AchievementSnd(),SoundManager.SFX);
         }
         if(_loc2_._bonusItem == "" || _loc2_._bonusItem == "unl_upGather")
         {
            return;
         }
         var _loc3_:ItemUnlockedMov = new ItemUnlockedMov();
         _loc3_.mouseChildren = false;
         _loc3_.mouseEnabled = false;
         SoundManager.instance.add(new NewItemSnd(),SoundManager.SFX);
         addMessage(_loc3_);
      }
   }
}

