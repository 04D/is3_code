package game.components.forRocket
{
   import com.pblabs.engine.components.TickedComponent;
   
   public class BuffsComponent extends TickedComponent
   {
      
      public var boosts:Vector.<BuffData>;
      
      public function BuffsComponent()
      {
         super();
         this.boosts = new Vector.<BuffData>();
      }
      
      public function addBuff(param1:BuffData) : void
      {
         this.boosts.push(param1);
         param1.applyBuff();
      }
      
      public function resetBuffs() : void
      {
         this.boosts.length = 0;
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:* = int(this.boosts.length - 1);
         while(_loc2_ >= 0)
         {
            if(--this.boosts[_loc2_].count <= 0)
            {
               this.boosts[_loc2_].removeBuff();
               this.boosts.splice(_loc2_,1);
            }
            _loc2_--;
         }
      }
   }
}

