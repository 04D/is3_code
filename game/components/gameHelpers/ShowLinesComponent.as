package game.components.gameHelpers
{
   import game.Level;
   import game.components.DisplayContainerRenderer;
   import info.RocketInfo;
   import info.checkpoints.Checkpoint;
   import lib.game.CheckpointLineImg;
   import lib.game.RecordLineImg;
   import settings.GameSettings;
   
   public class ShowLinesComponent extends DisplayContainerRenderer
   {
      
      protected var _checkpointLine:CheckpointLineImg;
      
      protected var _recordLine:RecordLineImg;
      
      public function ShowLinesComponent()
      {
         super();
         this._checkpointLine = new CheckpointLineImg();
         this._recordLine = new RecordLineImg();
         container.addChild(this._checkpointLine);
         container.addChild(this._recordLine);
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         if(RocketInfo.statistic.maxHeight.getValue() > 0)
         {
            this._recordLine.y = -RocketInfo.statistic.maxHeight.getValue() / GameSettings.PX_TO_FT + GameSettings.ROCKET_POSITION_OFFSET_Y;
         }
         else
         {
            this._recordLine.visible = false;
         }
         this.selectNextCheckpoint();
      }
      
      public function positionX(param1:Number) : void
      {
         this._checkpointLine.x = param1;
         this._recordLine.x = param1;
      }
      
      public function hideCheckpoint() : void
      {
         this._checkpointLine.visible = false;
      }
      
      public function positionCheckpointY(param1:Number) : void
      {
         this._checkpointLine.y = -param1 + GameSettings.ROCKET_POSITION_OFFSET_Y;
      }
      
      public function hideRecord() : void
      {
         this._recordLine.visible = false;
      }
      
      public function positionRecordY(param1:Number) : void
      {
         this._recordLine.y = -param1 + GameSettings.ROCKET_POSITION_OFFSET_Y;
      }
      
      public function selectNextCheckpoint() : void
      {
         var _loc1_:Vector.<Checkpoint> = RocketInfo.info.checkpt.getCheckpoints(Level.instance.level);
         if(_loc1_.length > 0)
         {
            this.positionCheckpointY(_loc1_[0].height);
         }
         else
         {
            this.hideCheckpoint();
         }
      }
   }
}

