package com.bglabs.particle
{
   import flash.geom.Point;
   import idv.cjcat.stardust.common.clocks.Clock;
   import idv.cjcat.stardust.twoD.emitters.Emitter2D;
   import idv.cjcat.stardust.twoD.zones.SinglePoint;
   
   public class StardusEmitter extends Emitter2D
   {
      
      private var _point:SinglePoint = new SinglePoint();
      
      public function StardusEmitter(param1:Clock = null)
      {
         super(param1);
      }
      
      public function get position() : Point
      {
         return new Point(this._point.x,this._point.y);
      }
      
      public function set position(param1:Point) : void
      {
         this._point.x = param1.x;
         this._point.y = param1.y;
      }
      
      public function get singlePoint() : SinglePoint
      {
         return this._point;
      }
      
      public function set singlePoint(param1:SinglePoint) : void
      {
         this._point = param1;
      }
      
      public function start() : void
      {
         active = true;
      }
      
      public function stop() : void
      {
         active = false;
      }
   }
}

