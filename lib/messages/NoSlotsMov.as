package lib.messages
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2068")]
   public dynamic class NoSlotsMov extends MovieClip
   {
      
      public function NoSlotsMov()
      {
         super();
         addFrameScript(23,this.frame24);
      }
      
      internal function frame24() : *
      {
         if(parent)
         {
            parent.removeChild(this);
         }
      }
   }
}

