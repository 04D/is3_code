package img.gui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1931")]
   public dynamic class LevelEndWindow extends MovieClip
   {
      
      public var upgrBtn:SimpleButton;
      
      public var expTxt:TextField;
      
      public var totalTxt:TextField;
      
      public var distTxt:TextField;
      
      public var bonusTxt:TextField;
      
      public function LevelEndWindow()
      {
         super();
      }
   }
}

