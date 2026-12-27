package game.components
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import flash.geom.Point;
   import game.components.gui.UIComponent;
   
   public class UFOHelpComponent extends TickedComponent
   {
      
      public function UFOHelpComponent()
      {
         super();
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:UIComponent = null;
         super.onTick(param1);
         var _loc2_:Box2DSpatialComponent = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         var _loc3_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         if(Boolean(_loc3_) && Boolean(_loc2_))
         {
            _loc4_ = Point.distance(_loc3_.position,_loc2_.position);
            if(_loc4_ < 350)
            {
               _loc5_ = PBE.lookupComponentByName("game","ui") as UIComponent;
               if(_loc5_)
               {
                  _loc5_.showHelp("ufo");
               }
               owner.removeComponent(this);
            }
         }
      }
   }
}

