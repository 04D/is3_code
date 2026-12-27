package upg_ach_game.game
{
   import com.bglabs.display.MessageManager;
   import flash.display.MovieClip;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import img.AchMessageImg;
   import upg_ach_game.player.avchievements.Achievement;
   
   public class AchMessenger extends MessageManager
   {
      
      public function AchMessenger()
      {
         super();
      }
      
      public function createAchMessage(param1:Achievement) : void
      {
         var _loc2_:AchMessageImg = new AchMessageImg();
         if(param1.image)
         {
            _loc2_.icon.addChild(this.cloneMovieClip(param1.image));
         }
         _loc2_.txt_mov.txt.text = param1.name;
         addMessage(_loc2_);
      }
      
      public function cloneMovieClip(param1:MovieClip) : MovieClip
      {
         var _loc2_:* = getDefinitionByName(getQualifiedClassName(param1));
         var _loc3_:MovieClip = MovieClip(new _loc2_());
         _loc3_.gotoAndStop(param1.currentFrame);
         return _loc3_;
      }
   }
}

