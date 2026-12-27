package img.game
{
   import flash.display.MovieClip;
   import img.gui.game.BoosterPanelAnimMov;
   import img.gui.game.FuelAnimImg;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1979")]
   public dynamic class HeightBarImg extends MovieClip
   {
      
      public var realSpeedArrow:MovieClip;
      
      public var fuel:FuelAnimImg;
      
      public var boosters:BoosterPanelAnimMov;
      
      public var speedArrow:MovieClip;
      
      public function HeightBarImg()
      {
         super();
      }
   }
}

