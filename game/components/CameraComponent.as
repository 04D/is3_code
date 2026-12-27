package game.components
{
   import Box2D.Common.Math.b2Vec2;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import flash.geom.Point;
   import game.builders.RocketBuilder;
   import game.events.GameEvent;
   import settings.GameSettings;
   import upg_ach_game.BGE;
   
   public class CameraComponent extends TickedComponent
   {
      
      protected var _position:Point;
      
      public var minPosShift:Number = 0;
      
      public var moveToHead:Boolean = false;
      
      public var moveFromBody:Boolean = false;
      
      protected var _moveOffset:Point;
      
      protected var _offsetLenght:Number;
      
      protected var _progress:Number = 0;
      
      public var offsetY:Number;
      
      public function CameraComponent()
      {
         super();
         this._position = new Point();
         this.offsetY = GameSettings.CAMERA_Y_OFFSET;
      }
      
      public function initMoveFromBody(param1:Point) : void
      {
         this._moveOffset = param1;
         this._offsetLenght = this._moveOffset.length;
         this.moveFromBody = true;
         this._progress = 1;
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc7_:Point = null;
         var _loc8_:b2Vec2 = null;
         var _loc9_:b2Vec2 = null;
         var _loc10_:Point = null;
         var _loc11_:b2Vec2 = null;
         if(!owner)
         {
            return;
         }
         var _loc2_:Box2DSpatialComponent = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         var _loc3_:Point = _loc2_.position;
         var _loc5_:Point = new Point();
         if(!_loc2_)
         {
            return;
         }
         _loc5_ = _loc2_.linearVelocity;
         _loc4_ = _loc5_.length / (GameSettings.CAMERA_ZOOM_MOD + _loc5_.length);
         _loc5_.normalize(560 * _loc4_);
         PBE.scene.zoom = 1 - _loc4_;
         if(this.moveToHead)
         {
            this._progress += 0.1;
            if(RocketBuilder.headImg == null)
            {
               BGE.log("WARNING: headImg = null");
               this.moveToHead = false;
            }
            _loc7_ = new Point(0,RocketBuilder.headImg.y - RocketBuilder.headImg.height * (0.5 - GameSettings.HEAD_CENTER_OFFSET));
            _loc8_ = _loc2_.body.GetWorldPoint(new b2Vec2(_loc7_.x,_loc7_.y));
            _loc9_ = _loc2_.body.GetWorldCenter();
            _loc10_ = new Point(_loc8_.x - _loc9_.x,_loc8_.y - _loc9_.y);
            _loc10_.normalize(_loc10_.length * this._progress);
            this._position.x = -_loc3_.x - _loc10_.x + GameSettings.CAMERA_X_OFFSET - _loc5_.x;
            this._position.y = -_loc3_.y - _loc10_.y + this.offsetY - _loc5_.y;
            if(this._progress >= 1)
            {
               this.moveToHead = false;
               owner.eventDispatcher.dispatchEvent(new GameEvent(GameEvent.CAMERA_READY));
            }
         }
         else if(this.moveFromBody)
         {
            this._progress -= 0.01;
            if(this._progress <= 0)
            {
               this.moveFromBody = false;
               this._position.x = -_loc3_.x + GameSettings.CAMERA_X_OFFSET - _loc5_.x;
               this._position.y = -_loc3_.y + this.offsetY - _loc5_.y;
            }
            else
            {
               this._moveOffset.normalize(this._offsetLenght * this._progress);
               _loc11_ = _loc2_.body.GetWorldPoint(new b2Vec2(this._moveOffset.x,this._moveOffset.y));
               this._position.x = -_loc3_.x + _loc11_.x + GameSettings.CAMERA_X_OFFSET - _loc5_.x;
               this._position.y = -_loc3_.y + _loc11_.y + this.offsetY - _loc5_.y;
            }
         }
         else
         {
            this._position.x = -_loc3_.x + GameSettings.CAMERA_X_OFFSET - _loc5_.x;
            this._position.y = -_loc3_.y + this.offsetY - _loc5_.y;
         }
         var _loc6_:Number = (-270 + this.minPosShift) * (PBE.scene.zoom - 1);
         if(this._position.y < _loc6_)
         {
            this._position.y = _loc6_;
         }
         PBE.scene.position = this._position;
      }
      
      public function get position() : Point
      {
         return this._position;
      }
   }
}

