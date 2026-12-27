package game.components
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.rendering2D.SimpleSpatialComponent;
   import flash.geom.Point;
   import settings.GameSettings;
   import upg_ach_game.BGE;
   
   public class DeleteOnLeavingZoneComponent extends TickedComponent
   {
      
      public function DeleteOnLeavingZoneComponent()
      {
         super();
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:Point = null;
         var _loc3_:Point = null;
         var _loc4_:Box2DSpatialComponent = null;
         var _loc5_:SimpleSpatialComponent = null;
         if(owner)
         {
            _loc4_ = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
            if(_loc4_)
            {
               _loc2_ = _loc4_.position;
            }
            else
            {
               _loc5_ = owner.lookupComponentByName("Spatial") as SimpleSpatialComponent;
               if(!_loc5_)
               {
                  BGE.log("КАКОГО ХУЯ ОН ЗАПУСТИЛСЯ, Я ЖЕ УДАЛИЛ ЕГО ИЗ БЛЯДСКОЙ СУЩНОСТИ!" + this.name + "  owner=" + owner.name);
                  return;
               }
               _loc2_ = _loc5_.position;
            }
            _loc3_ = PBE.scene.position;
            _loc2_.x += _loc3_.x;
            _loc2_.y += _loc3_.y;
            if(Math.abs(_loc2_.x) > GameSettings.DELETE_DISTANCE || Math.abs(_loc2_.y) > GameSettings.DELETE_DISTANCE)
            {
               EntityDestroyerComponent(PBE.nameManager.lookupComponentByName("game","destroyer")).addEntity(owner.name);
               owner.removeComponent(this);
            }
         }
         else
         {
            BGE.log("КАКОГО ХУЯ ОН ЗАПУСТИЛСЯ, Я ЖЕ УДАЛИЛ ЕГО БЛЯ! " + this.name + " owner=" + owner.name);
         }
      }
   }
}

