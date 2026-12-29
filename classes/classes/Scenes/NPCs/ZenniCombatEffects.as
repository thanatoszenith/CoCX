package classes.Scenes.NPCs
{
   import classes.CoC;
   import classes.EngineCore;
   import classes.Monster;
   import classes.PerkLib;
   import classes.Player;
   import classes.StatusEffects;
   
   public class ZenniCombatEffects
   {
      
      public static const NAMES:Array = ["poison","bleeding","burning","corrosion","frostburn","blindness","confusion","vocal suppression","slowing","regeneration inhibition","petrification","stun","weakness","magical vulnerability"];
      
      public function ZenniCombatEffects()
      {
         super();
      }
      
      public static function attemptPlayer(param1:int, param2:int, param3:Boolean = false) : String
      {
         var _loc4_:Player = CoC.instance.player;
         if(param1 < 0 || param1 >= NAMES.length)
         {
            return "invalid";
         }
         if(param1 == 5 && _loc4_.isImmuneToBlind() || (param1 == 10 || param1 == 11) && _loc4_.hasPerk(PerkLib.Resolute))
         {
            return "immune";
         }
         if((param1 == 10 || param1 == 11) && _loc4_.hasStatusEffect(StatusEffects.Stunned))
         {
            return "already active";
         }
         if(!param3 && Math.random() * 100 >= Math.max(5,Math.min(90,param2 - Math.max(0,_loc4_.wis - 200) * 0.025)))
         {
            return "resisted";
         }
         switch(param1)
         {
            case 0:
               if(!_loc4_.hasStatusEffect(StatusEffects.PoisonDoT))
               {
                  _loc4_.createStatusEffect(StatusEffects.PoisonDoT,3,0.02,0,0);
               }
               break;
            case 1:
               if(!_loc4_.hasStatusEffect(StatusEffects.IzmaBleed))
               {
                  _loc4_.createStatusEffect(StatusEffects.IzmaBleed,3,0,0,0);
               }
               break;
            case 2:
               if(!_loc4_.hasStatusEffect(StatusEffects.BurnDoT))
               {
                  _loc4_.createStatusEffect(StatusEffects.BurnDoT,3,0.02,0,0);
               }
               break;
            case 3:
               if(!_loc4_.hasStatusEffect(StatusEffects.AcidDoT))
               {
                  _loc4_.createStatusEffect(StatusEffects.AcidDoT,3,0.02,1,0);
               }
               break;
            case 4:
               if(!_loc4_.hasStatusEffect(StatusEffects.FrostburnDoT))
               {
                  _loc4_.createStatusEffect(StatusEffects.FrostburnDoT,3,0.01,0,0);
               }
               break;
            case 5:
               if(!_loc4_.hasStatusEffect(StatusEffects.Blind))
               {
                  _loc4_.createStatusEffect(StatusEffects.Blind,2,0,0,0);
               }
               break;
            case 6:
               if(!_loc4_.hasStatusEffect(StatusEffects.Confusion))
               {
                  _loc4_.createStatusEffect(StatusEffects.Confusion,1,0,0,0);
               }
               break;
            case 7:
               if(!_loc4_.hasStatusEffect(StatusEffects.ZenniVocalSuppression))
               {
                  _loc4_.createStatusEffect(StatusEffects.ZenniVocalSuppression,2,0,0,0);
               }
               break;
            case 8:
               if(!_loc4_.statStore.hasBuff("ZenniSlow"))
               {
                  _loc4_.buff("ZenniSlow").withText("Sensory Disruption").addSpe(-12).combatTemporary(2);
               }
               break;
            case 9:
               if(!_loc4_.hasStatusEffect(StatusEffects.RegenInhibitor))
               {
                  _loc4_.createStatusEffect(StatusEffects.RegenInhibitor,3,0,0,0);
               }
               break;
            case 10:
            case 11:
               if(!_loc4_.hasStatusEffect(StatusEffects.Stunned))
               {
                  _loc4_.createStatusEffect(StatusEffects.Stunned,1,0,0,0);
               }
               break;
            case 12:
               if(!_loc4_.statStore.hasBuff("ZenniWeak"))
               {
                  _loc4_.buff("ZenniWeak").withText("Biomechanical Weakness").addStr(-15).combatTemporary(2);
               }
               break;
            case 13:
               if(!_loc4_.statStore.hasBuff("ZenniArcane"))
               {
                  _loc4_.buff("ZenniArcane").withText("Resonant Vulnerability").addWis(-15).combatTemporary(2);
               }
         }
         return "applied";
      }
      
      public static function attemptMonster(param1:Monster, param2:int, param3:int, param4:Boolean = false) : String
      {
         if(param2 < 0 || param2 >= NAMES.length)
         {
            return "invalid";
         }
         if(param1.HP <= param1.minHP())
         {
            return "target defeated";
         }
         if(param2 == 5 && param1.isImmuneToBlind() || (param2 == 10 || param2 == 11) && param1.monsterIsStunned())
         {
            return "immune/active";
         }
         if(!param4 && Math.random() * 100 >= Math.max(5,Math.min(90,param3 - Math.max(0,param1.wis - 200) * 0.025)))
         {
            return "resisted";
         }
         switch(param2)
         {
            case 0:
               if(!param1.hasStatusEffect(StatusEffects.PoisonDoT))
               {
                  param1.createStatusEffect(StatusEffects.PoisonDoT,3,0.02,0,0);
               }
               break;
            case 1:
               if(!param1.hasStatusEffect(StatusEffects.ZenniBloodLoss))
               {
                  param1.createStatusEffect(StatusEffects.ZenniBloodLoss,3,0,0,0);
               }
               break;
            case 2:
               if(!param1.hasStatusEffect(StatusEffects.BurnDoT))
               {
                  param1.createStatusEffect(StatusEffects.BurnDoT,3,0.02,0,0);
               }
               break;
            case 3:
               if(!param1.hasStatusEffect(StatusEffects.AcidDoT))
               {
                  param1.createStatusEffect(StatusEffects.AcidDoT,3,0.02,1,0);
               }
               break;
            case 4:
               if(!param1.hasStatusEffect(StatusEffects.FrostburnDoT))
               {
                  param1.createStatusEffect(StatusEffects.FrostburnDoT,3,0.01,0,0);
               }
               break;
            case 5:
               if(!param1.hasStatusEffect(StatusEffects.Blind))
               {
                  param1.createStatusEffect(StatusEffects.Blind,2,0,0,0);
               }
               break;
            case 6:
               if(!param1.hasStatusEffect(StatusEffects.ConfusionM))
               {
                  param1.createStatusEffect(StatusEffects.ConfusionM,2,0,0,0);
               }
               break;
            case 7:
               if(!param1.statStore.hasBuff("ZenniMute"))
               {
                  param1.buff("ZenniMute").withText("Resonance Suppression").addInt(-18).combatTemporary(2);
               }
               break;
            case 8:
               if(!param1.statStore.hasBuff("ZenniSlow"))
               {
                  param1.buff("ZenniSlow").withText("Sensory Disruption").addSpe(-12).combatTemporary(2);
               }
               break;
            case 9:
               if(!param1.hasStatusEffect(StatusEffects.RegenInhibitor))
               {
                  param1.createStatusEffect(StatusEffects.RegenInhibitor,3,0,0,0);
               }
               break;
            case 10:
            case 11:
               if(!param1.monsterIsStunned())
               {
                  param1.createStatusEffect(StatusEffects.Stunned,1,0,0,0);
               }
               break;
            case 12:
               if(!param1.statStore.hasBuff("ZenniWeak"))
               {
                  param1.buff("ZenniWeak").withText("Biomechanical Weakness").addStr(-15).combatTemporary(2);
               }
               break;
            case 13:
               if(!param1.statStore.hasBuff("ZenniArcane"))
               {
                  param1.buff("ZenniArcane").withText("Resonant Vulnerability").addWis(-15).combatTemporary(2);
               }
         }
         return "applied";
      }
      
      public static function pandoraPlayer() : void
      {
         var _loc5_:String = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < NAMES.length)
         {
            _loc5_ = attemptPlayer(_loc4_,_loc4_ == 10 ? 18 : (_loc4_ == 11 ? 13 : 58));
            if(_loc5_ == "applied")
            {
               _loc1_++;
            }
            else if(_loc5_ == "resisted")
            {
               _loc2_++;
            }
            else
            {
               _loc3_++;
            }
            _loc4_++;
         }
         EngineCore.outputText("Fourteen distinct reactions race through the air. " + _loc1_ + " take hold, " + _loc2_ + " fail to overcome your resistance, and " + _loc3_ + " are blocked or already active.\n\n");
      }
      
      public static function pandoraMonster(param1:Monster) : void
      {
         var _loc6_:String = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         while(_loc5_ < NAMES.length)
         {
            _loc6_ = attemptMonster(param1,_loc5_,_loc5_ == 10 ? 18 : (_loc5_ == 11 ? 13 : 58));
            if(_loc6_ == "applied")
            {
               _loc2_++;
            }
            else if(_loc6_ == "resisted")
            {
               _loc3_++;
            }
            else
            {
               _loc4_++;
            }
            _loc5_++;
         }
         EngineCore.outputText("Her fourteen reagents and signals reach [themonster]: " + _loc2_ + " effects take hold, " + _loc3_ + " are resisted, and " + _loc4_ + " are blocked or already active.\n\n");
      }
   }
}

