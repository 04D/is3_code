package upg_ach_game.screens
{
   import com.pblabs.engine.PBE;
   import flash.events.MouseEvent;
   
   public class EndComicsScreenTemplate extends BasicScreen
   {
      
      public function EndComicsScreenTemplate()
      {
         super();
      }
      
      override public function onShow() : void
      {
         super.onShow();
      }
      
      override public function onHide() : void
      {
         removeEventListener(MouseEvent.CLICK,this.onClick);
         super.onHide();
         removeChild(_window);
         _window = null;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(_window.currentFrame < _window.totalFrames)
         {
            _window.nextFrame();
         }
         else
         {
            PBE.screenManager.goto(Screens.UPGRADES);
         }
      }
   }
}

