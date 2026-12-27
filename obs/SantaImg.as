package obs
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1074")]
   public dynamic class SantaImg extends MovieClip
   {
      
      public function SantaImg()
      {
         super();
         addFrameScript(0,this.frame1,63,this.frame64);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame64() : *
      {
         stop();
      }
   }
}

