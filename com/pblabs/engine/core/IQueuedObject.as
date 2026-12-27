package com.pblabs.engine.core
{
   public interface IQueuedObject extends IPrioritizable
   {
      
      function get nextThinkTime() : Number;
      
      function get nextThinkCallback() : Function;
   }
}

