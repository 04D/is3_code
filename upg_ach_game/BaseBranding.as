package upg_ach_game
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import lib.AdBoxImg;
   import lib.bgBrabding.BGIntroMutedMov;
   import lib.bgBrabding.GamePauseBGLogoImg;
   import lib.bgBrabding.GamePosterBGLogoImg;
   import lib.bgBrabding.MainBGLogoImg;
   import lib.bgBrabding.PreloaderBGLogoImg;
   import lib.bgBrabding.ResultsBGLogoImg;
   import lib.bgBrabding.ShopBgLogoImg;
   import lib.bgBranding.BGIntroMov;
   import lib.sponsor.GamePauseSponsorLogoImg;
   import lib.sponsor.GamePosterSponsorLogoImg;
   import lib.sponsor.MainSponsorLogoImg;
   import lib.sponsor.PreloaderSponsorLogoImg;
   import lib.sponsor.ResultsSponsorLogoImg;
   import lib.sponsor.ShopSponsorLogoImg;
   import lib.sponsor.SponsorIntroMov;
   import lib.sponsor.SponsorIntroMutedMov;
   
   public class BaseBranding
   {
      
      public static var instance:BaseBranding;
      
      public var sponsorLink:String;
      
      public var barbarianLink:String;
      
      public var moreGamesLink:String;
      
      public var gameName:String = "intospace3xsmas";
      
      public var developerLink:String;
      
      public var isOnBarbarianGames:Boolean;
      
      public var showBarbarianIntro:Boolean = false;
      
      public var interlevelAdsAllowed:Boolean = false;
      
      public var adsAllowed:Boolean = false;
      
      public var domainAllowed:Boolean = true;
      
      public var isSitelock:Boolean = false;
      
      public var allowedDomains:Vector.<String>;
      
      public var sitelockDomain:String;
      
      public var noAdsDomains:Vector.<String>;
      
      public var kongregateBuild:Boolean = false;
      
      public var armorgamesBuild:Boolean = false;
      
      public var domain:String;
      
      public var main:Sprite;
      
      protected var _adBox:DisplayObjectContainer;
      
      protected var abs:*;
      
      public function BaseBranding()
      {
         super();
         this.allowedDomains = new Vector.<String>();
         this.noAdsDomains = new Vector.<String>();
         this.sponsorLink = "";
         this.moreGamesLink = "";
         this.developerLink = "";
         this.barbarianLink = "http://barbarian-games.com";
         this.isOnBarbarianGames = false;
         this.allowedDomains.push("armorgames.com");
         this.sitelockDomain = "armorgames.com";
         this.noAdsDomains.push("flashgamelicense.com");
         this.noAdsDomains.push("armorgames.com");
         this.noAdsDomains.push("kongregate.com");
      }
      
      public function getBarbarianIntro(param1:Boolean) : MovieClip
      {
         if(param1)
         {
            return new BGIntroMutedMov();
         }
         return new BGIntroMov();
      }
      
      public function getSitelockIntro(param1:Boolean) : MovieClip
      {
         if(this.kongregateBuild)
         {
            return null;
         }
         if(!this.isSitelock)
         {
            return null;
         }
         if(param1)
         {
            return new SponsorIntroMutedMov();
         }
         return new SponsorIntroMov();
      }
      
      public function sendMochibot(param1:String) : void
      {
         if(this.armorgamesBuild)
         {
            return;
         }
         switch(param1)
         {
            case "game":
               MochiBot.track(this.main,"ec1efedc");
               break;
            case "bg":
               MochiBot.track(this.main,"873ce10e");
               break;
            case "start":
               MochiBot.track(this.main,"3a0cdc83");
         }
      }
      
      public function getBarbarianLogo(param1:String) : MovieClip
      {
         switch(param1)
         {
            case "preloader":
               return new PreloaderBGLogoImg();
            case "menu":
               return new MainBGLogoImg();
            case "shop":
               return new ShopBgLogoImg();
            case "game":
               return new GamePosterBGLogoImg();
            case "pausa":
               return new GamePauseBGLogoImg();
            case "result":
               return new ResultsBGLogoImg();
            default:
               return new MovieClip();
         }
      }
      
      public function getSponsorLogo(param1:String) : MovieClip
      {
         if(!this.isSitelock)
         {
            return this.getBarbarianLogo(param1);
         }
         switch(param1)
         {
            case "preloader":
               return new PreloaderSponsorLogoImg();
            case "menu":
               return new MainSponsorLogoImg();
            case "shop":
               return new ShopSponsorLogoImg();
            case "game":
               return new GamePosterSponsorLogoImg();
            case "pausa":
               return new GamePauseSponsorLogoImg();
            case "result":
               return new ResultsSponsorLogoImg();
            default:
               switch(param1)
               {
                  case "preloader":
                     return new PreloaderBGLogoImg();
                  case "menu":
                     return new MainBGLogoImg();
                  case "shop":
                     return new ShopBgLogoImg();
                  case "game":
                     return new GamePosterBGLogoImg();
                  case "pausa":
                     return new GamePauseBGLogoImg();
                  case "result":
                     return new ResultsBGLogoImg();
                  default:
                     return new MovieClip();
               }
         }
         return undefined;
      }
      
      public function getSitelockLogo(param1:String) : MovieClip
      {
         if(!this.isSitelock)
         {
            return new MovieClip();
         }
         switch(param1)
         {
            case "preloader":
               return new PreloaderSponsorLogoImg();
            case "menu":
               return new MainSponsorLogoImg();
            case "shop":
               return new ShopSponsorLogoImg();
            case "game":
               return new GamePosterSponsorLogoImg();
            case "pausa":
               return new GamePauseSponsorLogoImg();
            case "result":
               return new ResultsSponsorLogoImg();
            default:
               return new MovieClip();
         }
      }
      
      public function showPreloaderAds(param1:DisplayObjectContainer) : void
      {
         if(this.adsAllowed)
         {
            if(Boolean(this._adBox) && Boolean(this._adBox.parent))
            {
               this._adBox.parent.removeChild(this._adBox);
            }
            this._adBox = new AdBoxImg();
            this._adBox.x = 80;
            this._adBox.y = 130;
            param1.addChild(this._adBox);
            this._showCPMStarAds("10308Q162C3AE1",this._adBox);
         }
      }
      
      public function showInterlevelAds(param1:DisplayObjectContainer) : void
      {
         if(this.interlevelAdsAllowed)
         {
            if(Boolean(this._adBox) && Boolean(this._adBox.parent))
            {
               this._adBox.parent.removeChild(this._adBox);
            }
            this._adBox = new AdBoxImg();
            param1.addChild(this._adBox);
            this._showCPMStarAds("10309QF54E9D53",this._adBox);
         }
      }
      
      protected function _showCPMStarAds(param1:String, param2:DisplayObjectContainer) : void
      {
         var _loc3_:DisplayObject = new AdLoader(param1);
         param2.addChild(_loc3_);
      }
      
      public function onFacebookClick(param1:MouseEvent = null) : void
      {
         this.goToLink("http://www.facebook.com/ArmorGames");
      }
      
      public function onBarbarianLogoClick(param1:String) : void
      {
         var _loc2_:String = this.barbarianLink + "/#utm_source=" + BaseBranding.instance.domain + "&utm_medium=game&utm_content=" + param1 + "&utm_campaign=" + this.gameName;
         this.sendMochibot("bg");
         this.goToLink(_loc2_);
      }
      
      public function onLogoClick(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(this.isSitelock)
         {
            this.goToLink("http://armor.ag/MoreGames");
         }
         else
         {
            _loc2_ = this.barbarianLink + "/#utm_source=" + BaseBranding.instance.domain + "&utm_medium=game&utm_content=logo&utm_campaign=" + this.gameName;
            this.goToLink(_loc2_);
            this.sendMochibot("bg");
         }
      }
      
      public function onDownloadsLinkClick(param1:MouseEvent) : void
      {
         this.goToLink("http://barbarian-games.com/page/downloads");
      }
      
      public function onDevLogoClick(param1:MouseEvent) : void
      {
         this.goToLink(this.developerLink);
      }
      
      public function onHighScoresClick(param1:MouseEvent) : void
      {
      }
      
      public function sendScores(param1:Object) : void
      {
      }
      
      public function onMoreGamesClick(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(this.isSitelock)
         {
            this.goToLink("http://armor.ag/MoreGames");
         }
         else
         {
            _loc2_ = this.barbarianLink + "/#utm_source=" + BaseBranding.instance.domain + "&utm_medium=game&utm_content=moreGames&utm_campaign=" + this.gameName;
            this.sendMochibot("bg");
            this.goToLink(_loc2_);
         }
      }
      
      protected function goToLink(param1:String) : void
      {
         var pLink:String = param1;
         var urlRequest:URLRequest = new URLRequest(pLink);
         try
         {
            navigateToURL(urlRequest,"_blank");
         }
         catch(e:Error)
         {
         }
      }
      
      public function checkDomain(param1:Sprite) : void
      {
         var _loc9_:int = 0;
         this.main = param1;
         var _loc2_:Array = new Array();
         var _loc3_:Boolean = false;
         var _loc4_:String = param1.loaderInfo.loaderURL;
         var _loc5_:Number = _loc4_.indexOf("://") + 3;
         var _loc6_:Number = Number(_loc4_.indexOf("/",_loc5_));
         this.domain = _loc4_.substring(_loc5_,_loc6_);
         var _loc7_:Number = this.domain.lastIndexOf(".") - 1;
         var _loc8_:Number = this.domain.lastIndexOf(".",_loc7_) + 1;
         this.domain = this.domain.substring(_loc8_,this.domain.length);
         if(this.allowedDomains.length == 0)
         {
            this.domainAllowed = true;
         }
         else
         {
            _loc9_ = 0;
            while(_loc9_ < this.allowedDomains.length)
            {
               if(this.domain == this.allowedDomains[_loc9_])
               {
                  this.domainAllowed = true;
                  break;
               }
               _loc9_++;
            }
         }
         if(this.sitelockDomain != "" && this.domain == this.sitelockDomain)
         {
            this.isSitelock = true;
            this.domainAllowed = true;
         }
         else if(this.domain == "barbarian-games.com")
         {
            this.isOnBarbarianGames = true;
         }
         _loc9_ = 0;
         while(_loc9_ < this.noAdsDomains.length)
         {
            if(this.domain == this.noAdsDomains[_loc9_])
            {
               this.adsAllowed = false;
               this.interlevelAdsAllowed = false;
               break;
            }
            _loc9_++;
         }
         if(this.isOnBarbarianGames)
         {
            this.sponsorLink = this.barbarianLink + "/#utm_source=" + BaseBranding.instance.domain + "&utm_medium=game&utm_content=logo&utm_campaign=" + this.gameName;
            this.barbarianLink = "http://barbarian-games.com";
            this.moreGamesLink = this.barbarianLink + "/#utm_source=" + BaseBranding.instance.domain + "&utm_medium=game&utm_content=moregames&utm_campaign=" + this.gameName;
         }
         StatisticKong.onKong = this.domain == "kongregate.com";
      }
      
      public function removeAds() : void
      {
         if(Boolean(this._adBox) && Boolean(this._adBox.parent))
         {
            this._adBox.parent.removeChild(this._adBox);
         }
         this._adBox = null;
      }
   }
}

