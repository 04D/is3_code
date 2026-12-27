package assets
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol386")]
   public dynamic class HeadEngineHolderImg extends MovieClip
   {
      
      public var engine:Misc_headEngine_00;
      
      public function HeadEngineHolderImg()
      {
         super();
         addFrameScript(0,this.frame1,14,this.frame15);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame15() : *
      {
         stop();
      }
   }
}

