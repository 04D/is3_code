package upg_ach_game.screens
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import img.gui.AchievementsWindow;
   import info.achievements.XMLAchievement;
   import upg_ach_game.BGE;
   import upg_ach_game.BaseBranding;
   import upg_ach_game.player.avchievements.Achievement;
   
   public class AchievementsScreenTemplate extends BasicScreen
   {
      
      protected var _leftBorder:int = 25;
      
      protected var _rightBorder:int = 25;
      
      protected var _bottomBorder:int = 26;
      
      protected var _panelYoffset:int = 26;
      
      public function AchievementsScreenTemplate()
      {
         super();
         _window = new AchievementsWindow();
         addChild(_window);
         BGE.playerInfo.ach.activate(_window);
         BGE.playerInfo.ach.deactivate();
         AchievementsWindow(_window).statsBtn.addEventListener(MouseEvent.CLICK,this.onShowStatistic);
         AchievementsWindow(_window).statistick.achivBtn.addEventListener(MouseEvent.CLICK,this.onShowStatistic);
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
      
      private function onShowStatistic(param1:Event) : void
      {
         AchievementsWindow(_window).statistick.visible = !AchievementsWindow(_window).statistick.visible;
      }
      
      private function onbgLogoClick(param1:MouseEvent) : void
      {
         BaseBranding.instance.onBarbarianLogoClick("credits");
      }
      
      override public function onShow() : void
      {
         AchievementsWindow(_window).statistick.visible = false;
         super.onShow();
         BGE.playerInfo.ach.activate(_window);
         this.refreshStatistic();
      }
      
      private function refreshStatistic() : void
      {
         BGE.playerInfo.statictic.writeIn(AchievementsWindow(_window).statistick);
      }
      
      override public function activateElements() : void
      {
         super.activateElements();
         _window.sponsorLogo.addEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
         if(_window.descriptionTxt)
         {
            BGE.playerInfo.ach.activateMouseActions(this.onOverAch1,this.onLeaveAch1);
         }
         if(_window.descriptionPanel)
         {
            BGE.playerInfo.ach.activateMouseActions(this.onOverAch2,this.onLeaveAch2);
            _window.descriptionPanel.visible = false;
            _window.descriptionPanel.mouseEnabled = false;
         }
      }
      
      override public function deactivateElements() : void
      {
         super.deactivateElements();
         _window.sponsorLogo.removeEventListener(MouseEvent.CLICK,BaseBranding.instance.onLogoClick);
         if(_window.descriptionTxt)
         {
            BGE.playerInfo.ach.deactivateMouseActions();
         }
         if(_window.descriptionPanel)
         {
            BGE.playerInfo.ach.deactivateMouseActions();
         }
      }
      
      protected function onLeaveAch1(param1:Achievement, param2:MouseEvent = null) : void
      {
         _window.descriptionTxt.text = "";
      }
      
      protected function onOverAch1(param1:Achievement, param2:MouseEvent = null) : void
      {
         _window.descriptionTxt.text = param1.description;
      }
      
      protected function onLeaveAch2(param1:Achievement, param2:MouseEvent = null) : void
      {
         _window.descriptionPanel.visible = false;
         _window.descriptionPanel.descriptionTxt.text = "";
      }
      
      protected function onOverAch2(param1:Achievement, param2:MouseEvent = null) : void
      {
         var _loc3_:Point = null;
         _window.descriptionPanel.x = param1.image.x;
         _window.descriptionPanel.y = param1.image.y + this._panelYoffset;
         if(_window.descriptionPanel.x + _window.descriptionPanel.width * 0.5 > BGE.sceneWidth - this._rightBorder)
         {
            _window.descriptionPanel.x = BGE.sceneWidth - this._rightBorder - _window.descriptionPanel.width * 0.5 - 1;
         }
         if(_window.descriptionPanel.x - _window.descriptionPanel.width * 0.5 < this._leftBorder)
         {
            _window.descriptionPanel.x = this._leftBorder + _window.descriptionPanel.width * 0.5 + 1;
         }
         if(_window.descriptionPanel.y + _window.descriptionPanel.height > BGE.sceneHeight - this._bottomBorder)
         {
            _window.descriptionPanel.y = param1.image.y - this._panelYoffset - _window.descriptionPanel.height;
         }
         _window.descriptionPanel.visible = true;
         _window.descriptionPanel.descriptionTxt.text = param1.description;
         _window.descriptionPanel.nameTxt.text = param1.name;
         _window.descriptionPanel.rewardTxt.text = String(XMLAchievement(param1).reward);
         _window.descriptionPanel.bonusTxt.text = String(XMLAchievement(param1).bonusTxt);
         if(param1.upgradeCost() > 0)
         {
            _loc3_ = XMLAchievement(param1).getProgress();
            _window.descriptionPanel.progressTxt.text = String(int(_loc3_.x)) + "/" + String(_loc3_.y);
         }
         else
         {
            _window.descriptionPanel.progressTxt.text = "Completed";
         }
      }
      
      override public function onHide() : void
      {
         BGE.playerInfo.save();
         BGE.playerInfo.ach.deactivate();
         super.onHide();
      }
   }
}

