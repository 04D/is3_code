package img.gui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2065")]
   public dynamic class LevelWinWindow extends MovieClip
   {
      
      public var expTxt:TextField;
      
      public var totalTxt:TextField;
      
      public var distTxt:TextField;
      
      public var continueBtn:SimpleButton;
      
      public var bonusTxt:TextField;
      
      public function LevelWinWindow()
      {
         super();
      }
   }
}

