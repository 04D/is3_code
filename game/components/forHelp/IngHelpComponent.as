package game.components.forHelp
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.engine.entity.PropertyReference;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import info.IngameHelpManager;
   import info.RocketInfo;
   import settings.GameSettings;
   
   public class IngHelpComponent extends TickedComponent
   {
      
      protected var _type:String;
      
      protected var _shown:Boolean;
      
      public function IngHelpComponent(param1:String)
      {
         super();
         this._type = param1;
         this._shown = false;
      }
      
      public static function create(param1:String) : IngHelpComponent
      {
         switch(param1)
         {
            case IngameHelpManager.GIFT1:
            case IngameHelpManager.GIFT2:
            case IngameHelpManager.GIFT3:
            case IngameHelpManager.GIFT4:
            case IngameHelpManager.MONEY1:
            case IngameHelpManager.MONEY2:
            case IngameHelpManager.MONEY3:
            case IngameHelpManager.MONEY4:
            case IngameHelpManager.MONEY5:
            case IngameHelpManager.BFUEL:
            case IngameHelpManager.FUEL:
            case IngameHelpManager.REPAIR:
               return new PickupIngHelpComponent(param1);
            case IngameHelpManager.SPEEDUP:
               return new SpeedUpIngHelpComponent(param1);
            default:
               return new IngHelpComponent(param1);
         }
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         var _loc1_:DisplayObjectRenderer = new DisplayObjectRenderer();
         _loc1_.scene = PBE.scene;
         _loc1_.layerIndex = GameSettings.LAYER_ARROWS;
         var _loc2_:MovieClip = IngameHelpManager.createImg(this._type);
         _loc2_.mouseChildren = false;
         _loc2_.mouseEnabled = false;
         _loc2_.stop();
         _loc1_.displayObject = _loc2_;
         _loc1_.positionProperty = new PropertyReference("@Spatial.position");
         owner.addComponent(_loc1_,"helpImg");
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:Box2DSpatialComponent = null;
         var _loc5_:DisplayObjectRenderer = null;
         super.onTick(param1);
         if(this._shown)
         {
            return;
         }
         _loc2_ = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         var _loc3_:Point = _loc2_.position;
         var _loc4_:Rectangle = PBE.scene.sceneViewBounds;
         _loc4_.x += 20;
         _loc4_.y += 20;
         _loc4_.width -= 80;
         _loc4_.height -= 40;
         if(_loc4_.containsPoint(_loc3_))
         {
            _loc5_ = owner.lookupComponentByName("helpImg") as DisplayObjectRenderer;
            if(_loc5_)
            {
               _loc2_ = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
               if(_loc3_.x > _loc2_.position.x)
               {
                  MovieClip(_loc5_.displayObject).gotoAndPlay("left");
               }
               else
               {
                  MovieClip(_loc5_.displayObject).gotoAndPlay("right");
               }
               this.onActivation();
            }
            this._shown = true;
         }
      }
      
      protected function onActivation() : void
      {
         this.setHelpShown();
      }
      
      protected function setHelpShown() : void
      {
         RocketInfo.info.ingHelp.data[this._type] = true;
      }
   }
}

