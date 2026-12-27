package com.pblabs.engine.resource.provider
{
   import com.pblabs.engine.resource.Resource;
   
   public interface IResourceProvider
   {
      
      function isResourceKnown(param1:String, param2:Class) : Boolean;
      
      function getResource(param1:String, param2:Class, param3:Boolean = false) : Resource;
   }
}

