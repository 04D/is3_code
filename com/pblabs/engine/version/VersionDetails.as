package com.pblabs.engine.version
{
   import flash.system.Security;
   
   public class VersionDetails
   {
      
      public var type:String;
      
      public var flexVersion:FlexSDKVersion;
      
      public function VersionDetails()
      {
         super();
      }
      
      public function toString() : String
      {
         return "PushButton Engine - " + BuildVersion.BUILD_NUMBER + " - " + this.type + (this.flexVersion ? " (" + this.flexVersion + ")" : "") + " - " + Security.sandboxType;
      }
   }
}

