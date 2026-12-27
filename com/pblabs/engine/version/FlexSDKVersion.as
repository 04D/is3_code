package com.pblabs.engine.version
{
   public class FlexSDKVersion
   {
      
      public var major:uint;
      
      public var minor:uint;
      
      public var update:uint;
      
      public var build:uint;
      
      protected var _versionString:String;
      
      public function FlexSDKVersion(param1:String)
      {
         super();
         this.parseVersionString(param1);
         this._versionString = param1;
      }
      
      protected function parseVersionString(param1:String) : void
      {
         var _loc2_:Array = param1.split(".");
         this.major = parseInt(_loc2_[0]);
         this.minor = parseInt(_loc2_[1]);
         this.update = parseInt(_loc2_[2]);
         this.build = parseInt(_loc2_[3]);
      }
      
      public function toString() : String
      {
         return this._versionString;
      }
   }
}

