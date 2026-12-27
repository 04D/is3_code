package lib.gui.game
{
   import flash.display.MovieClip;
   import lib.gui.game.buffs.BtnSpeedBuffImg;
   import lib.gui.game.buffs.SpeedBuffImg;
   import lib.gui.game.buffs.SpeedDebuffImg;
   import lib.gui.game.buffs.SpeedUpBuffImg;
   import lib.gui.games.ShockDebuffImg;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2017")]
   public dynamic class BuffsPanelImg extends MovieClip
   {
      
      public var spDebuff:SpeedDebuffImg;
      
      public var spUpBuff:SpeedUpBuffImg;
      
      public var btnSpUpBuff:BtnSpeedBuffImg;
      
      public var spBuff:SpeedBuffImg;
      
      public var shockBuff:ShockDebuffImg;
      
      public function BuffsPanelImg()
      {
         super();
      }
   }
}

