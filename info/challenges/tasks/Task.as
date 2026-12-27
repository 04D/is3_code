package info.challenges.tasks
{
   import img.gui.game.TaskImg;
   
   public class Task
   {
      
      public var id:String;
      
      public var bg:TaskImg;
      
      public function Task()
      {
         super();
         this.bg = new TaskImg();
      }
      
      public function setText(param1:String) : void
      {
         this.bg.txt.text = param1;
      }
   }
}

