package game.components
{
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.engine.entity.IEntity;
   
   public class EntityDestroyerComponent extends TickedComponent
   {
      
      public var entities:Vector.<String>;
      
      public function EntityDestroyerComponent()
      {
         super();
         this.entities = new Vector.<String>();
      }
      
      public function addEntity(param1:String) : void
      {
         this.entities[this.entities.length] = param1;
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:IEntity = null;
         var _loc3_:* = int(this.entities.length - 1);
         while(_loc3_ >= 0)
         {
            _loc2_ = PBE.lookupEntity(this.entities[_loc3_]);
            if(_loc2_)
            {
               _loc2_.destroy();
            }
            _loc3_--;
         }
      }
   }
}

