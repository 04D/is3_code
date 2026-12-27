package screen
{
   import com.bglabs.data.UserData;
   import com.bglabs.display.BitmapHolder;
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.engine.PBE;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.builders.RocketBuilder;
   import img.gui.AvailableItem;
   import img.gui.DescriptionClosedPanelImg;
   import img.gui.DescriptionPanelImg;
   import img.gui.DescriptionPanelUpgImg;
   import img.gui.LoadingWindow;
   import img.gui.UpgradesWindow;
   import img.gui.shop.RocketStatsImg;
   import info.GameStatistic;
   import info.RocketInfo;
   import info.parts.BasePart;
   import info.parts.PartStats;
   import info.parts.PartTypes;
   import info.parts.PartsManager;
   import info.unlocks.UnlockKeyInfo;
   import info.unlocks.misc.UnlockableData;
   import info.upgrades.HiddenXMLUpgrade;
   import lib.gui.MissionsInfo;
   import lib.gui.ShopRocketBgImg;
   import lib.gui.UnlockWindowAnimMov;
   import lib.gui.missions.MissionUnlockPointImg;
   import lib.gui.upgrades.ItemsRemovedMsgMov;
   import lib.help.HelpMov;
   import lib.messages.NoSlotsMov;
   import lib.music.ShopMusic;
   import lib.preloader.SnowflakePreImg;
   import lib.sounds.ClickTabsBtnSnd;
   import lib.sounds.PopupWindowSnd;
   import lib.unlocks.BasicPartsImg;
   import lib.upgrades.ImagesForUpgrMessagesMov;
   import screen.shop.Cell;
   import settings.GameSettings;
   import upg_ach_game.BGE;
   import upg_ach_game.BaseBranding;
   import upg_ach_game.player.upgrades.Upgrade;
   import upg_ach_game.screens.UpgradesScreenTemplate;
   
   public class ShopScreen extends UpgradesScreenTemplate
   {
      
      protected var _unlockImages:Vector.<MissionUnlockPointImg>;
      
      protected var _shoppingList:Vector.<Cell>;
      
      protected var _rocketImage:MovieClip;
      
      protected var _shopLayer:Sprite;
      
      protected var _descrLayer:Sprite;
      
      protected var _descrPanel:DescriptionPanelImg;
      
      protected var _descrPanelUpg:DescriptionPanelUpgImg;
      
      protected var _descrPanelClosed:DescriptionClosedPanelImg;
      
      protected var _lastType:String;
      
      protected var _unlockMessage:UnlockWindowAnimMov;
      
      protected var _itemsRemovedMsg:ItemsRemovedMsgMov;
      
      protected var _anims:Vector.<FallAnimation>;
      
      protected var _rocketBg:ShopRocketBgImg;
      
      protected var _helpType:String;
      
      protected var _helpMov:HelpMov;
      
      public function ShopScreen()
      {
         super();
         this._unlockImages = new Vector.<MissionUnlockPointImg>();
         this._shoppingList = new Vector.<Cell>();
         this._rocketImage = new MovieClip();
         this._rocketBg = new ShopRocketBgImg();
         this.window.rocketWindow.addChildAt(this._rocketBg,0);
         this.window.rocketWindow.addChildAt(this._rocketImage,1);
         this.window.infoWindow.visible = false;
         this._descrPanel = new DescriptionPanelImg();
         this._descrPanelUpg = new DescriptionPanelUpgImg();
         this._descrPanelClosed = new DescriptionClosedPanelImg();
         this._shopLayer = new Sprite();
         this.window.addChild(this._shopLayer);
         this._descrLayer = new Sprite();
         this.window.addChild(this._descrLayer);
         this._descrLayer.addChild(this._descrPanel);
         this._descrLayer.addChild(this._descrPanelUpg);
         this._descrLayer.addChild(this._descrPanelClosed);
         this._descrPanel.visible = false;
         this._descrPanel.mouseChildren = false;
         this._descrPanel.mouseEnabled = false;
         this._descrPanelUpg.visible = false;
         this._descrPanelUpg.mouseChildren = false;
         this._descrPanelUpg.mouseEnabled = false;
         this._descrPanelClosed.visible = false;
         this._descrPanelClosed.mouseChildren = false;
         this._descrPanelClosed.mouseEnabled = false;
         this.createUnlockImages();
         this.hideShopHint();
         this.window.gifts.addEventListener(MouseEvent.MOUSE_MOVE,this.showShopHint);
         this.window.gifts.addEventListener(MouseEvent.MOUSE_OUT,this.hideShopHint);
         this.window.missionsInfo.addEventListener(MouseEvent.MOUSE_MOVE,this.showShopHint);
         this.window.missionsInfo.addEventListener(MouseEvent.MOUSE_OUT,this.hideShopHint);
         this.window.rocketWindow.record_hint.addEventListener(MouseEvent.MOUSE_MOVE,this.showShopHint);
         this.window.rocketWindow.record_hint.addEventListener(MouseEvent.MOUSE_OUT,this.hideShopHint);
         this.window.rocketWindow.stats_hint.addEventListener(MouseEvent.MOUSE_MOVE,this.showShopHint);
         this.window.rocketWindow.stats_hint.addEventListener(MouseEvent.MOUSE_OUT,this.hideShopHint);
         this._anims = new Vector.<FallAnimation>();
         this.addLogo();
      }
      
      private function addLogo() : void
      {
         var _loc1_:MovieClip = BaseBranding.instance.getSponsorLogo("shop");
         if(_loc1_)
         {
            _window.addChild(_loc1_);
            _loc1_.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick,false,0,true);
         }
         if(_window.moreGamesBtn)
         {
            _window.moreGamesBtn.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onMoreGamesClick,false,0,true);
         }
      }
      
      private function hideShopHint(param1:MouseEvent = null) : void
      {
         _window.shopHint.visible = false;
      }
      
      private function showShopHint(param1:MouseEvent) : void
      {
         _window.addChild(_window.shopHint);
         _window.shopHint.gotoAndStop(param1.currentTarget.name);
         _window.shopHint.visible = true;
         _window.shopHint.x = param1.stageX - PBE.mainClass.x;
         _window.shopHint.y = param1.currentTarget.y - 50;
         _window.shopHint.x = Math.min(_window.shopHint.x,600 - _window.shopHint.width * 0.5);
      }
      
      private function onbgLogoClick(param1:MouseEvent) : void
      {
         BaseBranding.instance.onBarbarianLogoClick("credits");
      }
      
      private function createUnlockImages() : void
      {
      }
      
      public function get window() : UpgradesWindow
      {
         return UpgradesWindow(_window);
      }
      
      override public function onShow() : void
      {
         var _loc2_:FallAnimation = null;
         super.onShow();
         this.prepaireMissions();
         this.window.head.addEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.headBtnOn.visible = false;
         this.window.body.addEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.bodyBtnOn.visible = false;
         this.window.fins.addEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.finsBtnOn.visible = false;
         this.window.engines.addEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.enginesBtnOn.visible = false;
         this.window.boosters.addEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.boostersBtnOn.visible = false;
         this.window.misc.addEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.miscBtnOn.visible = false;
         this.window.misc2.addEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.misc2BtnOn.visible = false;
         this.initItemsCount();
         this.window.helpBtn.addEventListener(MouseEvent.CLICK,this.onHelpBtnClick);
         this.window.sponsorLogo.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
         if(this.window.barbarianLogo)
         {
            this.window.barbarianLogo.addEventListener(MouseEvent.CLICK,this.onBarbarianLogoClick);
         }
         if(this._lastType)
         {
            this.showParts(this._lastType);
            this.window[this._lastType + "BtnOn"].visible = true;
         }
         else
         {
            this.showParts(PartTypes.HEAD);
            this.window.headBtnOn.visible = true;
         }
         RocketInfo.info.upgrades.activateOverOut(this.onUpgrOver,this.onOut);
         this.onRocketClick();
         this.window.rocketBtn.addEventListener(MouseEvent.CLICK,this.onRocketClick);
         this.window.rocketBtn.visible = false;
         this.window.statsBtn.addEventListener(MouseEvent.CLICK,this.onStatsClick);
         this.window.rocketWindow.visible = true;
         this.updateRocketImage();
         this.updateDevices();
         this.updateStats();
         var _loc1_:int = RocketInfo.statistic.giftsTotal.getValue();
         if(_loc1_ >= GameSettings.GIFTS_TO_COMPLETE)
         {
            this.window.completeIcon.visible = true;
            this.window.gifts.txt.visible = false;
            this.window.gifts.gotoAndStop(100);
         }
         else
         {
            this.window.completeIcon.visible = false;
            this.window.gifts.txt.text = String(_loc1_) + "/" + String(GameSettings.GIFTS_TO_COMPLETE);
            this.window.gifts.gotoAndStop(int(100 * _loc1_ / GameSettings.GIFTS_TO_COMPLETE) + 1);
         }
         this.window.rocketWindow.heightStr.text = int(RocketInfo.statistic.maxHeight.getValue()).toString();
         this.window.settingsBtn.addEventListener(MouseEvent.CLICK,this.onSettings);
         if(SoundManager.instance.getSoundByName("shop") == null)
         {
            SoundManager.instance.addWithName("shop",new ShopMusic(),SoundManager.MUSIC,0,int.MAX_VALUE);
         }
         else
         {
            SoundManager.instance.getSoundByName("shop").play();
         }
         var _loc3_:int = 0;
         while(_loc3_ < 12)
         {
            _loc2_ = new FallAnimation(new SnowflakePreImg(),5,190,-200,-50,500,1,1,0.4);
            this._rocketBg.effects.addChild(_loc2_);
            this._anims.push(_loc2_);
            _loc3_++;
         }
         this.refreshMissionInfo();
      }
      
      private function refreshMissionInfo() : void
      {
         var _loc1_:MissionsInfo = null;
         this.window.noMission.visible = RocketInfo.info.missions.selectedMission == null;
         if(RocketInfo.info.missions.selectedMission)
         {
            _loc1_ = this.window.missionsInfo;
            _loc1_.descrStr.text = RocketInfo.info.missions.selectedMission.getShopDescription();
            _loc1_.moneyStr.text = RocketInfo.info.missions.selectedMission.reward.toString();
            _loc1_.statRewardStr.text = "+" + String(RocketInfo.info.missions.selectedMission.getStatReward());
         }
      }
      
      private function onBarbarianLogoClick(param1:MouseEvent) : void
      {
         BaseBranding.instance.onBarbarianLogoClick("shopScr");
      }
      
      private function onHelpBtnClick(param1:MouseEvent) : void
      {
         this.showHelp("shop",true);
      }
      
      public function showHelp(param1:String, param2:Boolean = false) : void
      {
         if(Boolean(UserData.instance.getData("hlp_" + param1,false)) && !param2)
         {
            return;
         }
         this._helpType = param1;
         PBE.processManager.stop();
         SoundManager.instance.add(new PopupWindowSnd(),SoundManager.SFX);
         if(!this._helpMov)
         {
            this._helpMov = new HelpMov();
            this._helpMov.mouseIco.visible = false;
            this.window.addChild(this._helpMov);
         }
         this._helpMov.gotoAndPlay(param1);
         this._helpMov.addEventListener(MouseEvent.CLICK,this.onHelpClick);
         this._helpMov.addEventListener(Event.COMPLETE,this.onHelpComplete);
      }
      
      private function onHelpComplete(param1:Event = null) : void
      {
         if(!this._helpMov)
         {
            return;
         }
         this._helpMov.removeEventListener(MouseEvent.CLICK,this.onHelpClick);
         this._helpMov.removeEventListener(Event.COMPLETE,this.onHelpComplete);
         this.window.removeChild(this._helpMov);
         this._helpMov = null;
         SoundManager.instance.play();
         UserData.instance.setData("hlp_" + this._helpType,true);
      }
      
      private function onHelpClick(param1:MouseEvent) : void
      {
         this._helpMov.mouseIco.visible = false;
         this._helpMov.play();
      }
      
      private function prepaireMissions() : void
      {
      }
      
      private function onChallangesClick(param1:MouseEvent) : void
      {
         this.onHelpComplete();
         BGE.sounds.buttonClick();
         PBE.screenManager.goto("challanges");
      }
      
      override protected function onGameClick(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = new LoadingWindow();
         _loc2_.name = "loading";
         PBE.mainStage.addChild(_loc2_);
         super.onGameClick(param1);
      }
      
      private function onSettings(param1:MouseEvent) : void
      {
         BGE.sounds.buttonClick();
         PBE.screenManager.goto("settings");
      }
      
      private function onStatsClick(param1:MouseEvent = null) : void
      {
         SoundManager.instance.add(new ClickTabsBtnSnd(),SoundManager.SFX);
         this.hideWindows();
         this.window.statsWindow.visible = true;
         this.window.rocketWindow.visible = false;
         this.window.statsBtn.visible = false;
         this.window.rocketBtn.visible = true;
      }
      
      private function onRocketClick(param1:MouseEvent = null) : void
      {
         if(param1)
         {
            SoundManager.instance.add(new ClickTabsBtnSnd(),SoundManager.SFX);
         }
         this.hideWindows();
         this.window.statsWindow.visible = false;
         this.window.rocketWindow.visible = true;
         this.window.statsBtn.visible = true;
         this.window.rocketBtn.visible = false;
      }
      
      private function onDeviceClick(param1:MouseEvent) : void
      {
         SoundManager.instance.add(new ClickTabsBtnSnd(),SoundManager.SFX);
         this.hideWindows();
         this.window.deviceWindow.visible = true;
      }
      
      public function hideWindows() : void
      {
         this.window.rocketWindow.visible = false;
         this.window.statsWindow.visible = false;
         this.window.infoWindow.visible = false;
         this.window.deviceWindow.visible = false;
      }
      
      override public function onHide() : void
      {
         this._descrPanel.visible = false;
         RocketInfo.info.upgrades.deactivateOverOut();
         super.onHide();
         BGE.playerInfo.save();
         this.window.head.removeEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.body.removeEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.fins.removeEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.engines.removeEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.boosters.removeEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.misc.removeEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.misc2.removeEventListener(MouseEvent.CLICK,this.onShopClick);
         this.window.helpBtn.removeEventListener(MouseEvent.CLICK,this.onHelpBtnClick);
         this.window.sponsorLogo.removeEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
         if(this.window.barbarianLogo)
         {
            this.window.barbarianLogo.removeEventListener(MouseEvent.CLICK,this.onBarbarianLogoClick);
         }
         this.window.rocketBtn.removeEventListener(MouseEvent.CLICK,this.onRocketClick);
         this.window.statsBtn.removeEventListener(MouseEvent.CLICK,this.onStatsClick);
         this.window.settingsBtn.removeEventListener(MouseEvent.CLICK,this.onSettings);
         var _loc1_:* = int(this._anims.length - 1);
         while(_loc1_ >= 0)
         {
            this._anims[_loc1_].clear();
            _loc1_--;
         }
         this._anims.length = 0;
      }
      
      private function onShopClick(param1:MouseEvent) : void
      {
         SoundManager.instance.add(new ClickTabsBtnSnd(),SoundManager.SFX);
         this.window.headBtnOn.visible = false;
         this.window.bodyBtnOn.visible = false;
         this.window.finsBtnOn.visible = false;
         this.window.enginesBtnOn.visible = false;
         this.window.boostersBtnOn.visible = false;
         this.window.miscBtnOn.visible = false;
         this.window.misc2BtnOn.visible = false;
         this.window[param1.target.name + "BtnOn"].visible = true;
         this.showParts(param1.target.name);
      }
      
      protected function _cleatShopList() : void
      {
         var _loc1_:* = int(this._shoppingList.length - 1);
         while(_loc1_ >= 0)
         {
            this._shoppingList[_loc1_].destroy();
            this._shoppingList.splice(_loc1_,1);
            _loc1_--;
         }
      }
      
      protected function updateRocketImage() : void
      {
         var _loc1_:MovieClip = null;
         _loc1_ = this._rocketImage.getChildByName("rocket") as MovieClip;
         if(_loc1_)
         {
            this._rocketImage.removeChild(_loc1_);
         }
         _loc1_ = RocketBuilder.createRocketImage();
         _loc1_.name = "rocket";
         var _loc2_:Rectangle = _loc1_.getBounds(_loc1_);
         _loc1_.x = 98 + _loc2_.width * 0.5 + _loc2_.x;
         _loc1_.y = 195 - _loc2_.y - _loc2_.height;
         this._rocketImage.addChild(_loc1_);
      }
      
      protected function updateCallback(param1:int = 0) : void
      {
         switch(param1)
         {
            case Cell.MONEY:
               this.onBuy();
               break;
            case Cell.SLOTS:
               this.showParts(this._lastType);
               break;
            case Cell.SLOTS_CHECK:
               this.checkSlots();
               break;
            case Cell.ROCKET:
               this.updateRocketImage();
               break;
            case Cell.DEVICE:
               this.updateDevices();
               break;
            case Cell.STATS:
               this.updateStats();
               break;
            case Cell.UPGR:
               this.updateUpgrades();
               break;
            case Cell.NO_SLOTS:
               this.upgrateNoSlots();
         }
      }
      
      private function upgrateNoSlots() : void
      {
         var _loc1_:NoSlotsMov = new NoSlotsMov();
         _loc1_.x = 0;
         _loc1_.y = 0;
         _window.addChild(_loc1_);
      }
      
      private function checkSlots() : void
      {
         if(RocketInfo.info.parts.getStat(PartStats.SLOTS) > RocketInfo.info.parts.getStat(PartStats.MAX_SLOTS))
         {
            this._itemsRemovedMsg = new ItemsRemovedMsgMov();
            this._itemsRemovedMsg.y = GameSettings.GAME_HEIGHT * 0.5 + 10;
            this._itemsRemovedMsg.x = GameSettings.GAME_WIDTH * 0.5;
            this._itemsRemovedMsg.window.okBtn.addEventListener(MouseEvent.CLICK,this.onItemsRemovedMsgClick);
            _window.addChild(this._itemsRemovedMsg);
            RocketInfo.info.parts.uninstallAllMisc();
         }
      }
      
      private function onItemsRemovedMsgClick(param1:MouseEvent) : void
      {
         this._itemsRemovedMsg.window.okBtn.removeEventListener(MouseEvent.CLICK,this.onItemsRemovedMsgClick);
         _window.removeChild(this._itemsRemovedMsg);
         this._itemsRemovedMsg = null;
      }
      
      public function updateUpgrades() : void
      {
         RocketInfo.info.upgrades.deactivate();
         RocketInfo.info.upgrades.activate(_window,this.updateCallback);
      }
      
      public function updateStats() : void
      {
         var _loc1_:RocketStatsImg = this.window.rocketWindow.getChildByName("stats") as RocketStatsImg;
         var _loc2_:PartsManager = RocketInfo.info.parts;
         _loc1_.slots.text = String(_loc2_.getStatValue(PartStats.SLOTS,0));
         _loc1_.max_slots.text = String(_loc2_.getStatValue(PartStats.MAX_SLOTS,0));
         _loc1_.weight.text = String(int(_loc2_.getStatValue(PartStats.WEIGHT,0)));
         RocketInfo.info.parts.insertStatsInfo(this.window.statsWindow);
      }
      
      public function updateDevices() : void
      {
      }
      
      protected function showParts(param1:String) : void
      {
         var _loc3_:MovieClip = null;
         var _loc4_:Cell = null;
         var _loc5_:Point = null;
         this._lastType = param1;
         this._cleatShopList();
         var _loc2_:Vector.<BasePart> = RocketInfo.info.parts.getPartsList(param1);
         var _loc6_:int = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc4_ = new Cell(_loc2_[_loc6_],this.updateCallback,this.onOver,this.onOut,this.onClosedOver,this.onClosedOut);
            _loc4_.x = 66 + 74 * (_loc6_ % 4);
            _loc4_.y = 95 + 71 * int(_loc6_ / 4);
            this._shoppingList.push(_loc4_);
            this._shopLayer.addChild(_loc4_.bg);
            _loc6_++;
         }
      }
      
      override protected function onBuy() : void
      {
         super.onBuy();
         this.initItemsCount();
      }
      
      private function initItemsCount() : void
      {
         var _loc3_:AvailableItem = null;
         var _loc4_:Vector.<BasePart> = null;
         var _loc5_:String = null;
         var _loc6_:BasePart = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc1_:Vector.<String> = Vector.<String>(["head","body","fins","engines","boosters","misc","misc2"]);
         var _loc2_:int = 0;
         var _loc7_:int = BGE.playerInfo.statictic.upgradeResuorse.getValue();
         var _loc8_:int = 0;
         var _loc9_:int = int(_loc1_.length);
         while(_loc8_ < _loc9_)
         {
            _loc5_ = _loc1_[_loc8_];
            _loc4_ = RocketInfo.info.parts.getPartsList(_loc5_);
            _loc2_ = 0;
            _loc3_ = this.window[_loc5_ + "Count"] as AvailableItem;
            _loc10_ = 0;
            _loc11_ = int(_loc4_.length);
            while(_loc10_ < _loc11_)
            {
               _loc6_ = _loc4_[_loc10_];
               if(_loc6_.isOpen() && !_loc6_.bought && _loc6_.price < _loc7_)
               {
                  _loc2_++;
               }
               _loc10_++;
            }
            if(_loc2_ == 0)
            {
               _loc3_.visible = false;
            }
            else
            {
               _loc3_.visible = true;
            }
            _loc3_.text.text = _loc2_.toString();
            _loc8_++;
         }
      }
      
      private function onClosedOut() : void
      {
         this._descrPanelClosed.visible = false;
         this._hideDescriprions();
      }
      
      private function onClosedOver(param1:BasePart, param2:Number, param3:Number) : void
      {
         var _loc4_:int = 0;
         this._descrPanelClosed.x = param2;
         this._descrPanelClosed.y = param3 + 39;
         this.__positionDesriptionPanel(this._descrPanelClosed);
         if(param1.type != PartTypes.MISC && param1.type != PartTypes.MISC2)
         {
            _loc4_ = int(RocketInfo.info.missions.unlockInfo[param1.unlockKey]);
            _loc4_ = _loc4_ - RocketInfo.statistic.giftsTotal.getValue();
            this._descrPanelClosed.descriptionTxt.text = "Collect " + _loc4_.toString() + " more gifts to unlock";
         }
         else
         {
            this._descrPanelClosed.descriptionTxt.text = "Can be unlocked by Achievement";
         }
         this._descrPanelClosed.visible = true;
      }
      
      protected function _hideDescriprions() : void
      {
         this._descrPanel.visible = false;
         this._descrPanelClosed.visible = false;
         this._descrPanelUpg.visible = false;
      }
      
      public function onUpgrOver(param1:Upgrade) : void
      {
         var _loc2_:MovieClip = param1.getImage();
         this._descrPanelUpg.x = _loc2_.x;
         this._descrPanelUpg.y = _loc2_.y - 33 - this._descrPanel.height;
         this.__positionDesriptionPanel(this._descrPanelUpg);
         this._descrPanelUpg.visible = true;
         this._descrPanelUpg.descriptionTxt.text = param1.description;
         this._descrPanelUpg.nameTxt.text = param1.name;
      }
      
      protected function __positionDesriptionPanel(param1:MovieClip) : void
      {
         if(param1.x - param1.width * 0.5 < 22)
         {
            param1.x = 22 + param1.width * 0.5;
         }
         if(param1.x + param1.width * 0.5 > 578)
         {
            param1.x = 578 - param1.width * 0.5;
         }
      }
      
      public function onOut() : void
      {
         this._hideDescriprions();
         this._descrPanelUpg.visible = false;
         this._descrPanel.visible = false;
      }
      
      public function onOver(param1:BasePart, param2:Number, param3:Number) : void
      {
         this._descrPanel.x = param2;
         this._descrPanel.y = param3 + 39;
         this.__positionDesriptionPanel(this._descrPanel);
         this._descrPanel.descriptionTxt.text = param1.description;
         this._descrPanel.nameTxt.text = param1.name;
         param1.generateBonusDesc(this._descrPanel);
         this._descrPanel.visible = true;
      }
      
      override public function onFrame(param1:Number) : void
      {
         var _loc2_:UnlockKeyInfo = null;
         var _loc3_:HiddenXMLUpgrade = null;
         var _loc4_:BasePart = null;
         var _loc5_:ImagesForUpgrMessagesMov = null;
         var _loc6_:MovieClip = null;
         super.onFrame(param1);
         this.updateStats();
         if(RocketInfo.statistic._moneyForAchievements.getValue() > 0)
         {
            RocketInfo.statistic.sendVar(GameStatistic.MONEY,RocketInfo.statistic._moneyForAchievements.getValue());
            RocketInfo.statistic._moneyForAchievements.reset();
            this.onBuy();
         }
         if(this._unlockMessage)
         {
            if(this._unlockMessage.currentFrame == this._unlockMessage.totalFrames)
            {
               _window.removeChild(this._unlockMessage);
               this._unlockMessage.window.okBtn.removeEventListener(MouseEvent.CLICK,this.onMessageOk);
               this._unlockMessage = null;
               _loc2_ = RocketInfo.info.unlocks.getMessage();
               _loc2_.messageShown();
               RocketInfo.info.save();
               this.showParts(this._lastType);
            }
         }
         else
         {
            _loc2_ = RocketInfo.info.unlocks.getMessage();
            if(Boolean(_loc2_) && Boolean(_loc2_.getUnlockable()))
            {
               this._unlockMessage = new UnlockWindowAnimMov();
               this._unlockMessage.x = 300;
               this._unlockMessage.y = 260;
               _window.addChild(this._unlockMessage);
               SoundManager.instance.add(new PopupWindowSnd(),SoundManager.SFX);
               this._unlockMessage.window.okBtn.addEventListener(MouseEvent.CLICK,this.onMessageOk);
               switch(_loc2_.getUnlockable().type)
               {
                  case UnlockableData.UPGR:
                     _loc3_ = _loc2_.getUnlockable().data as HiddenXMLUpgrade;
                     if(_loc3_)
                     {
                        this._unlockMessage.window.nameTxt.text = "New Upgrade \n Unlocked";
                        _loc5_ = new ImagesForUpgrMessagesMov();
                        _loc5_.gotoAndStop(_loc2_.key);
                        this._unlockMessage.window.imgHolder.addChild(_loc5_);
                        this._unlockMessage.window.descriptionTxt.text = _loc3_.description;
                     }
                     break;
                  case UnlockableData.PART:
                     _loc4_ = _loc2_.getUnlockable().data as BasePart;
                     if(_loc4_)
                     {
                        this._unlockMessage.window.nameTxt.text = "New Item \n Unlocked";
                        _loc6_ = _loc4_.createShopImage();
                        this._unlockMessage.window.imgHolder.addChild(_loc6_);
                        this._unlockMessage.window.descriptionTxt.text = _loc4_.description;
                     }
                     break;
                  case UnlockableData.GROUP:
                     this._unlockMessage.window.nameTxt.text = "New Items \n Unlocked";
                     this._unlockMessage.window.imgHolder.addChild(new BitmapHolder(new BasicPartsImg()));
                     this._unlockMessage.window.descriptionTxt.text = _loc2_.getUnlockable().data as String;
               }
            }
         }
      }
      
      private function onMessageOk(param1:MouseEvent) : void
      {
         BGE.sounds.buttonClick();
         this._unlockMessage.play();
      }
   }
}

