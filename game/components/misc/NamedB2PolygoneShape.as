package game.components.misc
{
   import Box2D.Collision.Shapes.b2PolygonShape;
   import Box2D.Collision.Shapes.b2ShapeDef;
   
   public class NamedB2PolygoneShape extends b2PolygonShape implements INamed
   {
      
      protected var _name:String;
      
      public function NamedB2PolygoneShape(param1:b2ShapeDef)
      {
         this._name = INamed(param1).name();
         super(param1);
      }
      
      public function name() : String
      {
         return this._name;
      }
   }
}

