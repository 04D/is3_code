package game.components.forObjects
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.builders.BonusBuilder;
   import game.components.DeleteOnLeavingZoneComponent;
   
   public class UFORunComponent extends TickedComponent
   {
      
      protected var _count:int;
      
      protected var rotationSpeed:Number = 4;
      
      protected var _speed:Number;
      
      protected var _delay:int;
      
      protected var _dispObj:MovieClip;
      
      public function UFORunComponent(param1:Number, param2:int)
      {
         super();
         this._speed = param1;
         this._delay = param2;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         this._count = 0;
         var _loc1_:DisplayObjectRenderer = owner.lookupComponentByName("Render") as DisplayObjectRenderer;
         if(_loc1_)
         {
            this._dispObj = _loc1_.displayObject as MovieClip;
         }
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc6_:Point = null;
         var _loc7_:Boolean = false;
         var _loc8_:MovieClip = null;
         super.onTick(param1);
         if(!owner)
         {
            return;
         }
         var _loc2_:Box2DSpatialComponent = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         var _loc3_:UFOHPComponent = owner.lookupComponentByName("hp") as UFOHPComponent;
         if(!_loc2_ || !_loc3_)
         {
            return;
         }
         var _loc4_:Number = _loc2_.angularVelocity;
         var _loc5_:Number = _loc2_.rotation;
         if(_loc4_ > 0)
         {
            _loc4_ *= 0.97;
         }
         if(_loc5_ != 0)
         {
            if(_loc5_ >= 360)
            {
               _loc5_ -= 360;
            }
            else if(_loc5_ <= -360)
            {
               _loc5_ += 360;
            }
            if(_loc5_ < 1 && _loc5_ > -1 && _loc4_ < 1 && _loc4_ > -1)
            {
               _loc5_ = 0;
               _loc4_ = 0;
            }
            if(_loc5_ < 0)
            {
               _loc4_ += this.rotationSpeed * Math.max(-_loc5_ / 15,1);
            }
            else if(_loc5_ > 0)
            {
               _loc4_ -= this.rotationSpeed * Math.max(_loc5_ / 15,1);
            }
         }
         _loc2_.angularVelocity = _loc4_;
         _loc2_.rotation = _loc5_;
         if(_loc5_ >= 15 || _loc5_ <= -15)
         {
            _loc6_ = _loc2_.linearVelocity;
            _loc6_.y = -this._speed * 0.3;
            _loc2_.linearVelocity = _loc6_;
            return;
         }
         _loc6_ = _loc2_.linearVelocity;
         _loc6_.y = -this._speed;
         ++this._count;
         if(this._count > this._delay)
         {
            _loc7_ = Math.random() < 0.33;
            if(_loc7_)
            {
               --_loc3_.giftsLeft;
               BonusBuilder.instance.createBonus("GiftUFO" + String(_loc3_.giftsTypes[_loc3_.giftsLeft] + 1),_loc2_.position);
               if(this._dispObj)
               {
                  _loc8_ = this._dispObj["gift_" + String(_loc3_.giftsLeft)] as MovieClip;
                  if(_loc8_)
                  {
                     _loc8_.visible = false;
                  }
               }
            }
            else
            {
               BonusBuilder.instance.createBonus("bns.Money1Img",_loc2_.position);
            }
            this._count = 0;
            if(_loc3_.giftsLeft <= 0)
            {
               this._count = int.MIN_VALUE;
               owner.addComponent(new DeleteOnLeavingZoneComponent(),"delComp");
            }
            if(Math.random() < 0.5)
            {
               _loc6_.x = -this._speed * 0.5;
            }
            else
            {
               _loc6_.x = this._speed * 0.5;
            }
         }
         _loc2_.linearVelocity = _loc6_;
      }
   }
}

