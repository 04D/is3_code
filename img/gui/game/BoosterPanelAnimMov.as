package img.gui.game
{
   import flash.display.MovieClip;
   import img.gui.game.panel.BoostersPanelImg;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1946")]
   public dynamic class BoosterPanelAnimMov extends MovieClip
   {
      
      public var boosters:BoostersPanelImg;
      
      public function BoosterPanelAnimMov()
      {
         super();
         addFrameScript(0,this.frame1,15,this.frame16,31,this.frame32);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame16() : *
      {
         stop();
      }
      
      internal function frame32() : *
      {
         stop();
      }
   }
}

