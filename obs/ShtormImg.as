package obs
{
   import flash.display.MovieClip;
   import img.misc.PointImg;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol973")]
   public dynamic class ShtormImg extends MovieClip
   {
      
      public var point3:PointImg;
      
      public var point0:PointImg;
      
      public var point1:PointImg;
      
      public var point2:PointImg;
      
      public function ShtormImg()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

