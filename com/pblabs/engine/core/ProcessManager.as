package com.pblabs.engine.core
{
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.debug.*;
   import com.pblabs.engine.serialization.TypeUtility;
   import flash.events.Event;
   import flash.utils.getTimer;
   
   public class ProcessManager
   {
      
      public static var disableSlowWarning:Boolean = true;
      
      public static const TICKS_PER_SECOND:int = 30;
      
      public static const TICK_RATE:Number = 1 / Number(TICKS_PER_SECOND);
      
      public static const TICK_RATE_MS:Number = TICK_RATE * 1000;
      
      public static const MAX_TICKS_PER_FRAME:int = 1;
      
      protected var deferredMethodQueue:Array = [];
      
      protected var started:Boolean = false;
      
      protected var _virtualTime:int = 0;
      
      protected var _interpolationFactor:Number = 0;
      
      protected var _timeScale:Number = 1;
      
      protected var lastTime:int = -1;
      
      protected var elapsed:Number = 0;
      
      protected var animatedObjects:Array = new Array();
      
      protected var tickedObjects:Array = new Array();
      
      protected var needPurgeEmpty:Boolean = false;
      
      protected var _platformTime:int = 0;
      
      protected var duringAdvance:Boolean = false;
      
      protected var thinkHeap:SimplePriorityQueue = new SimplePriorityQueue(1024);
      
      public function ProcessManager()
      {
         super();
      }
      
      public function get timeScale() : Number
      {
         return this._timeScale;
      }
      
      public function set timeScale(param1:Number) : void
      {
         this._timeScale = param1;
      }
      
      public function set TimeScale(param1:Number) : void
      {
         this.timeScale = param1;
      }
      
      public function get TimeScale() : Number
      {
         return this.timeScale;
      }
      
      public function get interpolationFactor() : Number
      {
         return this._interpolationFactor;
      }
      
      public function get virtualTime() : Number
      {
         return this._virtualTime;
      }
      
      public function get platformTime() : Number
      {
         return this._platformTime;
      }
      
      public function start() : void
      {
         if(this.started)
         {
            Logger.warn(this,"start","The ProcessManager is already started.");
            return;
         }
         this.lastTime = -1;
         this.elapsed = 0;
         PBE.mainStage.addEventListener(Event.ENTER_FRAME,this.onFrame);
         this.started = true;
      }
      
      public function stop() : void
      {
         if(!this.started)
         {
            Logger.warn(this,"stop","The ProcessManager isn\'t started.");
            return;
         }
         this.started = false;
         PBE.mainStage.removeEventListener(Event.ENTER_FRAME,this.onFrame);
      }
      
      public function get isTicking() : Boolean
      {
         return this.started;
      }
      
      public function schedule(param1:Number, param2:Object, param3:Function, ... rest) : void
      {
         var _loc5_:ScheduleObject = new ScheduleObject();
         _loc5_.dueTime = this._virtualTime + param1;
         _loc5_.thisObject = param2;
         _loc5_.callback = param3;
         _loc5_.arguments = rest;
         this.thinkHeap.enqueue(_loc5_);
      }
      
      public function addAnimatedObject(param1:IAnimatedObject, param2:Number = 0) : void
      {
         this.addObject(param1,param2,this.animatedObjects);
      }
      
      public function addTickedObject(param1:ITickedObject, param2:Number = 0) : void
      {
         this.addObject(param1,param2,this.tickedObjects);
      }
      
      public function queueObject(param1:IQueuedObject) : void
      {
         if(param1.nextThinkTime < this._virtualTime)
         {
            throw new Error("Tried to queue something into the past, but no flux capacitor is present!");
         }
         Profiler.enter("queueObject");
         if(param1.nextThinkTime >= this._virtualTime && this.thinkHeap.contains(param1))
         {
            this.thinkHeap.remove(param1);
         }
         this.thinkHeap.enqueue(param1);
         Profiler.exit("queueObject");
      }
      
      public function removeAnimatedObject(param1:IAnimatedObject) : void
      {
         this.removeObject(param1,this.animatedObjects);
      }
      
      public function removeTickedObject(param1:ITickedObject) : void
      {
         this.removeObject(param1,this.tickedObjects);
      }
      
      public function testAdvance(param1:Number) : void
      {
         this.advance(param1 * this._timeScale,true);
      }
      
      public function seek(param1:Number) : void
      {
         this._virtualTime += param1;
      }
      
      public function callLater(param1:Function, param2:Array = null) : void
      {
         var _loc3_:DeferredMethod = new DeferredMethod();
         _loc3_.method = param1;
         _loc3_.args = param2;
         this.deferredMethodQueue.push(_loc3_);
      }
      
      private function get listenerCount() : int
      {
         return this.tickedObjects.length + this.animatedObjects.length;
      }
      
      private function addObject(param1:*, param2:Number, param3:Array) : void
      {
         if(this.duringAdvance)
         {
            PBE.callLater(this.addObject,[param1,param2,param3]);
            return;
         }
         if(!this.started)
         {
            this.start();
         }
         var _loc4_:int = -1;
         var _loc5_:int = 0;
         while(_loc5_ < param3.length)
         {
            if(param3[_loc5_])
            {
               if(param3[_loc5_].listener == param1)
               {
                  Logger.warn(param1,"AddProcessObject","This object has already been added to the process manager.");
                  return;
               }
               if(param3[_loc5_].priority < param2)
               {
                  _loc4_ = _loc5_;
                  break;
               }
            }
            _loc5_++;
         }
         var _loc6_:ProcessObject = new ProcessObject();
         _loc6_.listener = param1;
         _loc6_.priority = param2;
         _loc6_.profilerKey = TypeUtility.getObjectClassName(param1);
         if(_loc4_ < 0 || _loc4_ >= param3.length)
         {
            param3.push(_loc6_);
         }
         else
         {
            param3.splice(_loc4_,0,_loc6_);
         }
      }
      
      private function removeObject(param1:*, param2:Array) : void
      {
         if(this.listenerCount == 1 && this.thinkHeap.size == 0)
         {
            this.stop();
         }
         var _loc3_:int = 0;
         while(_loc3_ < param2.length)
         {
            if(param2[_loc3_])
            {
               if(param2[_loc3_].listener == param1)
               {
                  if(this.duringAdvance)
                  {
                     param2[_loc3_] = null;
                     this.needPurgeEmpty = true;
                  }
                  else
                  {
                     param2.splice(_loc3_,1);
                  }
                  return;
               }
            }
            _loc3_++;
         }
         Logger.warn(param1,"RemoveProcessObject","This object has not been added to the process manager.");
      }
      
      private function onFrame(param1:Event) : void
      {
         Profiler.ensureAtRoot();
         var _loc2_:Number = getTimer();
         if(this.lastTime < 0)
         {
            this.lastTime = _loc2_;
            return;
         }
         var _loc3_:Number = Number(_loc2_ - this.lastTime) * this._timeScale;
         this.advance(_loc3_);
         this.lastTime = _loc2_;
      }
      
      private function advance(param1:Number, param2:Boolean = false) : void
      {
         var _loc6_:* = 0;
         var _loc7_:ProcessObject = null;
         var _loc8_:ProcessObject = null;
         var _loc9_:* = 0;
         this._platformTime = getTimer();
         var _loc3_:Number = this._virtualTime;
         this.elapsed += param1;
         var _loc4_:int = 0;
         while(this.elapsed >= TICK_RATE_MS && (param2 || _loc4_ < MAX_TICKS_PER_FRAME))
         {
            this._interpolationFactor = 0;
            this.processScheduledObjects();
            Profiler.enter("Tick");
            this.duringAdvance = true;
            _loc6_ = 0;
            while(_loc6_ < this.tickedObjects.length)
            {
               _loc7_ = this.tickedObjects[_loc6_] as ProcessObject;
               if(_loc7_)
               {
                  Profiler.enter(_loc7_.profilerKey);
                  (_loc7_.listener as ITickedObject).onTick(TICK_RATE);
                  Profiler.exit(_loc7_.profilerKey);
               }
               _loc6_++;
            }
            this.duringAdvance = false;
            Profiler.exit("Tick");
            this._virtualTime += TICK_RATE_MS;
            this.elapsed -= TICK_RATE_MS;
            _loc4_++;
         }
         if(_loc4_ >= MAX_TICKS_PER_FRAME && !param2 && !disableSlowWarning)
         {
            Logger.warn(this,"advance","Exceeded maximum number of ticks for frame (" + this.elapsed.toFixed() + "ms dropped) .");
            this.elapsed = 0;
         }
         Profiler.enter("frame");
         this.duringAdvance = true;
         this._interpolationFactor = this.elapsed / TICK_RATE_MS;
         var _loc5_:int = 0;
         while(_loc5_ < this.animatedObjects.length)
         {
            _loc8_ = this.animatedObjects[_loc5_] as ProcessObject;
            if(_loc8_)
            {
               Profiler.enter(_loc8_.profilerKey);
               (_loc8_.listener as IAnimatedObject).onFrame(param1 / 1000);
               Profiler.exit(_loc8_.profilerKey);
            }
            _loc5_++;
         }
         this.duringAdvance = false;
         Profiler.exit("frame");
         if(this.needPurgeEmpty)
         {
            this.needPurgeEmpty = false;
            Profiler.enter("purgeEmpty");
            _loc6_ = 0;
            while(_loc6_ < this.animatedObjects.length)
            {
               if(!this.animatedObjects[_loc6_])
               {
                  this.animatedObjects.splice(_loc6_,1);
                  _loc6_--;
               }
               _loc6_++;
            }
            _loc9_ = 0;
            while(_loc9_ < this.tickedObjects.length)
            {
               if(!this.tickedObjects[_loc9_])
               {
                  this.tickedObjects.splice(_loc9_,1);
                  _loc9_--;
               }
               _loc9_++;
            }
            Profiler.exit("purgeEmpty");
         }
         Profiler.ensureAtRoot();
      }
      
      private function processScheduledObjects() : void
      {
         var _loc3_:int = 0;
         var _loc4_:DeferredMethod = null;
         var _loc5_:IPrioritizable = null;
         var _loc6_:IQueuedObject = null;
         var _loc7_:ScheduleObject = null;
         var _loc8_:String = null;
         var _loc2_:Array = this.deferredMethodQueue;
         if(_loc2_.length)
         {
            Profiler.enter("callLater");
            this.deferredMethodQueue = [];
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc4_ = _loc2_[_loc3_] as DeferredMethod;
               _loc4_.method.apply(null,_loc4_.args);
               _loc3_++;
            }
            _loc2_.length = 0;
            Profiler.exit("callLater");
         }
         if(this.thinkHeap.size)
         {
            Profiler.enter("Queue");
            while(Boolean(this.thinkHeap.front) && this.thinkHeap.front.priority >= -this._virtualTime)
            {
               _loc5_ = this.thinkHeap.dequeue();
               _loc6_ = _loc5_ as IQueuedObject;
               _loc7_ = _loc5_ as ScheduleObject;
               _loc8_ = TypeUtility.getObjectClassName(_loc5_);
               Profiler.enter(_loc8_);
               if(_loc6_)
               {
                  if(_loc6_.nextThinkCallback != null)
                  {
                     _loc6_.nextThinkCallback();
                  }
               }
               else
               {
                  if(!(Boolean(_loc7_) && _loc7_.callback != null))
                  {
                     throw new Error("Unknown type found in thinkHeap.");
                  }
                  _loc7_.callback.apply(_loc7_.thisObject,_loc7_.arguments);
               }
               Profiler.exit(_loc8_);
            }
            Profiler.exit("Queue");
         }
      }
   }
}

final class ProcessObject
{
   
   public var profilerKey:String = null;
   
   public var listener:* = null;
   
   public var priority:Number = 0;
   
   public function ProcessObject()
   {
      super();
   }
}

final class DeferredMethod
{
   
   public var method:Function = null;
   
   public var args:Array = null;
   
   public function DeferredMethod()
   {
      super();
   }
}
