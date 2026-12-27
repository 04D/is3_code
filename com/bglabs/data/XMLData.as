package com.bglabs.data
{
   import flash.utils.Dictionary;
   
   public class XMLData
   {
      
      private var _xml:XML;
      
      private var _xmlList:XMLList;
      
      public function XMLData(param1:XML)
      {
         super();
         this._xml = param1;
         this._xmlList = this._xml.*;
      }
      
      public function get lenght() : uint
      {
         return this._xml.children().length();
      }
      
      public function getTable(param1:String) : XMLData
      {
         var _loc2_:XML = null;
         for each(_loc2_ in this.xmlList)
         {
            if(_loc2_.name() == param1)
            {
               return new XMLData(_loc2_);
            }
         }
         return null;
      }
      
      public function getTableAt(param1:int) : XMLData
      {
         if(!this.xmlList[param1])
         {
            return null;
         }
         if(this.xmlList[param1] is XML)
         {
            return new XMLData(this.xmlList[param1]);
         }
         return null;
      }
      
      public function getParam(param1:String, param2:* = null) : *
      {
         var _loc3_:XMLList = this.xml.attribute(param1);
         if(_loc3_.length() == 0)
         {
            return param2;
         }
         return _loc3_;
      }
      
      public function getParamDict() : Dictionary
      {
         var _loc4_:String = null;
         var _loc1_:XMLList = this._xml.@*;
         var _loc2_:Dictionary = new Dictionary();
         var _loc3_:int = _loc1_.length();
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = _loc1_[_loc5_].name();
            _loc2_[_loc4_] = String(this.getParam(_loc4_));
            _loc5_++;
         }
         return _loc2_;
      }
      
      public function get name() : String
      {
         if(this._xml)
         {
            return this._xml.name();
         }
         return "";
      }
      
      public function get xml() : XML
      {
         return this._xml;
      }
      
      public function get xmlList() : XMLList
      {
         return this._xmlList;
      }
   }
}

