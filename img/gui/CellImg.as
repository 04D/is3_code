package img.gui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import lib.gui.ClosedMaskForShopCellImg;
   import lib.gui.HiddenShopCellImg;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2523")]
   public dynamic class CellImg extends MovieClip
   {
      
      public var hidden:HiddenShopCellImg;
      
      public var installed:MovieClip;
      
      public var closed:ClosedMaskForShopCellImg;
      
      public var cost:CostImg;
      
      public var btn:SimpleButton;
      
      public function CellImg()
      {
         super();
      }
   }
}

