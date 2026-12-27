package game.components
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.rendering2D.SimpleSpatialComponent;
   import game.components.gui.RadarComponent;
   import game.components.gui.RadarObject;
   
   public class RegisterToRadarComponent extends TickedComponent
   {
      
      protected var _radarObj:RadarObject;
      
      public function RegisterToRadarComponent(param1:int)
      {
         super();
         this._radarObj = new RadarObject();
         this._radarObj.type = param1;
      }
      
      public function changeType(param1:int) : void
      {
         this._radarObj.type = param1;
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc3_:SimpleSpatialComponent = null;
         super.onTick(param1);
         if(!owner)
         {
            return;
         }
         var _loc2_:Box2DSpatialComponent = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         if(_loc2_)
         {
            this._radarObj.position = _loc2_.position;
         }
         else
         {
            _loc3_ = owner.lookupComponentByName("Spatial") as SimpleSpatialComponent;
            if(!_loc3_)
            {
               return;
            }
            this._radarObj.position = _loc3_.position;
         }
         RadarComponent.objects.push(this._radarObj);
      }
   }
}

