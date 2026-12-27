package game.builders
{
   import Box2D.Collision.Shapes.b2MassData;
   import Box2D.Common.Math.b2Vec2;
   import assets.JointBmp;
   import com.bglabs.engine.sound.SoundManager;
   import com.bglabs.particle.StardusParticlesRenderer;
   import com.pblabs.box2D.Box2DManagerComponent;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.box2D.CollisionShape;
   import com.pblabs.box2D.PolygonCollisionShape;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.IEntity;
   import com.pblabs.engine.entity.PropertyReference;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import game.components.AirResistanceComponent;
   import game.components.BoosterComponent;
   import game.components.BoostersControllComponent;
   import game.components.CameraComponent;
   import game.components.ChangingEnginesComponent;
   import game.components.DamaginComponent;
   import game.components.DisplayContainerRenderer;
   import game.components.EngineComponent;
   import game.components.GroundDamagingComponent;
   import game.components.RocketControllerComponent;
   import game.components.TempEngineComponent;
   import game.components.forBonuses.BonusComponent;
   import game.components.forHelp.BoostersIngHelpComponent;
   import game.components.forHelp.ControlIngHelpComponent;
   import game.components.forRocket.ArrowsComponent;
   import game.components.forRocket.BtnPressToMoveComponent;
   import game.components.forRocket.BuffsComponent;
   import game.components.forRocket.GravArrowsComponent;
   import game.components.forRocket.HPComponent;
   import game.components.forRocket.ShadowComponent;
   import game.components.forRocket.WindArrowsComponent;
   import game.components.gameEnd.CheckForEndingComponent;
   import game.components.gameEnd.CheckForLandingComponent;
   import game.components.gameEnd.DelayBeforeResultComponent;
   import game.components.gameHelpers.HeightAnsStatisticComponent;
   import game.components.gameHelpers.SendUnlockComponent;
   import game.components.gui.SwitchHPBarComponent;
   import game.components.gui.UIComponent;
   import game.components.misc.INamed;
   import game.components.misc.NamedPolygoneCollisionShape;
   import game.events.GameEvent;
   import idv.cjcat.stardust.common.clocks.SteadyClock;
   import info.GameStatistic;
   import info.IngameHelpManager;
   import info.RocketInfo;
   import info.parts.PartStats;
   import info.parts.PartsManager;
   import lib.effects.RocketExplosionnMov;
   import lib.messages.OutOfFuelMov;
   import lib.sounds.BodyDetachSnd;
   import lib.sounds.BoostersDetachSnd;
   import lib.sounds.ExplosionSnd;
   import particles.SmokeEmitter;
   import settings.GameSettings;
   import upg_ach_game.BGE;
   
   public class RocketBuilder
   {
      
      private static var _landed:Boolean;
      
      public static var headImg:MovieClip;
      
      public static var bodyImg:MovieClip;
      
      public static var engineImg:MovieClip;
      
      public static var finsImg:MovieClip;
      
      public static var finMImg:MovieClip;
      
      public static var boostersImg:MovieClip;
      
      public static const HEAD:String = "head";
      
      public static const BODY:String = "body";
      
      public static const FIN_L:String = "finL";
      
      public static const FIN_R:String = "finR";
      
      public static const FIN_M:String = "finM";
      
      public static const ENGINE_L:String = "engineL";
      
      public static const ENGINE_R:String = "engineR";
      
      public static const BOOSTER_L:String = "boosterL";
      
      public static const BOOSTER_R:String = "boosterR";
      
      public static var partsHP:Dictionary = new Dictionary();
      
      public static var images:Dictionary = new Dictionary();
      
      public static var partsMaxHP:Dictionary = new Dictionary();
      
      public static var rocketShapesByName:Dictionary = new Dictionary();
      
      public static var separateShapesByName:Dictionary = new Dictionary();
      
      public static var partsShapes:Array = [];
      
      public static var desiredWeight:Number = 0;
      
      public static var started:Boolean = false;
      
      public static var headDestroyed:Boolean = false;
      
      public static var bodyDetached:Boolean = false;
      
      public static var boostersDetached:Boolean = false;
      
      public function RocketBuilder()
      {
         super();
      }
      
      public static function get rocket() : IEntity
      {
         var _loc1_:IEntity = PBE.nameManager.lookup("Rocket") as IEntity;
         if(!_loc1_)
         {
            _loc1_ = PBE.allocateEntity();
            _loc1_.initialize("Rocket");
         }
         return _loc1_;
      }
      
      public static function createRocket() : void
      {
         bodyDetached = false;
         headDestroyed = false;
         started = false;
         _landed = false;
         var _loc1_:IEntity = rocket;
         var _loc2_:DisplayContainerRenderer = createRocketRender();
         var _loc3_:Box2DSpatialComponent = new Box2DSpatialComponent();
         _loc3_.spatialManager = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         _loc1_.addComponent(_loc3_,"Spatial");
         _loc3_.collidesContinuously = true;
         _loc3_.canSleep = false;
         var _loc4_:Rectangle = _loc2_.container.getRect(_loc2_.container);
         _loc3_.size = new Point(_loc4_.width,_loc4_.height);
         _loc3_.position = new Point(2,168 - _loc4_.height * 0.6);
         images = new Dictionary();
         partsShapes.length = 0;
         __createShape(headImg,_loc2_.container,HEAD,_loc4_.width,_loc4_.height);
         __createShape(bodyImg,_loc2_.container,BODY,_loc4_.width,_loc4_.height);
         __createShape(finsImg.left,_loc2_.container,FIN_L,_loc4_.width,_loc4_.height);
         __createShape(finsImg.right,_loc2_.container,FIN_R,_loc4_.width,_loc4_.height);
         __createShape(engineImg.left,_loc2_.container,ENGINE_L,_loc4_.width,_loc4_.height);
         __createShape(engineImg.right,_loc2_.container,ENGINE_R,_loc4_.width,_loc4_.height);
         if(RocketInfo.info.parts.boosters)
         {
            boostersDetached = false;
            __createShape(boostersImg.left,_loc2_.container,BOOSTER_L,_loc4_.width,_loc4_.height);
            __createShape(boostersImg.right,_loc2_.container,BOOSTER_R,_loc4_.width,_loc4_.height);
         }
         else
         {
            boostersDetached = true;
         }
         _loc3_.collisionShapes = partsShapes;
         desiredWeight = RocketInfo.info.parts.getStatValue(PartStats.WEIGHT) / 1000;
         _loc3_.body.m_mass = desiredWeight;
         _loc3_.body.m_invMass = 1 / desiredWeight;
         var _loc5_:CameraComponent = new CameraComponent();
         rocket.addComponent(_loc5_,"Camera");
         rocket.eventDispatcher.addEventListener(GameEvent.DESTOYED,onRocketDestroyed);
         _loc3_.body.m_angularDamping = GameSettings.ANGULAR_DAMPING;
         BonusComponent.oth_power = 10;
         BonusComponent.oth_radius = 80;
         BonusComponent.f_radius = BonusComponent.oth_radius + RocketInfo.info.parts.getStatValue(PartStats.GATHER_F,0);
         BonusComponent.f_power = BonusComponent.oth_power + RocketInfo.info.parts.getStatValue(PartStats.GATHER_F_POWER,0);
         BonusComponent.radius = BonusComponent.oth_radius + RocketInfo.info.parts.getStatValue(PartStats.GATHER,0);
         BonusComponent.power = BonusComponent.oth_power + RocketInfo.info.parts.getStatValue(PartStats.GATHER_POWER,0);
         BonusComponent.moneyForGift = RocketInfo.info.parts.getStatValue(PartStats.MONEY_FOR_GIFT,0);
         var _loc6_:UIComponent = PBE.lookupComponentByName("game","ui") as UIComponent;
         if(_loc6_)
         {
            _loc6_.updateRocketHealth();
         }
         addWindArrows();
         addShadow();
         if(!RocketInfo.info.ingHelp.data[IngameHelpManager.CONTROL])
         {
            rocket.addComponent(new ControlIngHelpComponent(),"help");
         }
      }
      
      private static function addShadow() : void
      {
         var _loc2_:ShadowComponent = null;
         var _loc1_:IEntity = PBE.lookupEntity("Rocket");
         if(_loc1_)
         {
            _loc2_ = new ShadowComponent();
            _loc2_.positionProperty = new PropertyReference("@Spatial.position");
            _loc2_.scene = PBE.scene;
            _loc2_.layerIndex = GameSettings.LAYER_LAUNCHER;
            _loc1_.addComponent(_loc2_,"shadow");
         }
      }
      
      public static function createHeadEngine() : EngineComponent
      {
         return null;
      }
      
      public static function startRocket() : void
      {
         var _loc8_:SendUnlockComponent = null;
         var _loc9_:BoosterComponent = null;
         var _loc10_:BoostersControllComponent = null;
         BGE.playerInfo.statictic.sendVar(GameStatistic.DAY,1);
         var _loc1_:RocketControllerComponent = new RocketControllerComponent();
         rocket.addComponent(_loc1_,"Controller");
         var _loc2_:EngineComponent = new EngineComponent();
         rocket.addComponent(_loc2_,"Engine");
         rocket.eventDispatcher.addEventListener(GameEvent.FUEL_OVER,onEndOfMainFuel,false,0,true);
         var _loc3_:UIComponent = PBE.lookupComponentByName("game","ui") as UIComponent;
         if(RocketInfo.info.parts.boosters)
         {
            _loc9_ = new BoosterComponent();
            rocket.addComponent(_loc9_,"Boosters");
            rocket.eventDispatcher.addEventListener(GameEvent.BOOSETRS_OVER,onEndOfBoostersFuel,false,0,true);
            _loc10_ = new BoostersControllComponent();
            rocket.addComponent(_loc10_,"BoostController");
            _loc3_.showBoosterPanel();
            if(!RocketInfo.info.ingHelp.data[IngameHelpManager.BOOSTERS])
            {
               rocket.addComponent(new BoostersIngHelpComponent(),"helpB");
            }
         }
         rocket.addComponent(new BuffsComponent(),"buffs");
         ArrowsComponent.show();
         _loc3_.showFuelPanel();
         rocket.addComponent(new AirResistanceComponent(RocketInfo.info.parts.getStatValue(PartStats.AIR_RESIST,GameSettings.MIN_AIR_RESIST)),"Resist");
         var _loc4_:HPComponent = new HPComponent();
         rocket.addComponent(_loc4_,"HP");
         _loc4_.init(RocketInfo.info.parts.getStat(PartStats.HP),RocketInfo.info.parts.getStat(PartStats.ARMOR),RocketInfo.info.parts.getStat(PartStats.AUTO_REP));
         if(RocketInfo.info.parts.getStat(PartStats.BTN_BOOST,0) > 0)
         {
            rocket.addComponent(new BtnPressToMoveComponent(),"btnBoost");
         }
         partsMaxHP = new Dictionary();
         partsMaxHP[HEAD] = 0.6 * _loc4_.getMaxHP();
         partsMaxHP[BODY] = 0.5 * _loc4_.getMaxHP();
         partsMaxHP[FIN_L] = 0.2 * _loc4_.getMaxHP();
         partsMaxHP[FIN_R] = 0.2 * _loc4_.getMaxHP();
         partsMaxHP[ENGINE_L] = 0.2 * _loc4_.getMaxHP();
         partsMaxHP[ENGINE_R] = 0.2 * _loc4_.getMaxHP();
         partsMaxHP[BOOSTER_L] = 0.3 * _loc4_.getMaxHP();
         partsMaxHP[BOOSTER_R] = 0.3 * _loc4_.getMaxHP();
         partsHP = new Dictionary();
         partsHP[HEAD] = partsMaxHP[HEAD];
         partsHP[BODY] = partsMaxHP[BODY];
         partsHP[FIN_L] = partsMaxHP[FIN_L];
         partsHP[FIN_R] = partsMaxHP[FIN_R];
         partsHP[ENGINE_L] = partsMaxHP[ENGINE_L];
         partsHP[ENGINE_R] = partsMaxHP[ENGINE_R];
         partsHP[BOOSTER_L] = partsMaxHP[BOOSTER_L];
         partsHP[BOOSTER_R] = partsMaxHP[BOOSTER_R];
         var _loc5_:IEntity = PBE.lookupEntity("game");
         var _loc6_:IEntity = PBE.lookupEntity("Lancher");
         _loc6_.addComponent(new GroundDamagingComponent(),"dam");
         var _loc7_:HeightAnsStatisticComponent = new HeightAnsStatisticComponent();
         _loc5_.addComponent(_loc7_,"statistic");
         _loc8_ = new SendUnlockComponent("unl_upBFBon","st_B_FuelG",5);
         if(_loc8_.isValid)
         {
            _loc5_.addComponent(_loc8_,"unl_upBFBon");
         }
         _loc8_ = new SendUnlockComponent("unl_upFBon","st_F_FuelG",5);
         if(_loc8_.isValid)
         {
            _loc5_.addComponent(_loc8_,"unl_upBFBon");
         }
         _loc8_ = new SendUnlockComponent("unl_upMoney2","st_sw2",1);
         if(_loc8_.isValid)
         {
            _loc5_.addComponent(_loc8_,"unl_upMoney2");
         }
         _loc8_ = new SendUnlockComponent("unl_upMoney3","st_sw3",1);
         if(_loc8_.isValid)
         {
            _loc5_.addComponent(_loc8_,"unl_upMoney3");
         }
         _loc8_ = new SendUnlockComponent("unl_upMoney4","st_sw4",1);
         if(_loc8_.isValid)
         {
            _loc5_.addComponent(_loc8_,"unl_upMoney4");
         }
         _loc8_ = new SendUnlockComponent("unl_upMoney5","st_sw5",1);
         if(_loc8_.isValid)
         {
            _loc5_.addComponent(_loc8_,"unl_upMoney5");
         }
         _loc8_ = new SendUnlockComponent("unl_upTraffic","st_destrAl",3);
         if(_loc8_.isValid)
         {
            _loc5_.addComponent(_loc8_,"unl_upTraffic");
         }
         _loc8_ = new SendUnlockComponent("unl_upWind","st_flHeight",40000);
         if(_loc8_.isValid)
         {
            _loc5_.addComponent(_loc8_,"unl_upWind");
         }
         _loc8_ = new SendUnlockComponent("unl_upGather","st_flMonG",25);
         if(_loc8_.isValid)
         {
            _loc5_.addComponent(_loc8_,"unl_upGather");
         }
         _loc8_ = new SendUnlockComponent("unl_upAcc","st_SpGate",25);
         if(_loc8_.isValid)
         {
            _loc5_.addComponent(_loc8_,"unl_upAcc");
         }
         started = true;
      }
      
      protected static function _adjustShapes(param1:Array, param2:Point, param3:Point, param4:Number = 0) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:CollisionShape = null;
         var _loc14_:Point = null;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         _loc15_ = int(param1.length);
         _loc13_ = CollisionShape(param1[0]);
         _loc5_ = _loc13_.minX;
         _loc6_ = _loc13_.maxX;
         _loc7_ = _loc13_.minY;
         _loc8_ = _loc13_.maxY;
         _loc16_ = 1;
         while(_loc16_ < _loc15_)
         {
            _loc13_ = CollisionShape(param1[_loc16_]);
            _loc9_ = _loc13_.minX;
            _loc10_ = _loc13_.maxX;
            _loc11_ = _loc13_.minY;
            _loc12_ = _loc13_.maxY;
            if(_loc9_ < _loc5_)
            {
               _loc5_ = _loc9_;
            }
            if(_loc10_ > _loc6_)
            {
               _loc6_ = _loc10_;
            }
            if(_loc11_ < _loc7_)
            {
               _loc7_ = _loc11_;
            }
            if(_loc12_ > _loc8_)
            {
               _loc8_ = _loc12_;
            }
            _loc16_++;
         }
         _loc14_ = new Point(-(_loc6_ - _loc5_) * 0.5 - _loc5_,-(_loc8_ - _loc7_) * 0.5 - _loc7_ + param4);
         _loc16_ = 0;
         while(_loc16_ < _loc15_)
         {
            CollisionShape(param1[_loc16_]).shift(_loc14_);
            _loc16_++;
         }
         _loc16_ = 0;
         while(_loc16_ < _loc15_)
         {
            CollisionShape(param1[_loc16_]).resize(param2,param3);
            _loc16_++;
         }
      }
      
      public static function createRocketImage() : MovieClip
      {
         var _loc2_:MovieClip = null;
         var _loc4_:MovieClip = null;
         var _loc1_:MovieClip = new MovieClip();
         _loc1_.mouseEnabled = false;
         _loc1_.mouseChildren = false;
         var _loc3_:Bitmap = new Bitmap(new JointBmp());
         _loc3_.x = -15;
         _loc3_.y = -2;
         _loc1_.addChild(_loc3_);
         _loc2_ = _createBoosters();
         if(_loc2_)
         {
            _loc1_.addChild(_loc2_);
         }
         _loc1_.addChild(_createHead());
         _loc1_.addChild(_createFins());
         _loc1_.addChild(_createBody());
         _loc1_.addChild(_createFinM());
         _loc1_.addChild(_createEngines());
         var _loc5_:int = 0;
         while(_loc5_ < _loc1_.numChildren)
         {
            _loc4_ = _loc1_.getChildAt(_loc5_) as MovieClip;
            if(_loc4_)
            {
               _removePoints(_loc4_);
               if(_loc4_.left)
               {
                  _removePoints(MovieClip(_loc4_.left));
               }
               if(_loc4_.right)
               {
                  _removePoints(MovieClip(_loc4_.right));
               }
            }
            _loc5_++;
         }
         return _loc1_;
      }
      
      private static function createRocketRender() : DisplayContainerRenderer
      {
         var _loc3_:MovieClip = null;
         var _loc1_:IEntity = rocket;
         var _loc2_:DisplayContainerRenderer = _loc1_.lookupComponentByName("Render") as DisplayContainerRenderer;
         if(_loc2_)
         {
            _loc1_.removeComponent(_loc2_);
         }
         _loc2_ = new DisplayContainerRenderer();
         _loc2_.positionProperty = new PropertyReference("@Spatial.position");
         _loc2_.rotationProperty = new PropertyReference("@Spatial.rotation");
         _loc2_.scene = PBE.scene;
         _loc2_.layerIndex = GameSettings.LAYER_ROCKET;
         _loc1_.addComponent(_loc2_,"Render");
         _loc2_.snapToNearestPixels = true;
         _loc2_.layerIndex = GameSettings.LAYER_ROCKET;
         var _loc4_:Bitmap = new Bitmap(new JointBmp());
         _loc4_.x = -15;
         _loc4_.y = -2;
         _loc2_.container.addChild(_loc4_);
         _loc3_ = _createBoosters();
         if(_loc3_)
         {
            _loc3_.stop();
            _loc2_.container.addChild(_loc3_);
            boostersImg = _loc3_;
            boostersImg.left.fire.gotoAndStop("off");
            boostersImg.right.fire.gotoAndStop("off");
         }
         _loc3_ = _createHead();
         _loc3_.stop();
         _loc2_.container.addChild(_loc3_);
         headImg = _loc3_;
         _loc3_ = _createFins();
         _loc3_.stop();
         _loc2_.container.addChild(_loc3_);
         finsImg = _loc3_;
         _loc3_ = _createBody();
         _loc3_.stop();
         _loc2_.container.addChild(_loc3_);
         bodyImg = _loc3_;
         _loc3_ = _createFinM();
         _loc3_.stop();
         _loc2_.container.addChild(_loc3_);
         finMImg = _loc3_;
         _loc3_ = _createEngines();
         _loc3_.stop();
         _loc2_.container.addChild(_loc3_);
         engineImg = _loc3_;
         __centerImage(_loc2_.container,-0.1,1);
         return _loc2_;
      }
      
      public static function createFireParticle(param1:IEntity, param2:Vector.<StardusParticlesRenderer>, param3:String, param4:Point) : void
      {
         var _loc5_:StardusParticlesRenderer = new StardusParticlesRenderer();
         _loc5_.scene = PBE.scene;
         _loc5_.layerIndex = GameSettings.LAYER_PARTICLES;
         _loc5_.emitterPositionProperty = new PropertyReference("@Spatial.position");
         _loc5_.emitterRotationProperty = new PropertyReference("@Spatial.rotation");
         _loc5_.emitterOffset = param4;
         _loc5_.addEmitter(new SmokeEmitter(new SteadyClock(1),4));
         _loc5_.addEmitter(new SmokeEmitter(new SteadyClock(1),8));
         param1.addComponent(_loc5_,param3);
         param2.push(_loc5_);
      }
      
      protected static function __centerImage(param1:DisplayObjectContainer, param2:Number = 0, param3:Number = 1) : void
      {
         var _loc4_:Rectangle = param1.getRect(param1);
         var _loc5_:Number = -_loc4_.height * (0.5 * param3 + param2) - _loc4_.y;
         var _loc6_:int = 0;
         while(_loc6_ < param1.numChildren)
         {
            param1.getChildAt(_loc6_).y = param1.getChildAt(_loc6_).y + _loc5_;
            _loc6_++;
         }
      }
      
      private static function __createShape(param1:DisplayObjectContainer, param2:DisplayObjectContainer, param3:String, param4:Number, param5:Number) : void
      {
         var _loc13_:Point = null;
         images[param3] = param1;
         var _loc6_:NamedPolygoneCollisionShape = new NamedPolygoneCollisionShape(param3);
         _loc6_.density = 1;
         _loc6_.friction = 10;
         _loc6_.restitution = 0;
         var _loc7_:NamedPolygoneCollisionShape = new NamedPolygoneCollisionShape(param3);
         var _loc8_:Rectangle = param1.getRect(param1);
         var _loc9_:int = 0;
         var _loc10_:DisplayObject = param1.getChildByName("point" + _loc9_.toString());
         var _loc11_:Array = [];
         var _loc12_:Array = [];
         while(_loc10_)
         {
            _loc12_[_loc12_.length] = new b2Vec2(_loc10_.x / (_loc8_.width * 0.5),_loc10_.y / (_loc8_.height * 0.5));
            _loc13_ = param2.globalToLocal(param1.localToGlobal(new Point(_loc10_.x,_loc10_.y)));
            _loc11_[_loc11_.length] = new b2Vec2(int(1000 * _loc13_.x / (param4 * 0.5)) * 0.001,int(1000 * _loc13_.y / (param5 * 0.5)) * 0.001);
            param1.removeChild(_loc10_);
            _loc9_++;
            _loc10_ = param1.getChildByName("point" + _loc9_.toString());
         }
         _loc6_.vertices = _loc11_;
         if(_loc11_.length == 0)
         {
            BGE.log("no points " + param3);
         }
         _loc7_.vertices = _loc12_;
         rocketShapesByName[param3] = _loc6_;
         separateShapesByName[param3] = _loc7_;
         partsShapes[partsShapes.length] = _loc6_;
      }
      
      protected static function __deleteShape(param1:String) : void
      {
         var _loc2_:CollisionShape = rocketShapesByName[param1];
         var _loc3_:* = int(partsShapes.length - 1);
         while(_loc3_ >= 0)
         {
            if(partsShapes[_loc3_] == _loc2_)
            {
               partsShapes.splice(_loc3_,1);
               break;
            }
            _loc3_--;
         }
      }
      
      private static function __updateShapesIdByName() : void
      {
      }
      
      protected static function _removePoints(param1:MovieClip) : void
      {
         var _loc2_:int = 0;
         var _loc3_:DisplayObject = param1.getChildByName("point" + String(_loc2_));
         while(_loc3_)
         {
            param1.removeChild(_loc3_);
            _loc2_++;
            _loc3_ = param1.getChildByName("point" + String(_loc2_));
         }
      }
      
      protected static function _createHead() : MovieClip
      {
         var _loc1_:Class = null;
         var _loc2_:String = null;
         var _loc3_:MovieClip = null;
         _loc2_ = "assets.Head_" + RocketInfo.info.parts.head.imageSub;
         _loc1_ = Class(getDefinitionByName(_loc2_));
         _loc3_ = MovieClip(new _loc1_());
         _loc3_.stop();
         return _loc3_;
      }
      
      protected static function _createBody() : MovieClip
      {
         var _loc1_:Class = null;
         var _loc2_:String = null;
         var _loc3_:MovieClip = null;
         _loc2_ = "assets.Body_" + RocketInfo.info.parts.body.imageSub;
         _loc1_ = Class(getDefinitionByName(_loc2_));
         _loc3_ = MovieClip(new _loc1_());
         _loc3_.stop();
         return _loc3_;
      }
      
      protected static function _createFinM() : MovieClip
      {
         var _loc1_:Class = null;
         var _loc2_:String = null;
         var _loc3_:MovieClip = null;
         _loc2_ = "assets.BodyFinsM_" + RocketInfo.info.parts.fins.imageSub + "_" + RocketInfo.info.parts.body.getStat(PartStats.IMG_TYPE);
         _loc1_ = Class(getDefinitionByName(_loc2_));
         _loc3_ = MovieClip(new _loc1_());
         _loc3_.stop();
         return _loc3_;
      }
      
      protected static function _createFins() : MovieClip
      {
         var _loc1_:Class = null;
         var _loc2_:String = null;
         var _loc3_:MovieClip = null;
         _loc2_ = "assets.BodyFins_" + RocketInfo.info.parts.fins.imageSub + "_" + RocketInfo.info.parts.body.getStat(PartStats.IMG_TYPE);
         _loc1_ = Class(getDefinitionByName(_loc2_));
         _loc3_ = MovieClip(new _loc1_());
         if(_loc3_.left)
         {
            _loc3_.left.stop();
         }
         if(_loc3_.right)
         {
            _loc3_.right.stop();
         }
         return _loc3_;
      }
      
      protected static function _createEngines() : MovieClip
      {
         var _loc1_:Class = null;
         var _loc2_:String = null;
         var _loc3_:MovieClip = null;
         _loc2_ = "assets.Engines_" + RocketInfo.info.parts.engines.imageSub + "_" + RocketInfo.info.parts.body.getStat(PartStats.IMG_TYPE);
         _loc1_ = Class(getDefinitionByName(_loc2_));
         _loc3_ = MovieClip(new _loc1_());
         if(_loc3_.left)
         {
            _loc3_.left.stop();
         }
         if(_loc3_.right)
         {
            _loc3_.right.stop();
         }
         return _loc3_;
      }
      
      protected static function _createBoosters() : MovieClip
      {
         var _loc1_:Class = null;
         var _loc2_:String = null;
         var _loc3_:MovieClip = null;
         if(RocketInfo.info.parts.boosters)
         {
            _loc2_ = "assets.Boosters_" + RocketInfo.info.parts.boosters.imageSub + "_" + RocketInfo.info.parts.head.getStat(PartStats.IMG_TYPE);
            _loc1_ = Class(getDefinitionByName(_loc2_));
            _loc3_ = MovieClip(new _loc1_());
            if(_loc3_.left)
            {
               _loc3_.left.stop();
            }
            if(_loc3_.right)
            {
               _loc3_.right.stop();
            }
            return _loc3_;
         }
         return null;
      }
      
      protected static function __recalculateWeight(param1:Box2DSpatialComponent) : void
      {
         var _loc2_:b2MassData = new b2MassData();
         _loc2_.mass = desiredWeight;
         _loc2_.center = new b2Vec2();
         _loc2_.I = param1.body.GetInertia();
         param1.body.SetMass(_loc2_);
      }
      
      public static function onLanding() : void
      {
         if(_landed)
         {
            return;
         }
         _landed = true;
         var _loc1_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         var _loc2_:IEntity = PBE.lookupEntity("game");
         removeControllComponents();
         clearRocket();
         if(Boolean(_loc2_.lookupComponentByName("res_delay")) || Boolean(_loc2_.lookupComponentByName("result")))
         {
            return;
         }
         var _loc3_:HeightAnsStatisticComponent = PBE.lookupComponentByName("game","statistic") as HeightAnsStatisticComponent;
         if(Boolean(_loc3_) && Boolean(_loc3_.owner))
         {
            _loc3_.owner.removeComponent(_loc3_);
         }
         _loc2_.addComponent(new DelayBeforeResultComponent(20),"res_delay");
         started = false;
      }
      
      private static function onHeadDestroyed(param1:Event = null) : void
      {
         if(headDestroyed)
         {
            return;
         }
         ArrowsComponent.hide();
         WindArrowsComponent.hide();
         GravArrowsComponent.hide();
         SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX);
         var _loc2_:IEntity = PBE.lookupEntity("Rocket");
         _loc2_.eventDispatcher.removeEventListener(GameEvent.DESTOYED,onHeadDestroyed);
         _loc2_.eventDispatcher.removeEventListener(GameEvent.BOOSETRS_OVER,onEndOfBoostersFuel);
         var _loc3_:BuffsComponent = _loc2_.lookupComponentByName("buffs") as BuffsComponent;
         _loc3_.resetBuffs();
         var _loc4_:Box2DSpatialComponent = _loc2_.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         EffectsBuilder.createEffect(new RocketExplosionnMov(),_loc4_.position);
         var _loc5_:ChangingEnginesComponent = _loc2_.lookupComponentByName("changing") as ChangingEnginesComponent;
         if(_loc5_)
         {
            _loc2_.removeComponent(_loc5_);
         }
         var _loc6_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         if(_loc6_.world.m_lock)
         {
            createDebris(10);
            PBE.processManager.schedule(0,RocketBuilder,runOnHeadDestroyed);
         }
         else
         {
            detachBoosters(true);
            removeControllComponents();
            hideRocket();
            clearRocket();
            createDebris(10);
         }
         var _loc7_:HPComponent = _loc2_.lookupComponentByName("HP") as HPComponent;
         if(_loc7_)
         {
            _loc2_.removeComponent(_loc7_);
         }
         var _loc8_:HeightAnsStatisticComponent = PBE.lookupComponentByName("game","statistic") as HeightAnsStatisticComponent;
         if((Boolean(_loc8_)) && Boolean(_loc8_.owner))
         {
            _loc8_.owner.removeComponent(_loc8_);
         }
         var _loc9_:CameraComponent = PBE.lookupComponentByName("Rocket","Camera") as CameraComponent;
         if(_loc9_)
         {
            _loc9_.moveFromBody = false;
            _loc9_.moveToHead = false;
         }
         var _loc10_:BtnPressToMoveComponent = _loc2_.lookupComponentByName("btnBoost") as BtnPressToMoveComponent;
         if(_loc10_)
         {
            _loc2_.removeComponent(_loc10_);
         }
         var _loc11_:IEntity = PBE.lookupEntity("game");
         if(Boolean(_loc11_.lookupComponentByName("res_delay")) || Boolean(_loc11_.lookupComponentByName("result")))
         {
            return;
         }
         _loc11_.addComponent(new DelayBeforeResultComponent(45),"res_delay");
         headDestroyed = true;
         var _loc12_:ControlIngHelpComponent = rocket.lookupComponentByName("helpImg") as ControlIngHelpComponent;
         if(_loc12_)
         {
            rocket.removeComponent(_loc12_);
         }
         var _loc13_:BoostersIngHelpComponent = rocket.lookupComponentByName("helpBImg") as BoostersIngHelpComponent;
         if(_loc13_)
         {
            rocket.removeComponent(_loc13_);
         }
      }
      
      public static function fullRocketDestroy() : void
      {
         var _loc1_:Boolean = false;
         if(!bodyDetached)
         {
            onRocketDestroyed();
            _loc1_ = true;
         }
         if(!headDestroyed)
         {
            if(_loc1_)
            {
               PBE.processManager.schedule(5,RocketBuilder,onHeadDestroyed);
            }
            else
            {
               onHeadDestroyed();
            }
         }
      }
      
      private static function onRocketDestroyed(param1:Event = null) : void
      {
         if(bodyDetached)
         {
            return;
         }
         SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX);
         var _loc2_:IEntity = PBE.lookupEntity("Rocket");
         _loc2_.eventDispatcher.removeEventListener(GameEvent.DESTOYED,onRocketDestroyed);
         _loc2_.eventDispatcher.removeEventListener(GameEvent.FUEL_OVER,onEndOfMainFuel);
         _loc2_.eventDispatcher.removeEventListener(GameEvent.CAMERA_READY,detachBody);
         _loc2_.eventDispatcher.removeEventListener(GameEvent.BOOSETRS_OVER,onEndOfBoostersFuel);
         var _loc3_:CameraComponent = _loc2_.lookupComponentByName("Camera") as CameraComponent;
         _loc3_.moveToHead = false;
         var _loc4_:BuffsComponent = _loc2_.lookupComponentByName("buffs") as BuffsComponent;
         _loc4_.resetBuffs();
         var _loc5_:EngineComponent = _loc2_.lookupComponentByName("Engine") as EngineComponent;
         if(_loc5_)
         {
            _loc5_.turtOFF();
            _loc2_.removeComponent(_loc5_);
         }
         var _loc6_:UIComponent = PBE.lookupComponentByName("game","ui") as UIComponent;
         _loc6_.hideFuelPanel();
         var _loc7_:IEntity = PBE.lookupEntity("game");
         if(!_loc7_.lookupComponentByName("switchHP"))
         {
            _loc6_.lockHP = true;
            _loc7_.addComponent(new SwitchHPBarComponent(),"switchHP");
         }
         var _loc8_:HPComponent = _loc2_.lookupComponentByName("HP") as HPComponent;
         var _loc9_:int = RocketInfo.info.parts.head.getStat(PartStats.HP) * 0.5;
         _loc8_.init(_loc9_,RocketInfo.info.parts.getStat(PartStats.ARMOR));
         _loc8_.init(_loc9_,RocketInfo.info.parts.getStat(PartStats.ARMOR));
         _loc8_.applyTrueDamage(_loc8_.maxHP * 0.5);
         _loc2_.eventDispatcher.addEventListener(GameEvent.DESTOYED,onHeadDestroyed);
         var _loc10_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         if(_loc10_.world.m_lock)
         {
            PBE.processManager.schedule(0,RocketBuilder,runDisassembleRocket);
         }
         else
         {
            disassembleRocket();
         }
         var _loc11_:ChangingEnginesComponent = _loc2_.lookupComponentByName("changing") as ChangingEnginesComponent;
         if(!_loc11_)
         {
            _loc2_.addComponent(new ChangingEnginesComponent(),"changing");
         }
         var _loc12_:Box2DSpatialComponent = _loc2_.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         EffectsBuilder.createEffect(new RocketExplosionnMov(),_loc12_.position);
      }
      
      public static function onEndOfHeadEngineFuel(param1:GameEvent = null) : void
      {
         var _loc2_:UIComponent = PBE.lookupComponentByName("game","ui") as UIComponent;
         if(_loc2_)
         {
            _loc2_.addMessage(new OutOfFuelMov());
         }
         var _loc3_:IEntity = PBE.lookupEntity("Rocket");
         _loc3_.eventDispatcher.removeEventListener(GameEvent.FUEL_OVER,onEndOfHeadEngineFuel);
      }
      
      private static function onEndOfBoostersFuel(param1:GameEvent = null) : void
      {
         var _loc2_:IEntity = PBE.lookup("Rocket") as IEntity;
         _loc2_.eventDispatcher.removeEventListener(GameEvent.BOOSETRS_OVER,onEndOfBoostersFuel);
         var _loc3_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         if(_loc3_.world.m_lock)
         {
            PBE.processManager.schedule(0,RocketBuilder,runDetachBoosters);
         }
         else
         {
            detachBoosters();
         }
      }
      
      public static function onEndOfMainFuel(param1:GameEvent = null) : void
      {
         var _loc8_:CameraComponent = null;
         var _loc9_:EngineComponent = null;
         var _loc2_:UIComponent = PBE.lookupComponentByName("game","ui") as UIComponent;
         if(_loc2_)
         {
            _loc2_.addMessage(new OutOfFuelMov());
            _loc2_.hideFuelPanel();
         }
         var _loc3_:IEntity = PBE.lookupEntity("game");
         if(!_loc3_.lookupComponentByName("switchHP"))
         {
            _loc2_.lockHP = true;
            _loc3_.addComponent(new SwitchHPBarComponent(),"switchHP");
         }
         var _loc4_:HPComponent = PBE.lookupComponentByName("Rocket","HP") as HPComponent;
         var _loc5_:Number = _loc4_.hp / _loc4_.maxHP;
         var _loc6_:int = RocketInfo.info.parts.head.getStat(PartStats.HP) * 0.5;
         _loc4_.init(_loc6_,RocketInfo.info.parts.getStat(PartStats.ARMOR));
         _loc4_.applyTrueDamage(_loc4_.maxHP * 0.5 * (1 - _loc5_));
         var _loc7_:IEntity = PBE.lookupEntity("Rocket");
         if(_loc7_)
         {
            _loc7_.eventDispatcher.removeEventListener(GameEvent.DESTOYED,onRocketDestroyed);
            _loc7_.eventDispatcher.addEventListener(GameEvent.DESTOYED,onHeadDestroyed);
            _loc9_ = _loc7_.lookupComponentByName("Engine") as EngineComponent;
            _loc7_.removeComponent(_loc9_);
            _loc8_ = _loc7_.lookupComponentByName("Camera") as CameraComponent;
            if(_loc8_)
            {
               _loc8_.moveToHead = true;
               _loc7_.eventDispatcher.removeEventListener(GameEvent.FUEL_OVER,onEndOfMainFuel);
               _loc7_.eventDispatcher.addEventListener(GameEvent.CAMERA_READY,detachBody,false,0,true);
            }
         }
      }
      
      public static function removeControllComponents() : void
      {
         var _loc1_:IEntity = PBE.lookupEntity("Rocket");
         var _loc2_:ChangingEnginesComponent = _loc1_.lookupComponentByName("changing") as ChangingEnginesComponent;
         if(_loc2_)
         {
            _loc1_.removeComponent(_loc2_);
         }
         var _loc3_:RocketControllerComponent = _loc1_.lookupComponentByName("Controller") as RocketControllerComponent;
         if(_loc3_)
         {
            _loc1_.removeComponent(_loc3_);
         }
         var _loc4_:BoostersControllComponent = _loc1_.lookupComponentByName("BoostController") as BoostersControllComponent;
         if(_loc4_)
         {
            _loc4_.owner.removeComponent(_loc4_);
         }
         var _loc5_:BoosterComponent = _loc1_.lookupComponentByName("Boosters") as BoosterComponent;
         if(_loc5_)
         {
            _loc5_.owner.removeComponent(_loc5_);
         }
         var _loc6_:EngineComponent = _loc1_.lookupComponentByName("Engine") as EngineComponent;
         if(_loc6_)
         {
            _loc6_.turtOFF();
            _loc1_.removeComponent(_loc6_);
         }
         var _loc7_:CheckForEndingComponent = PBE.lookupComponentByName("game","ending") as CheckForEndingComponent;
         var _loc8_:IEntity = PBE.lookupEntity("game");
         if(_loc7_)
         {
            _loc8_.removeComponent(_loc7_);
         }
         var _loc9_:CheckForLandingComponent = PBE.lookupComponentByName("game","landing") as CheckForLandingComponent;
         if(_loc9_)
         {
            _loc8_.removeComponent(_loc9_);
         }
      }
      
      public static function disassembleRocket() : void
      {
         var _loc9_:Point = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:DisplayObject = null;
         var _loc20_:* = 0;
         if(bodyDetached)
         {
            return;
         }
         var _loc1_:IEntity = PBE.lookupEntity("Rocket");
         var _loc2_:Box2DSpatialComponent = _loc1_.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         var _loc3_:DisplayContainerRenderer = _loc1_.lookupComponentByName("Render") as DisplayContainerRenderer;
         var _loc4_:Point = _loc2_.position;
         var _loc5_:Number = _loc2_.rotation;
         var _loc6_:Point = _loc2_.linearVelocity;
         var _loc7_:Number = _loc2_.angularVelocity;
         var _loc8_:Point = _loc2_.size;
         _loc9_ = finsImg.parent.globalToLocal(finsImg.localToGlobal(new Point(finsImg.left.x,finsImg.left.y)));
         _loc10_ = _loc2_.rotation + finsImg.rotation + finsImg.left.rotation;
         _loc11_ = PartsManager.instance.fins.getStat(PartStats.WEIGHT) * 0.5 * PartsManager.instance.getStat(PartStats.WEIGHT_MOD,1);
         finsImg.left.gotoAndStop(finsImg.left.totalFrames);
         var _loc13_:IEntity = detachPart(_loc2_,FIN_L,finsImg.left,_loc9_,_loc10_,_loc11_,FIN_L);
         _loc9_ = engineImg.parent.globalToLocal(engineImg.localToGlobal(new Point(engineImg.right.x,engineImg.right.y)));
         _loc10_ = _loc2_.rotation + engineImg.rotation + engineImg.right.rotation;
         finsImg.right.gotoAndStop(finsImg.right.totalFrames);
         var _loc14_:IEntity = detachPart(_loc2_,FIN_R,finsImg.right,_loc9_,_loc10_,_loc11_,FIN_R);
         _loc3_.container.removeChild(finsImg);
         _loc12_ = finMImg.getChildAt(0);
         _loc9_ = finMImg.parent.globalToLocal(finMImg.localToGlobal(new Point(_loc12_.x,_loc12_.y)));
         var _loc15_:IEntity = detachPart(_loc2_,FIN_M,_loc12_,_loc9_,_loc2_.rotation,_loc11_,FIN_M);
         _loc3_.container.removeChild(finMImg);
         _loc9_ = engineImg.parent.globalToLocal(engineImg.localToGlobal(new Point(engineImg.left.x,engineImg.left.y)));
         _loc10_ = _loc2_.rotation + engineImg.rotation + engineImg.left.rotation;
         _loc11_ = PartsManager.instance.engines.getStat(PartStats.WEIGHT) * PartsManager.instance.getStat(PartStats.WEIGHT_MOD,1);
         engineImg.left.gotoAndStop(engineImg.left.totalFrames);
         var _loc16_:IEntity = detachPart(_loc2_,ENGINE_L,engineImg.left,_loc9_,_loc10_,_loc11_ * 0.5,ENGINE_L);
         _loc9_ = engineImg.parent.globalToLocal(engineImg.localToGlobal(new Point(engineImg.right.x,engineImg.right.y)));
         _loc10_ = _loc2_.rotation + engineImg.rotation + engineImg.right.rotation;
         _loc11_ = PartsManager.instance.engines.getStat(PartStats.WEIGHT) * PartsManager.instance.getStat(PartStats.WEIGHT_MOD,1);
         engineImg.right.gotoAndStop(engineImg.right.totalFrames);
         var _loc17_:IEntity = detachPart(_loc2_,ENGINE_R,engineImg.right,_loc9_,_loc10_,_loc11_ * 0.5,ENGINE_R);
         _loc3_.container.removeChild(engineImg);
         _loc11_ = PartsManager.instance.body.getStat(PartStats.WEIGHT) * PartsManager.instance.getStat(PartStats.WEIGHT_MOD,1);
         bodyImg.gotoAndStop(bodyImg.totalFrames);
         var _loc18_:IEntity = detachPart(_loc2_,BODY,bodyImg,new Point(),_loc2_.rotation,_loc11_,BODY);
         if(bodyImg.parent == _loc3_.container)
         {
         }
         var _loc19_:Number = headImg.y;
         if(boostersImg.parent)
         {
            boostersImg.parent.removeChild(boostersImg);
         }
         _loc3_.container.addChild(boostersImg);
         if(headImg.parent)
         {
            headImg.parent.removeChild(headImg);
         }
         _loc3_.container.addChild(headImg);
         headImg.gotoAndStop(headImg.totalFrames);
         __centerImage(headImg,0,1.3);
         __centerImage(boostersImg,0,1.3);
         var _loc21_:Array = _loc2_.collisionShapes;
         _loc20_ = int(_loc21_.length - 1);
         while(_loc20_ >= 0)
         {
            if(INamed(_loc21_[_loc20_]).name() != "boosterL" && INamed(_loc21_[_loc20_]).name() != "boosterR" && INamed(_loc21_[_loc20_]).name() != "head")
            {
               _loc21_.splice(_loc20_,1);
            }
            _loc20_--;
         }
         var _loc22_:Point = _loc2_.size.clone();
         var _loc23_:Point = new Point(_loc3_.container.width,_loc3_.container.height);
         _adjustShapes(_loc21_,_loc23_,_loc22_,-GameSettings.HEAD_CENTER_OFFSET);
         _loc2_.collisionShapes = _loc21_;
         _loc2_.size = _loc23_;
         _loc11_ = PartsManager.instance.head.getStat(PartStats.WEIGHT) * PartsManager.instance.getStat(PartStats.WEIGHT_MOD,1) * 0.001;
         _loc2_.buildCollisionShapes();
         _loc2_.body.m_mass = _loc11_;
         _loc2_.body.m_invMass = 1 / _loc11_;
         var _loc24_:BoosterComponent = PBE.lookupComponentByName("Rocket","Boosters") as BoosterComponent;
         if(_loc24_)
         {
            _loc24_.turnOFF();
            _loc24_.updateParticlesPosition();
         }
         bodyDetached = true;
      }
      
      public static function detachPart(param1:Box2DSpatialComponent, param2:String, param3:DisplayObject, param4:Point, param5:Number, param6:Number, param7:String) : IEntity
      {
         var _loc9_:CollisionShape = null;
         var _loc10_:IEntity = null;
         var _loc11_:Box2DSpatialComponent = null;
         var _loc12_:DisplayObjectRenderer = null;
         param6 *= 0.001;
         if(param6 < 1)
         {
            param6 = 1;
         }
         var _loc8_:Array = param1.collisionShapes;
         var _loc13_:Point = new Point(param4.x,param4.y);
         _loc13_.normalize(16);
         var _loc14_:b2Vec2 = new b2Vec2(_loc13_.x,_loc13_.y);
         _loc10_ = PBE.allocateEntity();
         _loc11_ = new Box2DSpatialComponent();
         _loc9_ = new PolygonCollisionShape();
         PolygonCollisionShape(_loc9_).vertices = [new b2Vec2(-1,1),new b2Vec2(-1,-1),new b2Vec2(1,-1),new b2Vec2(1,1)];
         param3.x = 0;
         param3.y = 0;
         if(param3 as DisplayObjectContainer)
         {
            __centerImage(DisplayObjectContainer(param3));
            DisplayObjectContainer(param3).mouseEnabled = false;
            DisplayObjectContainer(param3).mouseChildren = false;
         }
         _loc9_.friction = 10;
         _loc11_.collisionShapes = [_loc9_];
         _loc11_.spatialManager = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         _loc10_.addComponent(_loc11_,"Spatial");
         param3.parent.removeChild(param3);
         _loc12_ = new DisplayObjectRenderer();
         _loc12_.displayObject = param3;
         _loc12_.scene = PBE.scene;
         _loc12_.layerIndex = GameSettings.LAYER_ROCKET;
         _loc12_.positionProperty = new PropertyReference("@Spatial.position");
         _loc12_.rotationProperty = new PropertyReference("@Spatial.rotation");
         _loc10_.addComponent(_loc12_,"Img");
         param4.x += param1.position.x;
         param4.y += param1.position.y;
         _loc11_.rotation = param5;
         _loc11_.position = param4;
         _loc11_.size = new Point(param3.width,param3.height);
         _loc10_.initialize(param7);
         _loc11_.buildCollisionShapes();
         _loc11_.body.SetMassFromShapes();
         _loc11_.body.m_mass = param6;
         _loc11_.body.m_invMass = 1 / param6;
         _loc11_.body.m_angularDamping = GameSettings.ANGULAR_DAMPING;
         _loc11_.body.ApplyForce(_loc14_,new b2Vec2(param4.x,param4.y));
         return _loc10_;
      }
      
      public static function detachBoosters(param1:Boolean = false) : void
      {
         var _loc8_:IEntity = null;
         var _loc9_:Box2DSpatialComponent = null;
         var _loc10_:DisplayObjectRenderer = null;
         var _loc11_:Point = null;
         var _loc12_:MovieClip = null;
         var _loc13_:Point = null;
         var _loc14_:b2Vec2 = null;
         var _loc15_:PolygonCollisionShape = null;
         var _loc18_:Number = NaN;
         if(Boolean(param1) && Boolean(boostersImg) && Boolean(boostersImg))
         {
            boostersImg.left.gotoAndStop(boostersImg.left.totalFrames);
            boostersImg.right.gotoAndStop(boostersImg.right.totalFrames);
         }
         if(!param1)
         {
            SoundManager.instance.add(new BoostersDetachSnd(),SoundManager.SFX);
         }
         if(boostersDetached)
         {
            return;
         }
         var _loc2_:UIComponent = PBE.lookupComponentByName("game","ui") as UIComponent;
         if(_loc2_)
         {
            _loc2_.hideBoosterPanel();
         }
         if(!boostersImg)
         {
            BGE.log("WARNING:  call to RocketBuilder.detachBoosters while boosterImg == null");
            return;
         }
         var _loc3_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         var _loc4_:Array = _loc3_.collisionShapes;
         var _loc5_:* = int(_loc4_.length - 1);
         while(_loc5_ >= 0)
         {
            if(INamed(_loc4_[_loc5_]).name() == BOOSTER_L)
            {
               _loc4_.splice(_loc5_,1);
            }
            else if(INamed(_loc4_[_loc5_]).name() == BOOSTER_R)
            {
               _loc4_.splice(_loc5_,1);
            }
            _loc5_--;
         }
         var _loc6_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         var _loc7_:Number = PartsManager.instance.boosters.getStat(PartStats.WEIGHT) * PartsManager.instance.getStat(PartStats.WEIGHT_MOD,1) / 1000;
         if(_loc6_.world.m_lock)
         {
            PBE.processManager.schedule(0,RocketBuilder,_setMassAndShapes,_loc3_,_loc7_,_loc4_);
         }
         else
         {
            _loc18_ = _loc3_.body.m_mass - _loc7_;
            _loc3_.collisionShapes = _loc4_;
            _loc3_.body.m_mass = _loc18_;
            _loc3_.body.m_invMass = 1 / _loc18_;
         }
         _loc7_ *= 0.5;
         if(boostersImg.left)
         {
            _loc8_ = PBE.allocateEntity();
            _loc8_.deferring = false;
            _loc9_ = new Box2DSpatialComponent();
            _loc15_ = new PolygonCollisionShape();
            _loc15_.vertices = [new b2Vec2(-1,1),new b2Vec2(-1,-1),new b2Vec2(1,-1),new b2Vec2(1,1)];
            _loc15_.density = 1;
            _loc15_.friction = 10;
            _loc9_.collisionShapes = [_loc15_];
            _loc9_.spatialManager = _loc6_;
            _loc8_.addComponent(_loc9_,"Spatial");
            _loc12_ = boostersImg.left;
            _loc11_ = boostersImg.parent.globalToLocal(boostersImg.localToGlobal(new Point(_loc12_.x,_loc12_.y)));
            _loc11_.normalize(_loc11_.length + 5);
            _loc13_ = new Point(_loc11_.x,_loc11_.y);
            _loc13_.normalize(16);
            _loc14_ = new b2Vec2(_loc13_.x,_loc13_.y);
            _loc12_.parent.removeChild(_loc12_);
            _loc10_ = new DisplayObjectRenderer();
            _loc10_.displayObject = _loc12_;
            _loc10_.scene = PBE.scene;
            _loc10_.layerIndex = GameSettings.LAYER_ROCKET;
            _loc10_.positionProperty = new PropertyReference("@Spatial.position");
            _loc10_.rotationProperty = new PropertyReference("@Spatial.rotation");
            _loc8_.addComponent(_loc10_,"Img");
            _loc11_.x += _loc3_.position.x;
            _loc11_.y += _loc3_.position.y;
            _loc9_.rotation = _loc12_.rotation;
            _loc9_.position = _loc11_;
            _loc8_.initialize(BOOSTER_L);
            _loc9_.buildCollisionShapes();
            if(_loc6_.world.m_lock)
            {
               PBE.processManager.schedule(0,RocketBuilder,_setSpatialProperties,_loc9_,_loc7_,_loc14_,GameSettings.ANGULAR_DAMPING);
            }
            else
            {
               _loc9_.body.m_mass = _loc7_;
               _loc9_.body.m_invMass = 1 / _loc7_;
               _loc9_.body.m_angularDamping = GameSettings.ANGULAR_DAMPING;
               _loc9_.body.ApplyForce(_loc14_,_loc9_.body.GetWorldCenter());
            }
         }
         if(boostersImg.right)
         {
            _loc8_ = PBE.allocateEntity();
            _loc8_.deferring = false;
            _loc9_ = new Box2DSpatialComponent();
            _loc15_ = new PolygonCollisionShape();
            _loc15_.vertices = [new b2Vec2(-1,1),new b2Vec2(-1,-1),new b2Vec2(1,-1),new b2Vec2(1,1)];
            _loc15_.density = 1;
            _loc15_.friction = 10;
            _loc9_.collisionShapes = [_loc15_];
            _loc9_.spatialManager = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
            _loc8_.addComponent(_loc9_,"Spatial");
            _loc12_ = boostersImg.right;
            _loc11_ = boostersImg.parent.globalToLocal(boostersImg.localToGlobal(new Point(_loc12_.x,_loc12_.y)));
            _loc11_.normalize(_loc11_.length + 5);
            _loc13_ = new Point(_loc11_.x,_loc11_.y);
            _loc13_.normalize(16);
            _loc14_ = new b2Vec2(_loc13_.x,_loc13_.y);
            _loc12_.parent.removeChild(_loc12_);
            _loc10_ = new DisplayObjectRenderer();
            _loc10_.displayObject = _loc12_;
            _loc10_.scene = PBE.scene;
            _loc10_.layerIndex = GameSettings.LAYER_ROCKET;
            _loc10_.positionProperty = new PropertyReference("@Spatial.position");
            _loc10_.rotationProperty = new PropertyReference("@Spatial.rotation");
            _loc8_.addComponent(_loc10_,"Img");
            _loc11_.x += _loc3_.position.x;
            _loc11_.y += _loc3_.position.y;
            _loc9_.rotation = _loc12_.rotation;
            _loc9_.position = _loc11_;
            _loc8_.initialize(BOOSTER_R);
            _loc9_.buildCollisionShapes();
            if(_loc6_.world.m_lock)
            {
               PBE.processManager.schedule(0,RocketBuilder,_setSpatialProperties,_loc9_,_loc7_,_loc14_,GameSettings.ANGULAR_DAMPING);
            }
            else
            {
               _loc9_.body.m_mass = _loc7_;
               _loc9_.body.m_invMass = 1 / _loc7_;
               _loc9_.body.m_angularDamping = GameSettings.ANGULAR_DAMPING;
               _loc9_.body.ApplyForce(_loc14_,_loc9_.body.GetWorldCenter());
            }
         }
         boostersImg.parent.removeChild(boostersImg);
         var _loc16_:BoosterComponent = _loc3_.owner.lookupComponentByName("Boosters") as BoosterComponent;
         var _loc17_:BoostersControllComponent = _loc3_.owner.lookupComponentByName("BoostController") as BoostersControllComponent;
         if(_loc16_)
         {
            _loc16_.owner.removeComponent(_loc16_);
         }
         if(_loc17_)
         {
            _loc17_.owner.removeComponent(_loc17_);
         }
         boostersDetached = true;
      }
      
      public static function removeCargo(param1:Box2DSpatialComponent, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         if(Boolean(param1.owner) && Boolean(param1.body))
         {
            _loc3_ = param1.body.m_mass - param2 * PartsManager.instance.getStat(PartStats.WEIGHT_MOD);
            param1.body.m_mass = _loc3_;
            param1.body.m_invMass = 1 / _loc3_;
         }
      }
      
      protected static function _setSpatialProperties(param1:Box2DSpatialComponent, param2:Number, param3:b2Vec2, param4:Number) : void
      {
         if(Boolean(param1.owner) && Boolean(param1.body))
         {
            param1.body.m_mass = param2;
            param1.body.m_invMass = 1 / param2;
            param1.body.m_angularDamping = param4;
            param1.body.ApplyForce(param3,param1.body.GetWorldCenter());
         }
      }
      
      protected static function _setMassAndShapes(param1:Box2DSpatialComponent, param2:Number, param3:Array) : void
      {
         var _loc4_:Number = NaN;
         if(Boolean(param1.owner) && Boolean(param1.body))
         {
            _loc4_ = param1.body.m_mass - param2;
            param1.collisionShapes = param3;
            param1.body.m_mass = _loc4_;
            param1.body.m_invMass = 1 / _loc4_;
         }
      }
      
      protected static function _setMass(param1:Box2DSpatialComponent, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         if(Boolean(param1.owner) && Boolean(param1.body))
         {
            _loc3_ = param1.body.m_mass - param2;
            param1.body.m_mass = _loc3_;
            param1.body.m_invMass = 1 / _loc3_;
         }
      }
      
      public static function detachBody(param1:GameEvent = null) : void
      {
         var _loc5_:* = 0;
         var _loc14_:Point = null;
         var _loc15_:Point = null;
         var _loc22_:Point = null;
         var _loc23_:b2Vec2 = null;
         var _loc24_:b2Vec2 = null;
         SoundManager.instance.add(new BodyDetachSnd(),SoundManager.MUSIC);
         var _loc2_:IEntity = PBE.lookup("Rocket") as IEntity;
         _loc2_.eventDispatcher.removeEventListener(GameEvent.CAMERA_READY,detachBody);
         var _loc3_:BuffsComponent = _loc2_.lookupComponentByName("buffs") as BuffsComponent;
         _loc3_.resetBuffs();
         var _loc4_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         if(_loc4_.world.m_lock)
         {
            PBE.processManager.schedule(0,RocketBuilder,runDetachBody);
            return;
         }
         var _loc6_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         var _loc7_:DisplayContainerRenderer = PBE.lookupComponentByName("Rocket","Render") as DisplayContainerRenderer;
         if(!_loc6_ || !_loc7_)
         {
            BGE.log("Error: spatial or render not found RocketBuilder.detachBody");
            return;
         }
         var _loc8_:Point = _loc6_.position;
         var _loc9_:Number = _loc6_.rotation;
         var _loc10_:Point = _loc6_.linearVelocity;
         var _loc11_:Point = new Point(-_loc10_.x,-_loc10_.y);
         var _loc12_:Number = _loc6_.angularVelocity;
         var _loc13_:Point = _loc6_.size;
         var _loc16_:Number = 0;
         var _loc17_:Number = _loc6_.body.m_mass;
         var _loc18_:IEntity = PBE.allocateEntity();
         var _loc19_:Number = GameSettings.HEAD_CENTER_OFFSET;
         var _loc20_:Number = 0;
         var _loc21_:Number = 0;
         _loc22_ = new Point(0,headImg.y - headImg.height * (0.5 - GameSettings.HEAD_CENTER_OFFSET));
         _loc23_ = _loc6_.body.GetWorldPoint(new b2Vec2(_loc22_.x,_loc22_.y));
         _loc24_ = _loc6_.body.GetWorldCenter();
         var _loc25_:b2Vec2 = new b2Vec2(_loc8_.x + _loc23_.x - _loc24_.x,_loc8_.y + _loc23_.y - _loc24_.y);
         _loc22_ = new Point(0,bodyImg.y + bodyImg.height * 0.5);
         _loc23_ = _loc6_.body.GetWorldPoint(new b2Vec2(_loc22_.x,_loc22_.y));
         _loc24_ = _loc6_.body.GetWorldCenter();
         var _loc26_:b2Vec2 = new b2Vec2(_loc8_.x + _loc23_.x - _loc24_.x,_loc8_.y + _loc23_.y - _loc24_.y);
         _loc2_.removeComponent(_loc6_);
         _loc2_.removeComponent(_loc7_);
         _loc2_.eventDispatcher.addEventListener(GameEvent.FUEL_OVER,onEndOfHeadEngineFuel);
         var _loc27_:Box2DSpatialComponent = new Box2DSpatialComponent();
         _loc27_.spatialManager = _loc6_.spatialManager;
         var _loc28_:Array = _loc6_.collisionShapes;
         var _loc29_:Array = [];
         _loc5_ = int(_loc28_.length - 1);
         while(_loc5_ >= 0)
         {
            if(INamed(_loc28_[_loc5_]).name() == "boosterL" || INamed(_loc28_[_loc5_]).name() == "boosterR" || INamed(_loc28_[_loc5_]).name() == "head")
            {
               _loc29_[_loc29_.length] = _loc28_[_loc5_];
               _loc28_.splice(_loc5_,1);
            }
            _loc5_--;
         }
         var _loc30_:Sprite = new Sprite();
         _loc7_.container.rotation = 0;
         var _loc31_:DisplayContainerRenderer = new DisplayContainerRenderer();
         var _loc32_:DisplayContainerRenderer = new DisplayContainerRenderer();
         _loc16_ = _loc17_ - (PartsManager.instance.body.getStat(PartStats.WEIGHT) + PartsManager.instance.engines.getStat(PartStats.WEIGHT) + PartsManager.instance.fins.getStat(PartStats.WEIGHT)) * PartsManager.instance.getStat(PartStats.WEIGHT_MOD,1) / 1000;
         if(Boolean(boostersImg) && Boolean(boostersImg.parent) && boostersImg.parent == _loc7_.container)
         {
            _loc7_.container.removeChild(boostersImg);
            _loc30_.addChild(boostersImg);
         }
         if(headImg.parent)
         {
            _loc7_.container.removeChild(headImg);
            _loc20_ = headImg.y;
            _loc30_.addChild(headImg);
         }
         _loc17_ -= _loc16_;
         _loc21_ = bodyImg.y;
         if(_loc7_.container.parent)
         {
            _loc7_.container.parent.removeChild(_loc7_.container);
         }
         _loc32_.container = _loc7_.container;
         __centerImage(_loc32_.container);
         __centerImage(_loc30_,0,1.3);
         _loc20_ += _loc30_.height * 0.5;
         _loc21_ += _loc32_.container.height * 0.5;
         _loc14_ = new Point(_loc30_.width,_loc30_.height);
         _loc15_ = new Point(_loc32_.container.width,_loc7_.container.height);
         _loc31_.container = _loc30_;
         _loc31_.positionProperty = new PropertyReference("@Spatial.position");
         _loc31_.rotationProperty = new PropertyReference("@Spatial.rotation");
         _loc31_.scene = PBE.scene;
         _loc31_.layerIndex = GameSettings.LAYER_ROCKET;
         _loc32_.positionProperty = new PropertyReference("@Spatial.position");
         _loc32_.rotationProperty = new PropertyReference("@Spatial.rotation");
         _loc32_.scene = PBE.scene;
         _loc32_.layerIndex = GameSettings.LAYER_ROCKET;
         _adjustShapes(_loc29_,_loc14_,_loc13_,-_loc19_);
         var _loc33_:PolygonCollisionShape = new PolygonCollisionShape();
         _loc33_.vertices = [new b2Vec2(-0.8,1),new b2Vec2(-0.8,-1),new b2Vec2(0.8,-1),new b2Vec2(0.8,1)];
         _loc33_.density = 1;
         _loc33_.friction = 10;
         _loc6_.collisionShapes = [_loc33_];
         _loc27_.collisionShapes = _loc29_;
         _loc27_.position = new Point(_loc25_.x,_loc25_.y);
         _loc6_.position = new Point(_loc26_.x,_loc26_.y);
         _loc27_.rotation = _loc9_;
         _loc6_.rotation = _loc9_;
         _loc27_.linearVelocity = _loc10_;
         _loc6_.linearVelocity = _loc10_;
         _loc27_.angularVelocity = _loc12_;
         _loc6_.angularVelocity = _loc12_;
         _loc27_.size = _loc14_;
         _loc6_.size = _loc15_;
         _loc18_.addComponent(_loc6_,"Spatial");
         _loc2_.addComponent(_loc27_,"Spatial");
         _loc18_.addComponent(_loc32_,"Render");
         _loc2_.addComponent(_loc31_,"Render");
         _loc18_.addComponent(new DamaginComponent(1),"dam");
         _loc18_.initialize("spare");
         _loc27_.buildCollisionShapes();
         _loc6_.buildCollisionShapes();
         _loc27_.body.m_mass = _loc16_;
         _loc27_.body.m_invMass = 1 / _loc16_;
         _loc6_.body.m_mass = _loc17_;
         _loc6_.body.m_invMass = 1 / _loc17_;
         _loc27_.body.m_angularDamping = GameSettings.ANGULAR_DAMPING;
         _loc6_.body.m_angularDamping = GameSettings.ANGULAR_DAMPING;
         var _loc34_:ChangingEnginesComponent = _loc2_.lookupComponentByName("changing") as ChangingEnginesComponent;
         if(!_loc34_)
         {
            _loc34_ = new ChangingEnginesComponent();
            _loc2_.addComponent(_loc34_,"changing");
         }
         var _loc35_:EngineComponent = new TempEngineComponent();
         _loc2_.addComponent(_loc35_,"Engine");
         var _loc36_:BoosterComponent = PBE.lookupComponentByName("Rocket","Boosters") as BoosterComponent;
         if(_loc36_)
         {
            _loc36_.turnOFF();
            _loc36_.updateParticlesPosition();
            _loc36_.switchToHeadMod();
         }
         bodyDetached = true;
      }
      
      public static function createDebris(param1:int = 15) : void
      {
         var _loc5_:IEntity = null;
         var _loc6_:Box2DSpatialComponent = null;
         var _loc7_:DisplayObjectRenderer = null;
         var _loc8_:Class = null;
         var _loc9_:Bitmap = null;
         var _loc10_:PolygonCollisionShape = null;
         var _loc2_:IEntity = PBE.lookupEntity("Rocket");
         var _loc3_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         var _loc4_:Box2DSpatialComponent = _loc2_.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         var _loc11_:Point = _loc4_.position;
         var _loc12_:Point = _loc4_.linearVelocity;
         var _loc13_:int = 0;
         while(_loc13_ < 10)
         {
            _loc8_ = getDefinitionByName("lib.parts.DebrisImg_" + String(int(Math.random() * 5))) as Class;
            _loc9_ = new Bitmap(new _loc8_());
            _loc5_ = PBE.allocateEntity();
            _loc6_ = new Box2DSpatialComponent();
            _loc10_ = new PolygonCollisionShape();
            _loc10_.vertices = [new b2Vec2(-0.8,-0.8),new b2Vec2(0.8,-0.8),new b2Vec2(0.8,0.8),new b2Vec2(-0.8,0.8)];
            _loc10_.friction = 10;
            _loc6_.collisionShapes = [_loc10_];
            _loc6_.manager = _loc3_;
            _loc6_.position = new Point(_loc11_.x + Math.random() * 40 - 20,_loc11_.y + Math.random() * 40 - 20);
            _loc6_.rotation = Math.random() * 360;
            _loc6_.angularVelocity = Math.random() * 360 - 180;
            _loc6_.linearVelocity = new Point(_loc12_.x * 0.5 + Math.random() * 30 - 15,_loc12_.y * 0.5 + Math.random() * 30 - 15);
            _loc5_.addComponent(_loc6_,"Spatial");
            _loc7_ = new DisplayObjectRenderer();
            _loc7_.positionProperty = new PropertyReference("@Spatial.position");
            _loc7_.rotationProperty = new PropertyReference("@Spatial.rotation");
            _loc7_.scene = PBE.scene;
            _loc7_.displayObject = _loc9_;
            _loc5_.addComponent(_loc7_,"Img");
            _loc7_.layerIndex = GameSettings.LAYER_ROCKET;
            _loc5_.initialize("debris_" + String(_loc13_));
            if(headImg)
            {
            }
            _loc13_++;
         }
      }
      
      public static function hideRocket() : void
      {
         var _loc3_:DisplayObjectContainer = null;
         var _loc1_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         if(_loc1_)
         {
            _loc1_.canMove = false;
            _loc1_.canRotate = false;
            _loc1_.collisionShapes = [];
         }
         if(headImg.parent)
         {
            _loc3_ = headImg.parent;
            while(_loc3_.numChildren > 0)
            {
               _loc3_.removeChildAt(0);
            }
         }
         var _loc2_:DisplayContainerRenderer = PBE.lookupComponentByName("Rocket","Render") as DisplayContainerRenderer;
      }
      
      public static function clearRocket() : void
      {
         var _loc1_:IEntity = PBE.lookupEntity("Rocket");
         if(_loc1_)
         {
            _loc1_.eventDispatcher.removeEventListener(GameEvent.DESTOYED,onRocketDestroyed);
            _loc1_.eventDispatcher.removeEventListener(GameEvent.DESTOYED,onHeadDestroyed);
            _loc1_.eventDispatcher.removeEventListener(GameEvent.FUEL_OVER,onEndOfMainFuel);
            _loc1_.eventDispatcher.removeEventListener(GameEvent.BOOSETRS_OVER,onEndOfBoostersFuel);
            _loc1_.eventDispatcher.removeEventListener(GameEvent.BOOSETRS_OVER,onEndOfHeadEngineFuel);
         }
         rocketShapesByName = new Dictionary();
         separateShapesByName = new Dictionary();
         partsShapes.length = 0;
         headImg = null;
         bodyImg = null;
         engineImg = null;
         finsImg = null;
         finMImg = null;
         boostersImg = null;
      }
      
      public static function runDetachBoosters() : void
      {
         RocketBuilder.detachBoosters();
      }
      
      public static function runDisassembleRocket() : void
      {
         RocketBuilder.disassembleRocket();
      }
      
      public static function runDetachBody() : void
      {
         RocketBuilder.detachBody();
      }
      
      public static function runOnHeadDestroyed() : void
      {
         RocketBuilder.detachBoosters(true);
         RocketBuilder.removeControllComponents();
         RocketBuilder.hideRocket();
         RocketBuilder.clearRocket();
      }
      
      public static function addWindArrows() : void
      {
         var _loc2_:WindArrowsComponent = null;
         var _loc1_:IEntity = PBE.lookupEntity("Rocket");
         if(_loc1_)
         {
            _loc2_ = new WindArrowsComponent();
            _loc2_.positionProperty = new PropertyReference("@Spatial.position");
            _loc2_.scene = PBE.scene;
            _loc2_.layerIndex = GameSettings.LAYER_WIND;
            _loc1_.addComponent(_loc2_,"windAr");
         }
      }
      
      public static function removeWindArrows() : void
      {
         var _loc2_:WindArrowsComponent = null;
         var _loc1_:IEntity = PBE.lookupEntity("Rocket");
         if(_loc1_)
         {
            _loc2_ = _loc1_.lookupComponentByName("wind") as WindArrowsComponent;
            if(_loc2_)
            {
               _loc1_.removeComponent(_loc2_);
            }
         }
      }
      
      public static function damagePart(param1:String, param2:Number) : void
      {
         var _loc3_:MovieClip = RocketBuilder.images[param1];
         RocketBuilder.partsHP[param1] -= param2;
         var _loc4_:int = int(RocketBuilder.partsMaxHP[param1]);
         var _loc5_:int = int(RocketBuilder.partsHP[param1]);
         var _loc6_:int = _loc3_.totalFrames - int(_loc3_.totalFrames * _loc5_ / _loc4_);
         _loc3_.gotoAndStop(_loc6_);
      }
      
      public static function setAllPartsDamaged(param1:Number) : void
      {
         var _loc2_:String = null;
         var _loc3_:MovieClip = null;
         for(_loc2_ in images)
         {
            _loc3_ = images[_loc2_];
            if(partsHP[_loc2_] > partsMaxHP[_loc2_] * param1)
            {
               partsHP[_loc2_] = partsMaxHP[_loc2_] * param1;
               _loc3_.gotoAndStop(_loc3_.totalFrames - int(_loc3_.totalFrames * partsHP[_loc2_] / partsMaxHP[_loc2_]));
            }
         }
      }
   }
}

