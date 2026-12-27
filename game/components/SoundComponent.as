package game.components
{
   import com.bglabs.engine.sound.SoundHandler;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.AnimatedComponent;
   import flash.geom.Point;
   import settings.GameSettings;
   
   public class SoundComponent extends AnimatedComponent
   {
      
      protected var _sound:SoundHandler;
      
      public function SoundComponent(param1:SoundHandler)
      {
         super();
         this._sound = param1;
         this._sound.stop();
      }
      
      override public function onFrame(param1:Number) : void
      {
         var _loc2_:Box2DSpatialComponent = null;
         var _loc3_:Box2DSpatialComponent = null;
         var _loc4_:Point = null;
         var _loc5_:Point = null;
         var _loc6_:Point = null;
         if(owner)
         {
            _loc2_ = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
            _loc3_ = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
            if(Boolean(_loc2_) && Boolean(_loc3_))
            {
               _loc4_ = _loc2_.position;
               _loc5_ = _loc3_.position;
               _loc6_ = new Point(_loc4_.x - _loc5_.x,_loc4_.y - _loc5_.y);
               if(_loc6_.length < GameSettings.SOUNDS_DIST)
               {
                  this._sound.play();
                  this._sound.volume = (GameSettings.SOUNDS_DIST - _loc6_.length) / GameSettings.SOUNDS_DIST;
                  this._sound.soundTransform.pan = (_loc4_.x - _loc5_.x) / GameSettings.SOUNDS_DIST;
               }
               else
               {
                  this._sound.stop();
               }
            }
         }
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         this._sound.clear();
         this._sound = null;
      }
   }
}

