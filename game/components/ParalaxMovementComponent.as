package game.components
{
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import flash.geom.Point;
   
   public class ParalaxMovementComponent extends TickedComponent
   {
      
      public var _modX:Number;
      
      public var _modY:Number;
      
      protected var _maxShiftX:int;
      
      protected var _maxShiftY:int;
      
      protected var pos:Point;
      
      public function ParalaxMovementComponent(param1:Number = 1, param2:Number = 1, param3:int = 2147483647, param4:int = 2147483647)
      {
         super();
         this._modX = param1;
         this._modY = param2;
         this.pos = new Point();
         this._maxShiftX = param3;
         this._maxShiftY = param4;
      }
      
      override public function onTick(param1:Number) : void
      {
         super.onTick(param1);
         var _loc2_:Point = PBE.scene.position;
         var _loc3_:DisplayContainerRenderer = DisplayContainerRenderer(owner.lookupComponentByName("Img"));
         this.pos.x = -_loc2_.x * this._modX;
         this.pos.y = -_loc2_.y * this._modY;
         _loc3_.position = this.pos;
      }
      
      public function getLocalPos() : Point
      {
         var _loc1_:Point = PBE.scene.position;
         return new Point(_loc1_.x - _loc1_.x * this._modX,_loc1_.y - _loc1_.y * this._modY);
      }
   }
}

