package com.pblabs.engine
{
   import com.pblabs.engine.core.*;
   import com.pblabs.engine.debug.*;
   import com.pblabs.engine.entity.*;
   import com.pblabs.engine.resource.ResourceBundle;
   import com.pblabs.engine.resource.ResourceManager;
   import com.pblabs.engine.version.VersionDetails;
   import com.pblabs.engine.version.VersionUtil;
   import com.pblabs.rendering2D.*;
   import com.pblabs.rendering2D.ui.*;
   import com.pblabs.screens.ScreenManager;
   import com.pblabs.sound.ISoundManager;
   import com.pblabs.sound.SoundManager;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.LoaderInfo;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.display.StageScaleMode;
   import flash.geom.*;
   import flash.utils.getQualifiedClassName;
   
   public class PBE
   {
      
      private static var _versionDetails:VersionDetails;
      
      protected static var _spatialManager:ISpatialManager2D;
      
      protected static var _scene:DisplayObjectScene;
      
      public static var IS_SHIPPING_BUILD:Boolean = true;
      
      private static var _main:Sprite = null;
      
      private static var _stageQualityStack:Array = [];
      
      private static var _started:Boolean = false;
      
      protected static var _soundManager:SoundManager = null;
      
      protected static var _nameManager:NameManager = null;
      
      protected static var _resourceManager:ResourceManager = null;
      
      protected static var _templateManager:TemplateManager = null;
      
      protected static var _inputManager:InputManager = null;
      
      protected static var _processManager:ProcessManager = null;
      
      protected static var _objectTypeManager:ObjectTypeManager = null;
      
      protected static var _rootGroup:PBGroup = null;
      
      protected static var _currentGroup:PBGroup = null;
      
      public function PBE()
      {
         super();
      }
      
      public static function registerType(param1:Class) : void
      {
         SchemaGenerator.instance.addClass(getQualifiedClassName(param1),param1);
      }
      
      public static function allocateEntity() : IEntity
      {
         return com.pblabs.engine.entity.allocateEntity();
      }
      
      public static function defineEntityByFunction(param1:String, param2:Function) : void
      {
         PBE.templateManager.registerEntityCallback(param1,param2);
      }
      
      public static function defineWithXML(param1:XML) : void
      {
         throw new Error("Not implemented.");
      }
      
      public static function startup(param1:Sprite) : void
      {
         if(_started)
         {
            throw new Error("You can only call PBE.startup once.");
         }
         if(!param1)
         {
            throw new Error("A mainClass must be specified");
         }
         if(!param1.stage)
         {
            throw new Error("Your mainClass must be added to the stage before you can call startup. If you\'re using MX make sure you call this from the applicationComplete event, not the creationComplete event");
         }
         _main = param1;
         _versionDetails = VersionUtil.checkVersion(param1);
         initializeManagers();
         param1.stage.scaleMode = StageScaleMode.NO_SCALE;
         Logger.print(PBE,_versionDetails.toString());
         if(!IS_SHIPPING_BUILD && (Boolean(_main.loaderInfo && _main.loaderInfo.parameters) && Boolean(_main.loaderInfo.parameters["generateSchema"] == "1")))
         {
            SchemaGenerator.instance.generateSchema();
         }
         Logger.startup();
         _started = true;
      }
      
      protected static function initializeManagers() : void
      {
         var _loc1_:PBGroup = null;
         if(!_nameManager)
         {
            _nameManager = new NameManager();
         }
         if(!_rootGroup)
         {
            _loc1_ = new PBGroup();
            _rootGroup = _loc1_;
            _currentGroup = _loc1_;
            _loc1_.initialize("RootGroup");
         }
         if(!_processManager)
         {
            _processManager = new ProcessManager();
         }
         if(!_objectTypeManager)
         {
            _objectTypeManager = new ObjectTypeManager();
         }
         if(!_soundManager)
         {
            _soundManager = new SoundManager();
            processManager.addTickedObject(_soundManager,100);
         }
         if(!_resourceManager)
         {
            _resourceManager = new ResourceManager();
         }
         if(!_templateManager)
         {
            _templateManager = new TemplateManager();
         }
         if(!_inputManager)
         {
            _inputManager = new InputManager();
         }
      }
      
      public static function addResources(param1:ResourceBundle) : void
      {
         if(!_main)
         {
            throw new Error("You can only register ResourceBundles AFTER calling PBE.startup.");
         }
      }
      
      public static function initializeScene(param1:IUITarget, param2:String = "SceneDB", param3:Class = null, param4:Class = null) : IEntity
      {
         var _loc5_:IEntity = allocateEntity();
         _loc5_.initialize(param2);
         if(!param4)
         {
            param4 = Class(BasicSpatialManager2D);
         }
         var _loc6_:ISpatialManager2D = new param4();
         _spatialManager = _loc6_;
         _loc5_.addComponent(_loc6_ as IEntityComponent,"Spatial");
         if(!param3)
         {
            param3 = Class(DisplayObjectScene);
         }
         _scene = new param3();
         _scene.sceneView = param1;
         _loc5_.addComponent(_scene,"Scene");
         return _loc5_;
      }
      
      public static function get spatialManager() : ISpatialManager2D
      {
         return _spatialManager;
      }
      
      public static function get scene() : IScene2D
      {
         return _scene;
      }
      
      public static function getFlashVars() : Object
      {
         return LoaderInfo(mainStage.loaderInfo).parameters;
      }
      
      public static function get started() : Boolean
      {
         return _started;
      }
      
      public static function isKeyDown(param1:InputKey) : Boolean
      {
         return _inputManager.isKeyDown(param1.keyCode);
      }
      
      public static function isAnyKeyDown() : Boolean
      {
         return _inputManager.isAnyKeyDown();
      }
      
      public static function lookup(param1:String) : PBObject
      {
         return _nameManager.lookup(param1);
      }
      
      public static function lookupEntity(param1:String) : IEntity
      {
         return _nameManager.lookup(param1) as IEntity;
      }
      
      public static function lookupComponentByName(param1:String, param2:String) : IEntityComponent
      {
         return _nameManager.lookupComponentByName(param1,param2);
      }
      
      public static function lookupComponentByType(param1:String, param2:Class) : IEntityComponent
      {
         return _nameManager.lookupComponentByType(param1,param2);
      }
      
      public static function makeEntity(param1:String, param2:Object = null) : IEntity
      {
         var _loc4_:* = undefined;
         var _loc3_:IEntity = PBE.templateManager.instantiateEntity(param1);
         if(!_loc3_)
         {
            return null;
         }
         if(!param2)
         {
            return _loc3_;
         }
         for(_loc4_ in param2)
         {
            if(_loc4_ is PropertyReference)
            {
               _loc3_.setProperty(_loc4_,param2[_loc4_]);
            }
            else if(_loc4_ is String)
            {
               if(String(_loc4_).charAt(0) == "@" && String(_loc4_).indexOf(".") == -1)
               {
                  _loc3_.addComponent(IEntityComponent(param2[_loc4_]),String(_loc4_).substring(1));
               }
               else
               {
                  _loc3_.setProperty(new PropertyReference(_loc4_),param2[_loc4_]);
               }
            }
            else
            {
               Logger.error(PBE,"MakeEntity","Unexpected key \'" + _loc4_ + "\'; can only handle String or PropertyReference.");
            }
         }
         if(_loc3_.deferring)
         {
            _loc3_.deferring = false;
         }
         return _loc3_;
      }
      
      public static function log(param1:*, param2:String) : void
      {
         Logger.print(param1,param2);
      }
      
      public static function get mainStage() : Stage
      {
         if(!_main)
         {
            throw new Error("Cannot retrieve the global stage instance until mainClass has been set to the startup class!");
         }
         return _main.stage;
      }
      
      public static function get mainClass() : Sprite
      {
         return _main;
      }
      
      public static function get versionDetails() : VersionDetails
      {
         return _versionDetails;
      }
      
      public static function get levelManager() : LevelManager
      {
         return LevelManager.instance;
      }
      
      public static function get screenManager() : ScreenManager
      {
         return ScreenManager.instance;
      }
      
      public static function get nameManager() : NameManager
      {
         return _nameManager;
      }
      
      public static function get processManager() : ProcessManager
      {
         return _processManager;
      }
      
      public static function get templateManager() : TemplateManager
      {
         return _templateManager;
      }
      
      public static function get inputManager() : InputManager
      {
         return _inputManager;
      }
      
      public static function get objectTypeManager() : ObjectTypeManager
      {
         return _objectTypeManager;
      }
      
      public static function get resourceManager() : ResourceManager
      {
         return _resourceManager;
      }
      
      public static function get soundManager() : ISoundManager
      {
         return _soundManager;
      }
      
      public static function getHostingDomain() : String
      {
         var _loc1_:String = _main.stage.loaderInfo.url;
         var _loc2_:Array = _loc1_.split("://");
         var _loc3_:Array = _loc2_[1].split("/");
         if(_loc3_.length)
         {
            return _loc3_[0];
         }
         return "[unknown]";
      }
      
      public static function pushStageQuality(param1:String) : void
      {
         _stageQualityStack.push(mainStage.quality);
         mainStage.quality = param1;
      }
      
      public static function popStageQuality() : void
      {
         if(_stageQualityStack.length == 0)
         {
            throw new Error("Bottomed out in stage quality stack! You have mismatched push/pop calls!");
         }
         mainStage.quality = _stageQualityStack.pop();
      }
      
      public static function get rootGroup() : PBGroup
      {
         return _rootGroup;
      }
      
      public static function get currentGroup() : PBGroup
      {
         return _currentGroup;
      }
      
      public static function set currentGroup(param1:PBGroup) : void
      {
         if(param1 == null)
         {
            throw new Error("You cannot set the currentGroup to null; it must always be a valid PBGroup.");
         }
         _currentGroup = param1;
      }
      
      public static function loadResource(param1:String, param2:Class, param3:Function = null, param4:Function = null, param5:Boolean = false) : void
      {
         resourceManager.load(param1,param2,param3,param4,param5);
      }
      
      public static function callLater(param1:Function, param2:Array = null) : void
      {
         PBE.processManager.callLater(param1,param2);
      }
      
      public static function findChild(param1:String, param2:DisplayObject = null) : DisplayObject
      {
         return _findChild(param1,param2 ? param2 : _main);
      }
      
      private static function _findChild(param1:String, param2:DisplayObject) : DisplayObject
      {
         var _loc5_:DisplayObject = null;
         if(!param2)
         {
            return null;
         }
         if(param2.name == param1)
         {
            return param2;
         }
         var _loc3_:DisplayObjectContainer = param2 as DisplayObjectContainer;
         if(!_loc3_)
         {
            return null;
         }
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.numChildren)
         {
            _loc5_ = _findChild(param1,_loc3_.getChildAt(_loc4_));
            if(_loc5_)
            {
               return _loc5_;
            }
            _loc4_++;
         }
         return null;
      }
   }
}

