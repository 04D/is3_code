package com.pblabs.engine.version
{
   import com.pblabs.engine.serialization.TypeUtility;
   import flash.display.Sprite;
   import flash.utils.getDefinitionByName;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class VersionUtil
   {
      
      public function VersionUtil()
      {
         super();
      }
      
      public static function checkVersion(param1:Sprite) : VersionDetails
      {
         var _loc3_:* = undefined;
         var _loc4_:Object = null;
         var _loc2_:VersionDetails = new VersionDetails();
         _loc3_ = TypeUtility.instantiate("spark.components::WindowedApplication",true);
         if(_loc3_)
         {
            _loc2_.type = VersionType.AIR;
            _loc4_ = getDefinitionByName("spark.components::WindowedApplication");
            _loc2_.flexVersion = new FlexSDKVersion(_loc4_.VERSION);
            return _loc2_;
         }
         _loc3_ = TypeUtility.instantiate("mx.core::WindowedApplication",true);
         if(_loc3_)
         {
            _loc2_.type = VersionType.AIR;
            _loc4_ = getDefinitionByName("mx.core::WindowedApplication");
            _loc2_.flexVersion = new FlexSDKVersion(_loc4_.VERSION);
            return _loc2_;
         }
         _loc3_ = TypeUtility.instantiate("spark.components::Application",true);
         if(_loc3_)
         {
            _loc2_.type = VersionType.FLEX;
            _loc4_ = getDefinitionByName("spark.components::Application");
            _loc2_.flexVersion = new FlexSDKVersion(_loc4_.VERSION);
            return _loc2_;
         }
         _loc3_ = TypeUtility.instantiate("mx.core::Application",true);
         if(_loc3_)
         {
            _loc2_.type = VersionType.FLEX;
            _loc4_ = getDefinitionByName("mx.core::Application");
            _loc2_.flexVersion = new FlexSDKVersion(_loc4_.VERSION);
            return _loc2_;
         }
         _loc2_.type = VersionType.FLASH;
         return _loc2_;
      }
   }
}

