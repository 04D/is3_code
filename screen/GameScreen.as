package screen
{
   import com.bglabs.engine.BitmapDataLibrary;
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.engine.PBE;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.system.System;
   import game.Game;
   import game.builders.GameBuilder;
   import game.builders.RocketBuilder;
   import game.components.gui.UIComponent;
   import img.gui.GameWindow;
   import info.RocketInfo;
   import upg_ach_game.BaseBranding;
   import upg_ach_game.screens.GameScreenTemplate;
   import upg_ach_game.screens.Screens;
   
   public class GameScreen extends GameScreenTemplate
   {
      
      public function GameScreen()
      {
         super();
         _window.y = 60;
         this.addLogo();
      }
      
      private function addLogo() : void
      {
         var mov:MovieClip = null;
         mov = BaseBranding.instance.getBarbarianLogo("pausa");
         if(mov)
         {
            GameWindow(_window).pauseWnd.addChild(mov);
            mov.addEventListener(MouseEvent.CLICK,function(param1:Event):void
            {
               BaseBranding.instance.onBarbarianLogoClick("pausa");
            },false,0,true);
         }
      }
      
      override public function onShow() : void
      {
         super.onShow();
         SoundManager.instance.clear();
         GameWindow(_window).pauseWnd.continueBtn.addEventListener(MouseEvent.CLICK,this.onContinue);
         GameWindow(_window).pauseWnd.restartBtn.visible = false;
         GameWindow(_window).pauseWnd.menuBtn.addEventListener(MouseEvent.CLICK,this.onMenu);
         GameWindow(_window).helpGameBtn.addEventListener(MouseEvent.CLICK,this.onHelpClick);
      }
      
      override public function onHide() : void
      {
         GameWindow(_window).pauseWnd.continueBtn.removeEventListener(MouseEvent.CLICK,this.onContinue);
         GameWindow(_window).pauseWnd.menuBtn.removeEventListener(MouseEvent.CLICK,this.onMenu);
         GameWindow(_window).helpGameBtn.removeEventListener(MouseEvent.CLICK,this.onHelpClick);
         super.onHide();
         GameBuilder.destroyGame();
         SoundManager.instance.clear();
         BitmapDataLibrary.instance.clear();
         System.gc();
         System.gc();
      }
      
      private function onHelpClick(param1:MouseEvent) : void
      {
         var _loc2_:UIComponent = PBE.lookupComponentByName("game","ui") as UIComponent;
         if(_loc2_)
         {
            _loc2_.showHelp("help1",true);
         }
      }
      
      private function onMenu(param1:MouseEvent) : void
      {
         _window.pauseBtn.play();
         this.prepairToEndGame();
         GameBuilder.endGame();
      }
      
      private function prepairToEndGame() : void
      {
         SoundManager.instance.play();
         PBE.processManager.start();
         PBE.mainStage.removeEventListener(KeyboardEvent.KEY_DOWN,Game(this.game).onKeyInPause);
         var _loc1_:Boolean = SoundManager.instance.isMuted(SoundManager.SFX);
         var _loc2_:Boolean = SoundManager.instance.isMuted(SoundManager.MUSIC);
         RocketInfo.info.load();
         SoundManager.instance.mute(_loc1_,SoundManager.SFX);
         SoundManager.instance.mute(_loc2_,SoundManager.MUSIC);
         SoundManager.instance.play();
         RocketBuilder.removeControllComponents();
         RocketBuilder.clearRocket();
      }
      
      private function onRestart(param1:MouseEvent) : void
      {
         _window.pauseBtn.play();
         this.prepairToEndGame();
         GameBuilder.endGame();
         PBE.screenManager.goto(Screens.GAME);
      }
      
      private function onContinue(param1:MouseEvent) : void
      {
         this.onPauseClick();
      }
      
      public function get game() : Game
      {
         return Game(_game);
      }
      
      override public function createGame() : void
      {
         _game = new Game(_window.gameLayer,GameWindow(_window));
      }
      
      override public function onPauseClick(param1:MouseEvent = null) : void
      {
         _game.pause = !_game.pause;
         _window.pauseBtn.play();
      }
   }
}

