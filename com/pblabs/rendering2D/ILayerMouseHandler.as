package com.pblabs.rendering2D
{
   import com.pblabs.engine.core.ObjectType;
   import flash.geom.Point;
   
   public interface ILayerMouseHandler
   {
      
      function getRenderersUnderPoint(param1:Point, param2:ObjectType, param3:Array) : void;
   }
}

