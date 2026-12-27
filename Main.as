package
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.debug.Console;
   import com.pblabs.screens.ScreenManager;
   import engineItems.Conctructor;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.components.BoosterComponent;
   import game.components.EngineComponent;
   import game.components.forRocket.HPComponent;
   import img.gui.LoadingWindow;
   import info.GameStatistic;
   import info.RocketInfo;
   import screen.CreditsScreen;
   import screen.SettingsScreen;
   import settings.GameSettings;
   import sounds.Sounds;
   import upg_ach_game.BGE;
   import upg_ach_game.BaseBranding;
   import upg_ach_game.player.avchievements.Achievement;
   import upg_ach_game.player.statistic.Stat;
   import upg_ach_game.screens.Screens;
   
   public class Main extends Sprite
   {
      
      protected var intro:MovieClip;
      
      protected var _loadingWindow:LoadingWindow;
      
      public function Main()
      {
         super();
         this.createMask();
         if(stage)
         {
            this.init();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this.init);
         }
      }
      
      private function createMask() : void
      {
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginFill(0,1);
         _loc1_.graphics.drawRect(0,0,600,600);
         _loc1_.graphics.endFill();
         addChild(_loc1_);
         this.mask = _loc1_;
      }
      
      private function init(param1:Event = null) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.init);
         GameSettings.isMusicMuted = SoundManager.instance.isMuted(SoundManager.MUSIC);
         BGE.init(this,"intosp2xm_",new Conctructor(),new Sounds());
         BGE.sceneWidth = 600;
         BGE.sceneHeight = 540;
         if(StatisticKong.onKong)
         {
            StatisticKong.initAPI(this);
         }
         this.startup();
      }
      
      private function introComplete(param1:Event = null) : void
      {
         if(this.intro)
         {
            this.intro.removeEventListener(Event.COMPLETE,this.introComplete);
            this.intro.removeEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
            removeChild(this.intro);
         }
         if(BaseBranding.instance.showBarbarianIntro)
         {
            this.intro = BaseBranding.instance.getBarbarianIntro(SoundManager.instance.isMuted(SoundManager.MUSIC));
            if(!this.intro)
            {
               this.startup();
               return;
            }
            this.intro.x = 300;
            this.intro.y = 300;
            this.intro.buttonMode = true;
            addChild(this.intro);
            this.intro.addEventListener(Event.COMPLETE,this.bgIntroComplete);
            this.intro.addEventListener(MouseEvent.CLICK,this.onBgIntroClick);
         }
         else
         {
            this.startup();
         }
      }
      
      private function bgIntroComplete(param1:Event) : void
      {
         var _loc3_:MovieClip = null;
         this.intro.stop();
         var _loc2_:int = 0;
         while(_loc2_ < this.intro.numChildren)
         {
            _loc3_ = this.intro.getChildAt(_loc2_) as MovieClip;
            if(_loc3_)
            {
               _loc3_.stop();
            }
            _loc2_++;
         }
         removeChild(this.intro);
         this.intro.removeEventListener(Event.COMPLETE,this.bgIntroComplete);
         this.intro.removeEventListener(MouseEvent.CLICK,this.onBgIntroClick);
         this.intro = null;
         this.startup();
      }
      
      private function onBgIntroClick(param1:MouseEvent) : void
      {
         BaseBranding.instance.onBarbarianLogoClick("intro");
      }
      
      public function startup(param1:Event = null) : void
      {
         var _loc3_:Number = NaN;
         var _loc5_:int = 0;
         SoundManager.instance.mute(GameSettings.isMusicMuted,SoundManager.MUSIC);
         ScreenManager.instance.registerScreen("settings",new SettingsScreen());
         ScreenManager.instance.registerScreen(Screens.CREDITS,new CreditsScreen());
         var _loc2_:Number = Number(new Date().getTime());
         var _loc4_:Vector.<int> = new Vector.<int>();
         if(!PBE.IS_SHIPPING_BUILD)
         {
            Console.registerCommand("notdoppler",this.giveMoney,"cheat");
            Console.registerCommand("fuel",this.giveFuel,"cheat");
            Console.registerCommand("intoSpace",this.intoSpace,"cheat");
            Console.registerCommand("mars",this.mars,"cheat");
            Console.registerCommand("powerMode",this.givePowerMode,"cheat");
            Console.registerCommand("unlock",this.giveLoocked,"cheat");
            Console.registerCommand("unlockAll",this.giveAllLocked,"cheat");
         }
         RocketInfo.info.load();
         ScreenManager.instance.goto(Screens.MAIN_MENU);
      }
      
      private function checkUserData(param1:Event) : void
      {
         RocketInfo.info.load();
         var _loc2_:Stat = RocketInfo.statistic.getStatByName("st_landMars");
         var _loc3_:Achievement = RocketInfo.info.ach.getAchievementById("ach_mars");
         if(_loc3_.isComplete() && _loc2_.getValue() == 0)
         {
            _loc2_.setValue(1);
         }
         ScreenManager.instance.goto(Screens.MAIN_MENU);
         removeChild(this._loadingWindow);
         this._loadingWindow = null;
      }
      
      private function mars() : void
      {
      }
      
      private function giveAllLocked() : void
      {
         RocketInfo.info.unlocks.unlockAll();
         RocketInfo.info.statictic.sendVar(GameStatistic.GIFT_GATHERED,950);
      }
      
      private function giveLoocked() : void
      {
         RocketInfo.info.unlocks.unlock("unl_pt1");
         RocketInfo.info.unlocks.unlock("unl_pt2");
         RocketInfo.info.unlocks.unlock("unl_pt3");
         RocketInfo.info.unlocks.unlock("unl_pt4");
         RocketInfo.info.unlocks.unlock("unl_pt5");
      }
      
      private function intoSpace() : void
      {
         var _loc2_:Point = null;
         var _loc1_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         if(_loc1_)
         {
            _loc2_ = _loc1_.position;
            _loc2_.y -= 4900000;
            _loc1_.position = _loc2_;
         }
      }
      
      private function toMars() : void
      {
      }
      
      private function givePowerMode() : void
      {
         var _loc1_:EngineComponent = PBE.lookupComponentByName("Rocket","Engine") as EngineComponent;
         if(_loc1_)
         {
            _loc1_.maxFuel = 10000000;
            _loc1_.power *= 3;
         }
         var _loc2_:BoosterComponent = PBE.lookupComponentByName("Rocket","Boosters") as BoosterComponent;
         if(_loc2_)
         {
            _loc2_.setMaxFuel(1000000);
         }
         var _loc3_:HPComponent = PBE.lookupComponentByName("Rocket","HP") as HPComponent;
         if(_loc3_)
         {
            _loc3_.maxHP = 10000000;
            _loc3_.armor = 10000;
         }
      }
      
      private function giveFuel() : void
      {
         var _loc1_:EngineComponent = PBE.lookupComponentByName("Rocket","Engine") as EngineComponent;
         if(_loc1_)
         {
            _loc1_.maxFuel = 10000000;
         }
      }
      
      public function giveMoney() : void
      {
         RocketInfo.info.statictic.sendVar(GameStatistic.MONEY,9500);
      }
   }
}

