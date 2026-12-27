package idv.cjcat.stardust.twoD.zones
{
   import flash.events.Event;
   import idv.cjcat.stardust.common.xml.XMLBuilder;
   import idv.cjcat.stardust.twoD.events.Vec2DEvent;
   import idv.cjcat.stardust.twoD.geom.Vec2D;
   
   public class LazySectorZone extends SectorZone
   {
      
      private var _radius:Number;
      
      private var _radiusVar:Number;
      
      private var _direction:Vec2D;
      
      private var _directionVar:Number;
      
      public function LazySectorZone(param1:Number = 50, param2:Number = 50)
      {
         super();
         this._radius = param1;
         this._radiusVar = param2;
         this._direction = new Vec2D(0,-1);
         this._direction.addEventListener(Vec2DEvent.CHANGE,this.updateSector);
         this._directionVar = 180;
         this.updateSector();
      }
      
      public function get radius() : Number
      {
         return this._radius;
      }
      
      public function set radius(param1:Number) : void
      {
         this._radius = param1;
         this.updateSector();
      }
      
      public function get radiusVar() : Number
      {
         return this._radiusVar;
      }
      
      public function set radiusVar(param1:Number) : void
      {
         this._radiusVar = param1;
         this.updateSector();
      }
      
      public function get direction() : Vec2D
      {
         return this._direction;
      }
      
      public function get directionVar() : Number
      {
         return this._directionVar;
      }
      
      public function set directionVar(param1:Number) : void
      {
         this._directionVar = param1;
         this.updateSector();
      }
      
      public function updateSector(param1:Event = null) : void
      {
         minRadius = this._radius - this._radiusVar;
         maxRadius = this._radius + this._radiusVar;
         minAngle = this._direction.angle - this._directionVar;
         maxAngle = this._direction.angle + this._directionVar;
         updateArea();
      }
      
      override public function getXMLTagName() : String
      {
         return "LazySectorZone";
      }
      
      override public function toXML() : XML
      {
         var _loc1_:XML = getXMLTag();
         _loc1_.@radius = this.radius;
         _loc1_.@radiusVar = this.radiusVar;
         _loc1_.@directionX = this.direction.x;
         _loc1_.@directionY = this.direction.y;
         _loc1_.@directionVar = this.directionVar;
         return _loc1_;
      }
      
      override public function parseXML(param1:XML, param2:XMLBuilder = null) : void
      {
         super.parseXML(param1,param2);
         this._direction.removeEventListener(Vec2DEvent.CHANGE,this.updateSector);
         if(param1.@radius.length())
         {
            this._radius = parseFloat(param1.@radius);
         }
         if(param1.@radiusVar.length())
         {
            this._radiusVar = parseFloat(param1.@radiusVar);
         }
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         if(param1.@directionX.length())
         {
            _loc3_ = parseFloat(param1.@directionX);
         }
         if(param1.@directionY.length())
         {
            _loc4_ = parseFloat(param1.@directionY);
         }
         this._direction.set(_loc3_,_loc4_);
         if(param1.@directionVar.length())
         {
            this._directionVar = parseFloat(param1.@directionVar);
         }
         this.updateSector();
         this._direction.addEventListener(Vec2DEvent.CHANGE,this.updateSector);
      }
   }
}

