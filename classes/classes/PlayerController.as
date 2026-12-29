package classes
{
   import classes.IMutations.IMutationsLib;
   
   public class PlayerController extends BaseContent
   {
      
      public function PlayerController()
      {
         super();
      }
      
      public function maxOverHPCW() : Number
      {
         var _loc1_:Number = player.maxOverHP();
         if(CoC.instance.player.hasStatusEffect(StatusEffects.CombatWounds))
         {
            _loc1_ *= 1 - CoC.instance.player.statusEffectv1(StatusEffects.CombatWounds);
            _loc1_ = Math.round(_loc1_);
         }
         return _loc1_;
      }
      
      public function HPChange(param1:Number, param2:Boolean, param3:Boolean) : Number
      {
         var _loc6_:Number = NaN;
         var _loc4_:Number = player.HP;
         var _loc5_:Number = 1;
         if(param1 == 0)
         {
            return 0;
         }
         if(param1 > 0 && player.HP >= this.maxOverHPCW() && !param3)
         {
            param1 = 0;
         }
         if(param1 > 0 && CoC.instance.inCombat && player.hasStatusEffect(StatusEffects.RegenInhibitor))
         {
            param1 *= 0.5;
         }
         if(param1 > 0)
         {
            if(player.hasPerk(PerkLib.HistoryHealer) || player.hasPerk(PerkLib.PastLifeHealer))
            {
               _loc5_ += 0.2;
               if(player.hasPerk(PerkLib.Nurse))
               {
                  _loc5_ += 0.2;
               }
               if(player.hasPerk(PerkLib.Doctor))
               {
                  _loc5_ += 0.2;
               }
               if(player.hasPerk(PerkLib.FirstResponse))
               {
                  _loc5_ += 0.2;
               }
               if(player.hasPerk(PerkLib.Paramedic))
               {
                  _loc5_ += 0.2;
               }
               if(player.hasPerk(PerkLib.SurgeonsAide))
               {
                  _loc5_ += 0.2;
               }
               if(player.hasPerk(PerkLib.Surgeon))
               {
                  _loc5_ += 0.2;
               }
               if(player.hasPerk(PerkLib.Medic))
               {
                  _loc5_ += 0.2;
               }
               param1 *= _loc5_;
               param1 = Math.min(param1,int.MAX_VALUE);
            }
            _loc6_ = this.maxOverHPCW();
            if(param3)
            {
               _loc6_ = Math.round(_loc6_ * (1 + 0.15 * (player.perkv1(IMutationsLib.StillHeartIM) - 1)));
            }
            if(Math.min(player.HP + param1,int.MAX_VALUE) > _loc6_)
            {
               if(player.HP >= _loc6_)
               {
                  if(param2)
                  {
                     this.HPChangeNotify(param1);
                  }
                  return player.HP - _loc4_;
               }
               if(param2)
               {
                  this.HPChangeNotify(param1);
               }
               player.HP = _loc6_;
            }
            else
            {
               if(param2)
               {
                  this.HPChangeNotify(param1);
               }
               player.HP += int(param1);
               CoC.instance.mainViewManager.showStatUp("hp");
            }
         }
         else if(player.HP + param1 <= player.minHP())
         {
            if(param2)
            {
               this.HPChangeNotify(param1);
            }
            player.HP = player.minHP();
            CoC.instance.mainViewManager.showStatDown("hp");
         }
         else
         {
            if(param2)
            {
               this.HPChangeNotify(param1);
            }
            player.HP += param1;
            CoC.instance.mainViewManager.showStatDown("hp");
         }
         player.dynStats("lust",0,"scale",false);
         statScreenRefresh();
         return player.HP - _loc4_;
      }
      
      public function HPChangeNotify(param1:Number) : void
      {
         if(param1 == 0)
         {
            if(player.HP >= player.maxOverHP())
            {
               outputText("You\'re as healthy as you can be.\n");
            }
         }
         else if(param1 > 0)
         {
            if(player.HP >= player.maxOverHP())
            {
               outputText("Your HP maxes out at " + player.maxOverHP() + ".\n");
            }
            else
            {
               outputText("You gain <b>[font-heal]" + formatNumber(int(param1)) + "[/font]</b> HP.\n");
            }
         }
         else if(player.HP <= player.minHP())
         {
            outputText("You take <b>[font-damage]" + formatNumber(int(param1 * -1)) + "[/font]</b>" + " damage, dropping your HP to " + player.minHP() + ".\n");
         }
         else
         {
            outputText("You take <b>[font-damage]" + formatNumber(int(param1 * -1)) + "[/font]</b> damage.\n");
         }
      }
      
      public function SoulforceChange(param1:Number) : Number
      {
         var _loc2_:Number = player.soulforce;
         if(param1 == 0)
         {
            return 0;
         }
         if(param1 > 0)
         {
            if(player.soulforce + int(param1) > player.maxOverSoulforce())
            {
               player.soulforce = player.maxOverSoulforce();
            }
            else
            {
               player.soulforce += param1;
            }
         }
         else if(player.soulforce + param1 <= 0)
         {
            player.soulforce = 0;
         }
         else
         {
            player.soulforce += param1;
         }
         player.dynStats("lust",0,"scale",false);
         statScreenRefresh();
         return player.soulforce - _loc2_;
      }
      
      public function ManaChange(param1:Number) : Number
      {
         var _loc2_:Number = player.mana;
         if(param1 == 0)
         {
            return 0;
         }
         if(param1 > 0)
         {
            if(player.mana + int(param1) > player.maxOverMana())
            {
               player.mana = player.maxOverMana();
            }
            else
            {
               player.mana += param1;
            }
            if(player.racialScore(Races.LICH) >= 28)
            {
               this.SoulforceChange(param1);
            }
         }
         else
         {
            if(player.mana + param1 <= 0)
            {
               player.mana = 0;
            }
            else
            {
               player.mana += param1;
            }
            if(player.perkv1(IMutationsLib.ElvishPeripheralNervSysIM) >= 3)
            {
               this.HPChange(-param1,false,false);
            }
         }
         player.dynStats("lust",0,"scale",false);
         statScreenRefresh();
         return player.mana - _loc2_;
      }
      
      public function WrathChange(param1:Number) : Number
      {
         var _loc2_:Number = player.wrath;
         if(param1 == 0)
         {
            return 0;
         }
         if(param1 > 0)
         {
            if(player.gaindHoldWithAllHandBonus())
            {
               param1 *= 2;
            }
            if(player.wrath + int(param1) > player.maxOverWrath())
            {
               player.wrath = player.maxOverWrath();
            }
            else
            {
               player.wrath += param1;
            }
         }
         else if(player.wrath + param1 <= 0)
         {
            player.wrath = 0;
         }
         else
         {
            player.wrath += param1;
         }
         player.dynStats("lust",0,"scale",false);
         statScreenRefresh();
         return player.wrath - _loc2_;
      }
      
      public function VenomWebChange(param1:Number) : Number
      {
         var _loc2_:Number = player.tailVenom;
         if(param1 == 0)
         {
            return 0;
         }
         if(param1 > 0)
         {
            if(player.tailVenom + int(param1) > player.maxVenom())
            {
               player.tailVenom = player.maxVenom();
            }
            else
            {
               player.tailVenom += param1;
            }
         }
         else if(player.tailVenom + param1 <= 0)
         {
            player.tailVenom = 0;
         }
         else
         {
            player.tailVenom += param1;
         }
         player.dynStats("lust",0,"scale",false);
         statScreenRefresh();
         return player.tailVenom - _loc2_;
      }
   }
}

