package com.pblabs.screens
{
   public interface IScreen
   {
      
      function onShow() : void;
      
      function onHide() : void;
      
      function onFrame(param1:Number) : void;
      
      function onTick(param1:Number) : void;
   }
}

