package screen
{
   import com.bglabs.data.UserData;
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.engine.PBE;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import game.builders.GameBuilder;
   import img.gui.result.ResultAnimMov;
   import img.gui.result.ResultImg;
   import img.gui.result.SignatureMov;
   import img.gui.result.StampAnimMov;
   import info.GameStatistic;
   import info.RocketInfo;
   import lib.sounds.ResultsPenSnd;
   import lib.sounds.ResultsStampSnd;
   import settings.GameSettings;
   import upg_ach_game.BaseBranding;
   import upg_ach_game.player.statistic.Stat;
   import upg_ach_game.screens.Screens;
   
   public class ResultScreen
   {
      
      private var adBox:MovieClip;
      
      public const DELAY:int = 3;
      
      public var window:ResultImg;
      
      protected var total:int;
      
      protected var summToAdd:int;
      
      protected var step:int;
      
      protected var _state:int;
      
      protected var _stringToWrite:String = "";
      
      protected var _stringWritten:String = "";
      
      protected var _targetText:TextField;
      
      protected var _delay:int;
      
      protected var _maxDelay:int = 2;
      
      protected var _stateDelay:int = 0;
      
      protected var _moneyTime:int;
      
      protected var _moneyHeight:int;
      
      protected var _moneyCheckpoints:int;
      
      protected var _moneyAchievements:int;
      
      protected var _moneyPickups:int;
      
      protected var _moneyMisc:int;
      
      protected var _flightTime:int;
      
      protected var _maxHeight:int;
      
      protected var _gifts:int;
      
      protected var _ufoDestroyed:int;
      
      protected var _hp:int;
      
      protected var _mod:Number;
      
      protected var _job:Boolean;
      
      protected var _jobComplete:Boolean;
      
      protected var _jobReward:int;
      
      protected var _missionReward:int;
      
      protected var _missionIsComplete:Boolean;
      
      protected var _thereIsMission:Boolean;
      
      protected var stamp:StampAnimMov;
      
      public var skipCount:Boolean;
      
      public function ResultScreen(param1:ResultAnimMov, param2:Boolean)
      {
         var _loc4_:Stat = null;
         super();
         this.window = param1.window;
         this.window.y -= 30;
         this.window.end.addEventListener(MouseEvent.CLICK,this.onEnd);
         this.window.end.visible = false;
         this.window.restartBtn.visible = false;
         this._state = 0;
         this.total = 0;
         this.summToAdd = 0;
         if(RocketInfo.info.missions.selectedMission)
         {
            if(RocketInfo.info.missions.selectedMission.isComplete)
            {
               this._missionIsComplete = true;
               this._missionReward = RocketInfo.info.missions.selectedMission.reward;
            }
            else
            {
               this._missionIsComplete = false;
               this._missionReward = 0;
            }
            this._thereIsMission = true;
         }
         else
         {
            this._thereIsMission = false;
         }
         RocketInfo.info.missions.submit();
         this._job = false;
         this._jobComplete = false;
         var _loc3_:GameStatistic = RocketInfo.statistic;
         this._moneyTime = 0;
         this._moneyHeight = int(_loc3_._moneyForHeight.getValue());
         _loc3_.sendVar(GameStatistic.MONEY,int(this._moneyHeight));
         this._moneyCheckpoints = 0;
         _loc3_.sendVar(GameStatistic.MONEY,int(this._moneyCheckpoints));
         this._moneyAchievements = int(_loc3_._moneyForAchievements.getValue());
         _loc3_.sendVar(GameStatistic.MONEY,int(this._moneyAchievements));
         this._moneyPickups = int(_loc3_._moneyFromPickups.getValue());
         _loc3_.sendVar(GameStatistic.MONEY,int(this._moneyPickups));
         this._moneyMisc = int(_loc3_._moneyMisc.getValue());
         _loc3_.sendVar(GameStatistic.MONEY,int(this._moneyMisc));
         this._ufoDestroyed = int(_loc3_.getStatByName("st_destrUfo").getValue());
         this._flightTime = _loc3_._flightTime.getValue();
         this._maxHeight = _loc3_._maxHeight.getValue();
         this._gifts = _loc3_.giftsInFlight.getValue();
         RocketInfo.submitAll();
         _loc3_.reset();
         this.window.candyImg.visible = false;
         this.window.giftImg.visible = false;
         this.window.sponsor.visible = false;
         this.window.sponsor.alpha = 1;
         this.window.sponsor.buttonMode = true;
         this.window.sponsor.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
         RocketInfo.info.missions.selectRandomMission();
         RocketInfo.info.save();
         if(StatisticKong.onKong)
         {
            StatisticKong.sendStats(StatisticKong.SPEED,_loc3_.maxSpeed.getValue());
            StatisticKong.sendStats(StatisticKong.MISSIONS,_loc3_.missionsComplete.getValue());
            _loc4_ = _loc3_.getStatByName("st_destrUfoTot");
            if(_loc4_)
            {
               StatisticKong.sendStats(StatisticKong.UFO,_loc4_.getValue());
            }
            _loc4_ = _loc3_.getStatByName("st_destrAlTot");
            if(_loc4_)
            {
               StatisticKong.sendStats(StatisticKong.ELVES,_loc4_.getValue());
            }
            StatisticKong.sendStats(StatisticKong.UFOHunt,this._ufoDestroyed);
            StatisticKong.sendStats(StatisticKong.SWEETS,this._moneyPickups);
            StatisticKong.sendStats(StatisticKong.GIFTS,this._gifts);
            StatisticKong.sendStats(StatisticKong.ACE,_loc3_._aceH.getValue());
            StatisticKong.sendStats(StatisticKong.HEIGHT,_loc3_.maxHeight.getValue());
         }
         this.skipCount = false;
         BaseBranding.instance.showInterlevelAds(this.window.adBoxHolder);
         this.window.rewardText.visible = false;
         this.window.addEventListener(MouseEvent.CLICK,this.clickToSkip);
         this.addLogo();
      }
      
      private function addLogo() : void
      {
         var _loc1_:MovieClip = null;
         _loc1_ = BaseBranding.instance.getSponsorLogo("result");
         if(_loc1_)
         {
            this.window.addChild(_loc1_);
            _loc1_.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick,false,0,true);
         }
      }
      
      private function clickToSkip(param1:MouseEvent) : void
      {
         this.window.removeEventListener(MouseEvent.CLICK,this.clickToSkip);
         this.skipCount = true;
      }
      
      private function onEnd(param1:MouseEvent) : void
      {
         if(BaseBranding.instance.adsAllowed)
         {
            try
            {
               if(Boolean(this.adBox) && Boolean(this.adBox.parent))
               {
                  this.adBox.parent.removeChild(this.adBox);
               }
               if(this.adBox)
               {
                  this.adBox.removeEventListener(MouseEvent.CLICK,this.onMoreBGClick);
               }
            }
            catch(errObject:Error)
            {
            }
         }
         this.window.end.removeEventListener(MouseEvent.CLICK,this.onEnd);
         this.window.sponsor.removeEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
         var _loc2_:Boolean = UserData.instance.getData("winer",false);
         if(!_loc2_ && RocketInfo.statistic.giftsTotal.getValue() >= GameSettings.GIFTS_TO_COMPLETE)
         {
            UserData.instance.setData("winer",true);
            UserData.instance.save();
            if(GameSettings.SHOW_END_COMICS)
            {
               GameBuilder.deleteGameObjects();
               if(!PBE.screenManager.get("my_end_screen"))
               {
                  PBE.screenManager.registerScreen("my_end_screen",new EndComicsScreen());
               }
               PBE.screenManager.goto("my_end_screen");
            }
            else
            {
               GameBuilder.endGame();
            }
         }
         else
         {
            GameBuilder.endGame();
         }
         this.window.parent.parent.removeChild(this.window.parent);
      }
      
      private function onRestart(param1:MouseEvent) : void
      {
         BaseBranding.instance.removeAds();
         this.window.end.removeEventListener(MouseEvent.CLICK,this.onEnd);
         this.window.sponsor.removeEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
         this.window.parent.parent.removeChild(this.window.parent);
         GameBuilder.endGame();
         PBE.screenManager.goto(Screens.GAME);
      }
      
      private function onMoreBGClick(param1:MouseEvent) : void
      {
         BaseBranding.instance.onBarbarianLogoClick("res");
      }
      
      protected function _addSumm(param1:int) : void
      {
         this.summToAdd += param1;
         this.step = int(this.summToAdd / 30);
         if(this.step < 1)
         {
            this.step = 1;
         }
      }
      
      public function update() : void
      {
         if(this.skipCount)
         {
            while(this.window.end.visible != true)
            {
               this.updateInfo();
            }
         }
         else
         {
            this.updateInfo();
         }
      }
      
      public function updateInfo() : void
      {
         var _loc1_:SignatureMov = null;
         if(this.summToAdd > 0)
         {
            if(this.summToAdd <= this.step)
            {
               this.total += this.summToAdd;
               this.summToAdd = 0;
               this.step = 0;
            }
            else
            {
               this.total += this.step;
               this.summToAdd -= this.step;
            }
            this.window.totalTxt.text = "+" + this._addDotToNumber(this.total);
         }
         if(this._stringToWrite != "" && Boolean(this._targetText))
         {
            if(this._delay > 0)
            {
               --this._delay;
            }
            else
            {
               this._stringWritten += this._stringToWrite.substr(0,1);
               this._stringToWrite = this._stringToWrite.substr(1);
               this._targetText.text = this._stringWritten;
               if(this._stringToWrite.length == 0)
               {
                  ++this._state;
                  this._targetText = null;
                  this._stateDelay = this.DELAY;
               }
               else
               {
                  this._delay = this._maxDelay;
               }
            }
         }
         if(this._stateDelay > 0)
         {
            --this._stateDelay;
         }
         else
         {
            switch(this._state)
            {
               case 0:
                  ++this._state;
                  break;
               case 1:
                  this._stringToWrite = this._addDotToNumber(int(int(this._maxHeight) / 1000)) + "k  ft";
                  this._targetText = this.window.heightTxt;
                  this._stringWritten = "";
                  this._delay = this._maxDelay;
                  ++this._state;
                  break;
               case 2:
                  break;
               case 3:
                  this.window.heightMoney.txt.value.text = "+" + this._addDotToNumber(this._moneyHeight);
                  this.window.heightMoney.play();
                  this.window.heightMoney.txt.img.gotoAndStop("candy");
                  this._stateDelay = this.DELAY;
                  ++this._state;
                  this.window.candyImg.visible = true;
                  this.window.candyImg.gotoAndStop(2);
                  this._addSumm(this._moneyHeight);
                  break;
               case 4:
                  this.window.gathered.txt.value.text = "+" + this._addDotToNumber(this._moneyPickups);
                  this.window.gathered.play();
                  this.window.gathered.txt.img.gotoAndStop("candy");
                  this._stateDelay = this.DELAY;
                  ++this._state;
                  this._addSumm(this._moneyPickups);
                  break;
               case 5:
                  this._stringToWrite = String(this._gifts);
                  this._targetText = this.window.giftsTxt;
                  this._stringWritten = "";
                  this.window.giftImg.visible = true;
                  this.window.giftImg.gotoAndStop(2);
                  this._delay = this._maxDelay;
                  ++this._state;
                  break;
               case 6:
                  break;
               case 7:
                  this.window.achievements.txt.value.text = "+" + this._addDotToNumber(this._moneyAchievements);
                  this.window.achievements.play();
                  this.window.achievements.txt.img.gotoAndStop("candy");
                  this._stateDelay = this.DELAY;
                  ++this._state;
                  this._addSumm(this._moneyAchievements);
                  break;
               case 8:
                  if(!this._thereIsMission)
                  {
                     this._state = 9;
                  }
                  else
                  {
                     if(this._missionIsComplete)
                     {
                        this.window.missionResult.gotoAndPlay("complete");
                     }
                     else
                     {
                        this.window.missionResult.gotoAndPlay("fail");
                     }
                     this._stateDelay = this.DELAY;
                     ++this._state;
                  }
                  break;
               case 9:
                  this._targetText = this.window.missionTxt;
                  if(!this._thereIsMission)
                  {
                     this._stringToWrite = "-";
                     this._targetText.textColor = 102;
                  }
                  else if(this._missionIsComplete)
                  {
                     this._stringToWrite = "Complete";
                     this._targetText.textColor = 6020170;
                  }
                  else
                  {
                     this._stringToWrite = "Failed";
                     this._targetText.textColor = 14371402;
                  }
                  this._targetText = this.window.missionTxt;
                  this._stringWritten = "";
                  this._delay = this._maxDelay;
                  ++this._state;
                  break;
               case 10:
                  break;
               case 11:
                  if(this._thereIsMission && this._missionIsComplete)
                  {
                     this.window.rewardText.visible = true;
                     this.window.reward.txt.value.text = "+" + this._addDotToNumber(this._missionReward);
                     this.window.reward.play();
                     this._stateDelay = this.DELAY;
                     ++this._state;
                     this._addSumm(this._missionReward);
                  }
                  else
                  {
                     ++this._state;
                  }
                  break;
               case 12:
                  this._stateDelay = this.DELAY - 2;
                  SoundManager.instance.add(new ResultsPenSnd(),SoundManager.SFX);
                  _loc1_ = new SignatureMov();
                  _loc1_.x = 140;
                  _loc1_.y = 175;
                  this.window.addChild(_loc1_);
                  ++this._state;
                  break;
               case 13:
                  this.stamp = new StampAnimMov();
                  this.stamp.mouseChildren = false;
                  this.stamp.mouseEnabled = false;
                  this.stamp.addEventListener(Event.COMPLETE,this.onStampPlaced);
                  this.window.addChild(this.stamp);
                  this.stamp.play();
                  this._stateDelay = 45;
                  ++this._state;
                  break;
               case 14:
                  this.window.end.visible = true;
                  this.window.restartBtn.visible = false;
            }
         }
      }
      
      private function onStampPlaced(param1:Event) : void
      {
         this.stamp.removeEventListener(Event.COMPLETE,this.onStampPlaced);
         SoundManager.instance.add(new ResultsStampSnd(),SoundManager.SFX);
      }
      
      protected function _addDotToNumber(param1:Number) : String
      {
         if(param1 > 1000)
         {
            return String(int(param1 / 1000)) + "." + this._addZero(param1 % 1000,3);
         }
         return String(param1);
      }
      
      protected function _addZero(param1:Number, param2:int) : String
      {
         var _loc4_:int = 0;
         var _loc3_:String = String(param1);
         if(_loc3_.length < param2)
         {
            param2 -= _loc3_.length;
            _loc4_ = 0;
            while(_loc4_ < param2)
            {
               _loc3_ = "0" + _loc3_;
               _loc4_++;
            }
         }
         return _loc3_;
      }
   }
}

