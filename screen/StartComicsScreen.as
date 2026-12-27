package screen
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.engine.PBE;
   import com.pblabs.screens.BaseScreen;
   import flash.events.MouseEvent;
   import lib.img.StartComics;
   import upg_ach_game.screens.Screens;
   
   public class StartComicsScreen extends BaseScreen
   {
      
      private var _window:StartComics;
      
      public function StartComicsScreen()
      {
         super();
         this._window = new StartComics();
         addChild(this._window);
         this._window.nextBtn.addEventListener(MouseEvent.CLICK,this.onClickNext);
         this._window.skipBtn.addEventListener(MouseEvent.CLICK,this.onClickSkip);
      }
      
      override public function onShow() : void
      {
         super.onShow();
         this._window.gotoAndPlay(1);
      }
      
      private function onClickSkip(param1:MouseEvent = null) : void
      {
         this._window.stop();
         SoundManager.instance.clear();
         PBE.screenManager.goto(Screens.GAME);
      }
      
      private function onClickNext(param1:MouseEvent) : void
      {
         if(this._window.currentFrame == this._window.totalFrames)
         {
            this.onClickSkip();
         }
         else
         {
            this._window.play();
         }
      }
      
      override public function onFrame(param1:Number) : void
      {
         super.onFrame(param1);
      }
   }
}

