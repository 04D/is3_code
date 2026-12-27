package game.components
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DManagerComponent;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.box2D.CircleCollisionShape;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.engine.entity.IEntity;
   import com.pblabs.engine.entity.PropertyReference;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.builders.GameBuilder;
   import game.builders.RocketBuilder;
   import game.components.forObjects.SantaComponent;
   import game.components.forObjects.SantaSoundComponent;
   import game.components.gameEnd.CheckForEndingComponent;
   import game.components.gameEnd.CheckForLandingComponent;
   import game.components.gui.RadarObject;
   import game.components.gui.UIComponent;
   import info.GameStatistic;
   import info.RocketInfo;
   import lib.messages.StartCountMov;
   import lib.music.GameMusic;
   import lib.sounds.StartCountSnd;
   import obs.SantaImg;
   import settings.GameSettings;
   import upg_ach_game.BGE;
   
   public class StartComponent extends TickedComponent
   {
      
      protected var startCount:MovieClip;
      
      protected var frame:int;
      
      public function StartComponent(param1:Sprite)
      {
         super();
         this.startCount = new StartCountMov();
         this.startCount.scaleX = 2;
         this.startCount.scaleY = 2;
         this.startCount.x = 280;
         this.startCount.y = 210;
         param1.addChild(this.startCount);
         this.frame = 0;
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:UIComponent = null;
         super.onTick(param1);
         ++this.frame;
         if(this.frame == 3)
         {
            _loc2_ = PBE.lookupComponentByName("game","ui") as UIComponent;
            _loc2_.showHelp("help1");
            if(GameSettings.mouseControll)
            {
               _loc2_.showHelp("mouse");
            }
         }
         if(this.frame == 5)
         {
         }
         if(this.frame == 6)
         {
            SoundManager.instance.add(new GameMusic(),SoundManager.MUSIC,0,int.MAX_VALUE);
         }
         if(this.frame == 10)
         {
            SoundManager.instance.add(new StartCountSnd(),SoundManager.SFX);
         }
         if(this.startCount.currentFrame == this.startCount.totalFrames)
         {
            this.startCount.stop();
            this.startCount.parent.removeChild(this.startCount);
            RocketBuilder.startRocket();
            this.createSanta();
            PBE.mainStage.focus = PBE.mainStage;
            _loc2_ = PBE.lookupComponentByName("game","ui") as UIComponent;
            if(!_loc2_)
            {
               BGE.log("ERROR: ui not found during rocket start");
               return;
            }
            _loc2_.updateRocketHealth();
            _loc2_.owner.addComponent(new CheckForEndingComponent(_loc2_.gameWindow),"ending");
            _loc2_.owner.addComponent(new CheckForLandingComponent(_loc2_.gameWindow),"landing");
            owner.removeComponent(this);
         }
         else
         {
            this.startCount.nextFrame();
         }
      }
      
      private function createSanta() : void
      {
         var _loc2_:IEntity = null;
         var _loc1_:int = GameSettings.SANTA_CHANCE;
         if(GameStatistic(RocketInfo.info.statictic).santa.getValue() == 0)
         {
            _loc1_ = 100;
         }
         if(int(Math.random() * 100) > _loc1_)
         {
            return;
         }
         _loc2_ = PBE.allocateEntity();
         var _loc3_:MovieClip = new SantaImg();
         _loc3_.gotoAndStop(1);
         var _loc4_:Box2DSpatialComponent = new Box2DSpatialComponent();
         var _loc5_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         _loc4_.spatialManager = _loc5_;
         var _loc6_:CircleCollisionShape = new CircleCollisionShape();
         _loc6_.radius = _loc3_.width / _loc3_.height;
         _loc4_.collisionShapes = [_loc6_];
         _loc4_.canRotate = false;
         _loc4_.canSleep = false;
         _loc4_.size = new Point(_loc3_.width,_loc3_.height);
         _loc2_.addComponent(_loc4_,"Spatial");
         var _loc7_:DisplayObjectRenderer = new DisplayObjectRenderer();
         _loc7_.positionProperty = new PropertyReference("@Spatial.position");
         _loc7_.rotationProperty = new PropertyReference("@Spatial.rotation");
         _loc7_.scene = PBE.scene;
         _loc7_.layerIndex = GameSettings.LAYER_OBJECT;
         _loc7_.displayObject = _loc3_;
         _loc2_.addComponent(_loc7_,"Render");
         var _loc8_:SantaComponent = new SantaComponent();
         _loc2_.addComponent(_loc8_,"Santa");
         var _loc9_:SantaSoundComponent = new SantaSoundComponent();
         _loc2_.addComponent(_loc9_,"Snd");
         if(GameBuilder.isRadarOn)
         {
            _loc2_.addComponent(new RegisterToRadarComponent(RadarObject.UNKNOWN),"reg");
         }
         var _loc10_:Point = new Point();
         _loc10_.x = (-0.5 + Math.random()) * GameSettings.SANTA_RAND_WIDTH * 2;
         _loc10_.y = GameSettings.SANTA_RAND_HEIGHT.x + Math.random() * (GameSettings.SANTA_RAND_HEIGHT.y - GameSettings.SANTA_RAND_HEIGHT.x);
         _loc4_.position = _loc10_;
         _loc2_.initialize("Santa");
      }
   }
}

