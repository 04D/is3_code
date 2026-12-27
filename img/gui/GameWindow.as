package img.gui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import img.RadarImg;
   import img.game.HPPanelImg;
   import img.game.HeightBarImg;
   import img.gui.game.addingMoneyMov;
   import lib.gui.game.BuffsPanelImg;
   import lib.img.MsgEndFuelImg;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2059")]
   public dynamic class GameWindow extends MovieClip
   {
      
      public var buffsPanel:BuffsPanelImg;
      
      public var addMoney:addingMoneyMov;
      
      public var heightBar:HeightBarImg;
      
      public var moneyStr:TextField;
      
      public var soundBtn:MovieClip;
      
      public var hpPanel:HPPanelImg;
      
      public var achMessengerHolder:MovieClip;
      
      public var gameLayer:MovieClip;
      
      public var radar:RadarImg;
      
      public var helpGameBtn:SimpleButton;
      
      public var musicBtn:MovieClip;
      
      public var heightStr:TextField;
      
      public var msgEndFuel:MsgEndFuelImg;
      
      public var pauseBtn:MovieClip;
      
      public var giftsStr:TextField;
      
      public var pauseWnd:PauseWindow;
      
      public function GameWindow()
      {
         super();
      }
   }
}

