package idv.cjcat.stardust.common.initializers
{
   public class CommonInitializerPriority extends InitializerPriority
   {
      
      private static var _instance:CommonInitializerPriority;
      
      public function CommonInitializerPriority()
      {
         super();
      }
      
      public static function getInstance() : CommonInitializerPriority
      {
         if(!_instance)
         {
            _instance = new CommonInitializerPriority();
         }
         return _instance;
      }
      
      final override protected function populatePriorities() : void
      {
         priorities[Mask] = 1;
      }
   }
}

