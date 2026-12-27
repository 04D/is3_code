package info.checkpoints
{
   import game.Level;
   import game.builders.GameBuilder;
   import img.gui.game.CheckpointBarImg;
   import settings.GameSettings;
   
   public class Checkpoint
   {
      
      public var height:Number;
      
      public var reward:Number;
      
      protected var _saveId:String;
      
      protected var _image:CheckpointBarImg;
      
      public function Checkpoint(param1:int, param2:int, param3:String)
      {
         super();
         this.height = param1;
         this.reward = param2;
      }
      
      public function save() : void
      {
      }
      
      public function load() : void
      {
      }
      
      public function reached() : void
      {
         if(this._image)
         {
            this._image.play();
            this._image = null;
         }
         if(Level.instance.level == Level.SKY)
         {
            GameBuilder.moneyForHeightMod += GameSettings.MONEY_FOR_HEIGHT_MOD;
         }
         else
         {
            GameBuilder.moneyForHeightMod += GameSettings.MONEY_FOR_HEIGHT_SPACE_MOD;
         }
      }
      
      public function clear() : void
      {
         if(Boolean(this._image) && Boolean(this._image.parent))
         {
            this._image.parent.removeChild(this._image);
         }
         this._image = null;
      }
      
      public function setImage(param1:CheckpointBarImg) : void
      {
         this._image = param1;
      }
      
      public function clone() : Checkpoint
      {
         return new Checkpoint(this.height,this.reward,this._saveId);
      }
   }
}

