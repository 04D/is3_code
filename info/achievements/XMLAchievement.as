package info.achievements
{
   import com.bglabs.data.XMLData;
   import flash.geom.Point;
   import info.GameStatistic;
   import info.RocketInfo;
   import upg_ach_game.BGE;
   import upg_ach_game.player.avchievements.Achievement;
   import upg_ach_game.player.statistic.Statistic;
   
   public class XMLAchievement extends Achievement
   {
      
      public var reward:int;
      
      protected var _bonusStat:String;
      
      public var _bonusItem:String;
      
      public var _bonus:Number;
      
      protected var _checkStatName:String;
      
      public var bonusTxt:String;
      
      public function XMLAchievement(param1:XMLData)
      {
         super();
         this.initFromXML(param1);
      }
      
      protected function initFromXML(param1:XMLData) : void
      {
         _name = param1.name;
         name = param1.getParam("name","Noname");
         description = param1.getParam("descr","About");
         this.reward = param1.getParam("reward",0);
         this._bonusStat = param1.getParam("stat","fuel");
         this._bonus = param1.getParam("bonus",0);
         this.bonusTxt = param1.getParam("rewardTxt","No bonus");
         this._checkStatName = param1.getParam("checkStat","");
         _levels.push(param1.getParam("checkValue",0));
         this._bonusItem = param1.getParam("item","");
         description = description.replace("@",String(_levels[1]));
         this.bonusTxt = this.bonusTxt.replace("@",String(this._bonus));
         if(this._bonusItem != "")
         {
         }
      }
      
      override public function initStat(param1:Statistic) : void
      {
         if(_curLevel < _levels.length - 1)
         {
            param1.addCallback(this._checkStatName,this.check);
         }
      }
      
      public function getProgress() : Point
      {
         return new Point(RocketInfo.statistic.getStatByName(this._checkStatName).getValue(),upgradeCost());
      }
      
      override protected function updateValues() : void
      {
         super.updateValues();
         if(_curLevel > 0)
         {
            if(this._bonusStat != "")
            {
               RocketInfo.info.parts.addStat(this._bonusStat,this._bonus);
            }
            if(this._bonusItem != "")
            {
               RocketInfo.info.unlocks.unlock(this._bonusItem);
            }
         }
      }
      
      override public function check(param1:Number) : void
      {
         var _loc2_:int = upgradeCost();
         if(_loc2_ > 0 && param1 >= _loc2_)
         {
            levelUp();
            this.onLevelUp();
            if(_callback != null)
            {
               _callback(this);
            }
            if(isComplete())
            {
               BGE.playerInfo.statictic.removeCallback(this._checkStatName,this.check);
            }
            return;
         }
      }
      
      override protected function onLevelUp() : void
      {
         if(_curLevel == _levels.length - 1)
         {
            RocketInfo.info.statictic.removeCallback(this._checkStatName,this.check);
         }
         BGE.playerInfo.statictic.sendVar(GameStatistic.MONEY_FOR_ACH,this.reward);
         BGE.playerInfo.statictic.sendVar(GameStatistic.ACH,BGE.playerInfo.ach.countCompleted());
      }
   }
}

