package com.bglabs.engine.sound
{
   public class SoundCategory
   {
      
      protected var _sounds:Vector.<SoundHandler>;
      
      protected var _volume:Number;
      
      protected var _isPlaying:Boolean;
      
      protected var _mute:int;
      
      public function SoundCategory()
      {
         super();
         this._sounds = new Vector.<SoundHandler>();
         this._volume = 1;
         this._isPlaying = false;
         this._mute = 1;
      }
      
      public function add(param1:SoundHandler) : SoundHandler
      {
         param1.initCategory(this);
         this._sounds.push(param1);
         if(this._isPlaying)
         {
            param1.play();
         }
         else
         {
            param1.setPauseByCategoty(true);
         }
         return param1;
      }
      
      public function play() : void
      {
         this._isPlaying = true;
         var _loc1_:int = 0;
         while(_loc1_ < this._sounds.length)
         {
            this._sounds[_loc1_].playByCategory();
            _loc1_++;
         }
      }
      
      public function stop() : void
      {
         this._isPlaying = false;
         var _loc1_:int = 0;
         while(_loc1_ < this._sounds.length)
         {
            this._sounds[_loc1_].stopByCategoty();
            _loc1_++;
         }
      }
      
      public function clear() : void
      {
         var _loc1_:Boolean = this._isPlaying;
         var _loc2_:* = int(this._sounds.length - 1);
         while(_loc2_ >= 0)
         {
            this._sounds[_loc2_].clear();
            this._sounds[_loc2_] = null;
            _loc2_--;
         }
         this._sounds = new Vector.<SoundHandler>();
         if(_loc1_)
         {
            this.play();
         }
      }
      
      public function remove(param1:SoundHandler) : void
      {
         var _loc2_:* = int(this._sounds.length - 1);
         while(_loc2_ >= 0)
         {
            if(this._sounds[_loc2_] == param1)
            {
               this._sounds.splice(_loc2_,1);
               return;
            }
            _loc2_--;
         }
      }
      
      internal function get soundVolume() : Number
      {
         return this._volume * this._mute;
      }
      
      public function get isPlaying() : Boolean
      {
         return this._isPlaying;
      }
      
      public function get mute() : Boolean
      {
         return this._mute == 0;
      }
      
      public function set mute(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         if(param1 == this.mute)
         {
            return;
         }
         if(param1)
         {
            this._mute = 0;
         }
         else
         {
            this._mute = 1;
         }
         _loc2_ = 0;
         while(_loc2_ < this._sounds.length)
         {
            this._sounds[_loc2_].updateVolume();
            _loc2_++;
         }
      }
      
      public function get volume() : Number
      {
         return this._volume;
      }
      
      public function set volume(param1:Number) : void
      {
         var _loc2_:int = 0;
         this._volume = param1;
         if(!this.mute)
         {
            _loc2_ = 0;
            while(_loc2_ < this._sounds.length)
            {
               this._sounds[_loc2_].updateVolume();
               _loc2_++;
            }
         }
      }
   }
}

