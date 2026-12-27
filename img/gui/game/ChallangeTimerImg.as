package img.gui.game
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2453")]
   public dynamic class ChallangeTimerImg extends MovieClip
   {
      
      public var txt:MovieClip;
      
      public function ChallangeTimerImg()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

