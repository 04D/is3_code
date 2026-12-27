package idv.cjcat.stardust.twoD.actions
{
   import idv.cjcat.stardust.common.emitters.Emitter;
   import idv.cjcat.stardust.common.particles.Particle;
   import idv.cjcat.stardust.common.xml.XMLBuilder;
   import idv.cjcat.stardust.twoD.geom.Vec2D;
   import idv.cjcat.stardust.twoD.geom.Vec2DPool;
   import idv.cjcat.stardust.twoD.particles.Particle2D;
   
   public class Accelerate extends Action2D
   {
      
      public var acceleration:Number;
      
      public function Accelerate(param1:Number = 0.1)
      {
         super();
         this.acceleration = param1;
      }
      
      override public function update(param1:Emitter, param2:Particle, param3:Number) : void
      {
         var _loc5_:Vec2D = null;
         var _loc4_:Particle2D = Particle2D(param2);
         _loc5_ = Vec2DPool.get(_loc4_.vx,_loc4_.vy);
         if(_loc5_.length > 0)
         {
            _loc5_.length += this.acceleration * param3;
            _loc4_.vx = _loc5_.x;
            _loc4_.vy = _loc5_.y;
         }
         Vec2DPool.recycle(_loc5_);
      }
      
      override public function getXMLTagName() : String
      {
         return "Accelerate";
      }
      
      override public function toXML() : XML
      {
         var _loc1_:XML = super.toXML();
         _loc1_.@acceleration = this.acceleration;
         return _loc1_;
      }
      
      override public function parseXML(param1:XML, param2:XMLBuilder = null) : void
      {
         super.parseXML(param1,param2);
         if(param1.@acceleration.length())
         {
            this.acceleration = parseFloat(param1.@acceleration);
         }
      }
   }
}

