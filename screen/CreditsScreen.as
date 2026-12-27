package screen
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import img.gui.settings.CreditsWindow;
   import upg_ach_game.BaseBranding;
   import upg_ach_game.screens.BasicScreen;
   
   public class CreditsScreen extends BasicScreen
   {
      
      public function CreditsScreen()
      {
         _window = new CreditsWindow();
         addChild(_window);
         super();
         this.addLogo();
      }
      
      private function addLogo() : void
      {
         var _loc1_:MovieClip = BaseBranding.instance.getBarbarianLogo("shop");
         if(_loc1_)
         {
            _window.addChild(_loc1_);
            _loc1_.addEventListener(MouseEvent.CLICK,this.bgLogo_clickHandler,false,0,true);
         }
         if(_window.moreGamesBtn)
         {
            _window.moreGamesBtn.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onMoreGamesClick,false,0,true);
         }
      }
      
      private function bgLogo_clickHandler(param1:MouseEvent) : void
      {
         BaseBranding.instance.onBarbarianLogoClick("credits");
      }
      
      private function onbgLogoClick(param1:MouseEvent) : void
      {
         BaseBranding.instance.onBarbarianLogoClick("credits");
      }
      
      override public function onShow() : void
      {
         super.onShow();
         _window.sponsorLogo.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
      }
      
      override public function onHide() : void
      {
         super.onHide();
         _window.sponsorLogo.removeEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
      }
   }
}

