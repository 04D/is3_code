package game.components.misc
{
   import Box2D.Collision.Shapes.b2PolygonDef;
   
   public class NamedB2PolygonDef extends b2PolygonDef implements INamed
   {
      
      protected var _name:String;
      
      public function NamedB2PolygonDef(param1:String)
      {
         super();
         this._name = param1;
      }
      
      public function name() : String
      {
         return this._name;
      }
   }
}

