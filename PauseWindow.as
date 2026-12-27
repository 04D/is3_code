package
{
   import fl.controls.Slider;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2058")]
   public dynamic class PauseWindow extends MovieClip
   {
      
      public var musicSlider:Slider;
      
      public var restartBtn:SimpleButton;
      
      public var sfxSlider:Slider;
      
      public var sfxVol:TextField;
      
      public var menuBtn:SimpleButton;
      
      public var musicVol:TextField;
      
      public var continueBtn:SimpleButton;
      
      public function PauseWindow()
      {
         super();
      }
   }
}

