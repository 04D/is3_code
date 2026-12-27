package upg_ach_game.player.statistic
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   
   public class Statistic
   {
      
      protected var _variables:Dictionary;
      
      public var upgradeResuorse:Stat;
      
      protected var _callbackFunctions:Dictionary;
      
      public function Statistic()
      {
         super();
         this._variables = new Dictionary();
         this._callbackFunctions = new Dictionary();
      }
      
      public function createStat(param1:String, param2:Function, param3:String, param4:Boolean = false, param5:Number = 0, param6:Boolean = true) : Stat
      {
         var _loc7_:Stat = new Stat(param2,param3,param4,param5,param6);
         this.addStat(param1,_loc7_);
         return _loc7_;
      }
      
      public function createSecureStat(param1:String, param2:Function, param3:String, param4:Boolean = false, param5:Number = 0, param6:Boolean = true) : Stat
      {
         var _loc7_:Stat = new SecureStat(param2,param3,param4,param5,param6);
         this.addStat(param1,_loc7_);
         return _loc7_;
      }
      
      public function sendVar(param1:String, param2:Number) : void
      {
         var _loc3_:Vector.<Stat> = this.getStatsByVariable(param1);
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_[_loc5_].setValue(param2);
            _loc5_++;
         }
      }
      
      public function addStat(param1:String, param2:Stat) : void
      {
         this.getStatsByVariable(param1).push(param2);
      }
      
      public function getStatsByVariable(param1:String) : Vector.<Stat>
      {
         if(this._variables[param1] == null)
         {
            this._variables[param1] = new Vector.<Stat>();
         }
         return this._variables[param1];
      }
      
      public function reset(param1:Boolean = false) : void
      {
         var _loc2_:Vector.<Stat> = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         for(_loc3_ in this._variables)
         {
            _loc2_ = this.getStatsByVariable(_loc3_);
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc2_[_loc4_].reset(param1);
               _loc4_++;
            }
         }
      }
      
      public function save() : void
      {
         var _loc1_:Vector.<Stat> = null;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         for(_loc3_ in this._variables)
         {
            _loc1_ = this.getStatsByVariable(_loc3_);
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _loc1_[_loc2_].save();
               _loc2_++;
            }
         }
      }
      
      public function load() : void
      {
         var _loc1_:Vector.<Stat> = null;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         for(_loc3_ in this._variables)
         {
            _loc1_ = this.getStatsByVariable(_loc3_);
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _loc1_[_loc2_].load();
               _loc2_++;
            }
         }
         this._callbackFunctions = new Dictionary();
      }
      
      public function getStatByName(param1:String) : Stat
      {
         var _loc2_:Vector.<Stat> = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         for(_loc4_ in this._variables)
         {
            _loc2_ = this.getStatsByVariable(_loc4_);
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               if(_loc2_[_loc3_].name == param1)
               {
                  return _loc2_[_loc3_];
               }
               _loc3_++;
            }
         }
         return null;
      }
      
      protected function getCallbackFunctions(param1:String) : Vector.<Function>
      {
         if(this._callbackFunctions[param1])
         {
            return this._callbackFunctions[param1] as Vector.<Function>;
         }
         return null;
      }
      
      public function addCallback(param1:String, param2:Function) : void
      {
         if(this._callbackFunctions[param1] == null)
         {
            this._callbackFunctions[param1] = new Vector.<Function>();
            this.getStatByName(param1).addCallback(this.triggerCallback);
         }
         this.getCallbackFunctions(param1).push(param2);
      }
      
      public function removeCallback(param1:String, param2:Function) : void
      {
         var _loc4_:* = 0;
         var _loc3_:Vector.<Function> = this.getCallbackFunctions(param1);
         if(_loc3_)
         {
            _loc4_ = int(_loc3_.length - 1);
            while(_loc4_ >= 0)
            {
               if(param2 == _loc3_[_loc4_])
               {
                  _loc3_.splice(_loc4_,1);
               }
               _loc4_--;
            }
            if(_loc3_.length == 0)
            {
               this.getStatByName(param1).removeCallback();
               delete this._callbackFunctions[param1];
            }
         }
      }
      
      public function triggerCallback(param1:String, param2:Number) : void
      {
         var func:Function = null;
         var j:int = 0;
         var id:String = param1;
         var value:Number = param2;
         var vec:Vector.<Function> = this.getCallbackFunctions(id);
         if(vec)
         {
            j = vec.length - 1;
            while(j >= 0)
            {
               try
               {
                  func = vec[j];
                  func(value);
               }
               catch(e:Error)
               {
               }
               j--;
            }
         }
      }
      
      public function writeIn(param1:DisplayObjectContainer) : void
      {
         var _loc4_:DisplayObject = null;
         var _loc5_:TextField = null;
         var _loc2_:Stat = null;
         var _loc3_:DisplayObjectContainer = param1;
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_.numChildren)
         {
            _loc4_ = _loc3_.getChildAt(_loc6_);
            _loc2_ = this.getStatByName(_loc4_.name);
            if(_loc2_)
            {
               _loc5_ = _loc4_ as TextField;
               if(_loc5_)
               {
                  _loc5_.text = int(_loc2_.getValue()).toString();
               }
            }
            _loc6_++;
         }
      }
   }
}

