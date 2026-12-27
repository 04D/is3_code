package obs
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol273")]
   public dynamic class SpeedUPImg extends MovieClip
   {
      
      public var fire:MovieClip;
      
      public function SpeedUPImg()
      {
         super();
         addFrameScript(35,this.frame36,53,this.frame54);
      }
      
      internal function frame36() : *
      {
         gotoAndPlay(1);
      }
      
      internal function frame54() : *
      {
         stop();
      }
   }
}

