package game.builders
{
   import Box2D.Common.Math.b2Vec2;
   import assets.bg.LauncherImg;
   import com.bglabs.particle.StardusParticlesRenderer;
   import com.pblabs.box2D.Box2DDebugComponent;
   import com.pblabs.box2D.Box2DManagerComponent;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.box2D.PolygonCollisionShape;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.IEntity;
   import com.pblabs.engine.entity.PropertyReference;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import com.pblabs.rendering2D.ui.SceneView;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.Level;
   import game.components.AiBgComponent;
   import game.components.AiBgDecorComponent;
   import game.components.AiGroundComponent;
   import game.components.AiOjectsSpawnComponent;
   import game.components.DisplayContainerRenderer;
   import game.components.EntityDestroyerComponent;
   import game.components.GroundDamagingComponent;
   import game.components.ParalaxMovementComponent;
   import game.components.SnowflakesComponent;
   import game.components.StartComponent;
   import game.components.WindComponent;
   import game.components.forGround.ObjectStoppintComponent;
   import game.components.gameHelpers.ShowLinesComponent;
   import game.components.gui.RadarComponent;
   import game.components.gui.UIComponent;
   import game.components.temporary.LoadingComponent;
   import img.gui.GameWindow;
   import info.RocketInfo;
   import info.parts.PartStats;
   import info.parts.PartsManager;
   import lib.GroundLauncherImg;
   import settings.GameSettings;
   import upg_ach_game.BaseBranding;
   import upg_ach_game.screens.Screens;
   
   public class GameBuilder
   {
      
      public static var isRadarOn:Boolean;
      
      public static var intoSpaceSent:Boolean;
      
      public static var moneyForHeightMod:Number;
      
      public static var moneyForHeightTotal:Number;
      
      public static var particles:Vector.<StardusParticlesRenderer>;
      
      public function GameBuilder()
      {
         super();
      }
      
      public static function createScene(param1:MovieClip) : void
      {
         var _loc2_:SceneView = new SceneView(param1);
         _loc2_.width = 600;
         _loc2_.height = 540;
         _loc2_.x = 0;
         _loc2_.y = 0;
         PBE.initializeScene(_loc2_,"GameScene");
      }
      
      public static function createPhysics(param1:Boolean = false) : void
      {
         var _loc4_:Box2DDebugComponent = null;
         var _loc2_:IEntity = PBE.allocateEntity();
         var _loc3_:Box2DManagerComponent = new Box2DManagerComponent();
         _loc2_.addComponent(_loc3_,"Manager");
         if(param1)
         {
            _loc4_ = new Box2DDebugComponent();
            _loc4_.layerIndex = 12220;
            _loc4_.scene = PBE.scene;
            _loc4_.spatialManager = _loc3_;
            _loc2_.addComponent(_loc4_,"Debug");
         }
         _loc3_.worldBounds = new Rectangle(-500000,-9500000,1000000,10000000);
         _loc2_.initialize("Physic");
         if(_loc3_.world.m_lock)
         {
            PBE.processManager.schedule(0,GameBuilder,_changeGravity2,new Point(0,9.81));
         }
         else
         {
            _loc3_.gravity = new Point(0,9.81);
         }
      }
      
      public static function createGround() : void
      {
         var _loc2_:Box2DSpatialComponent = null;
         var _loc1_:IEntity = PBE.allocateEntity();
         _loc2_ = new Box2DSpatialComponent();
         _loc2_.spatialManager = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         _loc2_.position = new Point(0,GameSettings.GROUND_OFFSET);
         _loc2_.size = new Point(_loc2_.spatialManager.worldBounds.width,200);
         var _loc3_:PolygonCollisionShape = new PolygonCollisionShape();
         _loc3_.vertices = [new b2Vec2(-1,-1),new b2Vec2(1,-1),new b2Vec2(1,1),new b2Vec2(-1,1)];
         _loc3_.density = 0;
         _loc3_.friction = 300;
         _loc3_.restitution = 0;
         _loc2_.collisionShapes = new Array(_loc3_);
         _loc1_.addComponent(new GroundDamagingComponent(),"damaging");
         _loc1_.addComponent(_loc2_,"Spatial");
         _loc1_.addComponent(new ObjectStoppintComponent(),"objstop");
         _loc1_.initialize("Ground");
      }
      
      private static function resetLancherPos(param1:Box2DSpatialComponent) : void
      {
         param1.position = new Point(0,GameSettings.GROUND_OFFSET - 110);
      }
      
      public static function createLauncher() : void
      {
         var _loc1_:IEntity = PBE.allocateEntity();
         var _loc2_:Box2DSpatialComponent = new Box2DSpatialComponent();
         _loc2_.spatialManager = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         resetLancherPos(_loc2_);
         _loc2_.size = new Point(120,GameSettings.GROUND_OFFSET - 250);
         var _loc3_:PolygonCollisionShape = new PolygonCollisionShape();
         _loc3_.vertices = [new b2Vec2(-1,-1),new b2Vec2(1,-1),new b2Vec2(1,1),new b2Vec2(-1,1)];
         _loc3_.density = 0;
         _loc3_.friction = 10;
         _loc3_.restitution = 0;
         _loc2_.collisionShapes = new Array(_loc3_);
         _loc1_.addComponent(_loc2_,"Spatial");
         var _loc4_:DisplayObjectRenderer = new DisplayObjectRenderer();
         _loc4_.scene = PBE.scene;
         _loc4_.layerIndex = GameSettings.LAYER_LAUNCHER + 1;
         _loc4_.displayObject = new LauncherImg();
         _loc4_.positionProperty = new PropertyReference("@Spatial.position");
         _loc4_.position = new Point(0,GameSettings.GROUND_OFFSET - 70);
         _loc1_.addComponent(_loc4_,"Render");
         _loc4_ = new DisplayObjectRenderer();
         _loc4_.scene = PBE.scene;
         _loc4_.layerIndex = GameSettings.LAYER_LAUNCHER;
         _loc4_.displayObject = new GroundLauncherImg();
         _loc4_.positionProperty = new PropertyReference("@Spatial.position");
         _loc4_.position = new Point(0,GameSettings.GROUND_OFFSET - 70);
         _loc1_.addComponent(_loc4_,"img");
         _loc1_.initialize("Lancher");
         var _loc5_:GroundLauncherImg = _loc4_.displayObject as GroundLauncherImg;
         _loc5_.sponsorLogo.addChild(BaseBranding.instance.getSponsorLogo("game"));
      }
      
      public static function createBackground() : void
      {
         var _loc1_:IEntity = PBE.allocateEntity();
         var _loc2_:DisplayContainerRenderer = new DisplayContainerRenderer();
         _loc2_.scene = PBE.scene;
         _loc2_.layerIndex = GameSettings.LAYER_BG;
         _loc1_.addComponent(_loc2_,"Img");
         var _loc3_:Vector.<String> = BgBuilder.instance.getImages(Level.SKY);
         var _loc4_:Point = BgBuilder.instance.getSize(Level.SKY);
         var _loc5_:Number = BgBuilder.instance.getHeight(Level.SKY);
         var _loc6_:AiBgComponent = new AiBgComponent(_loc3_,_loc4_.y);
         _loc1_.addComponent(_loc6_,"ai");
         var _loc7_:Number = _loc6_.totalHeight;
         var _loc8_:ParalaxMovementComponent = new ParalaxMovementComponent(1,(_loc5_ - _loc7_) / (_loc5_ - GameSettings.SCENE_HEIGHT),int.MAX_VALUE,_loc5_ - _loc7_ - GameSettings.SCENE_HEIGHT * 2);
         _loc1_.addComponent(_loc8_,"paralax");
         _loc1_.initialize("Bg");
         var _loc9_:IEntity = PBE.allocateEntity();
         _loc2_ = new DisplayContainerRenderer();
         _loc2_.scene = PBE.scene;
         _loc2_.container.mouseChildren = false;
         _loc2_.container.mouseEnabled = false;
         _loc2_.layerIndex = GameSettings.LAYER_GROUND;
         _loc9_.addComponent(_loc2_,"Img");
         _loc2_.position = new Point(0,GameSettings.GROUND_OFFSET - 110);
         var _loc10_:AiGroundComponent = new AiGroundComponent("assets.bg.Ground" + Level.SKY + "Img");
         _loc9_.addComponent(_loc10_,"ai");
         _loc9_.initialize("GroundImg");
         _loc10_.init();
      }
      
      public static function createDecor(param1:String) : void
      {
         _createBgDecor(GameSettings.LAYER_DECOR_FAR,"DecorFar","decorFar",0.3,BgBuilder.instance.getHeight(param1),3,-2,0.5,1,0.5,1,0.55);
         _createBgDecor(GameSettings.LAYER_DECOR_NEAR,"DecorNear","decorNear",0.55,BgBuilder.instance.getHeight(param1),2,-2,0.5,1,0.5,1,1);
         _createBgDecor(GameSettings.LAYER_DECOR_FRONT,"DecorFront","decorFront",1,BgBuilder.instance.getHeight(param1),1,-2,1.5,2,1.5,2,0.75);
      }
      
      protected static function _createBgDecor(param1:int, param2:String, param3:String, param4:Number, param5:Number, param6:int = 1, param7:int = -1, param8:Number = 1, param9:Number = 1, param10:Number = 1, param11:Number = 1, param12:Number = 1) : void
      {
         var _loc13_:Number = (param5 - param5 * param4) / (param5 - GameSettings.SCENE_HEIGHT);
         var _loc14_:IEntity = PBE.allocateEntity();
         var _loc15_:DisplayContainerRenderer = new DisplayContainerRenderer();
         _loc15_.scene = PBE.scene;
         _loc15_.layerIndex = param1;
         _loc15_.container.mouseChildren = false;
         _loc15_.container.mouseEnabled = false;
         _loc14_.addComponent(_loc15_,"Img");
         var _loc16_:ParalaxMovementComponent = new ParalaxMovementComponent(_loc13_,_loc13_);
         _loc14_.addComponent(_loc16_,"paralax");
         var _loc17_:AiBgDecorComponent = new AiBgDecorComponent(param3,param4,param6,param7,param8,param9,param10,param11,param12);
         _loc14_.addComponent(_loc17_,"ai");
         _loc14_.initialize(param2);
      }
      
      public static function deleteGameObjects() : void
      {
         PBE.currentGroup.clear();
      }
      
      public static function createGame(param1:GameWindow) : void
      {
         var _loc7_:RadarComponent = null;
         moneyForHeightMod = RocketInfo.info.parts.getStatValue(PartStats.MONEY,1) * GameSettings.MONEY_PER_FEET;
         moneyForHeightTotal = 0;
         intoSpaceSent = false;
         RocketInfo.statistic.reset();
         RocketInfo.info.checkpt.deleteCheckpoints();
         RocketInfo.info.checkpt.load();
         var _loc2_:IEntity = PBE.allocateEntity();
         var _loc3_:EntityDestroyerComponent = new EntityDestroyerComponent();
         _loc2_.addComponent(_loc3_,"destroyer");
         RocketInfo.info.missions.prepair();
         var _loc4_:AiOjectsSpawnComponent = new AiOjectsSpawnComponent();
         _loc2_.addComponent(_loc4_,"spawn");
         var _loc5_:UIComponent = new UIComponent(param1);
         _loc2_.addComponent(_loc5_,"ui");
         var _loc6_:Number = PartsManager.instance.getStatValue(PartStats.RADAR);
         if(_loc6_)
         {
            isRadarOn = true;
            _loc5_.gameWindow.radar.visible = true;
            _loc7_ = new RadarComponent(_loc6_);
            _loc2_.addComponent(_loc7_,"radar");
         }
         else
         {
            isRadarOn = false;
            _loc5_.gameWindow.radar.visible = false;
         }
         _loc2_.addComponent(new WindComponent(),"wind");
         var _loc8_:StartComponent = new StartComponent(_loc5_.layerMessages);
         _loc2_.addComponent(_loc8_,"start");
         _loc2_.initialize("game");
         _loc5_.addTaskList(RocketInfo.info.missions.createTaskList());
         _loc2_.addComponent(new LoadingComponent(),"loading");
         var _loc9_:ShowLinesComponent = new ShowLinesComponent();
         _loc9_.scene = PBE.scene;
         _loc9_.layerIndex = GameSettings.LAYER_LINES;
         _loc2_.addComponent(_loc9_,"lines");
         Level.instance.level = Level.SKY;
         var _loc10_:SnowflakesComponent = new SnowflakesComponent();
         _loc10_.scene = PBE.scene;
         _loc10_.layerIndex = GameSettings.LAYER_ROCKET + 1;
         _loc2_.addComponent(_loc10_,"Snowflakes");
      }
      
      public static function createChallange() : void
      {
      }
      
      public static function _changeGravity2(param1:Point) : void
      {
         var _loc2_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         if(_loc2_)
         {
            _loc2_.worldBounds = new Rectangle(-500000,-9500000,1000000,10000000);
            _loc2_.gravity = param1;
         }
      }
      
      public static function _changeGravity(param1:Point) : void
      {
         var _loc2_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         if(_loc2_)
         {
            _loc2_.gravity = param1;
         }
         PBE.processManager.stop();
      }
      
      public static function endGame() : void
      {
         deleteGameObjects();
         PBE.screenManager.goto(Screens.UPGRADES);
      }
      
      public static function addTeleportMov(param1:MovieClip) : void
      {
      }
      
      public static function destroyGame() : void
      {
         var _loc2_:* = 0;
         if(particles)
         {
            _loc2_ = int(particles.length - 1);
            while(_loc2_ >= 0)
            {
               particles[_loc2_].removeAllEmiters();
               particles[_loc2_] = null;
               _loc2_--;
            }
            particles.length = 0;
            particles = null;
         }
         var _loc1_:IEntity = PBE.lookupEntity("game");
         if(_loc1_)
         {
            _loc1_.destroy();
         }
         Level.instance.clear();
      }
   }
}

