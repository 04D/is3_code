package screen
{
   import com.bglabs.data.UserData;
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.engine.PBE;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import img.gui.MainMenuWindow;
   import info.RocketInfo;
   import lib.music.MenuMusic;
   import lib.sounds.ClickBtnSnd;
   import settings.GameSettings;
   import upg_ach_game.BGE;
   import upg_ach_game.BaseBranding;
   import upg_ach_game.screens.MainMenuScreenTemplate;
   import upg_ach_game.screens.Screens;
   
   public class MainMenuScreen extends MainMenuScreenTemplate
   {
      
      protected var _hasGameToLoad:Boolean = false;
      
      protected var _anims:Vector.<FallAnimation>;
      
      public function MainMenuScreen()
      {
         super();
         _window.stop();
         this._anims = new Vector.<FallAnimation>();
         if(_window.skip)
         {
            MainMenuWindow(_window).skip.skipBtn.addEventListener(MouseEvent.CLICK,this.onSkipClick);
         }
         this.addLogo();
      }
      
      private function addLogo() : void
      {
         var _loc1_:MovieClip = null;
         _loc1_ = BaseBranding.instance.getBarbarianLogo("menu");
         if(_loc1_)
         {
            _window.bgLogoLayer.addChild(_loc1_);
            _loc1_.addEventListener(MouseEvent.CLICK,this.onBarbarianLogoClick,false,0,true);
         }
         _loc1_ = BaseBranding.instance.getSitelockLogo("menu");
         if(_loc1_)
         {
            _window.sitelockLayer.addChild(_loc1_);
            _loc1_.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick,false,0,true);
         }
         if(_window.facebookBtn)
         {
            if(BaseBranding.instance.armorgamesBuild)
            {
               _window.facebookBtn.addEventListener(MouseEvent.CLICK,this.facebookBtn_clickHandler,false,0,true);
            }
            else
            {
               _window.facebookBtn.visible = false;
            }
         }
         if(_window.moreGames)
         {
            _window.moreGames.addEventListener(MouseEvent.CLICK,this.moreGames_clickHandler,false,0,true);
         }
      }
      
      private function facebookBtn_clickHandler(param1:MouseEvent) : void
      {
         BaseBranding.instance.onFacebookClick(param1);
      }
      
      private function moreGames_clickHandler(param1:MouseEvent) : void
      {
         BGE.sounds.buttonClick();
         BaseBranding.instance.onMoreGamesClick(param1);
      }
      
      private function onSkipClick(param1:MouseEvent) : void
      {
         MainMenuWindow(_window).skip.skipBtn.removeEventListener(MouseEvent.CLICK,this.onSkipClick);
         _window.gotoAndStop("ready");
      }
      
      override public function onShow() : void
      {
         super.onShow();
         _window.gotoAndStop("ready");
         RocketInfo.submitAll();
         if(RocketInfo.statistic.day.getValue() >= 1)
         {
            this._hasGameToLoad = true;
         }
         MainMenuWindow(_window).newBtn.removeEventListener(MouseEvent.CLICK,this.onStartNewGame);
         if(this._hasGameToLoad)
         {
            MainMenuWindow(_window).newBtn.addEventListener(MouseEvent.CLICK,this.showYesNo,false,0,true);
            MainMenuWindow(_window).yesBtn.addEventListener(MouseEvent.CLICK,this.onStartNewGame,false,0,true);
            MainMenuWindow(_window).noBtn2.addEventListener(MouseEvent.CLICK,this.hideYesNo,false,0,true);
            MainMenuWindow(_window).playBtn.visible = true;
         }
         else
         {
            MainMenuWindow(_window).playBtn.visible = false;
            MainMenuWindow(_window).newBtn.addEventListener(MouseEvent.CLICK,this.onStartNewGame,false,0,true);
         }
         SoundManager.instance.clear();
         SoundManager.instance.add(new MenuMusic(),SoundManager.MUSIC,0,int.MAX_VALUE);
      }
      
      private function onBarbarianLogoClick(param1:MouseEvent) : void
      {
         BaseBranding.instance.onBarbarianLogoClick("mainScr");
      }
      
      private function onStartNewGame(param1:MouseEvent) : void
      {
         _window.gotoAndStop("ready");
         UserData.instance.clear();
         SoundManager.instance.save();
         RocketInfo.info.load();
         if(GameSettings.SHOW_START_COMICS)
         {
            if(!PBE.screenManager.get("xm_start_comics"))
            {
               PBE.screenManager.registerScreen("xm_start_comics",new StartComicsScreen());
            }
            PBE.screenManager.goto("xm_start_comics");
         }
         else
         {
            PBE.screenManager.goto(Screens.GAME);
         }
      }
      
      override protected function onStartComicsClick(param1:MouseEvent) : void
      {
         super.onStartComicsClick(param1);
      }
      
      private function onForeheadClick(param1:MouseEvent) : void
      {
         MainMenuWindow(_window).ded.gotoAndPlay("cutie");
      }
      
      private function hideYesNo(param1:MouseEvent = null) : void
      {
         SoundManager.instance.add(new ClickBtnSnd(),SoundManager.SFX);
         _window.gotoAndStop("ready");
      }
      
      override protected function onPlayClick(param1:MouseEvent = null) : void
      {
         SoundManager.instance.clear();
         SoundManager.instance.add(new ClickBtnSnd(),SoundManager.SFX);
         PBE.screenManager.goto(Screens.UPGRADES);
      }
      
      private function showYesNo(param1:MouseEvent = null) : void
      {
         SoundManager.instance.add(new ClickBtnSnd(),SoundManager.SFX);
         _window.gotoAndStop("show");
      }
      
      override public function onHide() : void
      {
         super.onHide();
         MainMenuWindow(_window).newBtn.removeEventListener(MouseEvent.CLICK,this.showYesNo);
         MainMenuWindow(_window).yesBtn.removeEventListener(MouseEvent.CLICK,this.onStartComicsClick);
         MainMenuWindow(_window).noBtn2.removeEventListener(MouseEvent.CLICK,this.hideYesNo);
         MainMenuWindow(_window).newBtn.removeEventListener(MouseEvent.CLICK,this.onStartComicsClick);
         if(_window.ded)
         {
            MainMenuWindow(_window).ded.headBtn.removeEventListener(MouseEvent.CLICK,this.onForeheadClick);
         }
         var _loc1_:int = int(this._anims.length - 1);
         while(_loc1_ >= 0)
         {
            this._anims[_loc1_].clear();
            _loc1_--;
         }
         this._anims.length = 0;
      }
   }
}

