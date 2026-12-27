package com.bglabs.engine.sound
{
   import flash.events.Event;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   
   public class SoundHandler
   {
      
      protected var _sound:Sound;
      
      protected var _volume:Number;
      
      protected var __soundChannel:SoundChannel;
      
      protected var _soundTransform:SoundTransform;
      
      protected var _pausePosition:Number;
      
      protected var _loopCount:int;
      
      protected var _pauseByCategory:Boolean;
      
      protected var _category:SoundCategory;
      
      public function SoundHandler(param1:Sound, param2:Number = 0, param3:int = 0, param4:Number = 1)
      {
         super();
         this._sound = param1;
         this._pausePosition = param2;
         this._loopCount = param3;
         this._volume = param4;
         this._soundTransform = new SoundTransform(param4);
         this._pauseByCategory = false;
      }
      
      internal function setPauseByCategoty(param1:Boolean) : void
      {
         this._pauseByCategory = param1;
      }
      
      internal function stopByCategoty() : void
      {
         if(this.isPlaying)
         {
            this._pauseByCategory = true;
            this.stop();
         }
      }
      
      internal function playByCategory() : void
      {
         if(this._pauseByCategory)
         {
            this._pauseByCategory = false;
            this.play();
         }
      }
      
      internal function initCategory(param1:SoundCategory) : void
      {
         this._category = param1;
         this.updateVolume();
      }
      
      public function get volume() : Number
      {
         return this._volume;
      }
      
      public function set volume(param1:Number) : void
      {
         this._volume = param1;
         this.updateVolume();
         if(this._soundChannel)
         {
            this._soundChannel.soundTransform = this._soundTransform;
         }
      }
      
      public function get isPlaying() : Boolean
      {
         return this._soundChannel ? true : false;
      }
      
      public function isOver() : Boolean
      {
         return !this.isPlaying && this._loopCount < 0;
      }
      
      public function play() : void
      {
         if(!this._category.isPlaying)
         {
            this._pauseByCategory = true;
            return;
         }
         if(!this.isPlaying)
         {
            this._soundChannel = this._sound.play(this._pausePosition,0,this._soundTransform);
         }
      }
      
      public function stop() : void
      {
         if(this.isPlaying)
         {
            this._pausePosition = this._soundChannel.position;
            this._soundChannel = null;
         }
      }
      
      public function restart() : void
      {
         var _loc1_:Boolean = this.isPlaying;
         this.stop();
         this._pausePosition = 0;
         if(_loc1_)
         {
            this.play();
         }
      }
      
      public function clear() : void
      {
         this.stop();
         this._category.remove(this);
         this._category = null;
      }
      
      public function updateVolume() : void
      {
         this._soundTransform.volume = this._volume * this._category.soundVolume;
         if(this._soundChannel)
         {
            this._soundChannel.soundTransform = this._soundTransform;
         }
      }
      
      public function get category() : SoundCategory
      {
         return this._category;
      }
      
      protected function loopOver(param1:Event) : void
      {
         this._soundChannel = null;
         this._pausePosition = 0;
         --this._loopCount;
         if(this._loopCount >= 0)
         {
            this.play();
         }
         else
         {
            this.clear();
         }
      }
      
      protected function get _soundChannel() : SoundChannel
      {
         return this.__soundChannel;
      }
      
      protected function set _soundChannel(param1:SoundChannel) : void
      {
         if(param1)
         {
            if(this.__soundChannel)
            {
               this.__soundChannel.removeEventListener(Event.SOUND_COMPLETE,this.loopOver);
            }
            this.__soundChannel = param1;
            this.__soundChannel.addEventListener(Event.SOUND_COMPLETE,this.loopOver);
         }
         else if(this.__soundChannel)
         {
            this.__soundChannel.removeEventListener(Event.SOUND_COMPLETE,this.loopOver);
            this.__soundChannel.stop();
            this.__soundChannel = null;
         }
      }
      
      public function get soundTransform() : SoundTransform
      {
         return this._soundTransform;
      }
   }
}

