package img.gui.game
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1955")]
   public dynamic class FuelAnimImg extends MovieClip
   {
      
      public var fuel:FuelBarImg;
      
      public function FuelAnimImg()
      {
         super();
         addFrameScript(0,this.frame1,15,this.frame16,32,this.frame33);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame16() : *
      {
         stop();
      }
      
      internal function frame33() : *
      {
         stop();
      }
   }
}

