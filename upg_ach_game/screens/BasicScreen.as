package upg_ach_game.screens
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.engine.PBE;
   import com.pblabs.screens.BaseScreen;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import upg_ach_game.BGE;
   import upg_ach_game.BaseBranding;
   
   public class BasicScreen extends BaseScreen
   {
      
      protected var _window:MovieClip;
      
      public function BasicScreen()
      {
         super();
      }
      
      override public function onShow() : void
      {
         this.activateElements();
      }
      
      override public function onHide() : void
      {
         this.deactivateElements();
      }
      
      public function activateElements() : void
      {
         if(this._window.mainMenuBtn)
         {
            this._window.mainMenuBtn.addEventListener(MouseEvent.CLICK,this.onMainMenuClick);
         }
         if(this._window.gameBtn)
         {
            this._window.gameBtn.addEventListener(MouseEvent.CLICK,this.onGameClick);
         }
         if(this._window.upgrBtn)
         {
            this._window.upgrBtn.addEventListener(MouseEvent.CLICK,this.onUpgradesClick);
         }
         if(this._window.achBtn)
         {
            this._window.achBtn.addEventListener(MouseEvent.CLICK,this.onAchievmentsClick);
         }
         if(this._window.startComicsBtn)
         {
            this._window.achBtn.addEventListener(MouseEvent.CLICK,this.onStartComicsClick);
         }
         if(this._window.endComicsBtn)
         {
            this._window.achBtn.addEventListener(MouseEvent.CLICK,this.onEndComicsClick);
         }
         if(this._window.levelEndBtn)
         {
            this._window.levelEndBtn.addEventListener(MouseEvent.CLICK,this.onLevelEndClick);
         }
         if(this._window.levelWinBtn)
         {
            this._window.levelWinBtn.addEventListener(MouseEvent.CLICK,this.onLevelWinClick);
         }
         if(this._window.creditsBtn)
         {
            this._window.creditsBtn.addEventListener(MouseEvent.CLICK,this.onCreditsWinClick);
         }
         if(this._window.sponsorLogoBtn)
         {
            this._window.sponsorLogoBtn.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
         }
         if(this._window.devLogoBtn)
         {
            this._window.devLogoBtn.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onDevLogoClick);
         }
         if(this._window.moreGamesBtn)
         {
            this._window.moreGamesBtn.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onMoreGamesClick);
         }
         if(this._window.highscoresBtn)
         {
            this._window.highscoresBtn.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onHighScoresClick);
         }
         if(this._window.qualityBtn)
         {
            addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
            this._window.qualityBtn.addEventListener(MouseEvent.CLICK,this.onQualityClick);
         }
         if(this._window.soundBtn)
         {
            this.setupSoundBtn();
            this._window.soundBtn.addEventListener(MouseEvent.CLICK,this.onSoundClick);
         }
         if(this._window.musicBtn)
         {
            this.setupMusicBtn();
            this._window.musicBtn.addEventListener(MouseEvent.CLICK,this.onMusicClick);
         }
         if(this._window.resuorseTxt)
         {
            this._window.resuorseTxt.text = BGE.playerInfo.statictic.upgradeResuorse.getValue();
         }
      }
      
      protected function onAddedToStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         this.setupQualityBtn();
      }
      
      protected function setupMusicBtn() : void
      {
         if(SoundManager.instance.isMuted(SoundManager.MUSIC))
         {
            this._window.musicBtn.gotoAndStop(2);
         }
         else
         {
            this._window.musicBtn.gotoAndStop(1);
         }
      }
      
      protected function onMusicClick(param1:MouseEvent) : void
      {
         SoundManager.instance.toggleMute(SoundManager.MUSIC);
         this.setupMusicBtn();
      }
      
      protected function setupSoundBtn() : void
      {
         if(SoundManager.instance.isMuted(SoundManager.SFX))
         {
            this._window.soundBtn.gotoAndStop(2);
         }
         else
         {
            this._window.soundBtn.gotoAndStop(1);
         }
      }
      
      protected function onSoundClick(param1:MouseEvent) : void
      {
         SoundManager.instance.toggleMute(SoundManager.SFX);
         this.setupSoundBtn();
      }
      
      protected function setupQualityBtn() : void
      {
         if(stage)
         {
            switch(stage.quality)
            {
               case "LOW":
                  this._window.qualityBtn.gotoAndStop(1);
                  break;
               case "MEDIUM":
                  this._window.qualityBtn.gotoAndStop(2);
                  break;
               case "HIGH":
                  this._window.qualityBtn.gotoAndStop(3);
            }
         }
      }
      
      protected function onQualityClick(param1:MouseEvent) : void
      {
         switch(stage.quality)
         {
            case "LOW":
               stage.quality = "HIGH";
               break;
            case "MEDIUM":
               stage.quality = "LOW";
               break;
            case "HIGH":
               stage.quality = "MEDIUM";
         }
         this.setupQualityBtn();
      }
      
      protected function onLevelWinClick(param1:MouseEvent) : void
      {
         PBE.screenManager.goto(Screens.LEVEL_WIN);
         BGE.sounds.buttonClick();
      }
      
      protected function onLevelEndClick(param1:MouseEvent) : void
      {
         PBE.screenManager.goto(Screens.LEVEL_END);
         BGE.sounds.buttonClick();
      }
      
      protected function onEndComicsClick(param1:MouseEvent) : void
      {
         PBE.screenManager.goto(Screens.END_COMICS);
         BGE.sounds.buttonClick();
      }
      
      protected function onStartComicsClick(param1:MouseEvent) : void
      {
         PBE.screenManager.goto(Screens.START_COMICS);
         BGE.sounds.buttonClick();
      }
      
      protected function onAchievmentsClick(param1:MouseEvent) : void
      {
         PBE.screenManager.goto(Screens.ACHIEVEMENTS);
         BGE.sounds.buttonClick();
      }
      
      protected function onUpgradesClick(param1:MouseEvent) : void
      {
         PBE.screenManager.goto(Screens.UPGRADES);
         BGE.sounds.buttonClick();
      }
      
      protected function onGameClick(param1:MouseEvent) : void
      {
         PBE.screenManager.goto(Screens.GAME);
         BGE.sounds.buttonClick();
      }
      
      protected function onMainMenuClick(param1:MouseEvent) : void
      {
         PBE.screenManager.goto(Screens.MAIN_MENU);
         BGE.sounds.buttonClick();
      }
      
      protected function onCreditsWinClick(param1:MouseEvent) : void
      {
         PBE.screenManager.goto(Screens.CREDITS);
         BGE.sounds.buttonClick();
      }
      
      public function deactivateElements() : void
      {
         if(this._window.mainMenuBtn)
         {
            this._window.mainMenuBtn.removeEventListener(MouseEvent.CLICK,this.onMainMenuClick);
         }
         if(this._window.gameBtn)
         {
            this._window.gameBtn.removeEventListener(MouseEvent.CLICK,this.onGameClick);
         }
         if(this._window.upgrBtn)
         {
            this._window.upgrBtn.removeEventListener(MouseEvent.CLICK,this.onUpgradesClick);
         }
         if(this._window.achBtn)
         {
            this._window.achBtn.removeEventListener(MouseEvent.CLICK,this.onAchievmentsClick);
         }
         if(this._window.startComicsBtn)
         {
            this._window.achBtn.removeEventListener(MouseEvent.CLICK,this.onStartComicsClick);
         }
         if(this._window.endComicsBtn)
         {
            this._window.achBtn.removeEventListener(MouseEvent.CLICK,this.onEndComicsClick);
         }
         if(this._window.levelEndBtn)
         {
            this._window.levelEndBtn.removeEventListener(MouseEvent.CLICK,this.onLevelEndClick);
         }
         if(this._window.levelWinBtn)
         {
            this._window.levelWinBtn.removeEventListener(MouseEvent.CLICK,this.onLevelWinClick);
         }
         if(this._window.creditsBtn)
         {
            this._window.creditsBtn.removeEventListener(MouseEvent.CLICK,this.onCreditsWinClick);
         }
         if(this._window.sponsorLogoBtn)
         {
            this._window.sponsorLogoBtn.removeEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
         }
         if(this._window.devLogoBtn)
         {
            this._window.devLogoBtn.removeEventListener(MouseEvent.CLICK,BaseBranding.instance.onDevLogoClick);
         }
         if(this._window.moreGamesBtn)
         {
            this._window.moreGamesBtn.removeEventListener(MouseEvent.CLICK,BaseBranding.instance.onMoreGamesClick);
         }
         if(this._window.highscoresBtn)
         {
            this._window.highscoresBtn.removeEventListener(MouseEvent.CLICK,BaseBranding.instance.onHighScoresClick);
         }
         if(this._window.qualityBtn)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
            this._window.qualityBtn.removeEventListener(MouseEvent.CLICK,this.onQualityClick);
         }
         if(this._window.soundBtn)
         {
            this.setupSoundBtn();
            this._window.soundBtn.removeEventListener(MouseEvent.CLICK,this.onSoundClick);
         }
         if(this._window.musicBtn)
         {
            this.setupMusicBtn();
            this._window.musicBtn.removeEventListener(MouseEvent.CLICK,this.onMusicClick);
         }
      }
   }
}

