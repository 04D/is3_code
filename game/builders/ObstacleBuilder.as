package game.builders
{
   import Box2D.Common.Math.b2Vec2;
   import com.bglabs.data.UserData;
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DManagerComponent;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.box2D.CircleCollisionShape;
   import com.pblabs.box2D.CollisionShape;
   import com.pblabs.box2D.PolygonCollisionShape;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.IEntity;
   import com.pblabs.engine.entity.PropertyReference;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import game.components.AnimOnCollisionComponent;
   import game.components.DamaginComponent;
   import game.components.GravitationComponent;
   import game.components.ObstMoveForwardComponent;
   import game.components.ObstacleEngineComponent;
   import game.components.RegisterToRadarComponent;
   import game.components.SendOnceOnHitComponent;
   import game.components.ShockComponent;
   import game.components.SoundComponent;
   import game.components.SpeedUpComponent;
   import game.components.UFOHelpComponent;
   import game.components.forHelp.IngHelpComponent;
   import game.components.forObjects.ObjectHPComponent;
   import game.components.forObjects.UFOHPComponent;
   import game.components.gui.RadarObject;
   import info.GameStatistic;
   import info.IngameHelpManager;
   import info.RocketInfo;
   import info.parts.PartStats;
   import lib.sounds.AccelSnd;
   import lib.sounds.HelicopterSnd;
   import lib.sounds.PlaneSnd;
   import lib.sounds.UFOSnd;
   import settings.GameSettings;
   import upg_ach_game.BGE;
   
   public class ObstacleBuilder
   {
      
      protected static var _instance:ObstacleBuilder;
      
      protected var _addOnObjHit:Boolean;
      
      protected var _addOnUFOHit:int;
      
      public var obstacles:Dictionary;
      
      private var __next:int = 0;
      
      public function ObstacleBuilder()
      {
         super();
         this.obstacles = new Dictionary();
         this.obstacles["obs.HelicImg"] = {
            "func":this._createSimpleObst,
            "img":"obs.HelicImg",
            "sound":HelicopterSnd,
            "damage":6,
            "weight":18,
            "stabilize":0.8,
            "hor_speed":0.3,
            "dir_rand":1,
            "shock":5,
            "hp":15,
            "expl":1,
            "ally":true
         };
         this.obstacles["obs.PlaneImg"] = {
            "func":this._createSimpleObst,
            "img":"obs.PlaneImg",
            "sound":PlaneSnd,
            "damage":6,
            "weight":22,
            "stabilize":0.3,
            "hor_speed":0.5,
            "dir_rand":1,
            "shock":5,
            "hp":15,
            "expl":2,
            "ally":true
         };
         this.obstacles["obs.AirshipImg"] = {
            "func":this._createSimpleObst,
            "img":"obs.AirshipImg",
            "damage":4,
            "weight":35,
            "stabilize":0.8,
            "hor_speed":0.1,
            "dir_rand":1,
            "shock":5,
            "hp":15,
            "expl":3,
            "ally":true
         };
         this.obstacles["obs.ShtormImg"] = {
            "func":this._createSimpleObst,
            "img":"obs.ShtormImg",
            "damage":0,
            "weight":5,
            "sensor":true,
            "l_shock":25,
            "radar":RadarObject.SHOCK,
            "compFunc":[this.addAnimOnCollide]
         };
         this.obstacles["ufo_1"] = {
            "func":this._createSimpleObst,
            "img":"obs.NLO1Img",
            "sound":UFOSnd,
            "damage":8,
            "shock":10,
            "stabilize":1,
            "weight":30,
            "radar":RadarObject.UFO,
            "run":250,
            "runDelay":12,
            "expl":1,
            "hp":25,
            "gifts":4,
            "giftsType":[100,0,0,0],
            "giftsEx":3,
            "ufo":true,
            "compFunc":[this.addUfoHelp]
         };
         this.obstacles["ufo_2"] = {
            "func":this._createSimpleObst,
            "img":"obs.NLO1Img",
            "sound":UFOSnd,
            "damage":8,
            "shock":10,
            "stabilize":1,
            "weight":30,
            "radar":RadarObject.UFO,
            "run":250,
            "runDelay":12,
            "expl":1,
            "hp":25,
            "gifts":4,
            "giftsType":[80,15,5,0],
            "giftsEx":3,
            "ufo":true,
            "compFunc":[this.addUfoHelp]
         };
         this.obstacles["ufo_3"] = {
            "func":this._createSimpleObst,
            "img":"obs.NLO1Img",
            "sound":UFOSnd,
            "damage":8,
            "shock":10,
            "stabilize":1,
            "weight":30,
            "radar":RadarObject.UFO,
            "run":250,
            "runDelay":12,
            "expl":1,
            "hp":25,
            "gifts":4,
            "giftsType":[70,20,8,2],
            "giftsEx":3,
            "ufo":true,
            "compFunc":[this.addUfoHelp]
         };
         this.obstacles["ufo_big"] = {
            "func":this._createSimpleObst,
            "img":"obs.NLOBigImg",
            "sound":UFOSnd,
            "damage":8,
            "shock":10,
            "stabilize":1,
            "weight":30,
            "radar":RadarObject.UFO,
            "run":180,
            "runDelay":18,
            "expl":3,
            "hp":60,
            "gifts":10,
            "giftsType":[70,20,8,2],
            "giftsEx":5,
            "ufo":true,
            "compFunc":[this.addUfoHelp]
         };
         this.obstacles["ufo_fast"] = {
            "func":this._createSimpleObst,
            "img":"obs.NLOFastImg",
            "sound":UFOSnd,
            "damage":8,
            "shock":10,
            "stabilize":1,
            "weight":30,
            "radar":RadarObject.UFO,
            "run":350,
            "runDelay":10,
            "expl":1,
            "hp":30,
            "gifts":5,
            "giftsType":[70,20,8,2],
            "giftsEx":3,
            "ufo":true,
            "compFunc":[this.addUfoHelp]
         };
         this.obstacles["obs.SpeedUPImg"] = {
            "func":this._createSimpleObst,
            "img":"obs.SpeedUPImg",
            "sound":AccelSnd,
            "damage":1,
            "weight":90,
            "stabilize":1,
            "angDump":335,
            "radar":RadarObject.SPEED_UP,
            "compFunc":[this.addSpeedUp]
         };
      }
      
      public static function get instance() : ObstacleBuilder
      {
         if(_instance == null)
         {
            _instance = new ObstacleBuilder();
         }
         return _instance;
      }
      
      public function prepair() : void
      {
         this._addOnObjHit = false;
         this._addOnUFOHit = RocketInfo.info.parts.getStat(PartStats.UFO_REWARD);
         this._checkForIngameHelp("obs.AirshipImg",IngameHelpManager.BIG_OBST);
         this._checkForIngameHelp("obs.HelicImg",IngameHelpManager.SM_OBST);
         this._checkForIngameHelp("obs.PlaneImg",IngameHelpManager.SM_OBST);
         this._checkForIngameHelp("obs.ShtormImg",IngameHelpManager.SHTORM);
         this._checkForIngameHelp("obs.SpeedUPImg",IngameHelpManager.SPEEDUP);
         this._checkForIngameHelp("ufo_1",IngameHelpManager.SM_UFO);
         this._checkForIngameHelp("ufo_2",IngameHelpManager.SM_UFO);
         this._checkForIngameHelp("ufo_3",IngameHelpManager.SM_UFO);
         this._checkForIngameHelp("ufo_fast",IngameHelpManager.SM_UFO);
         this._checkForIngameHelp("ufo_big",IngameHelpManager.BIG_UFO);
      }
      
      protected function _checkForIngameHelp(param1:String, param2:String) : void
      {
         if(RocketInfo.info.ingHelp.data[param2])
         {
            if(this.obstacles[param1].ingHelp)
            {
               delete this.obstacles[param1].ingHelp;
            }
         }
         else if(!this.obstacles[param1].ingHelp)
         {
            this.obstacles[param1].ingHelp = param2;
         }
      }
      
      public function _createRandObst(param1:String, param2:int, param3:int, param4:Number, param5:Number) : Vector.<IEntity>
      {
         var _loc6_:Object = this.obstacles[param1];
         var _loc7_:Array = _loc6_.obj;
         var _loc8_:int = 5;
         if(Boolean(_loc6_.min) && Boolean(_loc6_.max))
         {
            _loc8_ = int(Math.random() * (_loc6_.max - _loc6_.min)) + _loc6_.min;
         }
         var _loc9_:Vector.<IEntity> = new Vector.<IEntity>();
         var _loc10_:int = 0;
         while(_loc10_ < _loc8_)
         {
            _loc9_.push(this.createObstacle(_loc7_[int(Math.random() * _loc7_.length)],new Point(param4 * (param2 + Math.random()),param5 * (param3 + Math.random()))));
            _loc10_++;
         }
         return _loc9_;
      }
      
      public function getObstaclesList() : Vector.<String>
      {
         var _loc2_:String = null;
         var _loc1_:Vector.<String> = new Vector.<String>();
         for(_loc2_ in this.obstacles)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function addSpeedUp(param1:IEntity) : IEntity
      {
         param1.addComponent(new SpeedUpComponent(),"speedup");
         return param1;
      }
      
      public function addUfoHelp(param1:IEntity) : IEntity
      {
         if(!UserData.instance.getData("hlp_ufo",false))
         {
            param1.addComponent(new UFOHelpComponent(),"help");
         }
         return param1;
      }
      
      public function addAnimOnCollide(param1:IEntity) : IEntity
      {
         param1.addComponent(new AnimOnCollisionComponent(),"ancol");
         return param1;
      }
      
      public function addGravityIn(param1:IEntity) : IEntity
      {
         param1.addComponent(new GravitationComponent(120,1000,-1),"grav");
         return param1;
      }
      
      public function addGravityOut(param1:IEntity) : IEntity
      {
         param1.addComponent(new GravitationComponent(120,1000,1),"grav");
         return param1;
      }
      
      public function createObstacle(param1:String, param2:Point, param3:String = null) : IEntity
      {
         var _loc6_:IEntity = null;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         if(this.obstacles[param1] == null)
         {
            return null;
         }
         var _loc4_:Object = this.obstacles[param1];
         var _loc5_:Function = _loc4_.func;
         if(param1 == "obs.SpeedUPImg")
         {
            _loc7_ = GameSettings.PART_HEIGHT * GameSettings.OBST_PARTS_MOD;
            _loc8_ = GameSettings.PART_WIDTH * GameSettings.OBST_PARTS_MOD;
            param2.y = int(param2.y / _loc7_) * _loc7_;
            param2.x = int(param2.x / _loc8_) * _loc8_ + _loc8_ * 0.5 + Math.random() * 300 - 150;
         }
         if(param3)
         {
            _loc6_ = _loc5_(_loc4_,param1,param3,param2);
         }
         else
         {
            _loc6_ = _loc5_(_loc4_,param1,"obst" + this._next,param2);
         }
         if(_loc4_.ingHelp)
         {
            _loc6_.addComponent(IngHelpComponent.create(_loc4_.ingHelp),"help");
         }
         return _loc6_;
      }
      
      public function _createMultiObst(param1:Object, param2:String, param3:String, param4:Point) : void
      {
      }
      
      private function _createStaticObst(param1:Object, param2:String, param3:String, param4:Point) : IEntity
      {
         var _loc11_:int = 0;
         var _loc12_:Sprite = null;
         var _loc13_:DisplayObject = null;
         var _loc14_:int = 0;
         var _loc15_:Array = null;
         var _loc16_:Function = null;
         var _loc5_:Class = getDefinitionByName(param1.img) as Class;
         var _loc6_:MovieClip = new _loc5_() as MovieClip;
         var _loc7_:IEntity = PBE.allocateEntity();
         var _loc8_:Box2DSpatialComponent = new Box2DSpatialComponent();
         var _loc9_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         _loc8_.spatialManager = _loc9_;
         _loc8_.position = param4;
         _loc8_.canMove = false;
         _loc8_.canRotate = false;
         _loc7_.addComponent(_loc8_,"Spatial");
         var _loc10_:DisplayObjectRenderer = new DisplayObjectRenderer();
         _loc10_.scene = PBE.scene;
         _loc10_.layerIndex = GameSettings.LAYER_OBJECT;
         if(param1.img == null)
         {
            BGE.log("ERROR: image for the obstale is not set function: _createSimpleObst");
            return null;
         }
         if(_loc6_.totalFrames == 1)
         {
            _loc12_ = new Sprite();
            _loc12_.mouseChildren = false;
            _loc12_.mouseEnabled = false;
            while(_loc6_.numChildren > 0)
            {
               _loc13_ = _loc6_.getChildAt(0);
               _loc6_.removeChildAt(0);
               _loc12_.addChild(_loc13_);
            }
            _loc10_.displayObject = _loc12_;
         }
         else
         {
            _loc6_.mouseChildren = false;
            _loc6_.mouseEnabled = false;
            _loc10_.displayObject = _loc6_;
         }
         _loc10_.positionProperty = new PropertyReference("@Spatial.position");
         _loc10_.rotationProperty = new PropertyReference("@Spatial.rotation");
         _loc7_.addComponent(_loc10_,"Render");
         _loc7_.initialize(param3);
         if(param1.shock)
         {
            _loc7_.addComponent(new ShockComponent(param1.shock),"Shock");
         }
         if(GameBuilder.isRadarOn)
         {
            if(param1.radar)
            {
               _loc14_ = int(param1.radar);
            }
            else
            {
               _loc14_ = RadarObject.OBSTACLE;
            }
            _loc7_.addComponent(new RegisterToRadarComponent(_loc14_),"reg");
         }
         if(param1.sound)
         {
            _loc7_.addComponent(new SoundComponent(SoundManager.instance.add(new param1.sound(),SoundManager.SFX,0,int.MAX_VALUE)),"snd");
         }
         if(param1.compFunc)
         {
            _loc15_ = param1.compFunc as Array;
            if(_loc15_)
            {
               _loc11_ = 0;
               while(_loc11_ < _loc15_.length)
               {
                  _loc16_ = _loc15_[_loc11_];
                  _loc16_(_loc7_);
                  _loc11_++;
               }
            }
            else
            {
               BGE.log("WARNING: param.compFunc  in ObstacleBuilder is not array");
            }
         }
         return _loc7_;
      }
      
      private function _createSimpleObst(param1:Object, param2:String, param3:String, param4:Point) : IEntity
      {
         var _loc15_:CollisionShape = null;
         var _loc22_:PolygonCollisionShape = null;
         var _loc23_:CircleCollisionShape = null;
         var _loc24_:DisplayObject = null;
         var _loc25_:Number = NaN;
         var _loc28_:Sprite = null;
         var _loc29_:DisplayObject = null;
         var _loc30_:DamaginComponent = null;
         var _loc31_:int = 0;
         var _loc32_:Array = null;
         var _loc33_:Function = null;
         if(param2 == "obs.SpeedUPImg")
         {
         }
         var _loc5_:int = 1;
         var _loc6_:String = String(param1.img);
         if(Boolean(param1.dir_rand) && Math.random() < 0.5)
         {
            _loc6_ += "R";
            _loc5_ = -1;
         }
         var _loc7_:Class = getDefinitionByName(_loc6_) as Class;
         var _loc8_:MovieClip = new _loc7_() as MovieClip;
         var _loc9_:Point = new Point(_loc8_.width,_loc8_.height);
         if(param1.width != null)
         {
            _loc9_.x = param1.width;
         }
         if(param1.height != null)
         {
            _loc9_.y = param1.height;
         }
         var _loc10_:IEntity = PBE.allocateEntity();
         var _loc11_:Box2DSpatialComponent = new Box2DSpatialComponent();
         var _loc12_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         _loc11_.spatialManager = _loc12_;
         var _loc13_:Boolean = false;
         if(param1.sensor)
         {
            _loc13_ = true;
         }
         _loc11_.size = _loc9_;
         _loc11_.position = param4;
         var _loc14_:Array = new Array();
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:Number = _loc8_.width;
         var _loc19_:Number = _loc8_.height;
         var _loc20_:Array = [];
         var _loc21_:DisplayObject = _loc8_.getChildByName("point" + String(_loc16_));
         while(_loc21_)
         {
            while(_loc21_)
            {
               _loc20_[_loc16_] = new b2Vec2(_loc21_.x / (_loc18_ * 0.5),_loc21_.y / (_loc19_ * 0.5));
               _loc8_.removeChild(_loc21_);
               _loc16_++;
               _loc21_ = _loc8_.getChildByName("point" + String(_loc16_));
            }
            _loc22_ = new PolygonCollisionShape();
            _loc22_.friction = 1;
            _loc22_.vertices = _loc20_;
            _loc22_.isTrigger = _loc13_;
            _loc20_ = [];
            _loc14_.push(_loc22_);
            _loc16_ = 0;
            _loc17_++;
            _loc21_ = _loc8_.getChildByName("_" + String(_loc17_) + "point" + String(_loc16_));
            while(_loc21_)
            {
               _loc20_[_loc16_] = new b2Vec2(_loc21_.x / (_loc18_ * 0.5),_loc21_.y / (_loc19_ * 0.5));
               _loc8_.removeChild(_loc21_);
               _loc16_++;
               _loc17_++;
               _loc21_ = _loc8_.getChildByName("_" + String(_loc17_) + "point" + String(_loc16_));
            }
            if(_loc16_ > 0)
            {
               _loc22_ = new PolygonCollisionShape();
               _loc22_.friction = 1;
               _loc22_.vertices = _loc20_;
               _loc22_.isTrigger = _loc13_;
               _loc20_ = [];
               _loc14_.push(_loc22_);
            }
         }
         _loc16_ = 0;
         _loc21_ = _loc8_.getChildByName("center" + String(_loc16_));
         while(_loc21_)
         {
            _loc23_ = new CircleCollisionShape();
            _loc23_.friction = 1;
            _loc24_ = _loc8_.getChildByName("radius" + String(_loc16_));
            if(!_loc24_)
            {
               BGE.log("ERROR: radius point is not set for image " + String(param1.img));
               _loc23_.radius = 1;
            }
            else
            {
               _loc25_ = Math.sqrt((_loc21_.x - _loc24_.x) * (_loc21_.x - _loc24_.x) + (_loc21_.y - _loc24_.y) * (_loc21_.y - _loc24_.y)) * 2;
               _loc23_.radius = _loc25_ / _loc18_;
               _loc8_.removeChild(_loc24_);
            }
            _loc23_.offset.x = 1.2 * _loc21_.x / _loc25_;
            _loc23_.offset.y = 1.2 * _loc21_.y / _loc25_;
            _loc23_.isTrigger = _loc13_;
            _loc14_.push(_loc23_);
            _loc16_++;
            _loc8_.removeChild(_loc21_);
            _loc21_ = _loc8_.getChildByName("center" + String(_loc16_));
         }
         _loc11_.collisionShapes = _loc14_;
         _loc10_.addComponent(_loc11_,"Spatial");
         var _loc26_:DisplayObjectRenderer = new DisplayObjectRenderer();
         _loc26_.scene = PBE.scene;
         _loc26_.layerIndex = GameSettings.LAYER_OBJECT;
         if(_loc8_.totalFrames == 1)
         {
            _loc28_ = new Sprite();
            _loc28_.mouseChildren = false;
            _loc28_.mouseEnabled = false;
            while(_loc8_.numChildren > 0)
            {
               _loc29_ = _loc8_.getChildAt(0);
               _loc8_.removeChildAt(0);
               _loc28_.addChild(_loc29_);
            }
            _loc26_.displayObject = _loc28_;
         }
         else
         {
            _loc8_.mouseChildren = false;
            _loc8_.mouseEnabled = false;
            _loc26_.displayObject = _loc8_;
         }
         _loc26_.positionProperty = new PropertyReference("@Spatial.position");
         _loc26_.rotationProperty = new PropertyReference("@Spatial.rotation");
         _loc10_.addComponent(_loc26_,"Render");
         _loc10_.initialize(param3);
         if(param1.sensor)
         {
            _loc11_.canMove = false;
            _loc11_.canRotate = false;
         }
         else
         {
            _loc11_.body.SetMassFromShapes();
            if(param1.weight != null)
            {
               if(_loc12_.world.m_lock || _loc11_.body == null)
               {
                  PBE.processManager.schedule(0,ObstacleBuilder,this._setMass,_loc11_,param1.weight);
               }
               else
               {
                  this._setMass(_loc11_,param1.weight);
               }
            }
         }
         if(param1.angDump)
         {
            if(_loc12_.world.m_lock || _loc11_.body == null)
            {
               PBE.processManager.schedule(0,ObstacleBuilder,this._setAngDump,_loc11_,param1.angDump);
            }
            else
            {
               _loc11_.body.m_angularDamping = param1.angDump;
            }
         }
         else if(_loc12_.world.m_lock || _loc11_.body == null)
         {
            PBE.processManager.schedule(0,ObstacleBuilder,this._setAngDump,_loc11_,GameSettings.ANGULAR_DAMPING);
         }
         else
         {
            _loc11_.body.m_angularDamping = GameSettings.ANGULAR_DAMPING;
         }
         if(param1.linDump)
         {
            if(_loc12_.world.m_lock || _loc11_.body == null)
            {
               PBE.processManager.schedule(0,ObstacleBuilder,this._setAngDump,_loc11_,param1.linDump);
            }
            else
            {
               _loc11_.body.m_linearDamping = param1.linDump;
            }
         }
         else if(_loc12_.world.m_lock || _loc11_.body == null)
         {
            PBE.processManager.schedule(0,ObstacleBuilder,this._setMass,_loc11_,GameSettings.MIN_LINEAR_DAMPING);
         }
         else
         {
            _loc11_.body.m_linearDamping = GameSettings.MIN_LINEAR_DAMPING;
         }
         var _loc27_:ObstacleEngineComponent = new ObstacleEngineComponent();
         _loc10_.addComponent(_loc27_,"Engine");
         PBE.processManager.schedule(0,_loc27_,_loc27_.initStats);
         if(param1.stabilize)
         {
            _loc27_.stabilize = param1.stabilize;
         }
         if(param1.damage > 0)
         {
            _loc30_ = new DamaginComponent();
            _loc30_.damageMod = param1.damage;
            _loc10_.addComponent(_loc30_,"DD");
         }
         if(param1.shock)
         {
            _loc10_.addComponent(new ShockComponent(param1.shock),"Shock");
         }
         if(param1.hor_speed)
         {
            _loc10_.addComponent(new ObstMoveForwardComponent(param1.hor_speed * _loc5_),"hmove");
         }
         if(param1.sound)
         {
            _loc10_.addComponent(new SoundComponent(SoundManager.instance.add(new param1.sound(),SoundManager.SFX,0,int.MAX_VALUE)),"snd");
         }
         if(GameBuilder.isRadarOn)
         {
            if(param1.radar)
            {
               _loc31_ = int(param1.radar);
            }
            else
            {
               _loc31_ = RadarObject.OBSTACLE;
            }
            _loc10_.addComponent(new RegisterToRadarComponent(_loc31_),"reg");
         }
         if(param1.ally)
         {
            _loc10_.addComponent(new ObjectHPComponent(param1.hp,param1.expl),"hp");
         }
         if(param1.ufo)
         {
            _loc10_.addComponent(new UFOHPComponent(param1.hp,param1.gifts,param1.giftsEx,param1.giftsType,param1.expl,param1.run,param1.runDelay),"hp");
         }
         if(param1.compFunc)
         {
            _loc32_ = param1.compFunc as Array;
            if(_loc32_)
            {
               _loc16_ = 0;
               while(_loc16_ < _loc32_.length)
               {
                  _loc33_ = _loc32_[_loc16_];
                  _loc33_(_loc10_);
                  _loc16_++;
               }
            }
            else
            {
               BGE.log("WARNING: param.compFunc  in ObstacleBuilder is not array");
            }
         }
         if(this._addOnObjHit)
         {
            _loc10_.addComponent(new SendOnceOnHitComponent(GameStatistic.OBJ_HIT),"objhit");
         }
         if(!param1.ufo)
         {
         }
         return _loc10_;
      }
      
      protected function _setMass(param1:Box2DSpatialComponent, param2:Number) : void
      {
         if(!param1.owner)
         {
            return;
         }
         param1.body.SetMassFromShapes();
         param1.body.m_mass = param2;
         param1.body.m_invMass = 1 / param2;
      }
      
      protected function _setAngDump(param1:Box2DSpatialComponent, param2:Number) : void
      {
         if(!param1.owner)
         {
            return;
         }
         param1.body.m_angularDamping = param2;
      }
      
      protected function _setLinDump(param1:Box2DSpatialComponent, param2:Number) : void
      {
         if(!param1.owner)
         {
            return;
         }
         param1.body.m_linearDamping = param2;
      }
      
      public function get _next() : String
      {
         ++this.__next;
         return String(this.__next);
      }
   }
}

