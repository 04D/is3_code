package idv.cjcat.stardust.twoD.display
{
   import flash.display.Shape;
   
   public class BasicShape extends Shape
   {
      
      private var _fillColor:uint;
      
      private var _fillAlpha:Number;
      
      private var _lineColor:uint;
      
      private var _lineAlpha:Number;
      
      private var _lineThickness:Number;
      
      public function BasicShape(param1:uint = 16777215, param2:Number = 1, param3:uint = 26112, param4:Number = 1, param5:Number = 0)
      {
         super();
         this._fillColor = param1;
         this._fillAlpha = param2;
         this._lineColor = param3;
         this._lineAlpha = param4;
         this._lineThickness = param5;
      }
      
      public function update() : void
      {
      }
      
      final public function get fillColor() : uint
      {
         return this._fillColor;
      }
      
      final public function set fillColor(param1:uint) : void
      {
         this._fillColor = param1;
         this.update();
      }
      
      final public function get fillAlpha() : Number
      {
         return this._fillAlpha;
      }
      
      final public function set fillAlpha(param1:Number) : void
      {
         this._fillAlpha = param1;
         this.update();
      }
      
      final public function get lineColor() : uint
      {
         return this._lineColor;
      }
      
      final public function set lineColor(param1:uint) : void
      {
         this._lineColor = param1;
         this.update();
      }
      
      final public function get lineAlpha() : Number
      {
         return this._lineAlpha;
      }
      
      final public function set lineAlpha(param1:Number) : void
      {
         this._lineAlpha = param1;
         this.update();
      }
      
      final public function get lineThickness() : Number
      {
         return this._lineThickness;
      }
      
      final public function set lineThickness(param1:Number) : void
      {
         this._lineThickness = param1;
         this.update();
      }
   }
}

