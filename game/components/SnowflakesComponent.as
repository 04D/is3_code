package game.components
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.core.ITickedObject;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class SnowflakesComponent extends DisplayObjectRenderer implements ITickedObject
   {
      
      private static var _tempPoint:Point = new Point();
      
      public const LENGHT:Number = 800;
      
      public const MAX_NUM:uint = 50;
      
      private var _snowflakes:Vector.<Snowflake> = new Vector.<Snowflake>();
      
      private var _point:Point = new Point();
      
      public function SnowflakesComponent()
      {
         super();
         var _loc1_:Sprite = new Sprite();
         this._snowflakes.fixed = false;
         this._snowflakes.length = this.MAX_NUM;
         this._snowflakes.fixed = true;
         var _loc2_:int = 0;
         while(_loc2_ < this.MAX_NUM)
         {
            this._snowflakes[_loc2_] = new Snowflake();
            _loc1_.addChild(this._snowflakes[_loc2_].img);
            _loc2_++;
         }
         displayObject = _loc1_;
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         PBE.processManager.removeTickedObject(this);
      }
      
      override protected function onAdd() : void
      {
         var _loc1_:Snowflake = null;
         super.onAdd();
         PBE.processManager.addTickedObject(this);
         var _loc2_:int = 0;
         while(_loc2_ < this.MAX_NUM)
         {
            _loc1_ = this._snowflakes[_loc2_];
            this.initSnowflake(_loc1_);
            _tempPoint.x = -0.5 + Math.random();
            _tempPoint.y = -0.5 + Math.random();
            _tempPoint.normalize(this.LENGHT * Math.random());
            _loc1_.img.x = _tempPoint.x;
            _loc1_.img.y = _tempPoint.y;
            _loc2_++;
         }
      }
      
      private function initSnowflake(param1:Snowflake) : void
      {
         _tempPoint.x = -0.5 + Math.random();
         _tempPoint.y = -0.5 + Math.random();
         _tempPoint.normalize(this.LENGHT);
         param1.img.x = _tempPoint.x + this._point.x;
         param1.img.y = _tempPoint.y + this._point.y;
         param1.img.scaleX = param1.img.scaleY = 0.5 + Math.random() * 0.3;
         param1.img.alpha = Math.random();
         param1.speed = 10 + Math.random() * 100;
      }
      
      public function onTick(param1:Number) : void
      {
         var _loc3_:Snowflake = null;
         var _loc2_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         this._point = _loc2_.position;
         var _loc4_:int = 0;
         while(_loc4_ < this.MAX_NUM)
         {
            _loc3_ = this._snowflakes[_loc4_];
            _loc3_.img.y += _loc3_.speed * param1;
            if(Point.distance(this._point,_loc3_.position) > this.LENGHT)
            {
               this.initSnowflake(_loc3_);
            }
            _loc4_++;
         }
      }
   }
}

import flash.display.DisplayObject;
import flash.display.Shape;
import flash.geom.Point;

class Snowflake
{
   
   private static var _position:Point = new Point();
   
   public var speed:Number;
   
   public var img:DisplayObject;
   
   public function Snowflake()
   {
      super();
      var _loc1_:Shape = new Shape();
      _loc1_.graphics.beginFill(16777215,1);
      _loc1_.graphics.drawCircle(0,0,5);
      _loc1_.graphics.endFill();
      this.img = _loc1_;
   }
   
   public function get position() : Point
   {
      _position.x = this.img.x;
      _position.y = this.img.y;
      return _position;
   }
}
