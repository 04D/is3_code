package com.pblabs.engine.debug
{
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.core.InputKey;
   import com.pblabs.engine.core.sprintf;
   import flash.utils.getTimer;
   
   public class Profiler
   {
      
      private static var _rootNode:ProfileInfo;
      
      private static var _currentNode:ProfileInfo;
      
      public static var enabled:Boolean = false;
      
      public static var nameFieldWidth:int = 50;
      
      public static var indentAmount:int = 3;
      
      private static var _reallyEnabled:Boolean = true;
      
      private static var _wantReport:Boolean = false;
      
      private static var _wantWipe:Boolean = false;
      
      private static var _stackDepth:int = 0;
      
      public function Profiler()
      {
         super();
      }
      
      public static function enter(param1:String) : void
      {
         if(!_currentNode)
         {
            _rootNode = new ProfileInfo("Root");
            _currentNode = _rootNode;
         }
         if(_stackDepth == 0)
         {
            if(PBE.isKeyDown(InputKey.P))
            {
               if(!enabled)
               {
                  _wantWipe = true;
                  enabled = true;
               }
            }
            else if(enabled)
            {
               _wantReport = true;
               enabled = false;
            }
            _reallyEnabled = enabled;
            if(_wantWipe)
            {
               doWipe();
            }
            if(_wantReport)
            {
               doReport();
            }
         }
         var _loc4_:int = int(_stackDepth + 1);
         _stackDepth = _loc4_;
         if(!_reallyEnabled)
         {
            return;
         }
         var _loc2_:ProfileInfo = _currentNode.children[param1];
         if(!_loc2_)
         {
            _loc2_ = new ProfileInfo(param1,_currentNode);
            _currentNode.children[param1] = _loc2_;
         }
         _currentNode = _loc2_;
         _currentNode.startTime = getTimer();
      }
      
      public static function exit(param1:String) : void
      {
         var _loc4_:int = int(_stackDepth - 1);
         _stackDepth = _loc4_;
         if(!_reallyEnabled)
         {
            return;
         }
         if(param1 != _currentNode.name)
         {
            throw new Error("Mismatched Profiler.enter/Profiler.exit calls, got \'" + _currentNode.name + "\' but was expecting \'" + param1 + "\'");
         }
         var _loc2_:int = getTimer() - _currentNode.startTime;
         ++_currentNode.activations;
         _currentNode.totalTime += _loc2_;
         if(_loc2_ > _currentNode.maxTime)
         {
            _currentNode.maxTime = _loc2_;
         }
         if(_loc2_ < _currentNode.minTime)
         {
            _currentNode.minTime = _loc2_;
         }
         _currentNode = _currentNode.parent;
      }
      
      public static function report() : void
      {
         if(_stackDepth)
         {
            _wantReport = true;
            return;
         }
         doReport();
      }
      
      public static function wipe() : void
      {
         if(_stackDepth)
         {
            _wantWipe = true;
            return;
         }
         doWipe();
      }
      
      public static function ensureAtRoot() : void
      {
         if(_stackDepth)
         {
            throw new Error("Not at root!");
         }
      }
      
      private static function doReport() : void
      {
         _wantReport = false;
         var _loc1_:String = sprintf("%-" + nameFieldWidth + "s%-8s%-8s%-8s%-8s%-8s%-8s","name","Calls","Total%","NonSub%","AvgMs","MinMs","MaxMs");
         Logger.print(Profiler,_loc1_);
         report_R(_rootNode,0);
      }
      
      private static function report_R(param1:ProfileInfo, param2:int) : void
      {
         var _loc6_:ProfileInfo = null;
         var _loc3_:Number = param1.totalTime;
         var _loc4_:Boolean = false;
         var _loc5_:Number = 0;
         for each(_loc6_ in param1.children)
         {
            _loc4_ = true;
            _loc3_ -= _loc6_.totalTime;
            _loc5_ += _loc6_.totalTime;
         }
         if(param1.name == "Root")
         {
            param1.totalTime = _loc5_;
         }
         var _loc7_:Number = -1;
         if(param1.parent)
         {
            _loc7_ = Number(param1.totalTime) / Number(_rootNode.totalTime) * 100;
         }
         var _loc8_:Number = -1;
         if(param1.parent)
         {
            _loc8_ = _loc3_ / Number(_rootNode.totalTime) * 100;
         }
         var _loc9_:String = null;
         if(param2 == 0)
         {
            _loc9_ = "+Root";
         }
         else
         {
            _loc9_ = sprintf("%-" + param2 * indentAmount + "s%-" + (nameFieldWidth - param2 * indentAmount) + "s%-8s%-8s%-8s%-8s%-8s%-8s","",(_loc4_ ? "+" : "-") + param1.name,param1.activations,_loc7_.toFixed(2),_loc8_.toFixed(2),(Number(param1.totalTime) / Number(param1.activations)).toFixed(1),param1.minTime,param1.maxTime);
         }
         Logger.print(Profiler,_loc9_);
         var _loc10_:Array = new Array();
         for each(_loc6_ in param1.children)
         {
            _loc10_.push(_loc6_);
         }
         _loc10_.sortOn("totalTime",Array.NUMERIC | Array.DESCENDING);
         for each(_loc6_ in _loc10_)
         {
            report_R(_loc6_,param2 + 1);
         }
      }
      
      private static function doWipe(param1:ProfileInfo = null) : void
      {
         var _loc2_:ProfileInfo = null;
         _wantWipe = false;
         if(!param1)
         {
            doWipe(_rootNode);
            return;
         }
         param1.wipe();
         for each(_loc2_ in param1.children)
         {
            doWipe(_loc2_);
         }
      }
   }
}

final class ProfileInfo
{
   
   public var name:String;
   
   public var children:Object = {};
   
   public var parent:ProfileInfo;
   
   public var startTime:int;
   
   public var totalTime:int;
   
   public var activations:int;
   
   public var maxTime:int = -2147483648;
   
   public var minTime:int = 2147483647;
   
   public function ProfileInfo(param1:String, param2:ProfileInfo = null)
   {
      super();
      this.name = param1;
      this.parent = param2;
   }
   
   final public function wipe() : void
   {
      this.startTime = this.totalTime = this.activations = 0;
      this.maxTime = int.MIN_VALUE;
      this.minTime = int.MAX_VALUE;
   }
}
