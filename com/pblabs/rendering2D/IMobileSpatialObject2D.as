package com.pblabs.rendering2D
{
   import flash.geom.Point;
   
   public interface IMobileSpatialObject2D extends ISpatialObject2D
   {
      
      function get position() : Point;
      
      function set position(param1:Point) : void;
      
      function get rotation() : Number;
      
      function set rotation(param1:Number) : void;
      
      function get size() : Point;
      
      function set size(param1:Point) : void;
   }
}

