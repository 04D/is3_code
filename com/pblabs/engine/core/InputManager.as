package com.pblabs.engine.core
{
   import com.pblabs.engine.PBE;
   import flash.events.EventDispatcher;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   
   public class InputManager extends EventDispatcher implements ITickedObject
   {
      
      public var mouseX:Number;
      
      public var mouseY:Number;
      
      private var _keyState:Array = new Array();
      
      private var _keyStateOld:Array = new Array();
      
      private var _justPressed:Array = new Array();
      
      private var _justReleased:Array = new Array();
      
      public function InputManager()
      {
         super();
         PBE.mainStage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         PBE.mainStage.addEventListener(KeyboardEvent.KEY_UP,this.onKeyUp);
         PBE.mainStage.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         PBE.mainStage.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         PBE.mainStage.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
         PBE.mainStage.addEventListener(MouseEvent.MOUSE_WHEEL,this.onMouseWheel);
         PBE.mainStage.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         PBE.mainStage.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         PBE.processManager.addTickedObject(this,Number.MAX_VALUE);
      }
      
      public function activateOnClickEvent() : void
      {
         PBE.mainStage.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      public function deactivateOnClickEvent() : void
      {
         PBE.mainStage.removeEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      public function onTick(param1:Number) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this._keyState.length)
         {
            if(Boolean(this._keyState[_loc2_]) && !this._keyStateOld[_loc2_])
            {
               this._justPressed[_loc2_] = true;
            }
            else
            {
               this._justPressed[_loc2_] = false;
            }
            if(!this._keyState[_loc2_] && Boolean(this._keyStateOld[_loc2_]))
            {
               this._justReleased[_loc2_] = true;
            }
            else
            {
               this._justReleased[_loc2_] = false;
            }
            this._keyStateOld[_loc2_] = this._keyState[_loc2_];
            _loc2_++;
         }
      }
      
      public function keyJustPressed(param1:int) : Boolean
      {
         return this._justPressed[param1];
      }
      
      public function keyJustReleased(param1:int) : Boolean
      {
         return this._justReleased[param1];
      }
      
      public function isKeyDown(param1:int) : Boolean
      {
         return this._keyState[param1];
      }
      
      public function isAnyKeyDown() : Boolean
      {
         var _loc1_:Boolean = false;
         for each(_loc1_ in this._keyState)
         {
            if(_loc1_)
            {
               return true;
            }
         }
         return false;
      }
      
      public function simulateKeyDown(param1:int) : void
      {
         dispatchEvent(new KeyboardEvent(KeyboardEvent.KEY_DOWN,true,false,0,param1));
         this._keyState[param1] = true;
      }
      
      public function simulateKeyUp(param1:int) : void
      {
         dispatchEvent(new KeyboardEvent(KeyboardEvent.KEY_UP,true,false,0,param1));
         this._keyState[param1] = false;
      }
      
      public function simulateMouseDown() : void
      {
         dispatchEvent(new MouseEvent(MouseEvent.MOUSE_DOWN));
      }
      
      public function simulateMouseUp() : void
      {
         dispatchEvent(new MouseEvent(MouseEvent.MOUSE_UP));
      }
      
      public function simulateMouseMove() : void
      {
         dispatchEvent(new MouseEvent(MouseEvent.MOUSE_MOVE,true,false,Math.random() * 100,Math.random() * 100));
      }
      
      public function simulateMouseOver() : void
      {
         dispatchEvent(new MouseEvent(MouseEvent.MOUSE_OVER));
      }
      
      public function simulateMouseOut() : void
      {
         dispatchEvent(new MouseEvent(MouseEvent.MOUSE_OUT));
      }
      
      public function simulateMouseWheel() : void
      {
         dispatchEvent(new MouseEvent(MouseEvent.MOUSE_WHEEL));
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         if(this._keyState[param1.keyCode])
         {
            return;
         }
         this._keyState[param1.keyCode] = true;
         dispatchEvent(param1);
      }
      
      private function onKeyUp(param1:KeyboardEvent) : void
      {
         this._keyState[param1.keyCode] = false;
         dispatchEvent(param1);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function onMouseMove(param1:MouseEvent) : void
      {
         this.mouseX = param1.stageX;
         this.mouseY = param1.stageY;
         dispatchEvent(param1);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function onMouseWheel(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
   }
}

