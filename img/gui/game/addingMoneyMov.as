package img.gui.game
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2023")]
   public dynamic class addingMoneyMov extends MovieClip
   {
      
      public var holder:MoneyHolderMov;
      
      public function addingMoneyMov()
      {
         super();
         addFrameScript(39,this.frame40);
      }
      
      internal function frame40() : *
      {
         gotoAndStop("start");
      }
   }
}

