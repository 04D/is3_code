package com.bglabs.engine.sound
{
   import flash.media.Sound;
   
   public class NamedSoundHandler extends SoundHandler
   {
      
      protected var _name:String;
      
      public function NamedSoundHandler(param1:String, param2:Sound, param3:Number = 0, param4:int = 0, param5:Number = 1)
      {
         this._name = param1;
         super(param2,param3,param4,param5);
      }
      
      override public function clear() : void
      {
         SoundManager.instance.removeNamedSound(this._name);
         super.clear();
      }
      
      public function get name() : String
      {
         return this._name;
      }
   }
}

