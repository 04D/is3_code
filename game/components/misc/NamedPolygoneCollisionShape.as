package game.components.misc
{
   import Box2D.Collision.Shapes.b2ShapeDef;
   import com.pblabs.box2D.PolygonCollisionShape;
   import flash.geom.Point;
   
   public class NamedPolygoneCollisionShape extends PolygonCollisionShape implements INamed
   {
      
      protected var _name:String;
      
      public function NamedPolygoneCollisionShape(param1:String)
      {
         this._name = param1;
         super();
      }
      
      override protected function doCreateShape() : b2ShapeDef
      {
         var _loc1_:Point = new Point(_parent.size.x * 0.5,_parent.size.y * 0.5);
         var _loc2_:Number = _parent.spatialManager.inverseScale;
         var _loc3_:NamedB2PolygonDef = new NamedB2PolygonDef(this._name);
         _loc3_.vertexCount = vertices.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.vertexCount)
         {
            _loc3_.vertices[_loc4_].Set(vertices[_loc4_].x * _loc1_.x * _loc2_,vertices[_loc4_].y * _loc1_.y * _loc2_);
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function name() : String
      {
         return this._name;
      }
   }
}

