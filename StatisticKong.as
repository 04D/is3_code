package
{
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.net.URLRequest;
   
   public class StatisticKong
   {
      
      private static var paramObj:Object;
      
      private static var api_url:String;
      
      private static var kongregate:*;
      
      public static var onKong:Boolean = false;
      
      public static const COMPLETE:String = "Complete";
      
      public static const SPEED:String = "Speed";
      
      public static const ACE:String = "Ace";
      
      public static const GIFTS:String = "Gifts";
      
      public static const MISSIONS:String = "Mission";
      
      public static const HEIGHT:String = "Height";
      
      public static const UFO:String = "Ufo";
      
      public static const UFOHunt:String = "UfoHunt";
      
      public static const ELVES:String = "Elves";
      
      public static const SWEETS:String = "Sweets";
      
      public function StatisticKong()
      {
         super();
      }
      
      public static function sendStats(param1:String, param2:Number) : void
      {
         if(onKong && kongregate != null)
         {
            kongregate.stats.submit(param1,param2);
         }
      }
      
      public static function sendScores(param1:Number, param2:String = null) : void
      {
         if(onKong && kongregate != null)
         {
            if(param2)
            {
               kongregate.scores.submit(param1,param2);
            }
            else
            {
               kongregate.scores.submit(param1);
            }
         }
      }
      
      public static function initAPI(param1:DisplayObject) : void
      {
         paramObj = LoaderInfo(param1.stage.loaderInfo).parameters;
         api_url = paramObj.api_path || "http://www.kongregate.com/flash/API_AS3_Local.swf";
         var _loc2_:URLRequest = new URLRequest(api_url);
         var _loc3_:Loader = new Loader();
         _loc3_.contentLoaderInfo.addEventListener(Event.COMPLETE,loadComplete);
         _loc3_.load(_loc2_);
         param1.stage.addChild(_loc3_);
      }
      
      private static function loadComplete(param1:Event) : void
      {
         kongregate = param1.target.content;
         kongregate.services.connect();
      }
   }
}

