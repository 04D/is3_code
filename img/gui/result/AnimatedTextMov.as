package img.gui.result
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2611")]
   public dynamic class AnimatedTextMov extends MovieClip
   {
      
      public var txt:TextForAnimatedTextImg;
      
      public function AnimatedTextMov()
      {
         super();
         addFrameScript(5,this.frame6);
      }
      
      internal function frame6() : *
      {
         stop();
      }
   }
}

