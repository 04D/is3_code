package info
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.engine.PBE;
   import game.builders.GameBuilder;
   import game.components.gameHelpers.ShowLinesComponent;
   import game.components.gui.UIComponent;
   import info.parts.PartStats;
   import info.parts.PartTypes;
   import lib.messages.NewRecordMov;
   import lib.sounds.NewRecordSnd;
   import settings.GameSettings;
   import upg_ach_game.player.statistic.Stat;
   import upg_ach_game.player.statistic.Statistic;
   
   public class GameStatistic extends Statistic
   {
      
      public static const UNLOCK:String = "unlock";
      
      public static const BONUS:String = "bonus";
      
      public static const DAY:String = "day";
      
      public static const MONEY:String = "money";
      
      public static const SPACE_DIST:String = "space_dist";
      
      public static const HEIGHT:String = "height";
      
      public static const SPEED:String = "speed";
      
      public static const TIME:String = "time";
      
      public static const MAX_TIME:String = "max_time";
      
      public static const MONEY_GATHERED:String = "moneyG";
      
      public static const FUEL_GATHERED:String = "fuelG";
      
      public static const F_FUEL_GATHERED:String = "ffuelG";
      
      public static const B_FUEL_GATHERED:String = "bfuelG";
      
      public static const REPAIR_GATHERED:String = "repairG";
      
      public static const TOTAL_GATHERED:String = "totalG";
      
      public static const GIFT_GATHERED:String = "giftsG";
      
      public static const GIFT_STOLEN:String = "giftsS";
      
      public static const SWEETS_1:String = "sweets_1";
      
      public static const SWEETS_2:String = "sweets_2";
      
      public static const SWEETS_3:String = "sweets_3";
      
      public static const SWEETS_4:String = "sweets_4";
      
      public static const SWEETS_5:String = "sweets_5";
      
      public static const GIFT_1:String = "gift_1";
      
      public static const GIFT_2:String = "gift_2";
      
      public static const GIFT_3:String = "gift_3";
      
      public static const GIFT_4:String = "gift_4";
      
      public static const UFO_HIT:String = "ufoHit";
      
      public static const ALLY_HIT:String = "allyHit";
      
      public static const OBJ_HIT:String = "objHit";
      
      public static const UFO_DESTR:String = "ufoDestr";
      
      public static const MONEY_SPENT:String = "money_spent";
      
      public static const JOBS:String = "jobs";
      
      public static const ACH:String = "ach";
      
      public static const HIT:String = "hit";
      
      public static const SHOCK:String = "shock";
      
      public static const INTO_SPACE:String = "intosp";
      
      public static const BLACK_HOLE:String = "blackHole";
      
      public static const SPEED_GATES:String = "speed_gates";
      
      public static const MONEY_FOR_HEIGHT:String = "moneyForH";
      
      public static const MONEY_FOR_CHECKPOINTS:String = "moneyForCh";
      
      public static const MONEY_FOR_ACH:String = "moneyForAch";
      
      public static const MONEY_FOR_PICKUPS:String = "moneyForPick";
      
      public static const MONEY_FOR_MISC:String = "moneyForMisc";
      
      public static const REACH_MARS:String = "reach_mars";
      
      public static const LAND_MARS:String = "mars";
      
      public static const DESTR_ALLY:String = "destr_ally";
      
      public static const DESTR_UFO:String = "destr_ufo";
      
      public static const MISSSION_DONE:String = "misssion_done";
      
      public static const UPGR:String = "upgr";
      
      public var unlocks:Stat;
      
      public var day:Stat;
      
      public var maxHeight:Stat;
      
      public var maxSpeed:Stat;
      
      public var maxFlightTime:Stat;
      
      public var moneyGathered:Stat;
      
      public var fuelGathered:Stat;
      
      public var repairGathered:Stat;
      
      public var moneySpent:Stat;
      
      public var totalImesGathered:Stat;
      
      public var achievements:Stat;
      
      public var jobs:Stat;
      
      public var reachMars:Stat;
      
      public var missionsComplete:Stat;
      
      public var ufoHit:Stat;
      
      public var allyHit:Stat;
      
      public var intoSpace:Stat;
      
      public var blackHole:Stat;
      
      public var santa:Stat;
      
      public var _aceH:Stat;
      
      public var _goodWeatherH:Stat;
      
      public var _objHit:Stat;
      
      public var _maxHeight:Stat;
      
      public var _maxSpeed:Stat;
      
      public var _moneyGathered:Stat;
      
      public var _fuelGathered:Stat;
      
      public var _repairGathered:Stat;
      
      public var _hit:Stat;
      
      public var _shockHit:Stat;
      
      public var _flightTime:Stat;
      
      public var _speedGated:Stat;
      
      public var _heightRecord:Stat;
      
      public var _moneyForTime:Stat;
      
      public var _moneyForHeight:Stat;
      
      public var _moneyForAchievements:Stat;
      
      public var _moneyFromPickups:Stat;
      
      public var _moneyMisc:Stat;
      
      public var giftsTotal:Stat;
      
      public var giftsInFlight:Stat;
      
      public var giftStolen:Stat;
      
      public var giftStolenInFlight:Stat;
      
      private var _realtime:int;
      
      public function GameStatistic()
      {
         super();
         this.santa = createStat("santa",Stat.summ,"st_santa");
         this.unlocks = createStat(UNLOCK,Stat.max,"st_unlock");
         this.day = createStat(DAY,Stat.summ,"st_day",false,0);
         upgradeResuorse = createSecureStat(MONEY,Stat.summ,"st_upgrRes");
         createStat(SPACE_DIST,Stat.summ,"st_spaceDist");
         this.maxHeight = createSecureStat(HEIGHT,Stat.max,"st_maxH");
         this.maxSpeed = createStat(SPEED,Stat.max,"st_maxSp");
         this.maxFlightTime = createStat(MAX_TIME,Stat.max,"st_maxTime");
         this.moneyGathered = createStat(MONEY_GATHERED,Stat.summ,"st_maxMoneyG");
         this.fuelGathered = createStat(FUEL_GATHERED,Stat.summ,"st_maxFuelG");
         createStat(F_FUEL_GATHERED,Stat.summ,"st_F_FuelG");
         createStat(B_FUEL_GATHERED,Stat.summ,"st_B_FuelG");
         this.repairGathered = createStat(REPAIR_GATHERED,Stat.summ,"st_maxRepairG");
         this.moneySpent = createStat(MONEY_SPENT,Stat.summ,"st_moneySpent");
         this.totalImesGathered = createStat(TOTAL_GATHERED,Stat.summ,"st_totalG");
         this.jobs = createSecureStat(JOBS,Stat.max,"st_job");
         this.reachMars = createSecureStat(REACH_MARS,Stat.summ,"st_reachMars");
         createStat(LAND_MARS,Stat.summ,"st_landMars");
         createStat(UFO_DESTR,Stat.summ,"st_ufoDestr");
         this.ufoHit = createStat(UFO_HIT,Stat.summ,"st_ufoHit");
         this.allyHit = createStat(ALLY_HIT,Stat.summ,"st_allyHit");
         this.intoSpace = createSecureStat(INTO_SPACE,Stat.summ,"st_intoSp");
         this._aceH = createStat(HEIGHT,this.checkAceH,"st_aceH");
         this._goodWeatherH = createStat(HEIGHT,this.checkGoodWeatherH,"st_goodwH");
         this.blackHole = createStat(BLACK_HOLE,Stat.summ,"st_blackHole");
         createStat(SPEED_GATES,Stat.summ,"st_SpGate");
         this.missionsComplete = createStat(MISSSION_DONE,Stat.summ,"st_mission");
         this._objHit = createStat(OBJ_HIT,Stat.summ,"st_objHit",true,0,false);
         this._flightTime = createStat(TIME,this.timeSumm,"st_flTime",true,0,false);
         this._speedGated = this.createTempStat(SPEED_GATES,Stat.summ,"st_flSpGate",true,0,false);
         this._maxHeight = createSecureStat(HEIGHT,chMaxHeight,"st_flHeight",true,0,false);
         this._maxSpeed = createStat(SPEED,Stat.max,"st_flSpeed",true,0,false);
         this._moneyGathered = createStat(MONEY_GATHERED,Stat.summ,"st_flMonG",true,0,false);
         this._fuelGathered = this.createTempStat(FUEL_GATHERED,Stat.summ,"st_flFuelG",true,0,false);
         this._repairGathered = this.createTempStat(REPAIR_GATHERED,Stat.summ,"st_flRepG",true,0,false);
         this._heightRecord = createStat(HEIGHT,checkRecord,"st_fRecord",true,0,false);
         this._shockHit = createStat(SHOCK,Stat.summ,"st_fShock",true,0,false);
         this._hit = createStat(HIT,Stat.summ,"st_fHit",true,0,false);
         this._moneyForHeight = createStat(MONEY_FOR_HEIGHT,Stat.replace,"st_fMoneyForHeight",true,0,false);
         this._moneyForAchievements = createStat(MONEY_FOR_ACH,Stat.summ,"st_fmoneyForAch",true,0,false);
         this._moneyFromPickups = this.createTempStat(MONEY_FOR_PICKUPS,Stat.summ,"st_moneyForPick",true,0,false);
         this._moneyMisc = createStat(MONEY_FOR_MISC,Stat.summ,"st_moneyMisc",true,0,false);
         this.giftsTotal = createSecureStat(GIFT_GATHERED,Stat.summ,"st_giftsTot");
         this.giftsInFlight = this.createTempStat(GIFT_GATHERED,Stat.summ,"st_flGifts",true,0,false);
         this.giftStolen = createStat(GIFT_STOLEN,Stat.summ,"st_stolen");
         this.giftStolenInFlight = createStat(GIFT_STOLEN,Stat.summ,"st_flStolen",true,0,false);
         createStat(SWEETS_1,Stat.summ,"st_sw1");
         createStat(SWEETS_2,Stat.summ,"st_sw2");
         createStat(SWEETS_3,Stat.summ,"st_sw3");
         createStat(SWEETS_4,Stat.summ,"st_sw4");
         createStat(SWEETS_5,Stat.summ,"st_sw5");
         createStat(GIFT_1,Stat.summ,"st_gift1");
         createStat(GIFT_2,Stat.summ,"st_gift2");
         createStat(GIFT_3,Stat.summ,"st_gift3");
         createStat(GIFT_4,Stat.summ,"st_gift4");
         createStat(ACH,Stat.max,"st_ach");
         createStat(UPGR,Stat.summ,"st_up");
         createStat(PartTypes.HEAD,Stat.summ,"st_heads");
         createStat(PartTypes.BODY,Stat.summ,"st_bodies");
         createStat(PartTypes.FINS,Stat.summ,"st_fins");
         createStat(PartTypes.ENGINES,Stat.summ,"st_engines");
         createStat(PartTypes.BOOSTERS,Stat.summ,"st_boosters");
         createStat(PartTypes.MISC,Stat.summ,"st_misc");
         createStat(DESTR_ALLY,Stat.summ,"st_destrAl",true,0,false);
         createStat(DESTR_ALLY,Stat.summ,"st_destrAlTot");
         createStat(DESTR_UFO,Stat.summ,"st_destrUfoTot");
         this.createTempStat(DESTR_UFO,Stat.summ,"st_destrUfo",true,0,false);
         createStat(HEIGHT,this.checkAceH,"st_flAceH",true,0,false);
         load();
      }
      
      public static function checkRecord(param1:Number, param2:Number) : Number
      {
         var _loc3_:UIComponent = null;
         var _loc4_:ShowLinesComponent = null;
         if(param2 > param1)
         {
            if(param1 > 0)
            {
               SoundManager.instance.add(new NewRecordSnd(),SoundManager.SFX);
               _loc3_ = PBE.lookupComponentByName("game","ui") as UIComponent;
               if(_loc3_)
               {
                  _loc3_.addMessage(new NewRecordMov());
                  _loc3_.hideRecord();
                  _loc4_ = _loc3_.owner.lookupComponentByName("lines") as ShowLinesComponent;
                  _loc4_.hideRecord();
               }
            }
            return Number.MAX_VALUE;
         }
         return param1;
      }
      
      public static function chMaxHeight(param1:Number, param2:Number) : Number
      {
         if(param2 > param1)
         {
            GameBuilder.moneyForHeightTotal = param2 * GameBuilder.moneyForHeightMod * (1 + 2 * param2 / (param2 + 300000));
            RocketInfo.statistic.sendVar(MONEY_FOR_HEIGHT,int(GameBuilder.moneyForHeightTotal));
            return int(param2);
         }
         return param1;
      }
      
      public static function chMoneyForTime(param1:Number, param2:Number) : Number
      {
         return param1 + param2 * RocketInfo.info.parts.getStat(PartStats.MONEY) / 30;
      }
      
      public static function chMoneyForHeight(param1:Number, param2:Number) : Number
      {
         return param1 + param2 * RocketInfo.info.parts.getStat(PartStats.MONEY,1) * GameSettings.MONEY_PER_FEET * GameBuilder.moneyForHeightMod;
      }
      
      public function createTempStat(param1:String, param2:Function, param3:String, param4:Boolean = false, param5:Number = 0, param6:Boolean = true) : Stat
      {
         var id:String = param1;
         var _pFunc:Function = param2;
         var _pName:String = param3;
         var _pTemporary:Boolean = param4;
         var _pDefault:Number = param5;
         var _pNeedSave:Boolean = param6;
         var stat:Stat = createStat(id,function(param1:Number, param2:Number):Number
         {
            var _loc3_:* = Stat.summ(param1,param2);
            sendVar(id + "_T",_loc3_);
            return _loc3_;
         },_pName,true,0,false);
         createStat(id + "_T",Stat.max,_pName + "_T");
         return stat;
      }
      
      public function timeSumm(param1:Number, param2:Number) : Number
      {
         param1 += param2;
         sendVar(MAX_TIME,int(param1 / 30));
         return param1;
      }
      
      private function checkGoodWeatherH(param1:Number, param2:Number) : Number
      {
         if(this._shockHit.getValue() == 0 && param1 < param2)
         {
            return param2;
         }
         return param1;
      }
      
      private function checkAceH(param1:Number, param2:Number) : Number
      {
         if(this._hit.getValue() == 0 && param1 < param2)
         {
            return param2;
         }
         return param1;
      }
      
      override public function reset(param1:Boolean = false) : void
      {
         super.reset(param1);
         this._heightRecord.initValue(this.maxHeight.getValue());
         this.realtime = 0;
      }
      
      public function get realtime() : int
      {
         return (this._realtime - 123) / 2;
      }
      
      public function set realtime(param1:int) : void
      {
         this._realtime = 123 + param1 * 2;
      }
   }
}

