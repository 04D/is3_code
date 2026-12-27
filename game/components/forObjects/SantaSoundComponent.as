package game.components.forObjects
{
   import com.bglabs.engine.sound.SoundHandler;
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.AnimatedComponent;
   import flash.geom.Point;
   import lib.sounds.SantaHoHoSnd;
   import settings.GameSettings;
   
   public class SantaSoundComponent extends AnimatedComponent
   {
      
      protected var _playCount:int;
      
      protected var _delay:int;
      
      public function SantaSoundComponent()
      {
         super();
         this._delay = 150;
         this._playCount = 30;
      }
      
      override public function onFrame(param1:Number) : void
      {
         var _loc2_:Box2DSpatialComponent = null;
         var _loc3_:Box2DSpatialComponent = null;
         var _loc4_:Point = null;
         var _loc5_:Point = null;
         var _loc6_:Point = null;
         var _loc7_:SoundHandler = null;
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
                  --this._playCount;
                  if(this._playCount < 0)
                  {
                     _loc7_ = SoundManager.instance.add(new SantaHoHoSnd(),SoundManager.SFX);
                     _loc7_.play();
                     _loc7_.volume = (GameSettings.SOUNDS_DIST - _loc6_.length) / GameSettings.SOUNDS_DIST;
                     _loc7_.soundTransform.pan = (_loc4_.x - _loc5_.x) / GameSettings.SOUNDS_DIST;
                     this._playCount = this._delay;
                  }
               }
            }
         }
      }
   }
}

