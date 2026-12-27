package img.gui.result
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2628")]
   public dynamic class ResultAnimMov extends MovieClip
   {
      
      public var window:ResultImg;
      
      public function ResultAnimMov()
      {
         super();
         addFrameScript(12,this.frame13);
      }
      
      internal function frame13() : *
      {
         stop();
      }
   }
}

