package upg_ach_game.screens
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import img.gui.GameWindow;
   import upg_ach_game.BGE;
   import upg_ach_game.game.AchMessenger;
   import upg_ach_game.game.BaseGame;
   
   public class GameScreenTemplate extends BasicScreen
   {
      
      protected var _gameLayer:MovieClip;
      
      protected var _game:BaseGame;
      
      protected var _messenger:AchMessenger;
      
      public function GameScreenTemplate()
      {
         super();
         _window = new GameWindow();
         addChild(_window);
         this.createGame();
      }
      
      override public function onShow() : void
      {
         super.onShow();
         if(_window.achMessengerHolder)
         {
            this._messenger = BGE.constructor.messenger();
            while(_window.achMessengerHolder.numChildren > 0)
            {
               _window.achMessengerHolder.removeChildAt(0);
            }
            this._messenger.addParent(_window.achMessengerHolder);
            BGE.playerInfo.ach.activateCallback(this._messenger.createAchMessage);
         }
         if(!stage)
         {
            addEventListener(Event.ADDED_TO_STAGE,this.onAddedStartGame);
         }
         else
         {
            this._game.startGame();
         }
      }
      
      override public function onHide() : void
      {
         super.onHide();
         this._game.endGame();
         if(_window.achMessengerHolder)
         {
            this._messenger.removeParent();
            this._messenger = null;
         }
         BGE.playerInfo.ach.deactivateCallback();
      }
      
      public function createGame() : void
      {
         this._game = BGE.constructor.game(_window);
      }
      
      protected function onAddedStartGame(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedStartGame);
         this._game.startGame();
      }
      
      override public function activateElements() : void
      {
         super.activateElements();
         if(_window.pauseBtn)
         {
            _window.pauseBtn.addEventListener(MouseEvent.CLICK,this.onPauseClick);
         }
      }
      
      public function onPauseClick(param1:MouseEvent = null) : void
      {
         this._game.pause = !this._game.pause;
         _window.pauseBtn.play();
      }
      
      override public function deactivateElements() : void
      {
         super.deactivateElements();
         if(_window.pauseBtn)
         {
            _window.pauseBtn.removeEventListener(MouseEvent.CLICK,this.onPauseClick);
         }
      }
      
      override public function onTick(param1:Number) : void
      {
         this._game.update();
         if(!this._game.pause && Boolean(this._messenger))
         {
            this._messenger.update();
         }
         if(this._game.gameIsOver)
         {
            this._game.endGame();
            this.levelComplete();
         }
      }
      
      protected function levelComplete() : void
      {
      }
   }
}

