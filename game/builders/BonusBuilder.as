package game.builders
{
   import com.bglabs.display.BitmapHolder;
   import com.bglabs.engine.BitmapDataLibrary;
   import com.pblabs.box2D.Box2DManagerComponent;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.box2D.CircleCollisionShape;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.IEntity;
   import com.pblabs.engine.entity.PropertyReference;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.components.RegisterToRadarComponent;
   import game.components.forBonuses.BonusArrowComponent;
   import game.components.forBonuses.BonusBFuelComponent;
   import game.components.forBonuses.BonusComponent;
   import game.components.forBonuses.BonusFuelComponent;
   import game.components.forBonuses.BonusGiftComponent;
   import game.components.forBonuses.BonusMoneyComponent;
   import game.components.forBonuses.BonusRepairComponent;
   import game.components.forBonuses.SpeedRaceBonusComponent;
   import game.components.forHelp.IngHelpComponent;
   import game.components.gui.RadarObject;
   import info.GameStatistic;
   import info.IngameHelpManager;
   import info.RocketInfo;
   import info.parts.PartStats;
   import lib.SpeedRaceSpeedDownImg;
   import lib.SpeedRaceSpeedUpimg;
   import lib.arrows.SpeedDownPointerImg;
   import lib.arrows.SpeedUpPointerImg;
   import settings.GameSettings;
   import upg_ach_game.BGE;
   
   public class BonusBuilder
   {
      
      protected static var _instance:BonusBuilder;
      
      private static const TYPE_MONEY:int = 0;
      
      private static const TYPE_FUEL:int = 1;
      
      private static const TYPE_REPAIR:int = 2;
      
      private static const TYPE_B_FUEL:int = 3;
      
      private static const TYPE_GIFT:int = 4;
      
      public static const SP_RACE_SPEED_UP:int = 0;
      
      public static const SP_RACE_SPEED_DOWN:int = 1;
      
      public var bonuses:Dictionary;
      
      private var __next:int = 0;
      
      public function BonusBuilder()
      {
         super();
         this.bonuses = new Dictionary();
         this.bonuses["Gift1"] = {
            "func":this._createBonus,
            "img":"bns.Gift1Img",
            "type":TYPE_GIFT,
            "send":GameStatistic.GIFT_1,
            "power":1
         };
         this.bonuses["Gift2"] = {
            "func":this._createBonus,
            "img":"bns.Gift2Img",
            "type":TYPE_GIFT,
            "send":GameStatistic.GIFT_2,
            "power":2
         };
         this.bonuses["Gift3"] = {
            "func":this._createBonus,
            "img":"bns.Gift3Img",
            "type":TYPE_GIFT,
            "send":GameStatistic.GIFT_3,
            "power":3
         };
         this.bonuses["Gift4"] = {
            "func":this._createBonus,
            "img":"bns.Gift4Img",
            "type":TYPE_GIFT,
            "send":GameStatistic.GIFT_4,
            "power":5
         };
         this.bonuses["GiftUFO1"] = {
            "func":this._createBonus,
            "img":"bns.Gift1Img",
            "type":TYPE_GIFT,
            "send":GameStatistic.GIFT_1,
            "power":1,
            "ufo":1
         };
         this.bonuses["GiftUFO2"] = {
            "func":this._createBonus,
            "img":"bns.Gift2Img",
            "type":TYPE_GIFT,
            "send":GameStatistic.GIFT_2,
            "power":2,
            "ufo":1
         };
         this.bonuses["GiftUFO3"] = {
            "func":this._createBonus,
            "img":"bns.Gift3Img",
            "type":TYPE_GIFT,
            "send":GameStatistic.GIFT_3,
            "power":3,
            "ufo":1
         };
         this.bonuses["GiftUFO4"] = {
            "func":this._createBonus,
            "img":"bns.Gift4Img",
            "type":TYPE_GIFT,
            "send":GameStatistic.GIFT_4,
            "power":5,
            "ufo":1
         };
         this.bonuses["bns.Money1Img"] = {
            "func":this._createBonus,
            "img":"bns.Money1Img",
            "type":TYPE_MONEY,
            "send":GameStatistic.SWEETS_1,
            "power":1
         };
         this.bonuses["bns.Money2Img"] = {
            "func":this._createBonus,
            "img":"bns.Money2Img",
            "type":TYPE_MONEY,
            "send":GameStatistic.SWEETS_2,
            "power":3
         };
         this.bonuses["bns.Money3Img"] = {
            "func":this._createBonus,
            "img":"bns.Money3Img",
            "type":TYPE_MONEY,
            "send":GameStatistic.SWEETS_3,
            "power":10
         };
         this.bonuses["bns.Money4Img"] = {
            "func":this._createBonus,
            "img":"bns.Money4Img",
            "type":TYPE_MONEY,
            "send":GameStatistic.SWEETS_4,
            "power":20
         };
         this.bonuses["bns.Money5Img"] = {
            "func":this._createBonus,
            "img":"bns.Money5Img",
            "type":TYPE_MONEY,
            "send":GameStatistic.SWEETS_5,
            "power":30
         };
         this.bonuses["bns.SFuelImg"] = {
            "func":this._createBonus,
            "img":"bns.SFuelImg",
            "type":TYPE_FUEL,
            "send":GameStatistic.FUEL_GATHERED,
            "power":40
         };
         this.bonuses["bns.BFuelImg"] = {
            "func":this._createBonus,
            "img":"bns.BFuelImg",
            "type":TYPE_B_FUEL,
            "send":GameStatistic.FUEL_GATHERED,
            "power":40
         };
         this.bonuses["bns.MFuelImg"] = {
            "func":this._createBonus,
            "img":"bns.MFuelImg",
            "type":TYPE_FUEL,
            "send":GameStatistic.FUEL_GATHERED,
            "power":40
         };
         this.bonuses["bns.RepairImg"] = {
            "func":this._createBonus,
            "img":"bns.RepairImg",
            "type":TYPE_REPAIR,
            "send":GameStatistic.REPAIR_GATHERED,
            "power":200
         };
      }
      
      public static function get instance() : BonusBuilder
      {
         if(_instance == null)
         {
            _instance = new BonusBuilder();
         }
         return _instance;
      }
      
      public function prepair() : void
      {
         this._checkForIngameHelp("Gift1",IngameHelpManager.GIFT1);
         this._checkForIngameHelp("Gift2",IngameHelpManager.GIFT2);
         this._checkForIngameHelp("Gift3",IngameHelpManager.GIFT3);
         this._checkForIngameHelp("Gift4",IngameHelpManager.GIFT4);
         this._checkForIngameHelp("GiftUFO1",IngameHelpManager.GIFT1);
         this._checkForIngameHelp("GiftUFO2",IngameHelpManager.GIFT2);
         this._checkForIngameHelp("GiftUFO3",IngameHelpManager.GIFT3);
         this._checkForIngameHelp("GiftUFO4",IngameHelpManager.GIFT4);
         this._checkForIngameHelp("bns.Money1Img",IngameHelpManager.MONEY1);
         this._checkForIngameHelp("bns.Money2Img",IngameHelpManager.MONEY2);
         this._checkForIngameHelp("bns.Money3Img",IngameHelpManager.MONEY3);
         this._checkForIngameHelp("bns.Money4Img",IngameHelpManager.MONEY4);
         this._checkForIngameHelp("bns.Money5Img",IngameHelpManager.MONEY5);
         this._checkForIngameHelp("bns.MFuelImg",IngameHelpManager.FUEL);
         this._checkForIngameHelp("bns.BFuelImg",IngameHelpManager.BFUEL);
         this._checkForIngameHelp("bns.RepairImg",IngameHelpManager.REPAIR);
      }
      
      protected function _checkForIngameHelp(param1:String, param2:String) : void
      {
         if(RocketInfo.info.ingHelp.data[param2])
         {
            if(this.bonuses[param1].ingHelp)
            {
               delete this.bonuses[param1].ingHelp;
            }
         }
         else if(!this.bonuses[param1].ingHelp)
         {
            this.bonuses[param1].ingHelp = param2;
         }
      }
      
      public function getBonusesList() : Vector.<String>
      {
         var _loc2_:String = null;
         var _loc1_:Vector.<String> = new Vector.<String>();
         for(_loc2_ in this.bonuses)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function createSpeedRaceBonus(param1:int, param2:Point) : IEntity
      {
         var _loc3_:Bitmap = null;
         var _loc4_:MovieClip = null;
         var _loc5_:int = 0;
         var _loc6_:SpeedRaceBonusComponent = new SpeedRaceBonusComponent();
         _loc6_.type = param1;
         switch(param1)
         {
            case SP_RACE_SPEED_UP:
               _loc3_ = new Bitmap(new SpeedRaceSpeedUpimg());
               _loc4_ = new SpeedUpPointerImg();
               _loc5_ = RadarObject.SPEED_UP;
               break;
            case SP_RACE_SPEED_DOWN:
               _loc3_ = new Bitmap(new SpeedRaceSpeedDownImg());
               _loc4_ = new SpeedDownPointerImg();
               _loc5_ = RadarObject.SHOCK;
         }
         var _loc7_:IEntity = PBE.allocateEntity();
         _loc7_.addComponent(_loc6_,"bonus");
         var _loc8_:Box2DSpatialComponent = new Box2DSpatialComponent();
         var _loc9_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         _loc8_.spatialManager = _loc9_;
         var _loc10_:CircleCollisionShape = new CircleCollisionShape();
         _loc10_.radius = 0.8;
         _loc10_.offset = new Point(1,1);
         _loc10_.isTrigger = true;
         _loc8_.collisionShapes = [_loc10_];
         _loc8_.size = new Point(_loc3_.width,_loc3_.height);
         _loc8_.position = param2;
         _loc8_.canMove = false;
         _loc8_.canRotate = false;
         _loc7_.addComponent(_loc8_,"Spatial");
         var _loc11_:DisplayObjectRenderer = new DisplayObjectRenderer();
         _loc11_.scene = PBE.scene;
         _loc11_.layerIndex = GameSettings.LAYER_OBJECT;
         _loc11_.displayObject = _loc3_;
         _loc7_.addComponent(_loc11_,"Render");
         _loc11_.positionProperty = new PropertyReference("@Spatial.position");
         var _loc12_:BonusArrowComponent = new BonusArrowComponent();
         _loc4_.stop();
         _loc12_.displayObject = new Sprite();
         _loc12_.container.addChild(_loc4_);
         _loc12_.arrow = _loc4_;
         _loc4_.y = _loc3_.height * 0.5;
         _loc12_.layerIndex = GameSettings.LAYER_EFFECTS;
         _loc12_.scene = PBE.scene;
         _loc12_.positionProperty = new PropertyReference("@Spatial.position");
         _loc7_.addComponent(_loc12_,"arrow");
         if(PBE.lookupComponentByName("game","radar"))
         {
            _loc7_.addComponent(new RegisterToRadarComponent(_loc5_),"reg");
         }
         _loc7_.initialize("vbonus" + this._next);
         return _loc7_;
      }
      
      public function createBonus(param1:String, param2:Point, param3:Boolean = false) : IEntity
      {
         if(this.bonuses[param1] == null)
         {
            return null;
         }
         var _loc4_:Object = this.bonuses[param1];
         var _loc5_:Function = _loc4_.func;
         var _loc6_:IEntity = _loc5_(_loc4_,param3);
         var _loc7_:Box2DSpatialComponent = _loc6_.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         var _loc8_:DisplayObjectRenderer = _loc6_.lookupComponentByName("Render") as DisplayObjectRenderer;
         _loc7_.position = param2;
         _loc8_.position = param2;
         _loc6_.initialize("bonus" + this._next);
         if(_loc4_.ingHelp)
         {
            _loc6_.addComponent(IngHelpComponent.create(_loc4_.ingHelp),"help");
         }
         return _loc6_;
      }
      
      private function _createBonus(param1:Object, param2:Boolean = false) : IEntity
      {
         var _loc9_:int = 0;
         var _loc10_:BonusComponent = null;
         var _loc3_:BitmapHolder = new BitmapHolder(BitmapDataLibrary.instance.getBtimapData(param1.img));
         var _loc4_:Point = new Point(_loc3_.width,_loc3_.height);
         if(param1.width != null)
         {
            _loc4_.x = param1.width;
         }
         if(param1.height != null)
         {
            _loc4_.y = param1.height;
         }
         var _loc5_:IEntity = PBE.allocateEntity();
         var _loc6_:Box2DSpatialComponent = new Box2DSpatialComponent();
         _loc6_.canMove = false;
         _loc6_.canRotate = false;
         _loc6_.spatialManager = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         _loc6_.size = _loc4_;
         var _loc7_:CircleCollisionShape = new CircleCollisionShape();
         _loc7_.density = 0;
         _loc7_.isTrigger = true;
         _loc6_.collisionShapes = [_loc7_];
         _loc5_.addComponent(_loc6_,"Spatial");
         var _loc8_:DisplayObjectRenderer = new DisplayObjectRenderer();
         _loc8_.scene = PBE.scene;
         _loc8_.layerIndex = GameSettings.LAYER_BONUSES;
         _loc8_.positionProperty = new PropertyReference("@Spatial.position");
         if(param1.img == null)
         {
            BGE.log("ERROR: image for the obstale is not set function: _createSimpleObst");
            return null;
         }
         _loc8_.displayObject = _loc3_;
         _loc3_.mouseChildren = false;
         _loc3_.mouseEnabled = false;
         _loc5_.addComponent(_loc8_,"Render");
         if(param1.power == null)
         {
            BGE.log("ERROR: bonus power is not set");
         }
         switch(param1.type)
         {
            case TYPE_MONEY:
               _loc10_ = new BonusMoneyComponent(param1.power);
               _loc9_ = RadarObject.MONEY;
               break;
            case TYPE_FUEL:
               _loc10_ = new BonusFuelComponent(param1.power * RocketInfo.info.parts.getStatValue(PartStats.REFUELING,1));
               _loc9_ = RadarObject.FUEL;
               break;
            case TYPE_REPAIR:
               _loc10_ = new BonusRepairComponent(param1.power * RocketInfo.info.parts.getStatValue(PartStats.REPAIR,1));
               _loc9_ = RadarObject.REPAIR;
               break;
            case TYPE_GIFT:
               if(param1.ufo)
               {
                  _loc10_ = new BonusGiftComponent(param1.power,true);
               }
               else
               {
                  _loc10_ = new BonusGiftComponent(param1.power);
               }
               _loc9_ = RadarObject.GIFT;
               break;
            case TYPE_B_FUEL:
               _loc10_ = new BonusBFuelComponent(param1.power * RocketInfo.info.parts.getStatValue(PartStats.B_REFUELING,1));
               _loc9_ = RadarObject.FUEL;
               break;
            default:
               BGE.log("ERROR: bonus type not set");
         }
         if(param1.send)
         {
            _loc10_.sendStat = param1.send;
         }
         _loc5_.addComponent(_loc10_,"bonus");
         if(GameBuilder.isRadarOn && _loc9_ != RadarObject.MONEY)
         {
            _loc5_.addComponent(new RegisterToRadarComponent(_loc9_),"reg");
         }
         return _loc5_;
      }
      
      private function get _next() : String
      {
         ++this.__next;
         return String(this.__next);
      }
   }
}

