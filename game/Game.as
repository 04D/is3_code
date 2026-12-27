package game
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.core.InputKey;
   import engineItems.Tools;
   import fl.events.SliderEvent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import game.builders.BonusBuilder;
   import game.builders.GameBuilder;
   import game.builders.ObstacleBuilder;
   import game.builders.RocketBuilder;
   import game.components.BoosterComponent;
   import game.components.EngineComponent;
   import game.components.forObjects.ObjectHPComponent;
   import game.components.forObjects.UFOHPComponent;
   import img.gui.GameWindow;
   import info.RocketInfo;
   import info.parts.PartStats;
   import info.parts.PartsManager;
   import upg_ach_game.BGE;
   import upg_ach_game.game.BaseGame;
   
   public class Game extends BaseGame
   {
      
      public static var needFocus:Boolean = true;
      
      public var gameWindow:GameWindow;
      
      public var layerGame:MovieClip;
      
      public var layerEffects:Sprite;
      
      public var layerMessages:Sprite;
      
      public function Game(param1:MovieClip, param2:GameWindow)
      {
         super(param1);
         this.gameWindow = param2;
         this.gameWindow.pauseWnd.visible = false;
         this.layerGame = new MovieClip();
         this.layerGame.name = "layerGame";
         this.gameWindow.gameLayer.addChild(this.layerGame);
         this.layerEffects = new Sprite();
         this.layerEffects.name = "layerEffects";
         this.gameWindow.gameLayer.addChild(this.layerEffects);
         this.layerMessages = new Sprite();
         this.layerMessages.name = "layerMessages";
         this.gameWindow.gameLayer.addChild(this.layerMessages);
      }
      
      override public function startGame() : void
      {
         this.gameWindow.pauseWnd.musicSlider.addEventListener(SliderEvent.THUMB_DRAG,this.onMusicVolumeDrag);
         this.gameWindow.pauseWnd.sfxSlider.addEventListener(SliderEvent.THUMB_DRAG,this.onSfxVolumeDrag);
         this.gameWindow.pauseWnd.musicSlider.addEventListener(SliderEvent.CHANGE,this.onMusicVolumeChange);
         this.gameWindow.pauseWnd.sfxSlider.addEventListener(SliderEvent.CHANGE,this.onSfxVolumeChange);
         this.pause = false;
         needFocus = true;
         gameIsOver = false;
         BGE.playerInfo.statictic.reset();
         this.initGameScene("sky");
      }
      
      override public function endGame() : void
      {
         this.gameWindow.pauseWnd.musicSlider.removeEventListener(SliderEvent.THUMB_DRAG,this.onMusicVolumeDrag);
         this.gameWindow.pauseWnd.sfxSlider.removeEventListener(SliderEvent.THUMB_DRAG,this.onSfxVolumeDrag);
         this.gameWindow.pauseWnd.musicSlider.removeEventListener(SliderEvent.CHANGE,this.onMusicVolumeChange);
         this.gameWindow.pauseWnd.sfxSlider.removeEventListener(SliderEvent.CHANGE,this.onSfxVolumeChange);
         PBE.mainStage.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyInPause);
         Tools.clearAllChildren(this.layerGame);
         Tools.clearAllChildren(this.layerEffects);
         Tools.clearAllChildren(this.layerMessages);
      }
      
      public function initGameScene(param1:String) : void
      {
         Level.instance.level = param1;
         Level.instance.initLevelStats();
         var _loc2_:PartsManager = RocketInfo.info.parts;
         ObjectHPComponent.ally_dmg_mod = _loc2_.getStatValue(PartStats.ALLY_DMG,1);
         UFOHPComponent.ufo_dmg_mod = _loc2_.getStatValue(PartStats.UFO_DMG,1);
         ObstacleBuilder.instance.prepair();
         BonusBuilder.instance.prepair();
         GameBuilder.createScene(MovieClip(this.gameWindow.gameLayer.getChildByName("layerGame")));
         GameBuilder.createPhysics(false);
         GameBuilder.createGround();
         GameBuilder.createLauncher();
         GameBuilder.createBackground();
         GameBuilder.createDecor(param1);
         GameBuilder.createGame(this.gameWindow);
         RocketBuilder.createRocket();
      }
      
      override public function update() : void
      {
         if(gameIsOver)
         {
            this.endGame();
         }
         if(pause)
         {
            return;
         }
         if(needFocus)
         {
            PBE.mainStage.focus = PBE.mainStage;
         }
      }
      
      override public function set pause(param1:Boolean) : void
      {
         var _loc2_:EngineComponent = null;
         var _loc3_:BoosterComponent = null;
         _pause = param1;
         if(_pause)
         {
            SoundManager.instance.stop();
            PBE.processManager.stop();
            this.gameWindow.pauseWnd.visible = true;
            PBE.mainStage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyInPause);
            PBE.mainStage.focus = PBE.mainStage;
            this.gameWindow.pauseWnd.musicSlider.value = 10 * SoundManager.instance.getGroup(SoundManager.MUSIC).volume;
            this.gameWindow.pauseWnd.musicVol.text = int(100 * SoundManager.instance.getGroup(SoundManager.MUSIC).volume).toString() + "%";
            this.gameWindow.pauseWnd.sfxSlider.value = 10 * SoundManager.instance.getGroup(SoundManager.SFX).volume;
            this.gameWindow.pauseWnd.sfxVol.text = int(100 * SoundManager.instance.getGroup(SoundManager.SFX).volume).toString() + "%";
         }
         else
         {
            PBE.mainStage.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyInPause);
            this.gameWindow.pauseWnd.visible = false;
            PBE.mainStage.focus = PBE.mainStage;
            PBE.processManager.start();
            SoundManager.instance.play();
            _loc2_ = PBE.lookupComponentByName("Rocket","Engine") as EngineComponent;
            if(_loc2_)
            {
               if(_loc2_.isWorking)
               {
                  _loc2_.turnON();
               }
               else
               {
                  _loc2_.turtOFF();
               }
            }
            _loc3_ = PBE.lookupComponentByName("Rocket","Boosters") as BoosterComponent;
            if(_loc3_)
            {
               if(_loc3_.isWorking)
               {
                  _loc3_.turnON();
               }
               else
               {
                  _loc3_.turnOFF();
               }
            }
         }
      }
      
      private function onMusicVolumeChange(param1:SliderEvent) : void
      {
         SoundManager.instance.getGroup(SoundManager.MUSIC).volume = this.gameWindow.pauseWnd.musicSlider.value / 10;
         this.gameWindow.pauseWnd.musicVol.text = int(100 * SoundManager.instance.getGroup(SoundManager.MUSIC).volume).toString() + "%";
      }
      
      private function onSfxVolumeChange(param1:SliderEvent) : void
      {
         SoundManager.instance.getGroup(SoundManager.SFX).volume = this.gameWindow.pauseWnd.sfxSlider.value / 10;
         this.gameWindow.pauseWnd.sfxVol.text = int(100 * SoundManager.instance.getGroup(SoundManager.SFX).volume).toString() + "%";
      }
      
      private function onSfxVolumeDrag(param1:SliderEvent) : void
      {
         SoundManager.instance.getGroup(SoundManager.SFX).volume = param1.value / 10;
         this.gameWindow.pauseWnd.sfxVol.text = int(param1.value * 10).toString() + "%";
      }
      
      private function onMusicVolumeDrag(param1:SliderEvent) : void
      {
         SoundManager.instance.getGroup(SoundManager.MUSIC).volume = param1.value / 10;
         this.gameWindow.pauseWnd.musicVol.text = int(param1.value * 10).toString() + "%";
      }
      
      public function onKeyInPause(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == InputKey.ESCAPE.keyCode)
         {
            this.pause = !pause;
            this.gameWindow.pauseBtn.play();
         }
      }
      
      override public function destroy() : void
      {
         this.endGame();
         this.gameWindow.gameLayer.removeChild(this.layerGame);
         this.gameWindow.gameLayer.removeChild(this.layerEffects);
         this.gameWindow.gameLayer.removeChild(this.layerMessages);
         this.layerMessages = null;
         this.layerEffects = null;
         this.layerMessages = null;
         super.destroy();
         this.gameWindow = null;
      }
   }
}

