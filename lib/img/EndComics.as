package lib.img
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2791")]
   public dynamic class EndComics extends MovieClip
   {
      
      public var skipBtn:SimpleButton;
      
      public var nextBtn:SimpleButton;
      
      public function EndComics()
      {
         super();
         addFrameScript(355,this.frame356);
      }
      
      internal function frame356() : *
      {
         stop();
      }
   }
}

