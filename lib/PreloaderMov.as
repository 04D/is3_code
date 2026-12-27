package lib
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import lib.preloader.LoadingBarImg;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol85")]
   public dynamic class PreloaderMov extends MovieClip
   {
      
      public var sponsorLogo:SimpleButton;
      
      public var clowds:MovieClip;
      
      public var loadingBar:LoadingBarImg;
      
      public var rocket:MovieClip;
      
      public var musicBtn:MovieClip;
      
      public var snow:MovieClip;
      
      public var playBtn:SimpleButton;
      
      public function PreloaderMov()
      {
         super();
      }
   }
}

