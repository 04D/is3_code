package com.bglabs.engine.sound
{
   import com.bglabs.data.UserData;
   import flash.media.Sound;
   import flash.utils.Dictionary;
   
   public class SoundManager
   {
      
      private static var _instance:SoundManager;
      
      public static const SFX:int = 0;
      
      public static const MUSIC:int = 1;
      
      protected var soundGroups:Dictionary;
      
      protected var _soundByName:Dictionary;
      
      public function SoundManager()
      {
         super();
         this.soundGroups = new Dictionary();
         this._soundByName = new Dictionary();
         this.soundGroups[SFX] = new SoundCategory();
         SoundCategory(this.soundGroups[SFX]).play();
         this.soundGroups[MUSIC] = new SoundCategory();
         SoundCategory(this.soundGroups[MUSIC]).play();
         this.load();
      }
      
      public static function get instance() : SoundManager
      {
         if(!_instance)
         {
            _instance = new SoundManager();
         }
         return _instance;
      }
      
      public function add(param1:Sound, param2:int, param3:int = 0, param4:int = 0) : SoundHandler
      {
         return this.group(param2).add(new SoundHandler(param1,param3,param4));
      }
      
      public function addWithName(param1:String, param2:Sound, param3:int, param4:int = 0, param5:int = 0) : SoundHandler
      {
         if(!this._soundByName[param1])
         {
         }
         this._soundByName[param1] = new NamedSoundHandler(param1,param2,param4,param5);
         return this.group(param3).add(SoundHandler(this._soundByName[param1]));
      }
      
      public function addGroup(param1:int) : void
      {
         this.group(param1);
      }
      
      protected function group(param1:int) : SoundCategory
      {
         if(!this.soundGroups[param1])
         {
            this.soundGroups[param1] = new SoundCategory();
         }
         return SoundCategory(this.soundGroups[param1]);
      }
      
      public function play(param1:int = -1) : void
      {
         var _loc2_:SoundCategory = null;
         if(param1 < 0)
         {
            for each(_loc2_ in this.soundGroups)
            {
               _loc2_.play();
            }
         }
         else if(this.soundGroups[param1])
         {
            SoundCategory(this.soundGroups[param1]).play();
         }
      }
      
      public function stop(param1:int = -1) : void
      {
         var _loc2_:SoundCategory = null;
         if(param1 < 0)
         {
            for each(_loc2_ in this.soundGroups)
            {
               _loc2_.stop();
            }
         }
         else if(this.soundGroups[param1])
         {
            SoundCategory(this.soundGroups[param1]).stop();
         }
      }
      
      public function togglePlaying(param1:int = -1) : void
      {
         var _loc2_:SoundCategory = null;
         if(param1 < 0)
         {
            for each(_loc2_ in this.soundGroups)
            {
               if(_loc2_.isPlaying)
               {
                  _loc2_.stop();
               }
               else
               {
                  _loc2_.play();
               }
            }
         }
         else if(this.soundGroups[param1])
         {
            if(SoundCategory(this.soundGroups[param1]).isPlaying)
            {
               SoundCategory(this.soundGroups[param1]).stop();
            }
            else
            {
               SoundCategory(this.soundGroups[param1]).play();
            }
         }
      }
      
      public function clear(param1:int = -1) : void
      {
         var _loc2_:SoundCategory = null;
         if(param1 < 0)
         {
            for each(_loc2_ in this.soundGroups)
            {
               _loc2_.clear();
            }
         }
         else if(this.soundGroups[param1])
         {
            SoundCategory(this.soundGroups[param1]).clear();
         }
      }
      
      public function isPlaying(param1:int = -1) : Boolean
      {
         var _loc3_:SoundCategory = null;
         var _loc2_:Boolean = true;
         if(param1 < 0)
         {
            for each(_loc3_ in this.soundGroups)
            {
               _loc2_ &&= _loc3_.isPlaying;
            }
            return _loc2_;
         }
         if(this.soundGroups[param1])
         {
            return SoundCategory(this.soundGroups[param1]).isPlaying;
         }
         return false;
      }
      
      public function isMuted(param1:int = -1) : Boolean
      {
         var _loc3_:SoundCategory = null;
         var _loc2_:Boolean = true;
         if(param1 < 0)
         {
            for each(_loc3_ in this.soundGroups)
            {
               _loc2_ &&= _loc3_.mute;
            }
            return _loc2_;
         }
         if(this.soundGroups[param1])
         {
            return SoundCategory(this.soundGroups[param1]).mute;
         }
         return false;
      }
      
      public function setVolume(param1:Number, param2:int = -1) : void
      {
         var _loc3_:SoundCategory = null;
         if(param2 < 0)
         {
            for each(_loc3_ in this.soundGroups)
            {
               _loc3_.volume = param1;
            }
         }
         else if(this.soundGroups[param2])
         {
            SoundCategory(this.soundGroups[param2]).volume = param1;
         }
      }
      
      public function mute(param1:Boolean, param2:int = -1) : void
      {
         var _loc3_:SoundCategory = null;
         if(param2 < 0)
         {
            for each(_loc3_ in this.soundGroups)
            {
               _loc3_.mute = param1;
            }
         }
         else if(this.soundGroups[param2])
         {
            SoundCategory(this.soundGroups[param2]).mute = param1;
         }
      }
      
      public function toggleMute(param1:int = -1) : void
      {
         var _loc2_:SoundCategory = null;
         if(param1 < 0)
         {
            for each(_loc2_ in this.soundGroups)
            {
               _loc2_.mute = !_loc2_.mute;
            }
         }
         else if(this.soundGroups[param1])
         {
            SoundCategory(this.soundGroups[param1]).mute = !SoundCategory(this.soundGroups[param1]).mute;
         }
      }
      
      public function save() : void
      {
         UserData.instance.setData("sfx_vol",SoundCategory(this.soundGroups[SFX]).volume);
         UserData.instance.setData("music_vol",SoundCategory(this.soundGroups[MUSIC]).volume);
         UserData.instance.setData("sfx_cat",SoundCategory(this.soundGroups[SFX]).mute);
         UserData.instance.setData("music_cat",SoundCategory(this.soundGroups[MUSIC]).mute);
      }
      
      public function load() : void
      {
         SoundCategory(this.soundGroups[SFX]).mute = Boolean(UserData.instance.getData("sfx_cat",false));
         SoundCategory(this.soundGroups[MUSIC]).mute = Boolean(UserData.instance.getData("music_cat",false));
         SoundCategory(this.soundGroups[SFX]).volume = UserData.instance.getData("sfx_vol",1);
         SoundCategory(this.soundGroups[MUSIC]).volume = UserData.instance.getData("music_vol",0.8);
      }
      
      public function removeNamedSound(param1:String) : void
      {
         if(this._soundByName[param1])
         {
            delete this._soundByName[param1];
         }
      }
      
      public function getSoundByName(param1:String) : SoundHandler
      {
         return this._soundByName[param1];
      }
      
      public function getGroup(param1:int) : SoundCategory
      {
         if(this.soundGroups[param1])
         {
            return SoundCategory(this.soundGroups[param1]);
         }
         return null;
      }
   }
}

