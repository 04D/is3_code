package lib.gui
{
   import flash.display.MovieClip;
   import img.gui.upgrades.UpgradeUnlockedMsgImg;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2094")]
   public dynamic class UnlockWindowAnimMov extends MovieClip
   {
      
      public var window:UpgradeUnlockedMsgImg;
      
      public function UnlockWindowAnimMov()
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

