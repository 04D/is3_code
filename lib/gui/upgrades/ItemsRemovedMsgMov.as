package lib.gui.upgrades
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2105")]
   public dynamic class ItemsRemovedMsgMov extends MovieClip
   {
      
      public var window:ItemsRemovedWindow;
      
      public function ItemsRemovedMsgMov()
      {
         super();
         addFrameScript(0,this.frame1,16,this.frame17,24,this.frame25);
      }
      
      internal function frame1() : *
      {
         this.window.okBtn.visible = false;
      }
      
      internal function frame17() : *
      {
         this.window.okBtn.visible = true;
         stop();
      }
      
      internal function frame25() : *
      {
         stop();
      }
   }
}

