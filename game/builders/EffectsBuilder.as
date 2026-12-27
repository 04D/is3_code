package game.builders
{
   import com.pblabs.box2D.Box2DManagerComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.IEntity;
   import com.pblabs.engine.entity.PropertyReference;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import com.pblabs.rendering2D.SimpleSpatialComponent;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.EffectComponent;
   import settings.GameSettings;
   
   public class EffectsBuilder
   {
      
      protected static var _enum:int = 0;
      
      public function EffectsBuilder()
      {
         super();
      }
      
      protected static function get next() : String
      {
         return String(_enum++);
      }
      
      public static function createEffect(param1:MovieClip, param2:Point) : void
      {
         var _loc3_:Box2DManagerComponent = PBE.nameManager.lookupComponentByName("Physic","Manager") as Box2DManagerComponent;
         var _loc4_:IEntity = PBE.allocateEntity();
         var _loc5_:DisplayObjectRenderer = new DisplayObjectRenderer();
         param1.stop();
         _loc5_.displayObject = param1;
         _loc5_.scene = PBE.scene;
         _loc5_.layerIndex = GameSettings.LAYER_EFFECTS;
         var _loc6_:SimpleSpatialComponent = new SimpleSpatialComponent();
         _loc4_.addComponent(_loc5_,"render");
         _loc4_.addComponent(_loc6_,"Spatial");
         _loc5_.positionProperty = new PropertyReference("@Spatial.position");
         _loc5_.rotationProperty = new PropertyReference("@Spatial.rotation");
         _loc4_.addComponent(new EffectComponent(),"eff");
         _loc6_.position = param2;
         _loc4_.initialize("ef" + next);
      }
   }
}

