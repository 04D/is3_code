package lib.bgBranding
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol216")]
   public dynamic class BGIntroMov extends MovieClip
   {
      
      public function BGIntroMov()
      {
         super();
         addFrameScript(1,this.frame2);
      }
      
      internal function frame2() : *
      {
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

