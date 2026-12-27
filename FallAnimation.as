package
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   
   public class FallAnimation extends Sprite
   {
      
      protected var _mov:MovieClip;
      
      protected var _minX:Number;
      
      protected var _shiftX:Number;
      
      protected var _minY:Number;
      
      protected var _shiftY:Number;
      
      protected var _dist:Number;
      
      protected var _minSpeed:Number;
      
      protected var _speedShift:Number;
      
      protected var _imgScale:Number;
      
      protected var _speed:Number;
      
      protected var _delay:int;
      
      public function FallAnimation(param1:MovieClip, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number, param7:Number, param8:Number, param9:Number = 1)
      {
         super();
         this._mov = param1;
         addChild(this._mov);
         this._minX = param2;
         this._shiftX = param3 - param2;
         this._minY = param4;
         this._shiftY = param5 - param4;
         this._dist = param6;
         this._minSpeed = param7;
         this._speedShift = param8 - param7;
         this._imgScale = param9;
         addEventListener(Event.ENTER_FRAME,this.enterFrameHandler);
         addEventListener(Event.ADDED_TO_STAGE,this.addedToStageHandler);
         addEventListener(Event.REMOVED_FROM_STAGE,this.removedFromStageHandler);
         this.init();
         mouseChildren = false;
         mouseEnabled = false;
         this._setDelay();
      }
      
      public function clear() : void
      {
         removeEventListener(Event.ENTER_FRAME,this.enterFrameHandler);
         removeEventListener(Event.ADDED_TO_STAGE,this.addedToStageHandler);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.removedFromStageHandler);
         if(Boolean(this._mov) && Boolean(this._mov.parent))
         {
            removeChild(this._mov);
         }
         this._mov = null;
      }
      
      protected function init() : void
      {
         x = this._minX + Math.random() * this._shiftX;
         y = this._minY + Math.random() * this._shiftY;
         this._mov.y = 0;
         this._mov.gotoAndStop(int(Math.random() * this._mov.totalFrames + 1));
         this._mov.scaleX = this._mov.scaleY = this._imgScale;
         this._speed = this._minSpeed + Math.random() * this._speedShift;
      }
      
      protected function _setDelay() : void
      {
         this._delay = int(Math.random() * 90);
      }
      
      private function enterFrameHandler(param1:Event) : void
      {
         if(this._delay > 0)
         {
            --this._delay;
            return;
         }
         if(this._mov.y < this._dist)
         {
            this._mov.y += this._speed;
         }
         else
         {
            this.init();
         }
      }
      
      private function addedToStageHandler(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.addedToStageHandler);
      }
      
      private function removedFromStageHandler(param1:Event) : void
      {
         removeEventListener(Event.REMOVED_FROM_STAGE,this.removedFromStageHandler);
         this.clear();
      }
   }
}

