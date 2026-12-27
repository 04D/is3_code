package upg_ach_game
{
   import com.pblabs.engine.PBE;
   import com.pblabs.screens.BaseScreen;
   import com.pblabs.screens.ScreenManager;
   import flash.display.Sprite;
   import upg_ach_game.player.PlayerInfo;
   import upg_ach_game.screens.Screens;
   
   public class BGE
   {
      
      protected static var _constructor:BGEConstructor;
      
      protected static var _sounds:BaseSounds;
      
      protected static var _branding:BaseBranding;
      
      protected static var _playerInfo:PlayerInfo;
      
      public static var sceneWidth:Number;
      
      public static var sceneHeight:Number;
      
      public function BGE()
      {
         super();
      }
      
      public static function initBranding(param1:BaseBranding) : void
      {
         _branding = param1;
      }
      
      public static function init(param1:Sprite, param2:String, param3:BGEConstructor, param4:BaseSounds = null) : void
      {
         var _loc5_:BaseScreen = null;
         sceneWidth = param1.stage.width;
         sceneHeight = param1.stage.height;
         _constructor = param3;
         _sounds = param4;
         PBE.startup(param1);
         ScreenManager.instance.registerScreen(Screens.MAIN_MENU,_constructor.mainMenuScreen);
         ScreenManager.instance.registerScreen(Screens.GAME,_constructor.gameScreen);
         _loc5_ = constructor.upgradesScreen;
         if(_loc5_)
         {
            ScreenManager.instance.registerScreen(Screens.UPGRADES,_loc5_);
         }
         _loc5_ = constructor.achievementsScreen;
         if(_loc5_)
         {
            ScreenManager.instance.registerScreen(Screens.ACHIEVEMENTS,_loc5_);
         }
         _loc5_ = constructor.levelEndScreen;
         if(_loc5_)
         {
            ScreenManager.instance.registerScreen(Screens.LEVEL_END,_loc5_);
         }
         _loc5_ = constructor.levelWinScreen;
         if(_loc5_)
         {
            ScreenManager.instance.registerScreen(Screens.LEVEL_WIN,_loc5_);
         }
         _loc5_ = constructor.startComicsScreen;
         if(_loc5_)
         {
            ScreenManager.instance.registerScreen(Screens.START_COMICS,_loc5_);
         }
         _loc5_ = constructor.endComicsScreen;
         if(_loc5_)
         {
            ScreenManager.instance.registerScreen(Screens.END_COMICS,_loc5_);
         }
      }
      
      public static function get constructor() : BGEConstructor
      {
         if(!_constructor)
         {
            _constructor = new BGEConstructor();
         }
         return _constructor;
      }
      
      public static function get sounds() : BaseSounds
      {
         if(!_sounds)
         {
            _sounds = new BaseSounds();
         }
         return _sounds;
      }
      
      public static function get branding() : BaseBranding
      {
         if(!_branding)
         {
            _branding = new BaseBranding();
         }
         return _branding;
      }
      
      public static function get playerInfo() : PlayerInfo
      {
         if(!_playerInfo)
         {
            _playerInfo = constructor.playerInfo;
            _playerInfo.load();
         }
         return _playerInfo;
      }
      
      public static function log(param1:String) : void
      {
      }
   }
}

