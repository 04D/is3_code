package img.gui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1674")]
   public dynamic class MainMenuWindow extends MovieClip
   {
      
      public var skip:MovieClip;
      
      public var soundBtn:MovieClip;
      
      public var facebookBtn:SimpleButton;
      
      public var yesBtn:SimpleButton;
      
      public var musicBtn:MovieClip;
      
      public var bgLogoLayer:MovieClip;
      
      public var snowAnim:MovieClip;
      
      public var noBtn2:SimpleButton;
      
      public var sitelockLayer:MovieClip;
      
      public var newBtn:SimpleButton;
      
      public var moreGames:SimpleButton;
      
      public var playBtn:SimpleButton;
      
      public function MainMenuWindow()
      {
         super();
         addFrameScript(145,this.frame146,154,this.frame155,161,this.frame162);
      }
      
      internal function frame146() : *
      {
         stop();
         stop();
      }
      
      internal function frame155() : *
      {
         stop();
      }
      
      internal function frame162() : *
      {
         gotoAndStop("ready");
      }
   }
}

