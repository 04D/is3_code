package img.game
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1997")]
   public dynamic class HPPanelImg extends MovieClip
   {
      
      public var barHolder:MovieClip;
      
      public var selfDestrBar:SelfDestrPanel;
      
      public function HPPanelImg()
      {
         super();
      }
   }
}

