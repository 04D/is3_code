package
{
   import com.bglabs.data.UserData;
   import com.bglabs.engine.sound.SoundManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.ContextMenuEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.ProgressEvent;
   import flash.utils.getDefinitionByName;
   import img.WrongDomainWindow;
   import lib.PreloaderMov;
   import upg_ach_game.BaseBranding;
   
   [SWF(width="600",height="600",backgroundColor="#ffffff",frameRate="30")]
   public class Preloader extends MovieClip
   {
      
      protected var preloader:PreloaderMov;
      
      private var adBox:MovieClip;
      
      private var preloadCount:int = 0;
      
      private var minLoadCount:int = 30;
      
      private var loadedBackup:Number = 0;
      
      private var totalBackup:Number = 0;
      
      private var apiLoad:Boolean = true;
      
      protected var _anims:Vector.<FallAnimation>;
      
      public function Preloader()
      {
         var _loc1_:int = 0;
         var _loc2_:FallAnimation = null;
         var _loc3_:WrongDomainWindow = null;
         super();
         UserData.instance.loadLocal("intosp2xm_0.6");
         BaseBranding.instance = new BaseBranding();
         BaseBranding.instance.checkDomain(this);
         if(BaseBranding.instance.domainAllowed)
         {
            BaseBranding.instance.sendMochibot("game");
            addEventListener(Event.ENTER_FRAME,this.checkFrame);
            addEventListener(Event.ENTER_FRAME,this.onFrameAnim);
            loaderInfo.addEventListener(ProgressEvent.PROGRESS,this.progress);
            this.preloader = new PreloaderMov();
            this.preloader.sponsorLogo.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
            if(this.preloader.soundBtn)
            {
               this.preloader.soundBtn.visible = false;
               this.setupSoundBtn();
               this.preloader.soundBtn.addEventListener(MouseEvent.CLICK,this.onSoundClick);
            }
            if(this.preloader.musicBtn)
            {
               this.setupMusicBtn();
               this.preloader.musicBtn.addEventListener(MouseEvent.CLICK,this.onMusicClick);
            }
            if(BaseBranding.instance.adsAllowed)
            {
               BaseBranding.instance.showPreloaderAds(this.preloader);
               this.preloader.rocket.x = 500;
            }
            this.preloader.playBtn.visible = false;
            this.minLoadCount = 1;
            this._anims = new Vector.<FallAnimation>();
            this.preloader.snow.visible = false;
            this.preloader.clowds.visible = false;
            addChild(this.preloader);
            this.updateProgressBar();
            this.addLogo();
         }
         else
         {
            _loc3_ = new WrongDomainWindow();
            addChild(_loc3_);
            _loc3_.link.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onDownloadsLinkClick);
            if(_loc3_.sponsorLogo)
            {
               _loc3_.sponsorLogo.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
            }
            if(_loc3_.barbarianLogo)
            {
               _loc3_.barbarianLogo.addEventListener(MouseEvent.CLICK,this.onWrongDomainBgLogoClick);
            }
         }
      }
      
      private function addLogo() : void
      {
         var mov:MovieClip = null;
         mov = BaseBranding.instance.getBarbarianLogo("preloader");
         if(mov)
         {
            this.preloader.addChild(mov);
            mov.addEventListener(MouseEvent.CLICK,function(param1:Event):void
            {
               BaseBranding.instance.onBarbarianLogoClick("preloader");
            },false,0,true);
         }
         mov = BaseBranding.instance.getSponsorLogo("preloader");
         if(mov)
         {
            this.preloader.addChild(mov);
            mov.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick,false,0,true);
         }
         mov = BaseBranding.instance.getSitelockLogo("preloader");
         if(mov)
         {
            this.preloader.addChild(mov);
            mov.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick,false,0,true);
         }
      }
      
      private function onBgMenuClick(param1:ContextMenuEvent) : void
      {
      }
      
      private function onSpMenuClick(param1:ContextMenuEvent) : void
      {
      }
      
      private function temp(param1:MouseEvent) : void
      {
      }
      
      private function onWrongDomainBgLogoClick(param1:MouseEvent) : void
      {
         BaseBranding.instance.onBarbarianLogoClick("wrongURL");
      }
      
      private function onPreloadBgLogoClick(param1:MouseEvent) : void
      {
         BaseBranding.instance.onBarbarianLogoClick("preloader");
      }
      
      protected function setupMusicBtn() : void
      {
         if(SoundManager.instance.isMuted(SoundManager.MUSIC))
         {
            this.preloader.musicBtn.gotoAndStop(2);
         }
         else
         {
            this.preloader.musicBtn.gotoAndStop(1);
         }
      }
      
      protected function onMusicClick(param1:MouseEvent) : void
      {
         SoundManager.instance.toggleMute(SoundManager.MUSIC);
         this.setupMusicBtn();
      }
      
      protected function setupSoundBtn() : void
      {
         if(SoundManager.instance.isMuted(SoundManager.SFX))
         {
            this.preloader.soundBtn.gotoAndStop(2);
         }
         else
         {
            this.preloader.soundBtn.gotoAndStop(1);
         }
      }
      
      protected function onSoundClick(param1:MouseEvent) : void
      {
         SoundManager.instance.toggleMute(SoundManager.SFX);
         this.setupSoundBtn();
      }
      
      private function onFrameAnim(param1:Event) : void
      {
         ++this.preloadCount;
         this.updateProgressBar();
      }
      
      private function progress(param1:ProgressEvent) : void
      {
         this.loadedBackup = param1.bytesLoaded;
         this.totalBackup = param1.bytesTotal;
      }
      
      private function updateProgressBar() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(Boolean(this.preloader) && Boolean(this.preloader.loadingBar))
         {
            _loc1_ = int(Math.round(this.loadedBackup / this.totalBackup * 100));
            _loc2_ = int(Math.round(this.preloadCount / this.minLoadCount * 100));
            try
            {
               if(_loc1_ < _loc2_)
               {
                  this.preloader.loadingBar.gotoAndStop(_loc1_);
                  this.preloader.loadingBar.progressTxt.text = String(_loc1_);
               }
               else
               {
                  this.preloader.loadingBar.gotoAndStop(_loc2_);
                  this.preloader.loadingBar.progressTxt.text = String(_loc2_);
               }
            }
            catch(err:Error)
            {
            }
         }
      }
      
      private function checkFrame(param1:Event) : void
      {
         if(currentFrame == totalFrames && this.preloadCount >= this.minLoadCount)
         {
            removeEventListener(Event.ENTER_FRAME,this.checkFrame);
            this.startup();
         }
      }
      
      private function startup() : void
      {
         stop();
         loaderInfo.removeEventListener(ProgressEvent.PROGRESS,this.progress);
         this.preloader.playBtn.visible = false;
         this.preloader.loadingBar.visible = false;
         this.start();
      }
      
      private function start(param1:MouseEvent = null) : void
      {
         removeEventListener(Event.ENTER_FRAME,this.onFrameAnim);
         this.preloader.playBtn.removeEventListener(MouseEvent.CLICK,this.start);
         this.preloader.sponsorLogo.removeEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
         if(this.preloader.soundBtn)
         {
            this.preloader.soundBtn.removeEventListener(MouseEvent.CLICK,this.onSoundClick);
         }
         if(this.preloader.musicBtn)
         {
            this.preloader.musicBtn.removeEventListener(MouseEvent.CLICK,this.onMusicClick);
         }
         removeChild(this.preloader);
         BaseBranding.instance.removeAds();
         this.preloader = null;
         var _loc2_:int = int(this._anims.length - 1);
         while(_loc2_ >= 0)
         {
            this._anims[_loc2_].clear();
            _loc2_--;
         }
         this._anims.length = 0;
         BaseBranding.instance.sendMochibot("start");
         this.mainStart();
      }
      
      private function mainStart(param1:Event = null) : void
      {
         var _loc2_:Class = getDefinitionByName("Main") as Class;
         addChild(new _loc2_() as DisplayObject);
      }
   }
}

