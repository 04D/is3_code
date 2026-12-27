package lib.img
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2561")]
   public dynamic class StartComics extends MovieClip
   {
      
      public var skipBtn:SimpleButton;
      
      public var nextBtn:SimpleButton;
      
      public function StartComics()
      {
         super();
         addFrameScript(387,this.frame388);
      }
      
      internal function frame388() : *
      {
         stop();
      }
   }
}

