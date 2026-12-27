package screen
{
   import com.bglabs.engine.sound.SoundManager;
   import fl.events.SliderEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import img.gui.settings.SettingsWindow;
   import info.RocketInfo;
   import settings.GameSettings;
   import upg_ach_game.BaseBranding;
   import upg_ach_game.screens.BasicScreen;
   
   public class SettingsScreen extends BasicScreen
   {
      
      public function SettingsScreen()
      {
         _window = new SettingsWindow();
         addChild(_window);
         super();
         this.addLogo();
      }
      
      private function addLogo() : void
      {
         var _loc1_:MovieClip = BaseBranding.instance.getSponsorLogo("shop");
         if(_loc1_)
         {
            _window.addChild(_loc1_);
            _loc1_.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick,false,0,true);
         }
         if(_window.moreGamesBtn)
         {
            _window.moreGamesBtn.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onMoreGamesClick,false,0,true);
         }
      }
      
      private function onbgLogoClick(param1:MouseEvent) : void
      {
         BaseBranding.instance.onBarbarianLogoClick("settings");
      }
      
      public function get settingsWindow() : SettingsWindow
      {
         return SettingsWindow(_window);
      }
      
      override public function onShow() : void
      {
         super.onShow();
         SettingsWindow(_window).particlesBtn.addEventListener(MouseEvent.CLICK,this.onParticlesClick);
         SettingsWindow(_window).sponsorLogo.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
         if(SettingsWindow(_window).barbarianLogo)
         {
            SettingsWindow(_window).barbarianLogo.addEventListener(MouseEvent.CLICK,this.onBarbarianLogoClick);
         }
         this.updateButtons();
      }
      
      private function onBarbarianLogoClick(param1:MouseEvent) : void
      {
         BaseBranding.instance.onBarbarianLogoClick("settingsScr");
      }
      
      protected function updateButtons() : void
      {
         if(GameSettings.particlesOn)
         {
            SettingsWindow(_window).particlesBtn.gotoAndStop("on");
         }
         else
         {
            SettingsWindow(_window).particlesBtn.gotoAndStop("off");
         }
         this.settingsWindow.musicSlider.value = 10 * SoundManager.instance.getGroup(SoundManager.MUSIC).volume;
         this.settingsWindow.musicVol.text = int(100 * SoundManager.instance.getGroup(SoundManager.MUSIC).volume).toString() + "%";
         this.settingsWindow.sfxSlider.value = 10 * SoundManager.instance.getGroup(SoundManager.SFX).volume;
         this.settingsWindow.sfxVol.text = int(100 * SoundManager.instance.getGroup(SoundManager.SFX).volume).toString() + "%";
         this.settingsWindow.musicSlider.addEventListener(SliderEvent.CHANGE,this.onMusicVolumeChange);
         this.settingsWindow.sfxSlider.addEventListener(SliderEvent.CHANGE,this.onSfxVolumeChange);
         this.settingsWindow.musicSlider.addEventListener(SliderEvent.THUMB_DRAG,this.onMusicVolumeDrag);
         this.settingsWindow.sfxSlider.addEventListener(SliderEvent.THUMB_DRAG,this.onSfxVolumeDrag);
      }
      
      private function onSfxVolumeDrag(param1:SliderEvent) : void
      {
         SoundManager.instance.getGroup(SoundManager.SFX).volume = param1.value / 10;
         this.settingsWindow.sfxVol.text = int(param1.value * 10).toString() + "%";
      }
      
      private function onMusicVolumeDrag(param1:SliderEvent) : void
      {
         SoundManager.instance.getGroup(SoundManager.MUSIC).volume = param1.value / 10;
         this.settingsWindow.musicVol.text = int(param1.value * 10).toString() + "%";
      }
      
      private function onMusicVolumeChange(param1:SliderEvent) : void
      {
         SoundManager.instance.getGroup(SoundManager.MUSIC).volume = this.settingsWindow.musicSlider.value / 10;
         this.settingsWindow.musicVol.text = int(100 * SoundManager.instance.getGroup(SoundManager.MUSIC).volume).toString() + "%";
      }
      
      private function onSfxVolumeChange(param1:SliderEvent) : void
      {
         SoundManager.instance.getGroup(SoundManager.SFX).volume = this.settingsWindow.sfxSlider.value / 10;
         this.settingsWindow.sfxVol.text = int(100 * SoundManager.instance.getGroup(SoundManager.SFX).volume).toString() + "%";
      }
      
      private function onParticlesClick(param1:MouseEvent) : void
      {
         GameSettings.particlesOn = !GameSettings.particlesOn;
         this.updateButtons();
      }
      
      private function onControlClick(param1:MouseEvent) : void
      {
         GameSettings.mouseControll = !GameSettings.mouseControll;
         this.updateButtons();
      }
      
      override public function onHide() : void
      {
         super.onHide();
         SettingsWindow(_window).particlesBtn.removeEventListener(MouseEvent.CLICK,this.onParticlesClick);
         this.settingsWindow.musicSlider.removeEventListener(SliderEvent.CHANGE,this.onMusicVolumeChange);
         this.settingsWindow.sfxSlider.removeEventListener(SliderEvent.CHANGE,this.onSfxVolumeChange);
         this.settingsWindow.musicSlider.removeEventListener(SliderEvent.THUMB_DRAG,this.onMusicVolumeDrag);
         this.settingsWindow.sfxSlider.removeEventListener(SliderEvent.THUMB_DRAG,this.onSfxVolumeDrag);
         SettingsWindow(_window).sponsorLogo.removeEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
         if(SettingsWindow(_window).barbarianLogo)
         {
            SettingsWindow(_window).barbarianLogo.removeEventListener(MouseEvent.CLICK,this.onBarbarianLogoClick);
         }
         RocketInfo.info.save();
      }
   }
}

