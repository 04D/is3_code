package upg_ach_game.screens
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.engine.PBE;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import img.gui.LoadingWindow;
   import lib.StartBtnClickSnd;
   
   public class StartComicsScreenTemplate extends BasicScreen
   {
      
      private var t_frame:int = 0;
      
      public function StartComicsScreenTemplate()
      {
         super();
      }
      
      override public function onShow() : void
      {
         _window.y = -15;
         addChild(_window);
         super.onShow();
         addEventListener(MouseEvent.CLICK,this.onClick);
         _window.addEventListener(Event.COMPLETE,this.onStartShown);
      }
      
      private function onStartShown(param1:Event) : void
      {
         _window.removeEventListener(Event.COMPLETE,this.onStartShown);
         var _loc2_:SimpleButton = _window["startBtn"] as SimpleButton;
         if(_loc2_)
         {
            removeEventListener(MouseEvent.CLICK,this.onClick);
            _loc2_.addEventListener(MouseEvent.CLICK,this.onBtnClickTEMP);
         }
      }
      
      private function onComplete(param1:Event) : void
      {
         var _loc2_:MovieClip = new LoadingWindow();
         _loc2_.name = "loading";
         PBE.mainStage.addChild(_loc2_);
         SoundManager.instance.clear();
         PBE.screenManager.goto(Screens.GAME);
      }
      
      override public function onHide() : void
      {
         removeEventListener(MouseEvent.CLICK,this.onClick);
         super.onHide();
         _window.removeEventListener(Event.COMPLETE,this.onComplete);
         removeChild(_window);
         _window = null;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         _window.play();
      }
      
      private function onBtnClickTEMP(param1:MouseEvent) : void
      {
         _window.play();
         var _loc2_:SimpleButton = _window["startBtn"] as SimpleButton;
         if(_loc2_)
         {
            SoundManager.instance.add(new StartBtnClickSnd(),SoundManager.SFX);
            _loc2_.removeEventListener(MouseEvent.CLICK,this.onBtnClickTEMP);
         }
         addEventListener(Event.EXIT_FRAME,this.onFrameTEMP);
         this.t_frame = 0;
      }
      
      private function onFrameTEMP(param1:Event) : void
      {
         ++this.t_frame;
         if(this.t_frame > 10)
         {
            removeEventListener(Event.EXIT_FRAME,this.onFrameTEMP);
            _window.play();
            _window.addEventListener(Event.COMPLETE,this.onComplete);
         }
      }
   }
}

