package upg_ach_game.game
{
   import flash.display.MovieClip;
   import upg_ach_game.BGE;
   
   public class BaseGame
   {
      
      protected var _pause:Boolean;
      
      protected var _gameLayer:MovieClip;
      
      protected var _level:BaseLevel;
      
      public var gameIsOver:Boolean;
      
      public function BaseGame(param1:MovieClip)
      {
         super();
         this._gameLayer = param1;
      }
      
      public function startGame() : void
      {
         this.pause = false;
         this._level = BGE.constructor.level();
         this.gameIsOver = false;
      }
      
      public function update() : void
      {
         if(this.gameIsOver)
         {
            this.endGame();
         }
         if(this.pause)
         {
            return;
         }
         if(!this._level.update())
         {
            this.gameOver();
         }
      }
      
      public function gameOver() : void
      {
         this.gameIsOver = true;
      }
      
      public function endGame() : void
      {
         this._gameLayer = null;
      }
      
      public function destroy() : void
      {
         this._gameLayer = null;
         this._level = null;
      }
      
      public function get pause() : Boolean
      {
         return this._pause;
      }
      
      public function set pause(param1:Boolean) : void
      {
         this._pause = param1;
      }
   }
}

