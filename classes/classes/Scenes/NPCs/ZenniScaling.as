package classes.Scenes.NPCs
{
   public final class ZenniScaling
   {
      
      public static const PROTOTYPE_RECIPES:Array = [[2,3],[0,1],[2,4],[3,8],[8,5],[6,7],[0,9],[2,11],[5,6],[3,4]];
      
      public static const SYNTHESIS_BLEED:Array = [0,3,9];
      
      public static const SYNTHESIS_BURN:Array = [4,6,13];
      
      public static const SYNTHESIS_BLIND:Array = [1,8,12];
      
      public static const SYNTHESIS_DEFAULT:Array = [0,2,8];
      
      public static const PROTOTYPE_BASE_LEVEL:int = 90;
      
      public static const PERFECTED_BASE_LEVEL:int = 123;
      
      public function ZenniScaling()
      {
         super();
      }
      
      public static function baseLevel(param1:Boolean) : int
      {
         return param1 ? PERFECTED_BASE_LEVEL : PROTOTYPE_BASE_LEVEL;
      }
      
      public static function effectiveLevel(param1:Number, param2:Boolean) : int
      {
         return Math.max(baseLevel(param2),Math.floor(param1));
      }
      
      public static function multiplier(param1:Number, param2:Boolean) : Number
      {
         var _loc3_:Number = Math.max(0,Math.floor(param1) - baseLevel(param2));
         return Math.min(2.5,1 + _loc3_ * 0.015);
      }
   }
}

