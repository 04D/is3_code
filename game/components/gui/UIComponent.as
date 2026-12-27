package game.components.gui
{
   import com.bglabs.data.UserData;
   import com.bglabs.display.MessageManager;
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.builders.RocketBuilder;
   import game.components.BoosterComponent;
   import game.components.EngineComponent;
   import game.components.forRocket.BuffData;
   import game.components.forRocket.BuffsComponent;
   import game.components.forRocket.HPComponent;
   import img.gui.GameWindow;
   import img.gui.game.ChallangeTimerImg;
   import img.gui.game.RecordBarImg;
   import img.radar.FuelRadarObj;
   import img.radar.GiftRadarObj;
   import img.radar.MoneyRadarObj;
   import img.radar.ObstacleRadarObj;
   import img.radar.RepairRadarObj;
   import img.radar.ShtormRadarObj;
   import img.radar.SpeedUpRadarObj;
   import img.radar.UFORadarObj;
   import img.radar.UnknownRadarObj;
   import info.GameStatistic;
   import info.RocketInfo;
   import info.challenges.tasks.TaskList;
   import lib.help.ChalHelpBtn;
   import lib.help.HelpMov;
   import lim.messages.TooHighForSpeedRaceMov;
   import settings.GameSettings;
   
   public class UIComponent extends TickedComponent
   {
      
      public static const HEIGHT_BOTTOM:int = 483;
      
      public static const HEIGHT_SIZE:int = 460;
      
      public static const HP_BAR_X:int = 4;
      
      public static const HP_BAR_Y:int = -80;
      
      public static const HP_BAR_W:int = 23;
      
      public static const HP_BAR_H:int = 76;
      
      public static const CARGO_BAR_X:int = 32;
      
      public static const CARGO_BAR_Y:int = -63;
      
      public static const CARGO_BAR_W:int = 23;
      
      public static const CARGO_BAR_H:int = 56;
      
      public var gameWindow:GameWindow;
      
      protected var _hpBarGreen:Sprite;
      
      protected var _hpBarYellow:Sprite;
      
      protected var _hpBarRed:Sprite;
      
      public var _layerEffects:Sprite;
      
      protected var _layerMessages:Sprite;
      
      protected var _messenger:MessageManager;
      
      protected var _taskList:TaskList;
      
      protected var _tastHelpBtn:ChalHelpBtn;
      
      protected var _timer:ChallangeTimerImg;
      
      protected var _recordImage:RecordBarImg;
      
      public var lockHP:Boolean = false;
      
      protected var _helpMov:HelpMov;
      
      protected var _helpType:String;
      
      protected var _lastHeight:Number = 0;
      
      public function UIComponent(param1:GameWindow)
      {
         super();
         this.gameWindow = param1;
         this.gameWindow.addMoney.stop();
         this._layerEffects = Sprite(param1.gameLayer.getChildByName("layerEffects"));
         this._layerMessages = Sprite(param1.gameLayer.getChildByName("layerMessages"));
         this._messenger = new MessageManager();
         this._messenger.addParent(this._layerMessages);
         this._messenger.x = 300;
         this._messenger.y = 240;
         this._messenger.setDisplayType(MessageManager.TY_QUERRY);
         this._hpBarGreen = new Sprite();
         this._hpBarGreen.graphics.beginFill(65280);
         this._hpBarGreen.graphics.drawRect(HP_BAR_X,HP_BAR_Y,HP_BAR_W,HP_BAR_H);
         this._hpBarGreen.graphics.endFill();
         this._hpBarYellow = new Sprite();
         this._hpBarYellow.graphics.beginFill(65280);
         this._hpBarYellow.graphics.drawRect(HP_BAR_X,HP_BAR_Y,HP_BAR_W,HP_BAR_H);
         this._hpBarYellow.graphics.endFill();
         this._hpBarRed = new Sprite();
         this._hpBarRed.graphics.beginFill(65280);
         this._hpBarRed.graphics.drawRect(HP_BAR_X,HP_BAR_Y,HP_BAR_W,HP_BAR_H);
         this._hpBarRed.graphics.endFill();
         param1.msgEndFuel.visible = false;
         this._hideHPBars();
         this.resetHeight();
         this.updateHeightDisplay();
         this.clearBuffsPanel();
      }
      
      public function addMoney(param1:int) : void
      {
         var _loc2_:int = int(this.gameWindow.moneyStr.text);
         var _loc3_:int = 1;
         _loc2_ = int(_loc2_ * 0.1) + param1;
         while(_loc2_ > 0)
         {
            _loc3_++;
            _loc2_ = int(_loc2_ * 0.1);
         }
         this.gameWindow.addMoney.x = 40 + _loc3_ * 19 + 69;
         this.gameWindow.addMoney.holder.moneyStr.text = "+" + String(param1);
         this.gameWindow.addMoney.play();
      }
      
      public function addMessage(param1:MovieClip) : void
      {
         this._messenger.addMessage(param1);
      }
      
      public function addEffect(param1:MovieClip) : void
      {
      }
      
      public function setTaskListFailed() : void
      {
         if(this._taskList)
         {
            this._taskList.setFailed();
         }
      }
      
      protected function _timeToString(param1:int) : String
      {
         var _loc2_:int = int(param1 % 1800 / 30);
         if(_loc2_ < 10)
         {
            return String(int(param1 / 1800)) + ":" + "0" + String(_loc2_);
         }
         return String(int(param1 / 1800)) + ":" + String(_loc2_);
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc6_:Number = NaN;
         this._messenger.update();
         var _loc2_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         if(_loc2_)
         {
            _loc6_ = -_loc2_.linearVelocity.y / GameSettings.MAX_SPEED;
            if(_loc6_ < 0)
            {
               _loc6_ = 0;
            }
            if(_loc6_ > 1)
            {
               _loc6_ = 1;
            }
            this.gameWindow.heightBar.speedArrow.rotation = -225 + 270 * _loc6_;
            _loc6_ = _loc2_.linearVelocity.length / GameSettings.MAX_SPEED;
            if(_loc6_ < 0)
            {
               _loc6_ = 0;
            }
            if(_loc6_ > 1)
            {
               _loc6_ = 1;
            }
            this.gameWindow.heightBar.realSpeedArrow.rotation = -225 + 270 * _loc6_;
         }
         var _loc3_:GameStatistic = RocketInfo.statistic;
         this.gameWindow.giftsStr.text = String(int(_loc3_.giftsInFlight.getValue()));
         this.gameWindow.moneyStr.text = String(int(_loc3_._moneyFromPickups.getValue()));
         var _loc4_:EngineComponent = PBE.lookupComponentByName("Rocket","Engine") as EngineComponent;
         if(_loc4_)
         {
            this.gameWindow.heightBar.fuel.fuel.fuelArrow.y = 37 - int(_loc4_.fuelPercent * 96);
         }
         var _loc5_:BoosterComponent = PBE.lookupComponentByName("Rocket","Boosters") as BoosterComponent;
         if(_loc5_)
         {
            this.gameWindow.heightBar.boosters.boosters.fuelArrow.y = -8 - int(_loc5_.fuelPercent * 50);
            this.gameWindow.heightBar.boosters.boosters.heatArrow.rotation = -135 + 250 * _loc5_.heatPercent;
         }
         this.updateBuffs();
      }
      
      protected function _hideHPBars() : void
      {
         this._hpBarGreen.visible = false;
         this._hpBarYellow.visible = false;
         this._hpBarRed.visible = false;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         this.gameWindow.hpPanel.barHolder.addChild(this._hpBarGreen);
         this.gameWindow.hpPanel.barHolder.addChild(this._hpBarYellow);
         this.gameWindow.hpPanel.barHolder.addChild(this._hpBarRed);
         this.updateRocketHealth();
         this._hpBarGreen.height = HP_BAR_H;
         this._hpBarGreen.visible = true;
         this.gameWindow.hpPanel.selfDestrBar.destrBtn.addEventListener(MouseEvent.CLICK,this.onDestrClick);
      }
      
      private function onNoDestrClick(param1:MouseEvent) : void
      {
         if(!PBE.processManager.isTicking || !RocketBuilder.started)
         {
            return;
         }
         this.gameWindow.hpPanel.selfDestrBar.gotoAndPlay("showBtn");
      }
      
      private function onYesDestrClick(param1:MouseEvent) : void
      {
         if(!PBE.processManager.isTicking || !RocketBuilder.started)
         {
            return;
         }
         RocketBuilder.fullRocketDestroy();
         if(RocketBuilder.bodyDetached)
         {
            this.gameWindow.hpPanel.selfDestrBar.gotoAndPlay("hide");
         }
         else
         {
            this.gameWindow.hpPanel.selfDestrBar.gotoAndPlay("showBtn");
         }
      }
      
      private function onDestrClick(param1:MouseEvent) : void
      {
         if(PBE.processManager.isTicking && RocketBuilder.started)
         {
            this.onYesDestrClick(param1);
         }
      }
      
      public function showFuelPanel() : void
      {
         this.gameWindow.heightBar.fuel.gotoAndPlay("show");
      }
      
      public function hideFuelPanel() : void
      {
         this.gameWindow.heightBar.fuel.gotoAndPlay("hide");
      }
      
      public function showBoosterPanel() : void
      {
         this.gameWindow.heightBar.boosters.gotoAndPlay("show");
      }
      
      public function hideBoosterPanel() : void
      {
         this.gameWindow.heightBar.boosters.gotoAndPlay("hide");
      }
      
      public function updateRocketHealth() : void
      {
         var _loc2_:Number = NaN;
         if(this.lockHP)
         {
            return;
         }
         var _loc1_:HPComponent = PBE.nameManager.lookupComponentByName("Rocket","HP") as HPComponent;
         if(_loc1_)
         {
            _loc2_ = _loc1_.hp / _loc1_.maxHP;
            this._hideHPBars();
            if(_loc2_ > 0.7)
            {
               this._hpBarGreen.height = HP_BAR_H * _loc2_;
               this._hpBarGreen.visible = true;
            }
            else if(_loc2_ > 0.4)
            {
               this._hpBarYellow.height = HP_BAR_H * _loc2_;
               this._hpBarYellow.visible = true;
            }
            else
            {
               this._hpBarRed.height = HP_BAR_H * _loc2_;
               this._hpBarRed.visible = true;
            }
         }
         else
         {
            this._hideHPBars();
            this._hpBarRed.height = 1;
            this._hpBarRed.visible = true;
         }
      }
      
      public function clearBuffsPanel() : void
      {
         this.gameWindow.buffsPanel.spBuff.alpha = 0;
         this.gameWindow.buffsPanel.spDebuff.alpha = 0;
         this.gameWindow.buffsPanel.spUpBuff.alpha = 0;
         this.gameWindow.buffsPanel.btnSpUpBuff.alpha = 0;
         this.gameWindow.buffsPanel.shockBuff.alpha = 0;
      }
      
      public function updateBuffs() : void
      {
         var _loc5_:BuffData = null;
         var _loc6_:String = null;
         var _loc7_:EngineComponent = null;
         this.clearBuffsPanel();
         var _loc1_:BuffsComponent = PBE.lookupComponentByName("Rocket","buffs") as BuffsComponent;
         if(!_loc1_)
         {
            return;
         }
         var _loc2_:Vector.<BuffData> = _loc1_.boosts;
         var _loc3_:Dictionary = new Dictionary();
         var _loc4_:Dictionary = new Dictionary();
         for each(_loc5_ in _loc2_)
         {
            if(!_loc3_[_loc5_.type])
            {
               _loc3_[_loc5_.type] = 0;
            }
            ++_loc3_[_loc5_.type];
            _loc4_[_loc5_.type] = _loc5_.count;
         }
         for(_loc6_ in _loc3_)
         {
            this.gameWindow.buffsPanel[_loc6_].numTxt.text = _loc3_[_loc6_];
            this.gameWindow.buffsPanel[_loc6_].alpha = _loc3_[_loc6_] - 1 + 0.2 + 0.8 * (_loc4_[_loc6_] / 15);
         }
         _loc7_ = PBE.lookupComponentByName("Rocket","Engine") as EngineComponent;
         if(_loc7_)
         {
            this.gameWindow.buffsPanel.shockBuff.visible = true;
            this.gameWindow.buffsPanel.shockBuff.alpha = _loc7_.shutdownTimer / 15;
         }
         else
         {
            this.gameWindow.buffsPanel.shockBuff.alpha = 0;
         }
      }
      
      private function changeDigit(param1:Number, param2:Number, param3:MovieClip, param4:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc5_ = int(param1 % (10 * param4) / param4);
         _loc6_ = int(param2 % (10 * param4) / param4);
         if(_loc5_ > _loc6_)
         {
            param3.gotoAndPlay("t" + String(_loc5_ - 1) + "_" + String(_loc5_));
         }
         else if(_loc5_ < _loc6_)
         {
            param3.gotoAndPlay("t" + String(_loc5_ + 1) + "_" + String(_loc5_));
         }
      }
      
      public function resetHeight() : void
      {
         this.gameWindow.heightStr.text = "0";
      }
      
      public function updateHeight(param1:int, param2:int) : void
      {
         var _loc3_:int = int(param1);
         this.gameWindow.heightStr.text = String(_loc3_);
      }
      
      public function updateHeightDisplay() : void
      {
      }
      
      public function clearRadar() : void
      {
         while(this.gameWindow.radar.bg.numChildren > 0)
         {
            this.gameWindow.radar.bg.removeChildAt(0);
         }
      }
      
      public function addObjToRadar(param1:int, param2:Point) : void
      {
         var _loc3_:MovieClip = null;
         switch(param1)
         {
            case RadarObject.MONEY:
               _loc3_ = new MoneyRadarObj();
               break;
            case RadarObject.FUEL:
               _loc3_ = new FuelRadarObj();
               break;
            case RadarObject.REPAIR:
               _loc3_ = new RepairRadarObj();
               break;
            case RadarObject.SHOCK:
               _loc3_ = new ShtormRadarObj();
               break;
            case RadarObject.SPEED_UP:
               _loc3_ = new SpeedUpRadarObj();
               break;
            case RadarObject.UFO:
               _loc3_ = new UFORadarObj();
               break;
            case RadarObject.GIFT:
               _loc3_ = new GiftRadarObj();
               break;
            case RadarObject.UNKNOWN:
               _loc3_ = new UnknownRadarObj();
               break;
            default:
               _loc3_ = new ObstacleRadarObj();
         }
         _loc3_.x = param2.x;
         _loc3_.y = param2.y;
         this.gameWindow.radar.bg.addChild(_loc3_);
      }
      
      public function addTaskList(param1:TaskList) : void
      {
         if(param1 == null)
         {
            return;
         }
         this._taskList = param1;
         this._layerEffects.addChild(param1.bg);
         param1.bg.x = 0;
         if(this.gameWindow.radar.visible)
         {
            param1.bg.y = this.gameWindow.radar.y + 30 + this.gameWindow.radar.height * 0.5;
         }
         else
         {
            param1.bg.y = this.gameWindow.radar.y + 30 - this.gameWindow.radar.height * 0.5;
         }
      }
      
      public function removeTimer() : void
      {
         if(this._timer)
         {
            this._layerEffects.removeChild(this._timer);
            this._timer = null;
         }
      }
      
      public function hideRecord() : void
      {
         if(this._recordImage)
         {
            this._recordImage.visible = false;
         }
      }
      
      public function addTooHighForSpeedRace() : MovieClip
      {
         var _loc1_:TooHighForSpeedRaceMov = new TooHighForSpeedRaceMov();
         _loc1_.x = 270;
         _loc1_.y = 230;
         this._layerEffects.addChild(_loc1_);
         _loc1_.visible = false;
         _loc1_.stop();
         return _loc1_;
      }
      
      public function timeAddedToTimer() : void
      {
         this._timer.play();
      }
      
      public function showHelp(param1:String, param2:Boolean = false) : void
      {
         if(Boolean(UserData.instance.getData("hlp_" + param1,false)) && !param2)
         {
            return;
         }
         this._helpType = param1;
         PBE.processManager.stop();
         SoundManager.instance.stop();
         if(!this._helpMov)
         {
            this._helpMov = new HelpMov();
            this._helpMov.x = -30;
            this._helpMov.mouseIco.visible = false;
            this.gameWindow.addChild(this._helpMov);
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
         this.gameWindow.removeChild(this._helpMov);
         this._helpMov = null;
         PBE.processManager.start();
         SoundManager.instance.play();
         UserData.instance.setData("hlp_" + this._helpType,true);
      }
      
      private function onHelpClick(param1:MouseEvent) : void
      {
         this._helpMov.mouseIco.visible = false;
         this._helpMov.play();
      }
      
      private function onTaskHelpClick(param1:MouseEvent) : void
      {
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         this.onHelpComplete();
         if(this._helpMov)
         {
            this._helpMov.removeEventListener(MouseEvent.CLICK,this.onHelpClick);
            this._helpMov.removeEventListener(Event.COMPLETE,this.onHelpComplete);
         }
         this.gameWindow.hpPanel.barHolder.removeChild(this._hpBarGreen);
         this.gameWindow.hpPanel.barHolder.removeChild(this._hpBarYellow);
         this.gameWindow.hpPanel.barHolder.removeChild(this._hpBarRed);
         this.gameWindow.hpPanel.selfDestrBar.destrBtn.removeEventListener(MouseEvent.CLICK,this.onDestrClick);
         if(this._timer)
         {
            this._layerEffects.removeChild(this._timer);
            this._timer = null;
         }
         if(this._taskList)
         {
            this._layerEffects.removeChild(this._taskList.bg);
            this._taskList = null;
         }
         if(this._tastHelpBtn)
         {
            this._layerEffects.removeChild(this._tastHelpBtn);
            this._tastHelpBtn.removeEventListener(MouseEvent.CLICK,this.onTaskHelpClick);
            this._tastHelpBtn = null;
         }
         this.gameWindow = null;
         this._hpBarGreen = null;
         this._hpBarYellow = null;
         this._hpBarRed = null;
         this._layerEffects = null;
         this._layerMessages = null;
         this._messenger = null;
         this._taskList = null;
         this._tastHelpBtn = null;
         this._timer = null;
         if(Boolean(this._recordImage) && Boolean(this._recordImage.parent))
         {
            this._recordImage.parent.removeChild(this._recordImage);
         }
         this._recordImage = null;
         this._helpMov = null;
         this._helpType = null;
      }
      
      public function get layerMessages() : Sprite
      {
         return this._layerMessages;
      }
   }
}

