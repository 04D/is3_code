package img.gui.settings
{
   import fl.controls.Slider;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1290")]
   public dynamic class SettingsWindow extends MovieClip
   {
      
      public var upgrBtn:SimpleButton;
      
      public var musicSlider:Slider;
      
      public var soundBtn:MovieClip;
      
      public var sponsorLogo:SimpleButton;
      
      public var sfxSlider:Slider;
      
      public var musicBtn:MovieClip;
      
      public var particlesBtn:MovieClip;
      
      public var sfxVol:TextField;
      
      public var musicVol:TextField;
      
      public var moreGamesBtn:SimpleButton;
      
      public function SettingsWindow()
      {
         super();
      }
   }
}

