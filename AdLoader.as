package
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.system.Security;
   
   public class AdLoader extends Sprite
   {
      
      private static var cpmstarLoader:Loader;
      
      private var cpmstarLoader:Loader;
      
      private var contentspotid:String;
      
      public function AdLoader(param1:String)
      {
         super();
         this.contentspotid = param1;
         addEventListener(Event.ADDED,this.addedHandler);
      }
      
      public static function LoadAd(param1:int, param2:int) : DisplayObject
      {
         Security.allowDomain("server.cpmstar.com");
         var _loc3_:String = "http://server.cpmstar.com/adviewas3.swf";
         cpmstarLoader = new Loader();
         cpmstarLoader.load(new URLRequest(_loc3_ + "?poolid=" + param1 + "&subpoolid=" + param2));
         return cpmstarLoader;
      }
      
      private function addedHandler(param1:Event) : void
      {
         removeEventListener(Event.ADDED,this.addedHandler);
         Security.allowDomain("server.cpmstar.com");
         var _loc2_:String = "http://server.cpmstar.com/adviewas3.swf";
         var _loc3_:DisplayObjectContainer = parent;
         this.cpmstarLoader = new Loader();
         this.cpmstarLoader.contentLoaderInfo.addEventListener(Event.INIT,this.dispatchHandler);
         this.cpmstarLoader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.dispatchHandler);
         this.cpmstarLoader.load(new URLRequest(_loc2_ + "?contentspotid=" + this.contentspotid));
         addChild(this.cpmstarLoader);
      }
      
      private function dispatchHandler(param1:Event) : void
      {
         dispatchEvent(param1);
      }
   }
}

