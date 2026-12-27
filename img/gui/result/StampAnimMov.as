package img.gui.result
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2752")]
   public dynamic class StampAnimMov extends MovieClip
   {
      
      public function StampAnimMov()
      {
         super();
         addFrameScript(26,this.frame27,44,this.frame45);
      }
      
      internal function frame27() : *
      {
         this.dispatchEvent(new Event(Event.COMPLETE));
      }
      
      internal function frame45() : *
      {
         stop();
      }
   }
}

