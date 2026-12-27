package idv.cjcat.stardust.twoD.display
{
   public class Circle extends BasicShape
   {
      
      private var _radius:Number;
      
      public function Circle(param1:Number = 10, param2:uint = 16777215, param3:Number = 1, param4:uint = 26112, param5:Number = 1, param6:Number = 0)
      {
         super(param2,param3,param4,param5,param6);
         this._radius = param1;
         this.update();
      }
      
      final public function get radius() : Number
      {
         return this._radius;
      }
      
      final public function set radius(param1:Number) : void
      {
         this._radius = param1;
         this.update();
      }
      
      override public function update() : void
      {
         graphics.clear();
         if(lineAlpha > 0)
         {
            graphics.lineStyle(lineThickness,lineColor,lineAlpha,true);
         }
         if(fillAlpha > 0)
         {
            graphics.beginFill(fillColor,fillAlpha);
         }
         graphics.drawCircle(0,0,this._radius);
      }
   }
}

