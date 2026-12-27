package img.misc
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol372")]
   public dynamic class PointImg extends MovieClip
   {
      
      public var flag:Boolean;
      
      public function PointImg()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      public function onAdded(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAdded);
         if(parent)
         {
            parent.removeChild(this);
         }
      }
      
      internal function frame1() : *
      {
         this.flag = true;
         if(this.flag)
         {
            this.flag = false;
            addEventListener(Event.ADDED_TO_STAGE,this.onAdded,false,0,true);
         }
      }
   }
}

