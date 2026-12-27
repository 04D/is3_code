package img.gui.game
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2477")]
   public dynamic class RecordBarImg extends MovieClip
   {
      
      public function RecordBarImg()
      {
         super();
         addFrameScript(0,this.frame1,10,this.frame11);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame11() : *
      {
         if(parent)
         {
            parent.removeChild(this);
         }
      }
   }
}

