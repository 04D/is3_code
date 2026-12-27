package com.pblabs.screens
{
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.core.*;
   import com.pblabs.engine.debug.Logger;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.*;
   import flash.utils.*;
   
   public class ScreenManager implements IAnimatedObject, ITickedObject
   {
      
      private static var _instance:ScreenManager;
      
      public var screenParent:DisplayObjectContainer = null;
      
      private var _currentScreen:IScreen = null;
      
      private var screenStack:Array = [null];
      
      private var screenDictionary:Dictionary = new Dictionary();
      
      public function ScreenManager()
      {
         super();
         PBE.processManager.addTickedObject(this);
         PBE.processManager.addAnimatedObject(this);
         this.screenParent = PBE.mainClass;
      }
      
      public static function get instance() : ScreenManager
      {
         if(!_instance)
         {
            _instance = new ScreenManager();
         }
         return _instance;
      }
      
      public function registerScreen(param1:String, param2:IScreen) : void
      {
         this.screenDictionary[param1] = param2;
      }
      
      public function get(param1:String) : IScreen
      {
         return this.screenDictionary[param1];
      }
      
      private function set currentScreen(param1:String) : void
      {
         if(this._currentScreen)
         {
            this._currentScreen.onHide();
            this._currentScreen = null;
         }
         if(param1)
         {
            this._currentScreen = this.screenDictionary[param1];
            if(!this._currentScreen)
            {
               throw new Error("No such screen \'" + param1 + "\'");
            }
            this._currentScreen.onShow();
         }
      }
      
      public function getCurrentScreen() : IScreen
      {
         return this._currentScreen;
      }
      
      public function hasScreen(param1:String) : Boolean
      {
         return this.get(param1) != null;
      }
      
      public function goto(param1:String) : void
      {
         this.pop();
         this.push(param1);
      }
      
      public function push(param1:String) : void
      {
         this.screenStack.push(param1);
         this.currentScreen = param1;
         this.screenParent.addChild(this.get(param1) as DisplayObject);
      }
      
      public function pop() : void
      {
         if(this.screenStack.length == 0)
         {
            Logger.warn(this,"pop","Trying to pop empty ScreenManager.");
            return;
         }
         var _loc1_:DisplayObject = this.get(this.screenStack.pop()) as DisplayObject;
         this.currentScreen = this.screenStack[this.screenStack.length - 1];
         if(Boolean(_loc1_) && Boolean(_loc1_.parent))
         {
            _loc1_.parent.removeChild(_loc1_);
         }
      }
      
      public function onFrame(param1:Number) : void
      {
         if(this._currentScreen)
         {
            this._currentScreen.onFrame(param1);
         }
      }
      
      public function onTick(param1:Number) : void
      {
         if(this._currentScreen)
         {
            this._currentScreen.onTick(param1);
         }
      }
      
      public function onInterpolateTick(param1:Number) : void
      {
      }
   }
}

