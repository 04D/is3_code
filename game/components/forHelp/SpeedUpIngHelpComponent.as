package game.components.forHelp
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import flash.geom.Point;
   import game.components.SpeedUpComponent;
   import upg_ach_game.BGE;
   
   public class SpeedUpIngHelpComponent extends IngHelpComponent
   {
      
      public var _wasActivated:Boolean;
      
      public function SpeedUpIngHelpComponent(param1:String)
      {
         super(param1);
         this._wasActivated = false;
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:Point = null;
         var _loc3_:Point = null;
         var _loc5_:Number = NaN;
         super.onTick(param1);
         if(this._wasActivated)
         {
            return;
         }
         if(!owner)
         {
            return;
         }
         var _loc4_:Box2DSpatialComponent = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         if(!_loc4_)
         {
            BGE.log("WARNING: spatial is not found in SpeedUpComponent");
            return;
         }
         _loc2_ = _loc4_.position;
         _loc4_ = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         if(!_loc4_)
         {
            BGE.log("WARNING: rocket spatial is not found in SpeedUpComponent");
            return;
         }
         _loc3_ = _loc4_.position;
         _loc3_.x -= _loc2_.x;
         _loc3_.y -= _loc2_.y + 40;
         if(_loc3_.x > -SpeedUpComponent.WIDTH && _loc3_.x < SpeedUpComponent.WIDTH && _loc3_.y > -SpeedUpComponent.HEIGHT && _loc3_.y < 0)
         {
            setHelpShown();
            this._wasActivated = true;
         }
      }
   }
}

