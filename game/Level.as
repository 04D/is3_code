package game
{
   import info.RocketInfo;
   import info.parts.PartStats;
   import info.parts.PartsManager;
   
   public class Level
   {
      
      protected static var _instance:Level;
      
      public static const SKY:String = "sky";
      
      public static const SPACE:String = "space";
      
      public static const MARS:String = "mars";
      
      public var level:String;
      
      protected var partsList:Vector.<LevelPartData>;
      
      public var totalMoneyNum:Number;
      
      public var m2Chance:Number;
      
      public var m3Chance:Number;
      
      public var m4Chance:Number;
      
      public var m5Chance:Number;
      
      public var speedGatesCh:int;
      
      public var obstMod:Number;
      
      public var ufoMod:Number;
      
      public var giftMod:Number;
      
      public var bigFuelCh:int;
      
      public var bfuelCh:int;
      
      public var stormCh:int;
      
      public function Level()
      {
         super();
         this.partsList = new Vector.<LevelPartData>();
      }
      
      public static function get instance() : Level
      {
         if(!_instance)
         {
            _instance = new Level();
         }
         return _instance;
      }
      
      public function initLevelStats() : void
      {
         var _loc1_:PartsManager = RocketInfo.info.parts;
         this.totalMoneyNum = 600 + _loc1_.getStatValue(PartStats.MONEY_NUM,0);
         this.m2Chance = _loc1_.getStatValue(PartStats.MONEY_2,0);
         this.m3Chance = _loc1_.getStatValue(PartStats.MONEY_3,0);
         this.m4Chance = _loc1_.getStatValue(PartStats.MONEY_4,0);
         this.m5Chance = _loc1_.getStatValue(PartStats.MONEY_5,0);
         this.speedGatesCh = 80 * _loc1_.getStatValue(PartStats.GATES_CH,1);
         this.obstMod = _loc1_.getStatValue(PartStats.OBST_CH,1) * _loc1_.getStatValue(PartStats.OBST_CH_IN,1);
         this.ufoMod = _loc1_.getStatValue(PartStats.UFO_CH,1);
         this.giftMod = _loc1_.getStatValue(PartStats.GIFT_CH,1);
         this.bigFuelCh = 30 * _loc1_.getStatValue(PartStats.FUEL_CH,1);
         this.bfuelCh = 30 * _loc1_.getStatValue(PartStats.BFUEL_CH,1);
         this.stormCh = 100 * _loc1_.getStatValue(PartStats.SHTORM_CH,1);
      }
      
      protected function returnLastPart(param1:int) : LevelPartData
      {
         var _loc2_:LevelPartData = null;
         if(param1 < 0)
         {
            return this.getPart(0);
         }
         var _loc3_:* = int(param1 - 1);
         while(_loc3_ >= 0)
         {
            _loc2_ = this.getPart(_loc3_,true);
            if(_loc2_)
            {
               return _loc2_;
            }
            _loc3_--;
         }
         return null;
      }
      
      public function getPart(param1:int, param2:Boolean = false) : LevelPartData
      {
         var _loc3_:LevelPartData = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         if(param1 >= this.partsList.length)
         {
            this.partsList.length = param1 + 1;
         }
         if(this.partsList[param1])
         {
            return this.partsList[param1];
         }
         _loc4_ = 1;
         if(this.level == SKY)
         {
            _loc3_ = new LevelPartData();
            if(param1 <= 2)
            {
               _loc3_.decorFar["dec.BigNCloud_3Img"] = 40;
               _loc3_.decorFar["dec.BigNCloud_6Img"] = 40;
               _loc3_.decorFar["dec.BigNCloud_4Img"] = 40;
               _loc3_.decorFar["dec.BigNCloud_1Img"] = 40;
               _loc3_.decorFar["dec.BigNCloud_2Img"] = 40;
               _loc3_.decorFar["dec.XMasAuroraImg"] = 10;
               _loc3_.decorFar["dec.BigNCloud_3Img"] = 40;
               _loc3_.decorFar["dec.BigNCloud_6Img"] = 40;
               _loc3_.decorFar["dec.BigNCloud_4Img"] = 40;
               _loc3_.decorFar["dec.BigNCloud_1Img"] = 40;
               _loc3_.decorFar["dec.BigNCloud_2Img"] = 40;
               _loc3_.obstacles["obs.ShtormImg"] = this.stormCh;
               _loc3_.obstacles["obs.HelicImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["obs.AirshipImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["ufo_1"] = int(10 * this.ufoMod);
               _loc3_.bonuses["Gift1"] = 20 * this.giftMod;
               _loc5_ = this.m2Chance;
               _loc6_ = this.m3Chance;
               _loc7_ = this.m4Chance;
               _loc8_ = this.m5Chance;
            }
            else if(param1 <= 8)
            {
               _loc3_.decorFar["dec.XMasCloud_4Img"] = 40;
               _loc3_.decorFar["dec.XMasCloud_5Img"] = 40;
               _loc3_.decorFar["dec.XMasCloud_6Img"] = 40;
               _loc3_.decorFar["dec.BigNCloud_4Img"] = 40;
               _loc3_.decorFar["dec.BigNCloud_5Img"] = 40;
               _loc3_.decorFar["dec.XMasAuroraImg"] = 10;
               _loc3_.decorNear["dec.BigNCloud_4Img"] = 70;
               _loc3_.decorNear["dec.BigNCloud_5Img"] = 70;
               _loc3_.decorNear["dec.BigNCloud_6Img"] = 70;
               _loc3_.obstacles["obs.ShtormImg"] = this.stormCh;
               _loc3_.obstacles["obs.HelicImg"] = int(100 * this.obstMod);
               _loc3_.obstacles["obs.AirshipImg"] = int(100 * this.obstMod);
               _loc3_.obstacles["obs.PlaneImg"] = int(100 * this.obstMod);
               _loc3_.obstacles["ufo_1"] = int(25 * this.ufoMod);
               _loc3_.obstacles["ufo_2"] = int(5 * this.ufoMod);
               _loc9_ = (param1 - 2) / 6;
               _loc5_ = this.m2Chance + 0.05 + 0.2 * _loc9_;
               _loc6_ = this.m3Chance;
               _loc7_ = this.m4Chance;
               _loc8_ = this.m5Chance;
               _loc3_.bonuses["Gift1"] = this.giftMod * (20 - _loc9_ * 5);
               _loc3_.bonuses["Gift2"] = this.giftMod * _loc9_ * 5;
            }
            else if(param1 <= 16)
            {
               _loc3_.decorFar["dec.XMasCloud_4Img"] = 50;
               _loc3_.decorFar["dec.XMasCloud_5Img"] = 50;
               _loc3_.decorFar["dec.XMasCloud_6Img"] = 50;
               _loc3_.decorFar["dec.XMasCloud_3Img"] = 50;
               _loc3_.decorFar["dec.XMasCloud_2Img"] = 50;
               _loc3_.decorFar["dec.XMasAuroraImg"] = 10;
               _loc3_.decorNear["dec.XMasCloud_4Img"] = 60;
               _loc3_.decorNear["dec.XMasCloud_5Img"] = 60;
               _loc3_.decorNear["dec.XMasCloud_6Img"] = 60;
               _loc3_.obstacles["obs.ShtormImg"] = this.stormCh;
               _loc3_.obstacles["obs.HelicImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["obs.AirshipImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["obs.PlaneImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["ufo_2"] = int(25 * this.ufoMod);
               _loc3_.obstacles["ufo_fast"] = int(15 * this.ufoMod);
               _loc9_ = (param1 - 8) / 8;
               _loc5_ = this.m2Chance + 0.25;
               _loc6_ = this.m3Chance + 0.05 + 0.2 * _loc9_;
               _loc7_ = this.m4Chance;
               _loc8_ = this.m5Chance;
               _loc3_.bonuses["Gift1"] = this.giftMod * (15 - _loc9_ * 3);
               _loc3_.bonuses["Gift2"] = this.giftMod * (5 + _loc9_ * 3);
               _loc3_.bonuses["Gift3"] = this.giftMod * _loc9_ * 5;
            }
            else if(param1 <= 25)
            {
               _loc3_.decorFar["dec.XMasCloud_3Img"] = 50;
               _loc3_.decorFar["dec.XMasCloud_2Img"] = 50;
               _loc3_.decorFar["dec.XMasCloud_1Img"] = 50;
               _loc3_.decorFar["dec.XMasAuroraImg"] = 10;
               _loc3_.decorNear["dec.XMasCloud_4Img"] = 40;
               _loc3_.decorNear["dec.XMasCloud_5Img"] = 40;
               _loc3_.decorNear["dec.XMasCloud_6Img"] = 40;
               _loc3_.obstacles["obs.ShtormImg"] = this.stormCh;
               _loc3_.obstacles["obs.HelicImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["obs.AirshipImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["obs.PlaneImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["ufo_2"] = int(20 * this.ufoMod);
               _loc3_.obstacles["ufo_3"] = int(10 * this.ufoMod);
               _loc3_.obstacles["ufo_fast"] = int(25 * this.ufoMod);
               _loc3_.obstacles["ufo_big"] = int(10 * this.ufoMod);
               _loc9_ = (param1 - 16) / 10;
               _loc5_ = this.m2Chance + 0.25;
               _loc6_ = this.m3Chance + 0.25;
               _loc7_ = this.m4Chance + 0.05 + 0.2 * _loc9_;
               _loc8_ = this.m5Chance;
               _loc3_.bonuses["Gift1"] = this.giftMod * (12 - _loc9_ * 2);
               _loc3_.bonuses["Gift2"] = this.giftMod * (8 + _loc9_ * 2);
               _loc3_.bonuses["Gift3"] = this.giftMod * (5 + _loc9_ * 3);
               _loc3_.bonuses["Gift4"] = this.giftMod * _loc9_ * 5;
            }
            else if(param1 <= 40)
            {
               _loc3_.decorFar["dec.XMasCloud_2Img"] = 40;
               _loc3_.decorFar["dec.XMasCloud_1Img"] = 40;
               _loc3_.decorFar["dec.XMasAuroraImg"] = 40;
               _loc3_.decorNear["dec.XMasCloud_4Img"] = 20;
               _loc3_.decorNear["dec.XMasCloud_5Img"] = 20;
               _loc3_.decorNear["dec.XMasCloud_6Img"] = 20;
               _loc3_.obstacles["obs.ShtormImg"] = this.stormCh;
               _loc3_.obstacles["obs.HelicImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["obs.AirshipImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["obs.PlaneImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["ufo_3"] = int(30 * this.ufoMod);
               _loc3_.obstacles["ufo_fast"] = int(30 * this.ufoMod);
               _loc3_.obstacles["ufo_big"] = int(20 * this.ufoMod);
               _loc9_ = (param1 - 30) / 15;
               _loc5_ = this.m2Chance + 0.25;
               _loc6_ = this.m3Chance + 0.25;
               _loc7_ = this.m4Chance + 0.25;
               _loc8_ = this.m5Chance + 0.05 + 0.2 * _loc9_;
               _loc3_.bonuses["Gift1"] = this.giftMod * 10;
               _loc3_.bonuses["Gift2"] = this.giftMod * 10;
               _loc3_.bonuses["Gift3"] = this.giftMod * (8 + _loc9_ * 2);
               _loc3_.bonuses["Gift4"] = this.giftMod * (5 + _loc9_ * 3);
            }
            else
            {
               _loc3_.decorFar["dec.XMasCloud_2Img"] = 40;
               _loc3_.decorFar["dec.XMasCloud_1Img"] = 40;
               _loc3_.decorFar["dec.XMasAuroraImg"] = 40;
               _loc3_.decorNear["dec.XMasCloud_4Img"] = 10;
               _loc3_.decorNear["dec.XMasCloud_5Img"] = 10;
               _loc3_.decorNear["dec.XMasCloud_6Img"] = 10;
               _loc3_.obstacles["obs.ShtormImg"] = this.stormCh;
               _loc3_.obstacles["obs.HelicImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["obs.AirshipImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["obs.PlaneImg"] = int(120 * this.obstMod);
               _loc3_.obstacles["ufo_3"] = int(30 * this.ufoMod);
               _loc3_.obstacles["ufo_fast"] = int(30 * this.ufoMod);
               _loc3_.obstacles["ufo_big"] = int(30 * this.ufoMod);
               _loc9_ = param1 - 45;
               _loc5_ = this.m2Chance + 0.25 + 0.01 * _loc9_;
               _loc6_ = this.m3Chance + 0.25 + 0.01 * _loc9_;
               _loc7_ = this.m4Chance + 0.25 + 0.01 * _loc9_;
               _loc8_ = this.m5Chance + 0.25 + 0.01 * _loc9_;
               _loc3_.bonuses["Gift1"] = this.giftMod * (10 - _loc9_ * -0.15);
               _loc3_.bonuses["Gift2"] = this.giftMod * (10 - _loc9_ * -0.1);
               _loc3_.bonuses["Gift3"] = this.giftMod * (10 + _loc9_ * 0.1);
               _loc3_.bonuses["Gift4"] = this.giftMod * (8 + _loc9_ * 0.15);
            }
            _loc4_ = _loc4_ - _loc5_ - _loc6_ - _loc7_ - _loc8_;
            if(_loc4_ < 0)
            {
               _loc5_ += _loc4_;
               _loc4_ = 0;
               if(_loc5_ < 0)
               {
                  _loc6_ += _loc5_;
                  _loc5_ = 0;
                  if(_loc6_ < 0)
                  {
                     _loc7_ -= _loc6_;
                     _loc6_ = 0;
                     if(_loc7_ < 0)
                     {
                        _loc7_ = 0;
                     }
                  }
               }
            }
            _loc3_.bonuses["bns.Money1Img"] = int(this.totalMoneyNum * _loc4_);
            _loc3_.bonuses["bns.Money2Img"] = int(this.totalMoneyNum * _loc5_);
            _loc3_.bonuses["bns.Money3Img"] = int(this.totalMoneyNum * _loc6_);
            _loc3_.bonuses["bns.Money4Img"] = int(this.totalMoneyNum * _loc7_);
            _loc3_.bonuses["bns.Money5Img"] = int(this.totalMoneyNum * _loc8_);
            _loc3_.obstacles["obs.SpeedUPImg"] = this.speedGatesCh;
            _loc3_.bonuses["bns.RepairImg"] = 30;
            _loc3_.bonuses["bns.BFuelImg"] = this.bfuelCh;
            _loc3_.bonuses["bns.MFuelImg"] = this.bigFuelCh;
            this.partsList[param1] = _loc3_;
            return _loc3_;
         }
         return null;
      }
      
      public function clear() : void
      {
         var _loc2_:LevelPartData = null;
         var _loc3_:String = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.partsList.length)
         {
            _loc2_ = this.partsList[_loc1_];
            if(_loc2_)
            {
               for(_loc3_ in _loc2_.bonuses)
               {
                  delete _loc2_.bonuses[_loc3_];
               }
               for(_loc3_ in _loc2_.decorFar)
               {
                  delete _loc2_.decorFar[_loc3_];
               }
               for(_loc3_ in _loc2_.decorFront)
               {
                  delete _loc2_.decorFront[_loc3_];
               }
               for(_loc3_ in _loc2_.decorNear)
               {
                  delete _loc2_.decorNear[_loc3_];
               }
               for(_loc3_ in _loc2_.obstacles)
               {
                  delete _loc2_.obstacles[_loc3_];
               }
               _loc2_.destroy();
            }
            _loc1_++;
         }
         this.partsList = new Vector.<LevelPartData>();
      }
      
      public function calcPartNumber(param1:Number) : int
      {
         var _loc2_:int = 0;
         return int(param1 / 2000);
      }
   }
}

