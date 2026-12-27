package img.gui.game
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2503")]
   public dynamic class CheckpointBarImg extends MovieClip
   {
      
      public function CheckpointBarImg()
      {
         super();
         addFrameScript(0,this.frame1,30,this.frame31);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame31() : *
      {
         if(parent)
         {
            parent.removeChild(this);
         }
      }
   }
}

