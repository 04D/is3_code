package com.pblabs.engine.resource
{
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.PBUtil;
   import com.pblabs.engine.debug.Logger;
   import com.pblabs.engine.resource.provider.EmbeddedResourceProvider;
   import com.pblabs.engine.resource.provider.FallbackResourceProvider;
   import com.pblabs.engine.resource.provider.IResourceProvider;
   import com.pblabs.engine.serialization.TypeUtility;
   import flash.events.Event;
   import flash.utils.Dictionary;
   
   public class ResourceManager
   {
      
      public var onlyLoadEmbeddedResources:Boolean = false;
      
      public var onEmbeddedFail:Function;
      
      private var _resources:Dictionary = new Dictionary();
      
      private var resourceProviders:Array = new Array();
      
      public function ResourceManager()
      {
         super();
      }
      
      public function load(param1:String, param2:Class, param3:Function = null, param4:Function = null, param5:Boolean = false) : Resource
      {
         var resourceIdentifier:String;
         var resource:Resource = null;
         var fileExtension:String = null;
         var rp:int = 0;
         var tmpR:Resource = null;
         var filename:String = param1;
         var resourceType:Class = param2;
         var onLoaded:Function = param3;
         var onFailed:Function = param4;
         var forceReload:Boolean = param5;
         if(filename == null || filename == "")
         {
            Logger.error(this,"load","Cannot load a " + resourceType + " with empty filename.");
            return null;
         }
         resourceIdentifier = filename.toLowerCase() + resourceType;
         resource = this._resources[resourceIdentifier];
         if(Boolean(resource) && forceReload)
         {
            this._resources[resourceIdentifier] = null;
            delete this._resources[resourceIdentifier];
            resource = null;
         }
         if(!resource)
         {
            if(this.onlyLoadEmbeddedResources && !EmbeddedResourceProvider.instance.isResourceKnown(filename,resourceType))
            {
               tmpR = new Resource();
               tmpR.filename = filename;
               tmpR.fail("not embedded in the SWF with type " + resourceType + ".");
               this.fail(tmpR,onFailed,"\'" + filename + "\' was not loaded because it was not embedded in the SWF with type " + resourceType + ".");
               if(this.onEmbeddedFail != null)
               {
                  this.onEmbeddedFail(filename);
               }
               return null;
            }
            fileExtension = PBUtil.getFileExtension(filename).toLocaleLowerCase();
            if(resourceType == SoundResource && (fileExtension == "mp3" || fileExtension == "wav"))
            {
               resourceType = MP3Resource;
            }
            rp = 0;
            while(rp < this.resourceProviders.length)
            {
               if((this.resourceProviders[rp] as IResourceProvider).isResourceKnown(filename,resourceType))
               {
                  resource = (this.resourceProviders[rp] as IResourceProvider).getResource(filename,resourceType,forceReload);
               }
               rp++;
            }
            if(!resource)
            {
               resource = FallbackResourceProvider.instance.getResource(filename,resourceType,forceReload);
            }
            if(!resource.filename)
            {
               resource.filename = filename;
            }
            this._resources[resourceIdentifier] = resource;
         }
         else if(!(resource is resourceType))
         {
            this.fail(resource,onFailed,"The resource " + filename + " is already loaded, but is of type " + TypeUtility.getObjectClassName(resource) + " rather than the specified " + resourceType + ".");
            return null;
         }
         if(resource.didFail)
         {
            this.fail(resource,onFailed,"The resource " + filename + " has previously failed to load");
         }
         else if(resource.isLoaded)
         {
            if(onLoaded != null)
            {
               PBE.callLater(onLoaded,[resource]);
            }
         }
         else
         {
            if(onLoaded != null)
            {
               resource.addEventListener(ResourceEvent.LOADED_EVENT,function(param1:Event):void
               {
                  onLoaded(resource);
               });
            }
            if(onFailed != null)
            {
               resource.addEventListener(ResourceEvent.FAILED_EVENT,function(param1:Event):void
               {
                  onFailed(resource);
               });
            }
         }
         resource.incrementReferenceCount();
         return resource;
      }
      
      public function unload(param1:String, param2:Class) : void
      {
      }
      
      public function registerEmbeddedResource(param1:String, param2:Class, param3:*) : void
      {
         var resource:Resource = null;
         var filename:String = param1;
         var resourceType:Class = param2;
         var data:* = param3;
         var resourceIdentifier:String = filename.toLowerCase() + resourceType;
         if(this._resources[resourceIdentifier])
         {
            Logger.warn(this,"registerEmbeddedResource","A resource from file " + filename + " has already been embedded.");
            return;
         }
         try
         {
            resource = new resourceType();
            resource.filename = filename;
            resource.initialize(data);
            resource.incrementReferenceCount();
            this._resources[resourceIdentifier] = resource;
         }
         catch(e:Error)
         {
            Logger.error(this,"registerEmbeddedResources","Could not instantiate resource " + filename + " due to error:\n" + e.toString());
            return;
         }
      }
      
      public function registerResourceProvider(param1:IResourceProvider) : void
      {
         if(this.resourceProviders.indexOf(param1) != -1)
         {
            Logger.warn(ResourceManager,"registerResourceProvider","Tried to register ResourceProvider \'" + param1 + "\' twice. Ignoring...");
            return;
         }
         this.resourceProviders.push(param1);
      }
      
      public function isLoaded(param1:String, param2:Class) : Boolean
      {
         var _loc3_:String = param1.toLowerCase() + param2;
         if(!this._resources[_loc3_])
         {
            return false;
         }
         var _loc4_:Resource = this._resources[_loc3_];
         return _loc4_.isLoaded;
      }
      
      private function fail(param1:Resource, param2:Function, param3:String) : void
      {
         if(!param1)
         {
            throw new Error("Tried to fail null resource.");
         }
         Logger.error(this,"load",param3);
         if(param2 != null)
         {
            PBE.callLater(param2,[param1]);
         }
      }
   }
}

