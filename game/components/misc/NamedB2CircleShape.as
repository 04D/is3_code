package game.components.misc
{
   import Box2D.Collision.Shapes.b2CircleShape;
   import Box2D.Collision.Shapes.b2ShapeDef;
   
   public class NamedB2CircleShape extends b2CircleShape implements INamed
   {
      
      protected var _name:String;
      
      public function NamedB2CircleShape(param1:b2ShapeDef)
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

