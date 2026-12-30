package classes.Scenes.NPCs
{
   import classes.*;
   import classes.GlobalFlags.kFLAGS;
   import classes.Scenes.SceneLib;
   import classes.display.SpriteDb;
   
   public class ZenniScene extends BaseContent
   {
      
      private static const MET:int = kFLAGS.ZENNI_MET;
      
      private static const DRAGON:int = kFLAGS.ZENNI_SAMPLE_DRAGON;
      
      private static const SPHINX:int = kFLAGS.ZENNI_SAMPLE_SPHINX;
      
      private static const SIREN:int = kFLAGS.ZENNI_SAMPLE_SIREN;
      
      private static const MANTICORE:int = kFLAGS.ZENNI_SAMPLE_MANTICORE;
      
      private static const EMBER_INGESTED:int = kFLAGS.ZENNI_EMBER_BLOOD_INGESTED;
      
      private static const PHYL_DESTROYED_PRE:int = kFLAGS.ZENNI_PHYLACTERY_DESTROYED_PRE_MEETING;
      
      private static const BETRAYED:int = kFLAGS.ZENNI_BETRAYED;
      
      public static const CALIBRATION_GEM_COST:int = 1000;

      private static const LAB:int = kFLAGS.ZENNI_LAB_UNLOCKED;
      
      private static const STAR:int = kFLAGS.ZENNI_HOLLOW_STAR_ENTERED;
      
      private static const REVEAL:int = kFLAGS.ZENNI_PHYLACTERY_REVEALED;
      
      private static const FOLLOWER:int = kFLAGS.ZENNI_FOLLOWER;
      
      private static const TRIAL_WON:int = kFLAGS.ZENNI_RECRUIT_TRIAL_WON;
      
      private static const SHOP:int = kFLAGS.ZENNI_SHOP_STAGE;
      
      private static const DRAGON_SPECIAL:int = kFLAGS.ZENNI_DRAGON_SPECIAL;
      
      private static const APPROACH:int = kFLAGS.ZENNI_RESEARCH_APPROACH;
      
      private static const INTEGRATED:int = kFLAGS.ZENNI_INTEGRATION_COMPLETE;
      
      private static const ARCHIVE:int = kFLAGS.ZENNI_LAB_ARCHIVES;
      
      private static const GROWTH:int = kFLAGS.ZENNI_LAB_GROWTH_AUDIT;
      
      private static const CONTAIN:int = kFLAGS.ZENNI_LAB_CONTAINMENT;
      
      private static const RESONANCE:int = kFLAGS.ZENNI_LAB_RESONANCE;
      
      private static const WORKSHOP:int = kFLAGS.ZENNI_LAB_WORKSHOP;
      
      private static const PRESSURE:int = kFLAGS.ZENNI_LAB_PRESSURE;
      
      private static const ARCHIVE_GIFT:int = kFLAGS.ZENNI_LAB_ARCHIVE_GIFT;
      
      private static const WORKSHOP_GIFT:int = kFLAGS.ZENNI_LAB_WORKSHOP_GIFT;
      
      private static const SLEEP_AMBUSH_DONE:int = kFLAGS.ZENNI_SLEEP_AMBUSH_DONE;
      
      private static const LAB_CONFRONTATIONS:int = kFLAGS.ZENNI_LAB_CONFRONTATIONS;
      
      public static const SAFE_TRANSFER_GEM_COST:int = 2000;
      private static const GOOD_OPINION_MAX_CORRUPTION:int = 20;
      private static const CORRUPT_OPINION_MIN_CORRUPTION:int = 80;

      private static const STAR_TRAP_STAGES:Array = [2,5,8,10];
      
      private static const STAR_TRAP_INT:Array = [400,600,850,1100];
      
      private static const STAR_TRAP_STR:Array = [650,850,1050,1250];
      
      private static const STAR_TRAP_WIS:Array = [300,500,700,950];
      
      private static const STAR_TRAP_NAMES:Array = ["Glass-laser lattice","Pressure-seal turbines","Sporic flood valves","Soul-static conductor"];
      
      private static const STAR_TRAP_DESC:Array = ["A fan of slicing light moves through the entrance grille. Four copper prisms control the pattern.","Heavy turbines force jets of compressed, heated air across the passage. Their valves can be retimed.","Fungal spores spill into mineral runoff beneath a damaged pressure seal. Two gauges give contradictory readings while the flood valve trembles.","Blue-white charge jumps between the soul-static conductor\'s rings. Behind crystal glass, a poorly grounded control switch vibrates with every discharge."];
      
      private var atCamp:Boolean = false;
      
      private var sleepAmbushCombat:Boolean = false;
      
      private var cachedBiologyLevel:Number = NaN;
      
      private var cachedBiologyPerfected:Boolean = false;
      
      private var cachedBiologyNGPlus:Number = NaN;
      
      private var cachedBiologySecondaryScaling:Number = NaN;
      
      private var cachedBiologyBossScaling:Number = NaN;
      
      private var cachedBiologyDifficulty:Number = NaN;
      
      private var cachedBiologyEasyMode:Number = NaN;
      
      private var cachedBiologyHP:Number = 0;
      
      private var cachedBiologyBody:ZenniBoss;
      
      private var partySlowedRounds:int = 0;
      
      private var partyWeakenedRounds:int = 0;
      
      private var partyRegenInhibitedRounds:int = 0;
      
      private var partyAdaptationRounds:int = 0;
      
      private var partyMysticRounds:int = 0;
      
      private var partyPredictionRounds:int = 0;
      
      private var companionCombat:ZenniCompanionCombat;

      private var daughterCombat:DaughterCompanionCombat;
      
      public function ZenniScene()
      {
         super();
      }
      
      public function isTraveling() : Boolean
      {
         return this.activeFamilyCompanionId() == 1;
      }

      public function hasActiveFamilyCompanion() : Boolean
      {
         return this.activeFamilyCompanionId() > 0;
      }

      public function activeFamilyCompanionName() : String
      {
         var names:Array = ["", "Zenni", "Seraphine", "Vespera", "Cindra", "Frostwhisper"];
         return String(names[this.activeFamilyCompanionId()]);
      }

      public function activeFamilyCompanionId() : int
      {
         var legacyZenni:Boolean = flags[kFLAGS.PLAYER_COMPANION_1] == "Zenni"
            || flags[kFLAGS.PLAYER_COMPANION_2] == "Zenni"
            || flags[kFLAGS.PLAYER_COMPANION_3] == "Zenni";
         if(legacyZenni)
         {
            this.clearLegacySlots();
         }

         var active:int = int(flags[kFLAGS.ZENNI_FAMILY_ACTIVE]);
         if(flags[kFLAGS.ZENNI_FAMILY_CAMPAIGN_COMPLETE] > 0 && this.isDaughterRecruited(active - 2))
         {
            flags[kFLAGS.ZENNI_TRAVELING] = 0;
            return active;
         }
         if(flags[FOLLOWER] > 0 && flags[BETRAYED] == 0 && (flags[kFLAGS.ZENNI_TRAVELING] > 0 || legacyZenni))
         {
            flags[kFLAGS.ZENNI_FAMILY_ACTIVE] = 1;
            flags[kFLAGS.ZENNI_TRAVELING] = 1;
            return 1;
         }
         flags[kFLAGS.ZENNI_FAMILY_ACTIVE] = 0;
         flags[kFLAGS.ZENNI_TRAVELING] = 0;
         return 0;
      }

      public function familyCompanionProfile(param1:int) : Object
      {
         var multiplier:Number = Math.min(2,1 + 0.0125 * Math.max(0,Math.floor(player.level) - 70));
         var profiles:Array = [
            null,
            null,
            {"name":"Seraphine","str":420,"tou":580,"spe":650,"inte":900,"wis":880,"hp":7500,"weapon":520,"armor":500,"mdef":800},
            {"name":"Vespera","str":630,"tou":580,"spe":920,"inte":760,"wis":650,"hp":7000,"weapon":760,"armor":560,"mdef":620},
            {"name":"Cindra","str":850,"tou":800,"spe":760,"inte":600,"wis":640,"hp":9500,"weapon":920,"armor":730,"mdef":610},
            {"name":"Frostwhisper","str":540,"tou":900,"spe":630,"inte":780,"wis":920,"hp":10200,"weapon":630,"armor":850,"mdef":900}
         ];
         if(param1 < 2 || param1 > 5)
         {
            return null;
         }
         var source:Object = profiles[param1];
         var result:Object = {"name":source.name,"level":Math.max(70,Math.floor(player.level))};
         for each(var stat:String in ["str","tou","spe","inte","wis","hp","weapon","armor","mdef"])
         {
            result[stat] = Math.round(Number(source[stat]) * multiplier);
         }
         return result;
      }

      private function daughterHPFlag(param1:int) : int
      {
         var hpFlags:Array = [kFLAGS.ZENNI_SERAPHINE_HP,kFLAGS.ZENNI_VESPERA_HP,kFLAGS.ZENNI_CINDRA_HP,kFLAGS.ZENNI_FROSTWHISPER_HP];
         return param1 >= 0 && param1 < 4 ? int(hpFlags[param1]) : 0;
      }

      private function isDaughterRecruited(param1:int) : Boolean
      {
         return param1 >= 0 && param1 < 4 && (int(flags[kFLAGS.ZENNI_DAUGHTER_RECRUITED_MASK]) & (1 << param1)) != 0;
      }

      public function familyCompanionMaxHP() : Number
      {
         var active:int = this.activeFamilyCompanionId();
         if(active == 1)
         {
            return this.partyMaxHP();
         }
         var profile:Object = this.familyCompanionProfile(active);
         return profile == null ? 0 : Number(profile.hp);
      }

      public function familyCompanionHP() : Number
      {
         var active:int = this.activeFamilyCompanionId();
         return active == 1 ? this.partyHP() : this.daughterCompanionHP(active - 2);
      }

      private function daughterCompanionHP(index:int) : Number
      {
         var profile:Object = this.familyCompanionProfile(index + 2);
         if(profile == null)
         {
            return 0;
         }
         var hpFlag:int = this.daughterHPFlag(index);
         var mask:int = 1 << index;
         if((int(flags[kFLAGS.ZENNI_DAUGHTER_HP_INIT_MASK]) & mask) == 0)
         {
            flags[hpFlag] = Number(profile.hp);
            flags[kFLAGS.ZENNI_DAUGHTER_HP_INIT_MASK] = int(flags[kFLAGS.ZENNI_DAUGHTER_HP_INIT_MASK]) | mask;
         }
         return Math.max(0,Math.min(Number(profile.hp),Number(flags[hpFlag])));
      }

      public function setFamilyCompanionHP(param1:Number) : void
      {
         var active:int = this.activeFamilyCompanionId();
         if(active == 1)
         {
            flags[kFLAGS.ZENNI_PARTY_HP] = Math.max(0,Math.min(this.partyMaxHP(),Math.round(param1)));
            return;
         }
         var index:int = active - 2;
         var profile:Object = this.familyCompanionProfile(active);
         if(profile != null)
         {
            flags[this.daughterHPFlag(index)] = Math.max(0,Math.min(Number(profile.hp),Math.round(param1)));
            flags[kFLAGS.ZENNI_DAUGHTER_HP_INIT_MASK] = int(flags[kFLAGS.ZENNI_DAUGHTER_HP_INIT_MASK]) | (1 << index);
         }
      }

      public function familyCompanionAlive() : Boolean
      {
         return this.hasActiveFamilyCompanion() && this.familyCompanionHP() > 0;
      }

      public function performFamilyCompanionCombat() : void
      {
         if(!this.hasActiveFamilyCompanion())
         {
            return;
         }
         if(int(flags[kFLAGS.ZENNI_FAMILY_ACTIVE]) == 1)
         {
            this.performCompanionCombat();
            return;
         }
         if(this.daughterCombat == null)
         {
            this.daughterCombat = new DaughterCompanionCombat();
         }
         this.daughterCombat.performTurn();
      }

      public function resetFamilyCompanionCombat() : void
      {
         if(this.daughterCombat != null)
         {
            this.daughterCombat.resetForBattle();
         }
      }
      
      private function clearLegacySlots() : void
      {
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Zenni")
         {
            flags[kFLAGS.PLAYER_COMPANION_1] = "";
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Zenni")
         {
            flags[kFLAGS.PLAYER_COMPANION_2] = "";
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Zenni")
         {
            flags[kFLAGS.PLAYER_COMPANION_3] = "";
         }
      }
      
      public function performCompanionCombat() : void
      {
         if(this.companionCombat == null)
         {
            this.companionCombat = new ZenniCompanionCombat();
         }
         this.companionCombat.performZenniTurn();
      }
      
      public function partyAttackModifier() : Number
      {
         return (this.partySlowedRounds > 0 ? 0.8 : 1) * (int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2 ? 1.1 : 1);
      }
      
      public function partyMysticBonus() : Number
      {
         return this.partyMysticRounds > 0 ? (this.isPerfected() ? 35 : 7) : 0;
      }
      
      public function partyPredictionBonus() : Number
      {
         return this.partyPredictionRounds > 0 ? (this.isPerfected() ? 40 : 8) : 0;
      }
      
      public function partyAdaptationToughness() : Number
      {
         return this.partyAdaptationRounds > 0 ? (this.isPerfected() ? 55 : 20) : 0;
      }
      
      public function partyAdaptationWisdom() : Number
      {
         return this.partyAdaptationRounds > 0 && this.isPerfected() ? 35 : 0;
      }
      
      public function partyActivateAdaptation() : void
      {
         this.partyAdaptationRounds = 2;
      }
      
      public function partyActivateMysticSight() : void
      {
         this.partyMysticRounds = 2;
      }
      
      public function partyActivatePrediction() : void
      {
         this.partyPredictionRounds = 2;
      }
      
      private function updateBiologySnapshot() : void
      {
         var _loc1_:Number = player.level;
         var _loc2_:Boolean = this.isPerfected();
         var _loc3_:Number = player.newGamePlusMod();
         var _loc4_:Number = Number(flags[kFLAGS.SECONDARY_STATS_SCALING]);
         var _loc5_:Number = Number(flags[kFLAGS.BOSS_CHAMPION_ELITE_SCALING]);
         var _loc6_:Number = Number(flags[kFLAGS.PRIMARY_DIFFICULTY]);
         var _loc7_:Number = Number(flags[kFLAGS.EASY_MODE_ENABLE_FLAG]);
         if(this.cachedBiologyBody != null && this.cachedBiologyHP > 0 && this.cachedBiologyLevel == _loc1_ && this.cachedBiologyPerfected == _loc2_ && this.cachedBiologyNGPlus == _loc3_ && this.cachedBiologySecondaryScaling == _loc4_ && this.cachedBiologyBossScaling == _loc5_ && this.cachedBiologyDifficulty == _loc6_ && this.cachedBiologyEasyMode == _loc7_)
         {
            return;
         }
         this.cachedBiologyBody = new ZenniBoss();
         this.cachedBiologyHP = this.cachedBiologyBody.maxHP();
         this.cachedBiologyLevel = _loc1_;
         this.cachedBiologyPerfected = _loc2_;
         this.cachedBiologyNGPlus = _loc3_;
         this.cachedBiologySecondaryScaling = _loc4_;
         this.cachedBiologyBossScaling = _loc5_;
         this.cachedBiologyDifficulty = _loc6_;
         this.cachedBiologyEasyMode = _loc7_;
      }
      
      public function partyCombatBody() : ZenniBoss
      {
         this.updateBiologySnapshot();
         return this.cachedBiologyBody;
      }
      
      public function partyMaxHP() : Number
      {
         this.updateBiologySnapshot();
         return this.cachedBiologyHP;
      }
      
      public function resetPartyCombatConditions() : void
      {
         flags[kFLAGS.ZENNI_PARTY_GUARD] = 0;
         this.partySlowedRounds = 0;
         this.partyWeakenedRounds = 0;
         this.partyRegenInhibitedRounds = 0;
         this.partyAdaptationRounds = 0;
         this.partyMysticRounds = 0;
         this.partyPredictionRounds = 0;
         if(this.companionCombat != null)
         {
            this.companionCombat.resetForBattle();
         }
         this.resetFamilyCompanionCombat();
      }
      
      public function impairPartyMovement() : void
      {
         if(!this.isTraveling() || !this.partyAlive())
         {
            return;
         }
         this.partySlowedRounds = Math.max(this.partySlowedRounds,3);
         outputText("The blow disrupts Zenni\'s footing and slows her next attacks. ");
      }
      
      public function impairPartyDefense() : void
      {
         if(!this.isTraveling() || !this.partyAlive())
         {
            return;
         }
         this.partyWeakenedRounds = Math.max(this.partyWeakenedRounds,3);
         outputText("Zenni\'s stance buckles, leaving her exposed for a moment. ");
      }
      
      public function inhibitPartyRegeneration() : void
      {
         if(!this.isTraveling() || !this.partyAlive())
         {
            return;
         }
         this.partyRegenInhibitedRounds = Math.max(this.partyRegenInhibitedRounds,2);
         outputText("The wound stays open longer than it should. Zenni glances down, tests the injured limb, and looks decidedly annoyed. ");
      }
      
      public function initializePartyBody() : void
      {
         var _loc1_:Number = this.partyMaxHP();
         if(flags[kFLAGS.ZENNI_PARTY_INITIALIZED] == 0)
         {
            flags[kFLAGS.ZENNI_PARTY_HP] = _loc1_;
            flags[kFLAGS.ZENNI_PARTY_INITIALIZED] = 1;
         }
         var _loc2_:Number = Number(flags[kFLAGS.ZENNI_PARTY_LAST_MAX]);
         if(_loc2_ > 0 && Math.abs(_loc1_ - _loc2_) > 1 && Number(flags[kFLAGS.ZENNI_PARTY_HP]) > 0)
         {
            flags[kFLAGS.ZENNI_PARTY_HP] = Math.max(0,Math.round(_loc1_ * Math.min(1,Number(flags[kFLAGS.ZENNI_PARTY_HP]) / _loc2_)));
         }
         flags[kFLAGS.ZENNI_PARTY_LAST_MAX] = _loc1_;
      }
      
      public function isLethalFight() : Boolean
      {
         return flags[BETRAYED] > 0;
      }
      
      public function partyHP() : Number
      {
         this.initializePartyBody();
         return Math.max(0,Math.min(this.cachedBiologyHP,Number(flags[kFLAGS.ZENNI_PARTY_HP])));
      }
      
      public function partyAlive() : Boolean
      {
         return this.partyHP() > 0;
      }
      
      public function healParty(param1:Number) : Number
      {
         var _loc2_:Number = this.partyHP();
         var _loc3_:Number = Math.max(0,Math.min(this.partyMaxHP() - _loc2_,Math.round(param1)));
         flags[kFLAGS.ZENNI_PARTY_HP] = _loc2_ + _loc3_;
         return _loc3_;
      }
      
      public function beginPartyTurn() : void
      {
         var _loc2_:Number = NaN;
         this.initializePartyBody();
         if(this.partySlowedRounds > 0)
         {
            --this.partySlowedRounds;
         }
         if(this.partyWeakenedRounds > 0)
         {
            --this.partyWeakenedRounds;
         }
         var _loc1_:Number = this.partyHP();
         if(_loc1_ > 0 && this.partyRegenInhibitedRounds <= 0)
         {
            _loc2_ = this.partyMaxHP();
            flags[kFLAGS.ZENNI_PARTY_HP] = Math.min(_loc2_,_loc1_ + Math.round(_loc2_ * 0.069));
         }
         if(this.partyRegenInhibitedRounds > 0)
         {
            --this.partyRegenInhibitedRounds;
         }
         if(this.partyAdaptationRounds > 0)
         {
            --this.partyAdaptationRounds;
         }
         if(this.partyMysticRounds > 0)
         {
            --this.partyMysticRounds;
         }
         if(this.partyPredictionRounds > 0)
         {
            --this.partyPredictionRounds;
         }
         flags[kFLAGS.ZENNI_PARTY_GUARD] = 0;
      }
      
      public function redirectPartyDamage(param1:Number, param2:Number, param3:Number = 1) : void
      {
         if(!this.isTraveling() || !CoC.instance.inCombat || !this.partyAlive())
         {
            return;
         }
         if(CoC.instance.monster is ZenniBoss || !SceneLib.combat.zenniEnemyAction)
         {
            return;
         }
         if(!SceneLib.combat.zenniEnemyAreaAttack && !SceneLib.combat.zenniEnemyTargetsFollower)
         {
            return;
         }
         var _loc4_:Number = param1;
         if(SceneLib.combat.zenniEnemyAreaAttack && SceneLib.combat.zenniAreaRawDamage > 0)
         {
            _loc4_ = SceneLib.combat.zenniAreaRawDamage;
         }
         SceneLib.combat.zenniAreaRawDamage = 0;
         if(isNaN(_loc4_) || _loc4_ <= 0)
         {
            return;
         }
         var _loc5_:Number = 1;
         switch(int(param2))
         {
            case 0:
            case 1:
            case 2:
            case 3:
               _loc5_ = 0.9;
               break;
            case 4:
               _loc5_ = this.isPerfected() ? 0.8 : 0.95;
               break;
            case 5:
               _loc5_ = 0.5;
               break;
            case 6:
            case 7:
               _loc5_ = this.isPerfected() ? 0.5 : 0.85;
               break;
            case 9:
               _loc5_ = 0;
               break;
            case 10:
               _loc5_ = 0.6;
               break;
            case 11:
            case 12:
               _loc5_ = this.isPerfected() ? 0.6 : 0.9;
               break;
            case 13:
               _loc5_ = 0.4;
         }
         if(this.partyWeakenedRounds > 0)
         {
            _loc5_ *= 1.15;
         }
         var _loc6_:ZenniBoss = this.partyCombatBody();
         if(int(param2) <= 3)
         {
            _loc5_ *= Math.max(0.2,Math.min(1,1 - _loc6_.armorDef / 100));
         }
         else if(int(param2) == 4)
         {
            _loc5_ *= Math.max(0.2,_loc6_.damageMagicalPercent() / 100);
         }
         if(this.partyAdaptationRounds > 0)
         {
            if(int(param2) <= 3)
            {
               _loc5_ *= Math.max(0.65,1 - this.partyAdaptationToughness() / 500);
            }
            else
            {
               _loc5_ *= Math.max(0.7,1 - this.partyAdaptationWisdom() / 500);
            }
         }
         var _loc7_:Number = Math.min(20,Math.max(0,(_loc6_.spe + this.partyPredictionBonus() - CoC.instance.monster.spe) / 50));
         if(!SceneLib.combat.zenniEnemyAreaAttack && rand(10000) < Math.round(_loc7_ * 100))
         {
            outputText("Zenni slips past the blow, her predictive eyes following its trajectory. ");
            return;
         }
         var _loc8_:Number = player.difficultyDamageMultiplier(_loc4_);
         var _loc9_:Number = Math.max(0,Math.round(_loc8_ * _loc5_ * Math.max(0,param3)));
         var _loc10_:Number = Math.max(0,this.partyHP() - _loc9_);
         flags[kFLAGS.ZENNI_PARTY_HP] = _loc10_;
         if(SceneLib.combat.zenniEnemyAreaAttack)
         {
            outputText(_loc9_ > 0 ? "The area attack also strikes Zenni for " + _loc9_ + " damage. " : "The area attack reaches Zenni, but she withstands it. ");
         }
         else
         {
            outputText(_loc9_ > 0 ? "The attack catches Zenni instead! She takes " + _loc9_ + " damage. " : "The attack is aimed at Zenni, but her body resists it. ");
         }
         if(_loc10_ == 0 && !this.triggerPartyPhoenixRebirth())
         {
            this.onPartyDeath();
         }
      }

      public function redirectFamilyCompanionDamage(param1:Number, param2:Number, param3:Number = 1) : void
      {
         if(!this.hasActiveFamilyCompanion() || !CoC.instance.inCombat || !this.familyCompanionAlive())
         {
            return;
         }
         if(int(flags[kFLAGS.ZENNI_FAMILY_ACTIVE]) == 1)
         {
            this.redirectPartyDamage(param1,param2,param3);
            return;
         }
         if(CoC.instance.monster is ZenniBoss || !SceneLib.combat.zenniEnemyAction || !SceneLib.combat.zenniEnemyTargetsFollower && !SceneLib.combat.zenniEnemyAreaAttack)
         {
            return;
         }
         var incoming:Number = SceneLib.combat.zenniEnemyAreaAttack && SceneLib.combat.zenniAreaRawDamage > 0 ? SceneLib.combat.zenniAreaRawDamage : param1;
         SceneLib.combat.zenniAreaRawDamage = 0;
         if(isNaN(incoming) || incoming <= 0)
         {
            return;
         }
         var profile:Object = this.familyCompanionProfile(int(flags[kFLAGS.ZENNI_FAMILY_ACTIVE]));
         var areaAttack:Boolean = SceneLib.combat.zenniEnemyAreaAttack;
         var dodgeChance:Number = Math.min(20,Math.max(0,(Number(profile.spe) - CoC.instance.monster.spe) / 50));
         if(!areaAttack && rand(10000) < Math.round(dodgeChance * 100))
         {
            outputText(String(profile.name) + " dodges the blow. ");
            return;
         }
         var mitigation:Number = 1;
         if(param2 <= 3)
         {
            mitigation = 0.2 * (1 - 0.35 * Math.min(1,Number(profile.armor) / 1400)) * (1 - 0.25 * Math.min(1,Number(profile.tou) / 1600));
         }
         else if(param2 != 15)
         {
            mitigation = (param2 == 4 ? 0.6 : 0.8) * (1 - 0.5 * Number(profile.mdef) / (700 + Number(profile.mdef)));
         }
         var damage:Number = Math.max(0,Math.round(player.difficultyDamageMultiplier(incoming) * mitigation * Math.max(0,param3)));
         var remaining:Number = Math.max(0,this.familyCompanionHP() - damage);
         this.setFamilyCompanionHP(remaining);
         var target:String = areaAttack ? "The area attack also reaches " + profile.name : String(profile.name) + " takes the hit instead";
         outputText(target + (damage > 0 ? " for " + damage + " damage. " : " without taking damage. "));
         if(remaining <= 0)
         {
            flags[kFLAGS.ZENNI_FAMILY_ACTIVE] = 0;
            flags[kFLAGS.ZENNI_TURN_ACTED] = 1;
            flags[kFLAGS.ZENNI_PARTY_GUARD] = 0;
            outputText(String(profile.name) + " is taken back to camp to recover. You can ask her to travel again after you return to camp. ");
         }
         statScreenRefresh();
      }

      public function beginFamilyCompanionTurn() : void
      {
         if(int(flags[kFLAGS.ZENNI_FAMILY_ACTIVE]) == 1)
         {
            this.beginPartyTurn();
         }
      }

      public function recoverFamilyAtCamp() : void
      {
         if(flags[kFLAGS.ZENNI_FAMILY_CAMPAIGN_COMPLETE] == 0)
         {
            return;
         }
         for(var index:int = 0; index < 4; index++)
         {
            if(this.isDaughterRecruited(index))
            {
               var profile:Object = this.familyCompanionProfile(index + 2);
               flags[this.daughterHPFlag(index)] = Number(profile.hp);
               flags[kFLAGS.ZENNI_DAUGHTER_HP_INIT_MASK] = int(flags[kFLAGS.ZENNI_DAUGHTER_HP_INIT_MASK]) | (1 << index);
            }
         }
      }

      private function onPartyDeath() : void
      {
         if(this.partyHP() > 0)
         {
            return;
         }
         this.removeFromTeam();
         statScreenRefresh();
         outputText("Zenni collapses. The fighting stops for her, and the remaining soul-anchors begin rebuilding a living body at camp. When she returns, she will stay there until you invite her to travel again. ");
      }
      
      public function triggerPartyPhoenixRebirth() : Boolean
      {
         if(!this.isTraveling() || this.partyHP() > 0 || flags[kFLAGS.ZENNI_PARTY_REBIRTH_USED] > 0 || !CoC.instance.inCombat || CoC.instance.monster is ZenniBoss)
         {
            return false;
         }
         flags[kFLAGS.ZENNI_PARTY_REBIRTH_USED] = 1;
         var _loc1_:Number = Math.max(1,Math.round(this.partyMaxHP() * (this.isPerfected() ? 0.6 : 0.3)));
         flags[kFLAGS.ZENNI_PARTY_HP] = _loc1_;
         outputText("Zenni falls. For a breath nothing moves; then fire spreads through her crimson-and-gold wings. Torn tissue draws together under the light, and she pushes herself upright. \"There! Still only once in a fight, but it worked.\" She rolls a shoulder, catches her breath, and rejoins you. ");
         if(CoC.instance.monster.HP > CoC.instance.monster.minHP())
         {
            if(this.companionCombat == null)
            {
               this.companionCombat = new ZenniCompanionCombat();
            }
            this.companionCombat.rebirthRetaliation(this.isPerfected());
         }
         return true;
      }
      
      public function recoverPartyBodyAtCamp() : Boolean
      {
         if(flags[FOLLOWER] <= 0 || flags[BETRAYED] > 0)
         {
            return false;
         }
         this.initializePartyBody();
         if(this.partyHP() > 0)
         {
            return false;
         }
         flags[kFLAGS.ZENNI_PARTY_HP] = this.partyMaxHP();
         this.removeFromTeam();
         return true;
      }
      
      public function removeFromTeam() : void
      {
         flags[kFLAGS.ZENNI_TRAVELING] = 0;
         if(int(flags[kFLAGS.ZENNI_FAMILY_ACTIVE]) == 1)
         {
            flags[kFLAGS.ZENNI_FAMILY_ACTIVE] = 0;
         }
         flags[kFLAGS.ZENNI_TURN_ACTED] = 0;
         flags[kFLAGS.ZENNI_PARTY_GUARD] = 0;
         this.clearLegacySlots();
      }
      
      public function firstMeeting() : void
      {
         this.atCamp = false;
         this.sleepAmbushCombat = false;
         spriteSelect(this.isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
         clearOutput();
         if(flags[MET] == 0)
         {
            flags[MET] = 1;
            flags[LAB] = 1;
            outputText("A narrow door opens in the cliff face. Inside, a machine gives an offended metallic rattle. A four-armed woman is half under the worktable, arguing with it. Her short black hair has teal and magenta streaks, and her bare claw-tipped toes brace against the stone.\n\n");
            if(this.isPerfected())
            {
               outputText("She rises without the old laboratory coat. Dark brown plates cover her torso, with green, blue, pink, violet, and black scales running over four arms and both legs. Six differently colored eyes settle on you under curved horns. Her huge phoenix wings stir hot air through the doorway; a heavy armored tail lifts its hooked stinger clear of your feet.\n\n");
            }
            else
            {
               outputText("She backs out from beneath the table and straightens a white coat cut for four arms and two enormous wings. Iridescent graft marks cross her deep brown skin. Six differently colored eyes find you beneath curved horns, and four clawed hands are still occupied with tools. Crimson and gold feathers rustle behind her.\n\n");
            }
            outputText("\"No, that is absolutely not where I put the valve.\" Something clatters. She sees you and stops. \"Oh. Hello. You did not see that last bit, I hope?\"\n\n");
            outputText("She stands, bumps her head on the bench, and winces. \"Ow. Right, introductions. I\'m Zenni. You can come in. Red ribbons mean keep your hands to yourself, blue usually means safe.\" Her eyes drift toward a smoking beaker. \"I should check that one again.\"\n\n");
            if(flags[PHYL_DESTROYED_PRE] > 0)
            {
               outputText("She starts to speak, then glances toward the lower stair. \"It has been a difficult week.\" One of her hands tightens around a wrench. \"Never mind that. You did not climb all this way to listen to me complain.\"\n\n");
            }
            outputText("\"I do not get many visitors.\" She clears a chair of notebooks and offers it to you. \"Most people see the cliff and decide the view is better from somewhere else. So, what brought you here?\"\n\n");
         }
         else
         {
            outputText("Zenni looks up as you enter. Her six eyes focus at slightly different times. Two hands close her notebook while another keeps a beaker from tipping. \"There you are. I was about to take a break.\" She glances at the full page. \"All right, I was not. But I can.\"\n\n");
         }
         if(flags[BETRAYED] > 0)
         {
            this.betrayedEntrance();
            return;
         }
         this.mainMenu();
      }
      
      private function hasAllSamples() : Boolean
      {
         return flags[DRAGON] > 0 && flags[SPHINX] > 0 && flags[SIREN] > 0 && flags[MANTICORE] > 0;
      }
      
      private function canChallengeForRecruitment() : Boolean
      {
         return this.hasAllSamples() && this.isPerfected() && flags[FOLLOWER] == 0 && flags[TRIAL_WON] == 0 && flags[BETRAYED] == 0;
      }
      
      public function isPerfected() : Boolean
      {
         return flags[INTEGRATED] > 0 && this.hasAllSamples();
      }
      
      private function canBeginIntegration() : Boolean
      {
         return this.hasAllSamples() && !this.isPerfected() && flags[BETRAYED] == 0;
      }
      
      public function enterLab() : void
      {
         this.atCamp = false;
         spriteSelect(this.isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
         this.sleepAmbushCombat = false;
         if(flags[BETRAYED] > 0)
         {
            this.betrayedEntrance();
            return;
         }
         if(flags[MET] == 0)
         {
            this.firstMeeting();
            return;
         }
         clearOutput();
         if(int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2)
         {
            outputText("The hidden door lifts. Zenni has turned the nearest worktable into a map of the lower cliffs. Red pins mark Vey's buyers. None mark her daughters' rooms. \"Come in. If someone sent you to see whether I can be persuaded, I suggest you ask what they are willing to lose.\"\n\n");
            this.mainMenu();
            return;
         }
         if(this.isPerfected())
         {
            outputText("The hidden door lifts on its counterweight. Zenni is balancing a screwdriver on her nose while two scaled hands hold a beaker steady. Six eyes turn your way. Her armored stinger nudges a stool out of the path of her spreading, firelit wings. \"Almost had it,\" she says as the screwdriver falls.\n\n");
         }
         else
         {
            outputText("The hidden door lifts on its counterweight. Zenni, still wearing her four-sleeved white coat, has a screwdriver balanced on her nose and a beaker in her lower hands. Six eyes spot you. She catches the falling tool just before it lands and flashes a fang-toothed grin. Her bright phoenix wings nearly catch a shelf.\n\n");
         }
         outputText("\"Oh, good. You\'re back.\" Zenni steps around the nearest bench. \"Watch the second floor tile. It makes an awful noise. I keep forgetting to fix it because nothing explodes when I step on it.\"\n\n");
         this.mainMenu();
      }
      
      private function mainMenu() : void
      {
         spriteSelect(this.isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
         menu();
         addButton(0,"Talk",this.talkMenu);
         addButton(1,"Research",this.researchMenu);
         addButton(2,"Samples",this.sampleMenu);
         addButton(3,"Shop",this.shopMenu);
         addButton(4,"Training",this.trainingMenu);
         addButton(5,"Lower Lab",this.lowerLab);
         addButton(6,"Company",this.companyMenu);
         addButton(7,"Journal",this.journal);
         addButton(8,"Leave",explorer.done);
         addButton(9,"Look at Zenni",this.lookAtZenni);
         if(this.canBeginIntegration())
         {
            addButton(10,"Final Integration",this.prepareFinalIntegration).hint("All four authentic samples are ready; witness Zenni finish her transformation.");
         }
         addButton(11,"Hollow Star",this.discoverHollowStar).hint("Follow Zenni\'s directions to the Cliffs containment annex. Also discoverable while exploring the Cliffs.");
         if(flags[kFLAGS.ZENNI_STAR_WARDEN] > 0)
         {
            addButton(12,"Star debrief",this.starDebrief).hint("Talk about the finished containment operation.");
         }
         addButton(13,"Her creations",this.daughtersMenu).hint("Meet four young people who began life as unplanned, sentient laboratory creations.");
         if(this.canDiscussCliffDocket())
         {
            addButton(14,"Cliff docket",this.familyCampaignMenu).hint("Speak with Zenni about her stolen research.");
         }
      }

      private function canDiscussCliffDocket() : Boolean
      {
         return flags[FOLLOWER] > 0 && flags[TRIAL_WON] > 0 && this.isPerfected() && flags[BETRAYED] == 0;
      }

      private function currentCliffOpinion() : int
      {
         if(player.cor <= GOOD_OPINION_MAX_CORRUPTION) return 1;
         if(player.cor >= CORRUPT_OPINION_MIN_CORRUPTION) return 2;
         return 0;
      }

      private function askCliffOpinion() : void
      {
         outputText("Zenni lifts the latch on a travel case and turns the empty case toward you. \"Do you remember how the new grafts held after Integration? I've been working on a stabilizer that could do that for someone else. My trial notebook and the only working sample were in here this morning.\"\n\n");
         outputText("She sets a cart route beside the case. The last stop is a depot run by Factor Oren Vey, who used to provision the lower road. \"Someone there is expecting a delivery marked as mine. If I go in without a plan, they can move it before I reach the gate.\" She looks up at you. \"What do you think we should do?\"\n\n");
         menu();
         var opinion:int = this.currentCliffOpinion();
         if(opinion == 1)
         {
            addButton(0,"Go to the magistrate",this.answerCliffOpinion,opinion).hint("Tell Zenni to recover her work, get the witnesses out, and bring the evidence to the magistrate. This commits to your approach.");
         }
         else if(opinion == 2)
         {
            addButton(0,"Make Vey answer",this.answerCliffOpinion,opinion).hint("Tell Zenni to make an example of the people who tried to sell her research. This commits to your approach.");
         }
         else
         {
            addButton(0,"Hear her out",this.answerCliffOpinion,opinion).hint("You can discuss the theft. To commit, your corruption must be 20 or lower, or 80 or higher.");
         }
         addButton(14,"Back",this.returnToMain);
      }

      private function familyCampaignMenu(report:String = "") : void
      {
         clearOutput();
         if(!this.canDiscussCliffDocket())
         {
            this.returnToMain();
            return;
         }
         if(report.length > 0) outputText(report + "\n\n");
         if(flags[kFLAGS.ZENNI_FAMILY_CAMPAIGN_COMPLETE] > 0)
         {
            outputText(int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2 ? "Zenni has her work back. Vey has cancelled the sale and the buyers have signed their withdrawal. He and the thief remain in the lower laboratory for the continuing study.\n\n" : "Zenni has her work back. The thief is free under the magistrate's protection. Vey has lost his depot and must answer to the district for the sale.\n\n");
            menu();
            addButton(0,"Field roster",this.familyRoster);
            addButton(1,"After the sale",this.cliffDocketAftermath);
            addButton(14,"Back",this.returnToMain);
            return;
         }
         if(flags[kFLAGS.ZENNI_FAMILY_ROUTE] == 0)
         {
            this.askCliffOpinion();
            return;
         }
         var act:int = int(flags[kFLAGS.ZENNI_FAMILY_ACT]);
         if(act == 1)
         {
            outputText("Zenni spreads three leads across the table: the seal used to send the cart through the checkpoint, the route sheet, and the brass tube that carried the transfer papers.\n\n");
            outputText(int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2 ? "Zenni sets the route sheet on top of the depot map. \"If the cart draws a crowd, they can throw the only sample off the cliff and sell a copy of my notes somewhere else. We find the people they paid, learn when the watch changes, and reach the depot before anyone has a reason to move it.\"\n\n" : "\"We need to know who put the cart through, where it stopped, and who signed for it. Once we have that, we can bring the work home and give the magistrate something Vey can't explain away.\"\n\n");
            menu();
            if((int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) & 1) == 0) addButton(0,"Seal rubbing",this.familyClue,0);
            if((int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) & 2) == 0) addButton(1,"Road schedule",this.familyClue,1);
            if((int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) & 4) == 0) addButton(2,"Missing page",this.familyClue,2);
            if((int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) & 7) == 7) addButton(3,"Intercept the scout",this.startClaimantScout);
            addButton(14,"Back",this.returnToMain);
            return;
         }
         if(act == 2)
         {
            outputText("Vey's depot sits on a shelf above the tide line. The night clerk tells you that Vey locked the thief below after the sample went missing. The enforcer has the trial notebook. Getting down to the cells and back out through the yard will take all four sisters.\n\n");
            outputText("Seraphine heads for the ledger, Vespera ducks into the lock gallery, Cindra climbs to the winch, and Frostwhisper follows the pipes to the pressure door.\n\n");
            menu();
            var objectives:int = int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]);
            if((objectives & 1) == 0) addButton(0,"Witness ledger",this.familyObjective,0);
            if((objectives & 2) == 0) addButton(1,"Lock gallery",this.familyObjective,1);
            if((objectives & 4) == 0) addButton(2,"Chain winch",this.familyObjective,2);
            if((objectives & 8) == 0) addButton(3,"Pressure seal",this.familyObjective,3);
            if((objectives & 15) == 15) addButton(4,"Open the depot",this.openClaimantDepot);
            addButton(14,"Back",this.returnToMain);
            return;
         }
         if(act == 3)
         {
            if((int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) & 16) != 0)
            {
               outputText("Zenni has her notebook and sample. The thief has agreed to testify against Vey, and the witnesses are waiting in the yard. A guarded wagon, a safe room, and the trip to the magistrate cost 2,000 gems and a day.\n\n");
               menu();
               if(player.gems >= SAFE_TRANSFER_GEM_COST) addButton(0,"Arrange transfer",this.finishSafeTransfer);
               else addButtonDisabled(0,"Arrange transfer","You need 2,000 gems for protected transport.");
               addButton(14,"Back",this.returnToMain);
               return;
            }
            outputText("Below the pressure door, the thief points Frostwhisper toward a drain where they hid the sample. They'd seen the buyer's demand for a live demonstration and tried to trade the sample for safe passage. Vey locked them in instead. Frostwhisper brings the sample up from the holding room. Out in the yard, Vey's enforcer stands between you and the dispatch case with Zenni's notebook inside.\n\n");
            outputText((int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2 ? "Zenni checks the mark on the recovered case, then looks toward the western gate. \"Vey kept the notebook with his best guard and sent the thief below. He expected to sell half my work and then buy the other half back with a threat. We have the sample now. Take the case intact. I want Vey to see exactly how much of his bargain is left.\"" : "Zenni checks the case in Frostwhisper's hands. \"That's mine. Good work. Keep the exit clear. If we can get the notebook without hurting anyone else, I would like that very much.\"") + "\n\n");
            menu();
            if(int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 1) outputText("The magistrate can take the witnesses and records after the fight. Set aside 2,000 gems and a day for the transfer.\n\n");
            addButton(0,"Confront the enforcer",this.startClaimantFinal);
            addButton(14,"Back",this.returnToMain);
            return;
         }
         this.returnToMain();
      }

      private function answerCliffOpinion(opinion:int) : void
      {
         if(!this.canDiscussCliffDocket() || flags[kFLAGS.ZENNI_FAMILY_ROUTE] != 0 || flags[kFLAGS.ZENNI_FAMILY_CAMPAIGN_COMPLETE] > 0 || opinion != this.currentCliffOpinion())
         {
            this.familyCampaignMenu();
            return;
         }
         if(opinion == 0)
         {
            clearOutput();
            outputText("\"Get your work back first,\" you say. \"I haven't decided how far I'd go after the people who took it.\"\n\n");
            outputText("Zenni closes one latch on the empty case, then the other. \"Then I won't send anyone into the depot on half an agreement. I'll keep watch on the road. Tell me when you've made up your mind.\"\n\n");
            menu();
            addButton(0,"Leave it for now",this.returnToMain);
            return;
         }

         flags[kFLAGS.ZENNI_FAMILY_ROUTE] = opinion;
         flags[kFLAGS.ZENNI_FAMILY_ACT] = 1;
         flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES] = 0;
         this.familyCampaignMenu(opinion == 2 ?
            "\"Vey thought he could set a price on what you made. Take it back, and make him answer for putting it up for sale.\"\n\nZenni lays the cart route across the empty case and holds it flat with two claws. \"He chose my work, my door, and a courier he could afford to lose. That tells me who he thinks will pay for this. We will take apart his deal in front of his buyers. Then I will decide what Vey and the thief are worth to me.\"" :
            "\"Get the notebook and sample back. If anyone saw the theft, get them somewhere safe and bring the evidence to the magistrate.\"\n\nZenni takes a clean case off the shelf. \"Yes. I want the work back. I also want the person driving that cart to be able to tell us who sent it.\" She tests the new latch twice. \"There. One part of the day ought to go according to plan.\"");
      }

      private function cliffDocketAftermath() : void
      {
         clearOutput();
         if(int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2)
         {
            outputText("The buyers' withdrawals are folded beneath the ledger. Zenni sets a new page beside them, with a line for Vey and a line for the thief. Both are marked present. \"They have had ample opportunity to tell me what they are willing to give,\" she says, opening the lower door. \"We are past that part of the arrangement.\"\n\n");
            if(flags[kFLAGS.ZENNI_THIEF_HELD] > 0) {
               menu();
               if(this.atCamp) addButton(0,"Visit Lab",this.enterLab);
               else addButton(0,"Calibration",this.captiveStudyMenu);
               addButton(14,"Back",this.familyCampaignMenu);
               return;
            }
         }
         else
         {
            outputText("A letter from the magistrate lies beside Zenni's recovered notebook. The depot clerks have collected their pay out of the seized deposit. Vey has to appear again tomorrow to identify the buyer. The thief has left under escort, free to make a new start. Zenni wipes a spot of ink from the old notebook and turns back to her work.\n\n");
         }
         menu();
         addButton(0,"Back",this.familyCampaignMenu);
      }

      private function familyClue(param1:int) : void
      {
         var bit:int = 1 << param1;
         if(int(flags[kFLAGS.ZENNI_FAMILY_ACT]) != 1 || param1 < 0 || param1 > 2 || (int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) & bit) != 0)
         {
            this.familyCampaignMenu();
            return;
         }
         flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES] = int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) | bit;
         if(param1 == 0)
         {
            this.familyCampaignMenu("You take a rubbing of the seal and lay it beside the transfer slips on Zenni's bench. Seraphine catches a flaw on the edge. It matches the seal on a tariff notice signed by Factor Oren Vey. Someone used his private press to make the trip look official.");
         }
         else if(param1 == 1)
         {
            this.familyCampaignMenu("Vespera traces the cart's route to a switchback above Vey's depot. She shows you the wagon ruts where the driver left the marked road. The watch posted on the route sheet is a decoy. His scout changes posts at low tide.");
         }
         else
         {
            this.familyCampaignMenu("Cindra works a folded page loose from the lining of the brass tube. The signature is Vey's. He has already taken a 50,000-gem deposit from the buyer. A line in his own hand promises the thief 5,000 gems from his share when the sale closes.");
         }
      }

      private function startClaimantScout() : void
      {
         if(int(flags[kFLAGS.ZENNI_FAMILY_ACT]) != 1 || (int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) & 7) != 7)
         {
            this.familyCampaignMenu();
            return;
         }
         clearOutput();
         outputText("At the switchback above the depot, Vey's scout reaches for the alarm line. Frostwhisper pins its brass guide with a narrow ribbon of ice while Vespera takes the path behind them. The scout turns, sees you, and draws a blade.\n\n");
         startCombat(new ClaimantOpponent(false));
      }

      public function afterClaimantVictory(enforcer:Boolean) : void
      {
         var act:int = int(flags[kFLAGS.ZENNI_FAMILY_ACT]);
         var route:int = int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]);
         var objectives:int = int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]);
         if(!CoC.instance.inCombat || !(CoC.instance.monster is ClaimantOpponent) || flags[kFLAGS.ZENNI_FAMILY_CAMPAIGN_COMPLETE] > 0 || (route != 1 && route != 2))
         {
            return;
         }

         if(!enforcer && act == 1 && (objectives & 7) == 7)
         {
            flags[kFLAGS.ZENNI_FAMILY_ACT] = 2;
            flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES] = 0;
            clearOutput();
            outputText("The scout drops the alarm line and gives up the depot roster. Vespera secures the switchback while Frostwhisper seals the alarm casing. Vey is expecting word that the road is clear. The four daughters split up before anyone comes to see why the scout hasn't reported.\n\n");
         }
         else if(enforcer && act == 3 && (objectives & 31) == 15)
         {
            flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES] = objectives | 16;
            clearOutput();
            if(route == 1)
            {
               outputText("The enforcer drops his polearm. Zenni opens the case and checks the notebook against the mark on her sample. Vey comes out of the counting room and offers to reopen the road if you hand him the ledger. You keep the evidence. Seraphine brings the thief out through the yard. They agree to testify once the magistrate can guarantee their safety.\n\n");
            }
            else
            {
               flags[kFLAGS.ZENNI_THIEF_HELD] = 1;
               outputText("Vey comes out of the counting room when his enforcer falls. He offers his depot and the names of his buyers while Zenni checks the last page of her notebook. She leaves him standing until she's matched the notebook to the mark on her recovered sample.\n\n");
               outputText("\"You offered someone my work for a quarter of a million gems,\" she says. \"The buyer put fifty thousand in escrow while you looked for someone to demonstrate it on. I have the ledger that tells me who paid you. I have what you promised them. You will cancel the sale in front of them, and tell me every name you left off the page. I will hold the deposit while they sign their withdrawal. If they want to dispute it, they can explain what they were buying.\"\n\n");
               outputText("Vey does as she tells him. The buyers put their names on the withdrawal. When the last of them leaves, Vey reaches for his coat. Zenni sets one hand on it.\n\n");
               outputText("\"You have settled what you owe your buyers. I have work for you and the person you sent through my door.\" She turns the recovered notebook so the thief can see it. \"Neither of you will be leaving the lower lab. I am continuing my living genetic study. Both of you will be subjects.\"\n\n");
               outputText("Vey demands to be let go. The thief refuses outright. Zenni waits for both to finish, then asks her daughters who will take the first shift. Seraphine opens a new ledger. Vespera picks up both keys. Cindra takes the bench beside Zenni, and Frostwhisper asks where she wants the second subject brought. All four go downstairs with her.\n\n");
               this.finishFamilyCampaign();
            }
         }
         else
         {
            return;
         }
         // The next act or transfer state is recorded before awarding the fight.
         cleanupAfterCombat(this.familyCampaignMenu);
         statScreenRefresh();
      }

      private function finishSafeTransfer() : void
      {
         if(int(flags[kFLAGS.ZENNI_FAMILY_ACT]) != 3 || int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) != 1 || (int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) & 16) == 0 || player.gems < SAFE_TRANSFER_GEM_COST)
         {
            this.familyCampaignMenu();
            return;
         }
         player.gems -= SAFE_TRANSFER_GEM_COST;
         flags[kFLAGS.ZENNI_THIEF_HELD] = 0;
         clearOutput();
         outputText("You hand over 2,000 gems for the guarded wagon, ledger copies, and shelter. By the following day, the thief is free under the magistrate's protection. Vey loses the depot and is summoned to testify about the buyers. The magistrate seizes the 50,000-gem deposit for restitution. Zenni brings her sample and notebook home. The buyer never pays the remaining 200,000 gems.\n\n");
         this.finishFamilyCampaign();
         statScreenRefresh();
         doNext(this.returnFromSafeTransfer);
      }

      private function returnFromSafeTransfer() : void
      {
         explorer.stopExploring();
         camp.returnToCamp(24);
      }

      private function finishFamilyCampaign() : void
      {
         flags[kFLAGS.ZENNI_FAMILY_ACT] = 4;
         flags[kFLAGS.ZENNI_FAMILY_CAMPAIGN_COMPLETE] = 1;
         flags[kFLAGS.ZENNI_DAUGHTER_RECRUITED_MASK] = 15;
         this.initializeDaughterBodies();
         outputText("The four daughters decide to travel with you when asked. Their work at the depot has shown what each can do in the field. You can choose one of them or Zenni from the field roster.\n\n");
      }

      public function afterClaimantDefeat(enforcer:Boolean, hpLoss:Boolean) : void
      {
         CoC.instance.inCombat = false;
         player.clearStatuses(false);
         if(hpLoss) player.HP = Math.max(player.minHP() + 1,Math.round(player.maxHP() * 0.3));
         else player.lust = player.minLust();
         if(this.hasActiveFamilyCompanion() && !this.familyCompanionAlive())
         {
            this.setFamilyCompanionHP(Math.max(1,Math.round(this.familyCompanionMaxHP() * 0.5)));
         }
         statScreenRefresh();
         clearOutput();
         outputText(enforcer ? "Cindra engages the emergency winch and lifts you clear of the depot yard. The enforcer takes cover with the register. The four sisters regroup outside the gate. You can make another attempt when you're ready.\n\n" : "Frostwhisper blocks the scout's view with a sheet of ice. Vespera pulls you off the switchback and into cover. The scout returns to the alarm line, and your notes are still in your pack.\n\n");
         menu();
         addButton(0,"Regroup",this.familyCampaignMenu);
      }

      private function familyObjective(objective:int, setback:String = "") : void
      {
         if(int(flags[kFLAGS.ZENNI_FAMILY_ACT]) != 2 || objective < 0 || objective > 3 || (int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) & (1 << objective)) != 0)
         {
            this.familyCampaignMenu();
            return;
         }
         clearOutput();
         if(setback.length > 0) outputText(setback + "\n\n");
         var corrupt:Boolean = int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2;
         menu();
         switch(objective)
         {
            case 0:
               outputText(corrupt ? "Seraphine lifts a false leaf in the ledger and finds the buyer's payment alongside Vey's signature. The contract calls for 250,000 gems and exclusive access to the research, with 200,000 still due after a live demonstration. The names of the witnesses are on the facing page. She places a hand over them. The buyer's name is the one Zenni needs to force a withdrawal." : "Seraphine finds Vey's contract in the witness ledger. The buyer offered 250,000 gems for exclusive access to the research, with 200,000 still due after a live demonstration. The last page has been stripped of the names of the people who saw the deal. The counterfoils in the binding still record them. Seraphine holds the cracked spine open and passes you a sheet of impression paper.");
               addButton(0,corrupt ? "Copy the payments" : "Lift the counterfoils",this.resolveFamilyObjective,objective,true);
               addButton(1,corrupt ? "Copy both pages" : "Copy the last page",this.resolveFamilyObjective,objective,false);
               break;
            case 1:
               outputText(corrupt ? "Vespera points out two lines under the lock gallery. One runs to Vey's wagon gate, the other to the tunnel people are using to leave. She can jam one gate from here." : "Vespera points to the inside release and the pull chain beside it. The release opens the exit. The chain is newly oiled and runs back toward the guard post.");
               addButton(0,corrupt ? "Jam the foot tunnel" : "Pull the chain",this.resolveFamilyObjective,objective,false);
               addButton(1,corrupt ? "Jam the wagon gate" : "Hold the inside release",this.resolveFamilyObjective,objective,true);
               break;
            case 2:
               outputText("The chain carries the full weight of the captive lift. Cindra grips it from above and can heat one fitting at a time. The brass pin connects the remote brake. The iron pawl holds the lift in place.");
               addButton(0,"Heat the brake pin",this.resolveFamilyObjective,objective,true);
               addButton(1,"Heat the holding pawl",this.resolveFamilyObjective,objective,false);
               break;
            case 3:
               outputText("Frostwhisper listens to the pipes. A cracked seam is bleeding pressure faster than the pump can replace it. The relief valve is still working. She needs you to point her toward the part she should freeze.");
               addButton(0,"Freeze the relief valve",this.resolveFamilyObjective,objective,false);
               addButton(1,"Seal the cracked seam",this.resolveFamilyObjective,objective,true);
               break;
         }
         addButton(14,"Back",this.familyCampaignMenu);
      }

      private function resolveFamilyObjective(objective:int, correct:Boolean) : void
      {
         var bit:int = 1 << objective;
         if(int(flags[kFLAGS.ZENNI_FAMILY_ACT]) != 2 || objective < 0 || objective > 3 || (int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) & bit) != 0)
         {
            this.familyCampaignMenu();
            return;
         }
         var corrupt:Boolean = int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2;
         if(!correct)
         {
            var setbacks:Array = [corrupt ? "Seraphine stops your hand. \"The buyer paid Vey. That's the page we need. Leave the names of the witnesses off our copy so Vey can't tell which of them talked.\"" : "Seraphine checks your copy and shows you the gaps. The missing names are on the counterfoils.",
               corrupt ? "Vespera stops the lever halfway. There are people coming through the foot tunnel." : "Vespera catches your wrist. The chain runs to the alarm, where a guard is waiting for it to move.",
               "Cindra takes her hand off the pawl. It starts to give under the weight of the lift. She braces it and tells you to pick the other fitting.",
               "Frostwhisper thaws the valve before the pressure rises any further. \"Keep that one open. We need to close the leak.\""];
            this.familyObjective(objective,String(setbacks[objective]));
            return;
         }
         flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES] = int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) | bit;
         var reports:Array = [corrupt ? "Seraphine makes two copies of the payments and strikes out the witnesses' identities. The resulting list ties the buyer's payment to Vey, with no way for him to tell who led you to the book." : "You lift the missing names from the binding. Seraphine checks them with the people in the holding rooms and gives each witness their own copy.",
            corrupt ? "Vespera jams Vey's wagon gate. The foot tunnel stays clear. Vey will have to come past Zenni to leave the depot." : "Vespera slips the inside release, then wedges the door open while you take your hand off the catch. The captives have a way out that the guards cannot close.",
            "Cindra heats the brass pin and pulls it free while you hold the loose end of the chain. The guards can no longer slam the lift shut from the yard.",
            "You call out each reading as Frostwhisper freezes the cracked seam. The gauge settles. She holds the pressure door open so you can reach Vey's holding room, where the thief is waiting."];
         this.familyCampaignMenu(String(reports[objective]));
      }

      private function openClaimantDepot() : void
      {
         if(int(flags[kFLAGS.ZENNI_FAMILY_ACT]) == 2 && (int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) & 15) == 15)
         {
            flags[kFLAGS.ZENNI_FAMILY_ACT] = 3;
         }
         this.familyCampaignMenu();
      }

      private function startClaimantFinal() : void
      {
         if(int(flags[kFLAGS.ZENNI_FAMILY_ACT]) != 3 || (int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]) & 31) != 15)
         {
            this.familyCampaignMenu();
            return;
         }
         clearOutput();
         outputText("The last lock turns. Vey's enforcer lifts a hooked polearm and pushes the dispatch case containing Zenni's notebook behind his heel. Cindra holds the winch, Seraphine moves the witnesses behind cover, Vespera watches the side doors, and Frostwhisper carries the recovered sample clear of the yard. Zenni leaves you room to move.\n\n");
         startCombat(new ClaimantOpponent(true));
      }

      private function initializeDaughterBodies() : void
      {
         var index:int = 0;
         while(index < 4)
         {
            var profile:Object = this.familyCompanionProfile(index + 2);
            flags[this.daughterHPFlag(index)] = Number(profile.hp);
            flags[kFLAGS.ZENNI_DAUGHTER_HP_INIT_MASK] = int(flags[kFLAGS.ZENNI_DAUGHTER_HP_INIT_MASK]) | (1 << index);
            index++;
         }
      }

      public function familyRosterAtCamp() : void
      {
         this.atCamp = true;
         this.familyRoster();
      }

      private function backFromFamilyRoster() : void
      {
         if(this.atCamp)
         {
            camp.campFollowers();
            return;
         }
         this.familyCampaignMenu();
      }

      private function familyRoster() : void
      {
         if(flags[kFLAGS.ZENNI_FAMILY_CAMPAIGN_COMPLETE] == 0)
         {
            this.returnToMain();
            return;
         }
         clearOutput();
         outputText("Five field cards lie on the table. One family member can travel alongside your regular companions at a time. Zenni brings a broad combat suite and phoenix recovery, and her daughters each have a specialty.\n\n");
         var seraphine:Object = this.familyCompanionProfile(2);
         var vespera:Object = this.familyCompanionProfile(3);
         var cindra:Object = this.familyCompanionProfile(4);
         var frostwhisper:Object = this.familyCompanionProfile(5);
         outputText("Seraphine — STR " + seraphine.str + ", TOU " + seraphine.tou + ", SPE " + seraphine.spe + ", INT " + seraphine.inte + ", WIS " + seraphine.wis + ", HP " + seraphine.hp + ", weapon " + seraphine.weapon + ", armor " + seraphine.armor + ", MDef " + seraphine.mdef + ". Luminous Accord heals 10% of your maximum HP and clears one negative status every five rounds.\n");
         outputText("Vespera — STR " + vespera.str + ", TOU " + vespera.tou + ", SPE " + vespera.spe + ", INT " + vespera.inte + ", WIS " + vespera.wis + ", HP " + vespera.hp + ", weapon " + vespera.weapon + ", armor " + vespera.armor + ", MDef " + vespera.mdef + ". Nightglass Feint is a fast strike that lowers enemy speed every four rounds.\n");
         outputText("Cindra — STR " + cindra.str + ", TOU " + cindra.tou + ", SPE " + cindra.spe + ", INT " + cindra.inte + ", WIS " + cindra.wis + ", HP " + cindra.hp + ", weapon " + cindra.weapon + ", armor " + cindra.armor + ", MDef " + cindra.mdef + ". Cindermaw Rush adds a two-turn burn to her fire burst every four rounds.\n");
         outputText("Frostwhisper — STR " + frostwhisper.str + ", TOU " + frostwhisper.tou + ", SPE " + frostwhisper.spe + ", INT " + frostwhisper.inte + ", WIS " + frostwhisper.wis + ", HP " + frostwhisper.hp + ", weapon " + frostwhisper.weapon + ", armor " + frostwhisper.armor + ", MDef " + frostwhisper.mdef + ". Every five rounds, Stillwinter Seal slows the enemy and reduces the next two hits aimed at you.\n\n");
         menu();
         if(flags[FOLLOWER] == 0 || flags[BETRAYED] > 0)
         {
            addButtonDisabled(0,"Zenni","Zenni is unavailable.");
         }
         else if(this.partyHP() <= 0)
         {
            addButtonDisabled(0,"Zenni","Visit Zenni at camp so she can rejoin you after rebuilding her body.");
         }
         else
         {
            addButton(0,"Zenni",this.setActiveFamilyCompanion,1).hint("Balanced all-rounder with broad attacks, regeneration, and one Phoenix Rebirth per battle.");
         }
         this.addDaughterRosterButton(1,"Seraphine","Heals you and clears one negative status.");
         this.addDaughterRosterButton(2,"Vespera","Strikes quickly and disrupts enemy speed.");
         this.addDaughterRosterButton(3,"Cindra","Hits hard with fire and inflicts a lasting burn.");
         this.addDaughterRosterButton(4,"Frostwhisper","Slows enemies and guards against incoming hits.");
         addButton(5,"Stay at camp",this.setActiveFamilyCompanion,0);
         addButton(14,"Back",this.backFromFamilyRoster);
         var activeName:String = this.activeFamilyCompanionName();
         outputText(activeName == "" ? "No family member is traveling with you.\n\n" : activeName + " is traveling with you.\n\n");
      }

      private function addDaughterRosterButton(button:int, name:String, description:String) : void
      {
         if(!this.isDaughterRecruited(button - 1))
         {
            addButtonDisabled(button,name,"She has not joined your roster.");
         }
         else if(this.daughterCompanionHP(button - 1) <= 0)
         {
            addButtonDisabled(button,name,"She needs to recover at camp.");
         }
         else
         {
            addButton(button,name,this.setActiveFamilyCompanion,button + 1).hint(description);
         }
      }

      private function setActiveFamilyCompanion(member:int) : void
      {
         if(flags[kFLAGS.ZENNI_FAMILY_CAMPAIGN_COMPLETE] == 0 || CoC.instance.inCombat)
         {
            return;
         }
         clearOutput();
         if(member == 0)
         {
            this.clearLegacySlots();
            flags[kFLAGS.ZENNI_FAMILY_ACTIVE] = 0;
            flags[kFLAGS.ZENNI_TRAVELING] = 0;
            outputText("The family companion place is empty.\n\n");
         }
         else if(member == 1 && flags[FOLLOWER] > 0 && flags[BETRAYED] == 0 && this.partyHP() > 0)
         {
            this.clearLegacySlots();
            flags[kFLAGS.ZENNI_FAMILY_ACTIVE] = 1;
            flags[kFLAGS.ZENNI_TRAVELING] = 1;
            outputText("Zenni shoulders her field case and joins you.\n\n");
         }
         else if(this.isDaughterRecruited(member - 2) && this.daughterCompanionHP(member - 2) > 0)
         {
            this.clearLegacySlots();
            flags[kFLAGS.ZENNI_TRAVELING] = 0;
            flags[kFLAGS.ZENNI_FAMILY_ACTIVE] = member;
            outputText(this.activeFamilyCompanionName() + " takes the family companion place.\n\n");
         }
         else
         {
            outputText("That companion is unavailable.\n\n");
         }
         statScreenRefresh();
         menu();
         addButton(0,"Field roster",this.familyRoster);
         addButton(14,"Back",this.backFromFamilyRoster);
      }

      private function lookAtZenni() : void
      {
         spriteSelect(this.isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
         clearOutput();
         outputText("Zenni notices you looking and sets her tools aside. Two pairs of humanoid arms hang at her sides; each hand ends in five dark claws. Her bare feet have five clawed toes apiece. Beneath two backswept horns, six eyes of different colors watch you, blinking at their own pace. Short black hair, streaked teal and magenta, frames pointed ears and the small fangs visible when she smiles.\n\n");
         if(this.isPerfected())
         {
            outputText("Her white coat has been put away. Dark brown segmented plates now protect her torso, with green, blue, fuchsia, violet, and near-black scales covering her limbs in uneven patches. She turns one forearm toward the light, watching the different surfaces catch it, then flexes her fingers as if still getting used to their weight.\n\n");
            outputText("Her two great phoenix wings shift behind her, their crimson and gold feathers shedding warmth into the room. Ridges follow her back to a heavy, unevenly plated tail. The hooked stinger at its end rises when she turns; Zenni notices and promptly moves it away from the furniture.\n\n");
            outputText("You can see the results of the four completed lineages in the armored scales, sharpened perception, changed voice, and enormous stinger. Her six eyes, four arms, horns, fangs, and phoenix wings were already familiar. She follows your gaze and gives you a look that invites a question.\n\n");
         }
         else
         {
            outputText("Her deep brown skin bears small iridescent graft marks near her shoulders and limbs. A white laboratory coat, made with four sleeves and a split back for her wings, lies over a black underlayer. She smooths a recently repaired seam with one of her lower hands. Her bare fingers and toes have their usual humanoid shape, tipped in black-violet claws.\n\n");
            outputText("Two great phoenix wings unfold behind the laboratory coat, orange and crimson feathers shining gold near their edges. The nearest lamp flickers in the warm draft as she draws them close again.\n\n");
            outputText("She catches you comparing her to an old sketch. \"Yes, I know the coat is fighting a losing battle with the rest of me.\" Her lower hands straighten the sleeves. \"I am still keeping it. I have repaired it too many times to surrender now.\"\n\n");
         }
         menu();
         addButton(0,"Talk",this.talkMenu);
         addButton(1,"Back",this.atCamp ? this.campVisit : this.returnToMain);
      }
      
      private function starDebrief() : void
      {
         clearOutput();
         if(int(flags[kFLAGS.ZENNI_STAR_DEBRIEF]) == 0)
         {
            outputText("Zenni has sorted the Hollow Star records into neat piles. The largest is labeled THINGS I AM NOT REPEATING. She taps it when she notices you. \"You made it out. Good. The creatures followed their records exactly, which is precisely what bothers me. I can explain every reflex. That does not make the work right.\"\n\n");
            outputText("She turns the last page over. \"Knowing how to make something is not the same as having a reason to make it. I need to remember that.\" A hand reaches for her pen. \"I might put it over the door.\"\n\n");
            flags[kFLAGS.ZENNI_STAR_DEBRIEF] = 1;
         }
         else
         {
            outputText("Zenni shows you a fresh page titled BETTER QUESTIONS. \"The Warden and the others were never thinking people. But living tissue can still suffer. The old containment records tell us what happens when someone forgets that.\" She closes the folder. \"Next time I finish a project, I would rather not need that many locks.\"\n\n");
         }
         outputText("She catches herself smiling. \"You did rather well in there, by the way. I wrote it down.\" She turns the notebook. Under the last entry is an untidy line: remarkably effective, difficult to repeat.\n\n");
         menu();
         addButton(0,"Continue",this.returnToMain);
      }
      
      private function returnToMain() : void
      {
         if(this.atCamp)
         {
            this.campVisit();
            return;
         }
         clearOutput();
         outputText("Zenni closes her notebook. \"Anything else? I have cleared the sharp things off the table.\" She glances behind her. \"Most of them.\"\n\n");
         this.mainMenu();
      }
      
      private function talkMenu() : void
      {
         clearOutput();
         outputText("Zenni pushes a stool toward you and puts her pen down before you have to ask. \"All right. What did you want to talk about?\"\n\n");
         this.talkOptions();
      }
      
      private function talkOptions() : void
      {
         menu();
         addButton(0,"Family",this.talkFamily);
         addButton(1,"Her principles",this.talkEthics);
         addButton(2,"Her ambitions",this.talkPurpose);
         addButton(3,"Her work",this.talkExperiments);
         addButton(4,"Six eyes",this.talkSixEyes);
         addButton(5,"Her survival",this.talkSurvival);
         addButton(6,"Rare lineages",this.talkLineages);
         addButton(7,"The laboratory",this.talkLaboratory);
         addButton(8,"Your biology",this.talkPlayerBiology);
         addButton(9,"Trust",this.talkTrust);
         addButton(10,"A small story",this.talkAnecdote);
         addButton(11,"Field observations",this.talkFieldObservations);
         addButton(12,"Her appearance",this.lookAtZenni);
         addButton(13,"About Zenni",this.talkAboutHerself);
         addButton(14,"Back",this.returnToMain);
      }
      
      private function nextTalkPage(param1:int) : int
      {
         var _loc2_:int = int(flags[param1]) % 4;
         flags[param1] = (_loc2_ + 1) % 4;
         return _loc2_;
      }
      
      private function talkFollowup(param1:int, param2:Array) : Boolean
      {
         var _loc3_:int = this.nextTalkPage(param1);
         if(_loc3_ == 0)
         {
            return false;
         }
         clearOutput();
         outputText(String(param2[_loc3_ - 1]));
         this.talkOptions();
         return true;
      }
      
      private function showLineagePage() : void
      {
         var _loc1_:int = this.nextTalkPage(kFLAGS.ZENNI_TALK_LINEAGES);
         clearOutput();
         var _loc2_:Array = ["Zenni slides a sketch of a True Dragon across the table. \"People use that name for all sorts of creatures. I need the actual lineage, not an impressive set of wings and a merchant\'s promise.\" She looks up. \"If you find someone who might help, ask them what they want before mentioning me.\"\n\n","The next sketch shows a sphinx resting with its forelegs tucked under it. \"They ask such good questions,\" Zenni says, tracing a line beside its eyes. \"Not just clever. Patient. They wait until the answer stops hiding.\" She tilts the picture toward you. \"What would you ask one?\"\n\n","Zenni lifts a page covered with curves like the shape of a song. \"A siren can change a whole room with one breath.\" She hums a short note and stops. \"I am not testing that on you without asking. I have already given myself enough headaches.\" She studies your expression. \"Beautiful and frightening can be the same sound, can\'t they?\"\n\n","On the last sheet a manticore raises its heavy tail. \"I have found tracks and bottles of ordinary venom,\" Zenni says. \"Neither proves a thing about the lineage.\" Her fingertip follows the stinger in the drawing. \"The toxin is remarkable. So is the body that survives carrying it. What do you notice first?\"\n\n"];
         outputText(String(_loc2_[_loc1_]));
         if(flags[DRAGON] > 0 && _loc1_ == 0)
         {
            outputText("Zenni taps the verified True Dragon entry. \"You helped me answer that one. I remember.\"\n\n");
         }
         if(flags[SPHINX] > 0 && _loc1_ == 1)
         {
            outputText("One lower hand settles near the sealed sphinx sample. \"I used to think I would never even see a genuine one.\"\n\n");
         }
         if(flags[SIREN] > 0 && _loc1_ == 2)
         {
            outputText("She smiles at a sample safely labeled with your name. \"No more guessing. This one is real.\"\n\n");
         }
         if(flags[MANTICORE] > 0 && _loc1_ == 3)
         {
            outputText("She checks the manticore specimen\'s seal. \"I waited years for this, you know. I am glad you were here.\"\n\n");
         }
         this.talkOptions();
      }
      
      private function talkFamily() : void
      {
         var _loc1_:int = this.nextTalkPage(kFLAGS.ZENNI_TALK_FAMILY);
         clearOutput();
         switch(_loc1_)
         {
            case 0:
               outputText("Zenni stops writing. \"Before you ask about the Harpy Queen: she was my mother. She kept me locked away. Said my wings belonged at her court, and that I ought to be grateful for the honor.\" She sets down the pen. \"Fly when ordered. Fight when ordered. Smile afterward. I refused, and she called me ungrateful.\" Zenni meets your eyes. \"I call it being a person.\"\n\n");
               break;
            case 1:
               outputText("The name Phoenix Tower makes Zenni go still. \"They said they could help me understand my blood. Then came the restraints. Damage, recovery, another test. They were fascinated each time I survived.\" Her lower hands grip the desk. \"They counted the results. Nobody thought to ask me how it felt.\"\n\n");
               break;
            case 2:
               if(flags[kFLAGS.ZENNI_THIEF_HELD] > 0)
               {
                  outputText("Zenni lays out a map and points first to the Harpy Queen's court, then to the tower. \"My mother thought being family made me hers to command. The Tower thought being curious made me theirs to use. Vey thought a deposit made him the owner of my work.\" She folds the map. \"I know what it is to hear a lock turn behind you. When I turned it on those two, I understood exactly what I was doing. So did my daughters when they came downstairs.\"\n\n");
               }
               else
               {
                  outputText("Zenni lays out a map and points to two marks. \"The Queen wanted obedience. The Tower wanted answers, whether I could bear the experiments or not.\" She folds the map before you can speak. \"Different reasons. Same decision: that I did not get a say. This is why I ask first, and why I stop when someone says no.\"\n\n");
               }
               break;
            default:
               outputText("You ask who she would call family now. Zenni takes a moment. \"Someone who comes back without needing a reward. Someone who listens when I say no.\" Her wings settle. \"That sounds simple, doesn\'t it?\" She gives you a small, uncertain smile. \"I would like it to be.\"\n\n");
         }
         menu();
         addButton(0,"Reflect further",this.familyReflection);
         addButton(1,"More topics",this.talkOptions);
      }
      
      private function familyReflection() : void
      {
         var _loc1_:int = Math.min(3,int(flags[kFLAGS.ZENNI_FAMILY_REFLECTION]));
         clearOutput();
         if(_loc1_ == 0)
         {
            outputText("You ask if respect leaves any room for anger. \"Of course it does!\" Zenni almost drops her pencil. \"A chemical can be useful and still eat straight through the bench. I respect what she was capable of. I am angry about what she chose to do with it.\"\n\n");
         }
         else if(_loc1_ == 1)
         {
            outputText("When you ask about Hakon, Kiri, and Helia, Zenni puts aside her notes. \"Hakon is my father. Kiri and Helia are my sisters. I know those things. I do not know my sisters the way I wish I did.\" She looks away. \"I left too young. Maybe we will have a chance to change that, if they want one. I am not going to invent a childhood we never had.\"\n\n");
         }
         else
         {
            outputText("Zenni runs a finger down an old page. \"I thought getting stronger would settle everything. Apparently it does not make a person right.\" She huffs. \"So I suppose I had better keep learning the other part.\"\n\n");
         }
         if(_loc1_ < 3)
         {
            flags[kFLAGS.ZENNI_FAMILY_REFLECTION] = _loc1_ + 1;
         }
         menu();
         addButton(0,"Another thought",this.familyReflection);
         addButton(14,"Talk",this.talkMenu);
      }

      /** The four creations are people, not equipment or combat trophies. */
      private function daughtersMenu() : void
      {
         spriteSelect(this.isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
         clearOutput();
         outputText("Beyond the growth ward four chairs have been pulled into an untidy ring around a kettle. Someone has scrawled four names on a slate: Seraphine, Vespera, Cindra, and Frostwhisper. Zenni pauses in the doorway.\n\n");
         outputText("\"I meant to grow stable tissue, not daughters. I kept making the neural structures more complex so they could adapt. Then came independent thought. Thought became awareness. Once I knew they were conscious, I understood there was a soul there too.\" Zenni rubs a thumb over the edge of her notebook. \"I didn't plan it. I could not pretend it wasn't happening.\"\n\n");
         outputText("\"The experiment was an accident. They are not mistakes. They are people, and I am responsible for their care. They get to decide who they become.\" She glances toward the chairs. \"I am their mother. I am still learning how to do that properly.\"\n\n");
         if(int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2 && flags[kFLAGS.ZENNI_FAMILY_CAMPAIGN_COMPLETE] > 0)
         {
            outputText("There are five places marked on the study roster beside the kettle. Seraphine has written the questions she will ask Vey and the thief. Vespera keeps the two room keys on her own ring. Cindra has put her name down for the next trial, and Frostwhisper has already booked tomorrow's session. Each daughter signed for herself.\n\n");
         }
         if(this.isPerfected())
         {
            outputText("Her heavy manticore tail curls carefully around the chair legs. \"And yes, they have all made fun of the new tail. Fairly.\"\n\n");
         }
         menu();
         addButton(0,"Seraphine",this.talkDaughter,0);
         addButton(1,"Vespera",this.talkDaughter,1);
         addButton(2,"Cindra",this.talkDaughter,2);
         addButton(3,"Frostwhisper",this.talkDaughter,3);
         addButton(4,"Back",this.returnToMain);
      }

      private function talkDaughter(which:int) : void
      {
         var pages:Array = [
            [
               "Seraphine sorts a heap of loose notes into meticulous stacks. Her pale wings shift without disturbing a single sheet. The succubus, cherub, and fae traits in her lineage seem to have made her especially sensitive to other people's moods; she prefers books to demonstrations. \"Zenni says the experiment was supposed to grow a living filter. She never expected it to ask for books,\" she says. \"I like the books. I like the quiet more.\"",
               "She shows you a diagram with a dozen careful corrections. \"I was afraid that disagreeing with her meant I was ungrateful. She listened, though. Then she changed the plan.\" Seraphine squeezes Zenni's hand and grins. \"I still rearrange her labels when she gets too serious. That made the lab feel like a home.\"",
               "Seraphine places a hand over the tiny pulse of light beneath her collar. \"I am made, not born. It does not make my choices smaller. Zenni never asks me to copy her mistakes. She asks me to notice them.\""
            ],
            [
               "Vespera, a goblin, vampire, and lizan blend, is sitting sideways in a chair, studying a star map by lamplight. She folds it before you can read the notes in the margin. \"I keep to the hours when the workrooms are empty. No one tells me what to be in the dark.\"",
               "\"I used to test the locks,\" Vespera admits. \"Not because I wanted out. I wanted to know I could leave. I built one that opens from either side, with a release hidden in the frame. Zenni said I overbuilt it. I told her she was wrong. She gave me my own keys.\" Vespera turns them once around a finger.",
               "Vespera looks toward the cliff door. \"If you find the old containment halls, don't trust a wall simply because it is standing. Those stones were built to keep something in, and they don't care who gets caught outside.\""
            ],
            [
               "Cindra, a phoenix and hellhound blend, warms the kettle with one hand and watches you from behind a curtain of flame-colored hair. She has enough energy for three people and keeps close whenever Zenni looks tired. \"Before you ask, I didn't burn the workbench. That time.\" A grin pulls at her mouth. \"The trick is knowing when to stop.\"",
               "\"Mother wanted to teach me to control the heat,\" Cindra says. \"I wanted her to teach me why it matters. Turns out she has been burned by enough people that she takes promises seriously.\" The fire in her palm dims to a spark.",
               "Cindra catches a floating coal and closes her fist around it. \"If you help her finish the integration, remember she is still Zenni afterward. All the power in the world won't make her stop worrying about the people at this table.\""
            ],
            [
               "Frostwhisper, shaped by bat, nekomata, and ice-spirit lineages, is repairing a cracked cup with a seam of glittering ice. Quietly observant, she notices where the join is weakest before the cup slips. Her voice is low and measured. \"Careful. It is stronger than the ceramic now, but sudden heat will undo the join.\" She sets the cup down between you.",
               "\"Everyone thinks I am calm because I work in the cold,\" Frostwhisper says. \"It is the other way around. I learned patience so the cold would not hurt anyone. Zenni never made me ashamed of needing practice.\"",
               "Frostwhisper studies the condensation on the glass. \"An unstable lock will always insist that it is holding, right up to the moment it breaks. I felt your anchor hold the same soul while your new body grew. It was quiet, but it was not empty.\" Zenni goes still, then nods. \"I know. It was still me.\""
            ]
         ];
         var names:Array = ["Seraphine","Vespera","Cindra","Frostwhisper"];
         var keys:Array = [kFLAGS.ZENNI_DAUGHTER_SERAPHINE,kFLAGS.ZENNI_DAUGHTER_VESPERA,kFLAGS.ZENNI_DAUGHTER_CINDRA,kFLAGS.ZENNI_DAUGHTER_FROSTWHISPER];
         var page:int = int(flags[int(keys[which])]) % 3;
         flags[int(keys[which])] = (page + 1) % 3;
         var portraits:Array = [SpriteDb.s_zenniSeraphine,SpriteDb.s_zenniVespera,SpriteDb.s_zenniEmber,SpriteDb.s_zenniFrostwhisper];
         spriteSelect(Class(portraits[which]));
         clearOutput();
         if(flags[kFLAGS.ZENNI_FAMILY_ROUTE] == 2 && flags[kFLAGS.ZENNI_THIEF_HELD] > 0)
         {
            var studyReplies:Array = [
               "Seraphine puts a bookmark into Vey's interview. \"He thinks an answer is something he can trade. I let him finish because I wanted to know what he thought he still owned.\" She takes the next blank sheet. \"I will ask the thief that tomorrow.\"",
               "Vespera separates the keys on her ring by touch. \"Vey keeps telling me what he paid the thief. The thief keeps telling me what Vey promised.\" She closes her fist around both keys. \"Neither has anything I need to buy.\"",
               "Cindra warms the kettle and reads tomorrow's roster without looking away from the steam. \"Vey asked me to stop once. I asked Mother if she'd seen what she needed. She hadn't. So I kept going.\"",
               "Frostwhisper sets two thin notebooks beside each other. \"Their changes are diverging. If we sent either one away, the comparison would end there.\" She writes both names on tomorrow's page."
            ];
            outputText(String(studyReplies[which]) + "\n\n");
         }
         else
         {
            outputText(String(pages[which][page]) + "\n\n");
         }
         if(flags[BETRAYED] > 0)
         {
            outputText("The room is quiet; the argument with Zenni has changed things for everyone.\n\n");
         }
         else if(this.isPerfected())
         {
            outputText(String(names[which]) + " glances toward the corridor as a pair of phoenix wings brush the doorframe. \"She's still getting used to that tail,\" comes a fond observation.\n\n");
         }
         menu();
         addButton(0,"Talk again",this.talkDaughter,which);
         addButton(1,"The others",this.daughtersMenu);
         addButton(14,"Back",this.returnToMain);
      }
      
      private function talkAboutHerself() : void
      {
         if(this.talkFollowup(kFLAGS.ZENNI_TALK_SELF,["You ask what Zenni did before she came to the cliffs. \"Fixed surveying instruments for a caravan, for a while.\" She puts down her pen. \"They liked the extra hands. They liked them rather less after I took a clock apart while it was still running.\" She waits for your reaction. \"I did fix it. Eventually.\"\n\n","You ask what happens when she actually stops working. Zenni looks out of the window. \"I read. Cook, badly. Sometimes I watch the sunset and try very hard not to measure the light.\" She smiles. \"And occasionally someone reminds me to eat. I am grateful for that.\"\n\n","You ask whether she has ever regretted changing herself. Zenni looks at all four hands. \"I regretted ruining three perfectly good coats before learning to sew properly.\" Then she turns her palms upward. \"Some choices were mistakes. I remember why I made them, though.\" She studies your face. \"Have you ever looked back and barely recognized the person who began?\"\n\n"]))
         {
            return;
         }
         clearOutput();
         outputText("\"Me? That covers a lot.\" Zenni rubs the back of her neck. \"I used to take everything apart. Clocks, locks, the kettle. I was very good at opening things. Putting them back together took practice.\"\n\n");
         outputText("She glances toward the jars. \"Living things made me careful. You cannot just reassemble the pieces and assume the person will be fine.\" She closes the notebook. \"I still make mistakes. I try to make new ones.\"\n\n");
         outputText("\"Also, I talk too much when I am nervous.\" She catches your expression and smiles. \"Perhaps you noticed. Did you want to know something particular?\"\n\n");
         this.talkOptions();
      }
      
      private function talkEthics() : void
      {
         if(int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2 && flags[kFLAGS.ZENNI_THIEF_HELD] == 0)
         {
            clearOutput();
            outputText("Zenni lays the forged seal beside a copy of the contract. \"Vey wagered that his signature could sell work he had never touched. I intend to make that wager expensive.\" She closes the studies ledger before you can see whether there is a name on the next page.\n\n");
            this.talkOptions();
            return;
         }
         if(int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2)
         {
            clearOutput();
            outputText("Zenni puts two refusal forms beside the sale agreement. Vey signed the agreement himself. The refusals are in two different hands. \"He told his buyers he had secured a living demonstration. He thought there would always be somebody else in the room when it happened.\" She files all three sheets in the same ledger.\n\n");
            outputText("\"They both said no. I understood them the first time.\" Zenni rests a lower hand on the cover. \"I have four daughters who came downstairs of their own accord. They brought me questions that cannot be answered after we let the subjects walk out. So they will stay.\"\n\n");
            this.talkOptions();
            return;
         }
         if(this.talkFollowup(kFLAGS.ZENNI_TALK_ETHICS,["You ask about the sealed doors. Zenni pulls down a diagram. \"Containment means my mistakes stay mine.\" She points to a shutoff. \"If something can spread, I assume it will. That way nobody else has to pay for my optimism.\"\n\n","Zenni catches you looking at the glass vessels. \"Those are tissue cultures. No thoughts, no awareness. No little people in jars.\" She exhales. \"I know why you would ask. That is why I keep records you can actually read.\"\n\n","You ask whether she would cross her own rules to save lives. Zenni takes time with the answer. \"I can choose risks for myself. I can ask someone else after explaining what might happen. I will not make a stranger into material without their agreement.\" Her eyes settle on yours. \"Not even for a brilliant result.\"\n\n"]))
         {
            return;
         }
         clearOutput();
         outputText("\"People hear the word experiments and think of locked rooms.\" Zenni\'s smile fades. \"I know why. Some people made certain that would be the first thing we imagined.\"\n\n");
         outputText("Zenni opens a ledger of signed permissions and observations. \"Anyone who understands what I am asking gets to refuse. A useful discovery does not change the answer.\" She turns the page. \"Animals suitable for the work, cultures grown without consciousness, and myself. Those are my limits.\"\n\n");
         outputText("She shuts the ledger. \"I am not claiming to be perfect at everything. This is one rule I intend to keep.\"\n\n");
         if(flags[APPROACH] == 1)
         {
            outputText("Zenni glances at the checklist you helped write. \"I kept your notes. Most people tell me to slow down and then leave. You stayed to help.\"\n\n");
         }
         else if(flags[APPROACH] == 2)
         {
            outputText("Zenni lifts a finger. \"I appreciate that you trust me to go further. That does not mean anyone else loses the right to refuse. That part stays the same.\"\n\n");
         }
         this.talkOptions();
      }
      
      private function talkPurpose() : void
      {
         if(this.talkFollowup(kFLAGS.ZENNI_TALK_PURPOSE,["\"A body where all the parts work together,\" Zenni says. Then she shakes her head. \"That sounds colder than I meant it. I want it to survive a storm, recover from injury, breathe where it needs to, and still have a reason to laugh.\" She shifts her wings. \"A life, not a display.\"\n\n","You ask what she would do if there were no discoveries left. \"Oh, that would be awful.\" Zenni thinks for a moment. \"Maybe I would make a place for people who do not fit anywhere else. Maybe take a holiday.\" One hand reaches for a notebook. She catches herself. \"I would definitely bring that.\"\n\n","Zenni sketches the path of a wing through a turn. \"I used to think perfection meant finally being done. But even now I wake up and find something I have to learn again.\" She tests a wing. \"I think what matters is getting to choose the next change.\"\n\n"]))
         {
            return;
         }
         clearOutput();
         outputText("\"Have you ever watched an animal do something you were certain it could not?\" Zenni leans across the table. \"A bird recovering in a storm, a wound sealing before your eyes. I want to know how it happens. Then I want to know which answers can work together without hurting the creature that carries them.\"\n\n");
         outputText("Her gaze drops to her hands. \"And yes, some of this is for me. I have changed myself so many times that sometimes I wonder if I know how to stop.\"\n\n");
         outputText("She catches herself sounding solemn and gives a short laugh. \"Sorry. You asked what I wanted. That was probably more of an answer than you expected.\"\n\n");
         this.talkOptions();
      }
      
      private function talkExperiments() : void
      {
         if(this.talkFollowup(kFLAGS.ZENNI_TALK_EXPERIMENTS,["A valve whistles in the next room. Zenni holds up one finger, fixes it with a lower hand, and returns. \"That is six sensory systems for you. They do not always agree.\" She shows you a nerve diagram. \"I had to teach the eyes to take turns. Mostly.\"\n\n","You ask about the strangest device she has made. Zenni produces a small copper bell. \"This was supposed to warn me before a fire.\" She shakes it. Nothing. \"It went off the first time because the bell had caught fire. I use thermometers now.\"\n\n","Zenni puts a layered scale on the table. \"A plate needs to be hard. It also needs to move when you breathe.\" She bends a thinner section to show you the join. \"I found the answer by looking at creatures most people walk past. Have you ever watched an insect open its wings?\"\n\n"]))
         {
            return;
         }
         clearOutput();
         outputText("\"Here. This diagram. No, the one underneath.\" Zenni spreads a drawing between you. \"Two organs can work perfectly on their own and fight each other the moment you connect them. Different signals, different pressure. You have to persuade the whole body to cooperate.\"\n\n");
         outputText("She points to a margin full of corrections. \"Last week I solved the pressure problem. Now the gland interrupts my breathing when I sleep. Three new questions from one answer.\"\n\n");
         outputText("She notices your face and raises a hand. \"I am fine. I have a plan, a backup, and a separate backup for when the first two disagree.\"\n\n");
         this.talkOptions();
      }
      
      private function talkSixEyes() : void
      {
         if(this.talkFollowup(kFLAGS.ZENNI_TALK_EYES,["Zenni lines up six lenses. \"Gold is good at distance. Red sees warmth. Blue notices tiny movements. Green catches details other people miss.\" She stops at the final two. \"The others are harder to explain without showing you. Would you like a demonstration?\"\n\n","You ask which eye she trusts. Zenni laughs. \"None by itself. Each one misses things the others catch.\" Her upper eyes follow a moth while the others stay with you. \"Trust only one and I will walk into the furniture.\" She steps around a chair. \"Not that one.\"\n\n","Zenni notices you counting. \"Six. Still six.\" She grins. \"The difficult part is making an expression. Imagine trying to look annoyed when three pairs of eyes cannot agree on it.\" Gold narrows while pink widens. \"See?\"\n\n"]))
         {
            return;
         }
         clearOutput();
         outputText("You ask about her eyes. Red and gold narrow toward you while blue and green remain fixed on your hands; the violet and pink ones follow a spark drifting from the lamp. Each pair blinks at a different moment. \"Oh. I forget how strange that looks from your side.\"\n\n");
         outputText("She draws six circles on scrap paper. \"They do different jobs. Movement, details, things the ordinary eye misses. Growing them was the easy part.\" A tiny bell rings behind her; every eye turns toward it. \"And that is the hard part. Sorry. You were saying?\"\n\n");
         this.talkOptions();
      }
      
      private function talkSurvival() : void
      {
         if(this.talkFollowup(kFLAGS.ZENNI_TALK_SURVIVAL,["You ask whether rebuilding feels like healing. Zenni stops turning her cup. \"Not really. Healing happens while you are still there. Rebuilding is waking after a silence you cannot remember ending.\" She sets down the cup. \"I prepare for it because I want to stay alive. Not because I enjoy the dying.\"\n\n","Zenni points to the reinforced door. \"People think I take risks without planning. See that handle? Opens from both sides. So does every other door down there.\" She looks back at you. \"I learned that by making mistakes. I would rather you learn it by looking.\"\n\n","You ask whether she is ever afraid. \"Of course.\" Zenni does not hesitate. \"I worry I will lose something important. A memory. A friend who thinks I chose to leave.\" Her fingers find a folded ribbon. \"That is why I keep letters. They are there when remembering becomes difficult.\"\n\n"]))
         {
            return;
         }
         clearOutput();
         if(flags[REVEAL] == 0)
         {
            outputText("You notice the marks on the inside of Zenni\'s wrists. She folds her hands and waits for your question.\n\n");
            outputText("\"I have had some terrible accidents. A few were entirely my own doing.\" She glances at a reinforced ceiling beam. \"I learned something each time, although sometimes the lesson was that I needed another beam. There are safeguards I would rather keep private for now, if that is all right.\"\n\n");
         }
         else
         {
            outputText("Zenni traces a circle on the bench. \"This is a living body. It eats and sleeps and heals. If it dies, the death is real.\" She checks that you are following before she continues.\n\n");
            outputText("\"The anchor holds my original soul while another living body grows. It does not copy my memories and build a second person from them. The same soul returns to the new body. I know it is still me.\" Zenni rolls the cup between two hands. \"Not a corpse walking around. A body with a pulse. Dying still hurts, and I would much rather you did not ask for a demonstration.\"\n\n");
            outputText("Zenni rolls the cup between two hands. \"The burst of fire in a fight is another system. Before I met you, I used Angeloid Soul Residue to teach my phoenix recovery to answer one more time when it really matters.\" She looks up. \"Only once before it needs to settle. I have tested that limit enough, thank you.\"\n\n");
         }
         this.talkOptions();
      }
      
      private function talkLineages() : void
      {
         this.showLineagePage();
      }
      
      private function talkLaboratory() : void
      {
         if(this.talkFollowup(kFLAGS.ZENNI_TALK_LAB,["Zenni leads you to a window above the lower chamber. \"Those round tables used to be upstairs. An experiment sent one through a wall.\" She catches your look. \"An empty wall. I checked.\" She points out the new braces. \"Much better now.\"\n\n","You ask why she chose the cliffs. \"Cool stone. Plenty of wind for ventilation. Few people to trouble if something smells awful.\" Zenni taps a grille. \"And someone left strong foundations here. I cannot take credit for those.\"\n\n","You ask about the locked cabinets. Zenni starts counting. \"Glassware. Unstable compounds. More glassware. And my earliest notebooks.\" She grimaces. \"Those are the embarrassing ones. I do not want anyone mistaking a bad idea for a finished plan.\"\n\n"]))
         {
            return;
         }
         clearOutput();
         outputText("You ask how long she has lived here. Zenni starts counting on her fingers and stops. \"Long enough to rebuild the ventilation twice. I routed the first system past my bed.\" She points at a copper pipe. \"Very effective alarm clock. Terrible smell.\"\n\n");
         outputText("\"Longer than the ventilation has worked properly, apparently.\" Zenni points out a pipe. \"The first version blew disinfectant straight into my bedroom. Woke me up every morning. I fixed that.\" She hesitates. \"Mostly.\"\n\n");
         outputText("She pulls a record book toward you. \"Everything dangerous downstairs has a cutoff. Every door opens from within. The records are there if you want them.\" She nudges the book closer. \"Some are terribly dull. I consider that a success.\"\n\n");
         this.talkOptions();
      }
      
      private function talkPlayerBiology() : void
      {
         if(this.talkFollowup(kFLAGS.ZENNI_TALK_PLAYER,["Zenni notices she has been watching your hands. \"Sorry. I was looking at how you move when you are not thinking about it.\" She puts a pencil between you. \"Try picking that up with your eyes closed.\" She smiles when you manage it. \"Bodies are rather clever.\"\n\n","You ask what she would learn if you volunteered. \"How it feels first,\" Zenni says. \"Then what the change lets you do. I do not want a list of abilities with the person missing from it.\" She realizes she is leaning over the table and sits back.\n\n","Zenni opens her notebook, then shuts it. \"I want to ask too many things. Did it hurt? What took practice? Is there something you miss?\" She looks at you. \"You can pick one, or none. I can live with not knowing.\"\n\n"]))
         {
            return;
         }
         clearOutput();
         outputText("Zenni studies you, then catches herself staring and puts the notebook aside.\n\n");
         outputText("\"May I ask about some of the changes your body has been through?\" Zenni holds up both lower hands, empty. \"No needles. And you can say no. I was just wondering whether the changes felt the way you expected.\" She makes a face. \"I know, unusual conversation for tea.\"\n\n");
         if(flags[EMBER_INGESTED] > 0)
         {
            outputText("\"And Ember\'s trace in your blood... I would not confuse that with an ordinary dragon.\" She catches herself leaning forward. \"If you wanted to share a little, it could tell me a great deal. Only if you want to.\"\n\n");
         }
         else if(player.isRace(Races.SPHINX) || player.isRace(Races.SIREN) || player.isRace(Races.MANTICORE))
         {
            outputText("Zenni notes your present form, then closes the book. \"Right. Conversation first. If we both want to study it later, we can.\"\n\n");
         }
         this.talkOptions();
      }
      
      private function talkTrust() : void
      {
         if(int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2 && flags[kFLAGS.ZENNI_THIEF_HELD] == 0)
         {
            clearOutput();
            outputText("Zenni draws four lines on the depot map. Each leads to a different exit. \"My daughters each know how to leave on their own. I trust them enough to give them that choice. Vey has built a different sort of loyalty. Let us see what theirs costs when the gates open.\"\n\n");
            this.talkOptions();
            return;
         }
         if(int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2)
         {
            clearOutput();
            outputText("You ask how she knows her daughters will stand by her. Zenni turns the duty sheet so you can see the names. \"I asked for no promises. I set the first session, left four empty spaces, and watched them fill those spaces themselves.\"\n\n");
            outputText("She gives the sheet back to Vespera as she passes. \"They know what they chose. I trust them to keep the door closed, and they trust me to open it for them. Vey is welcome to consider that distinction from his side of it.\"\n\n");
            this.talkOptions();
            return;
         }
         if(this.talkFollowup(kFLAGS.ZENNI_TALK_TRUST,["You ask what trust means. Zenni folds her upper arms. \"Not having to watch the door when someone stands behind me.\" Her lower hands go still. \"And believing that if I say something is dangerous, there is a reason. Ask me what it is. I would rather explain than have you agree blindly.\"\n\n","Zenni recalls your argument over the pressure valve. \"You were right. Terribly irritating.\" She gives you a look. \"You enjoyed saying it, too.\" Then her smile softens. \"But you stayed and helped fix it. That mattered more.\"\n\n","Zenni watches you for a moment. \"I know you have other places to go. I do not want to hold you here.\" She taps her journal. \"But if you come back, there will be tea. And perhaps one or two discoveries.\" She thinks. \"Possibly ten.\"\n\n"]))
         {
            return;
         }
         clearOutput();
         if(flags[FOLLOWER] > 0)
         {
            outputText("You ask whether she regrets joining you. Zenni glances at the packed bag beside the door and shakes her head.\n\n");
            outputText("\"No. Things have gone wrong, and I have been disappointed before, but you stayed long enough to hear what went wrong.\" She smiles at her bag. \"Besides, it is very difficult to be bored with you. I mean that kindly.\"\n\n");
         }
         else
         {
            outputText("Zenni considers your question. \"Trust takes time. You could bring me every specimen I ever wanted, and I might still not feel safe around you.\"\n\n");
            outputText("\"But you listen. You ask before touching things. You came back.\" She straightens a jar that was already perfectly straight. \"I notice.\"\n\n");
         }
         this.talkOptions();
      }
      
      private function talkAnecdote() : void
      {
         if(this.talkFollowup(kFLAGS.ZENNI_TALK_STORY,["\"I made a little clockwork lizard to retrieve dropped tools,\" Zenni says. \"It preferred shiny objects.\" She finds a teaspoon beneath the bench. \"I am still recovering its collection. At least it only took things from the floor.\"\n\n","Zenni looks at the ceiling. \"I spent forty minutes trying not to startle what I thought was a sleeping creature.\" She laughs. \"It was moss. Then a real animal walked past and stole my lunch.\" She sighs. \"That lunch was excellent, too.\"\n\n","\"The first time I tested these wings inside, I forgot the lamps.\" Zenni touches a bent brass hook overhead. \"Nothing burned, amazingly.\" She gives you a look. \"I am not explaining how the ladder got involved.\"\n\n"]))
         {
            return;
         }
         clearOutput();
         outputText("Zenni holds up one finger. \"I built a clockwork assistant to remind me to eat. Brass shell. Four little legs. Bell on top. Very proud of it.\"\n\n");
         outputText("\"Every six hours it came looking for me and rang the bell until I sat down for supper.\" She sighs. \"I forgot to tell it how to recognize that I had already eaten. It followed me for three days. I eventually hid in the bath.\"\n\n");
         outputText("She lifts a wooden box. A bell rings faintly inside. Zenni lowers it again. \"We are working through our differences.\"\n\n");
         this.talkOptions();
      }
      
      private function talkFieldObservations() : void
      {
         if(this.talkFollowup(kFLAGS.ZENNI_TALK_FIELD,["Zenni opens a mud-stained page. \"I thought a creature was about to attack. It turned around and guarded something behind it instead. A nest, perhaps. I left.\" She looks up. \"Sometimes we are the ones who wandered somewhere we should not.\"\n\n","\"I have started collecting sounds,\" Zenni admits. \"Not voices. Wingbeats. Rain on stone. The breathing of a sleeping animal.\" She moves the tuning forks on the bench. \"There is a lot to learn without cutting anything open.\"\n\n","Zenni points to the route you took. \"You were right about the narrow path. The wind changes there.\" She sighs theatrically. \"Please enjoy hearing me admit that.\" Then she smiles. \"It is easier being wrong when somebody helps find a better answer.\"\n\n"]))
         {
            return;
         }
         clearOutput();
         outputText("You ask what she has noticed on your travels. Zenni reaches for her notebook, then stops. \"I can tell you what I saw. If I want to write anything about you, I should ask first. Fair?\"\n\n");
         if(player.isRace(Races.DRAGON,3))
         {
            outputText("Zenni looks at the way you carry your shoulders, careful not to touch. \"Ancient dragons balance an awful lot of strength even when standing still.\" She pauses. \"What does that feel like? If you do not mind me asking.\"\n\n");
         }
         else if(player.isRace(Races.SPHINX))
         {
            outputText("\"There. That look again,\" Zenni says. \"Like you have thought of three answers and decided I can have none.\" She laughs. \"I was actually going to ask how you keep your balance. The riddles can wait.\"\n\n");
         }
         else if(player.isRace(Races.SIREN))
         {
            outputText("Zenni looks toward the ceiling, listening to the echo of your voice. \"There is a resonance in it that mine does not have.\" She catches herself reaching for the notebook. \"Sorry. I should ask before recording anything.\"\n\n");
         }
         else if(player.isRace(Races.MANTICORE))
         {
            outputText("Zenni watches your tail move. \"That toxin system is beautifully arranged.\" She catches herself. \"Sorry. You are a person, not a collection of interesting organs.\" She meets your eyes. \"What has it been like learning to live with it?\"\n\n");
         }
         else
         {
            outputText("\"You adjust faster than you think,\" Zenni says. \"Not just your body. You walk into dangerous places and still ask questions.\" She considers writing that down, then closes the notebook. \"I would rather remember that one.\"\n\n");
         }
         if(flags[FOLLOWER] > 0)
         {
            outputText("Zenni shuts her notebook. \"Traveling with you taught me things I would never have noticed from behind the bench. Most of them were not even about biology.\"\n\n");
         }
         if(this.isPerfected())
         {
            outputText("Her wings shift as she stretches. \"I am still learning my own changes, too. Perhaps we can compare notes.\" She looks at the clock. \"Not after supper. We tried that once, and then it was morning.\"\n\n");
         }
         this.talkOptions();
      }
      
      private function researchMenu() : void
      {
         clearOutput();
         if(this.isPerfected())
         {
            outputText("Zenni turns a page with exaggerated care for the new claws. \"Everything is settling. I still move wrong sometimes, but it gets easier each day.\"\n\n");
            outputText("\"I spent years imagining the moment it worked. I thought something enormous would change inside me.\" She checks a small note about wing balance and laughs. \"Instead I have another list of things to learn. Perhaps that was what I wanted all along.\"\n\n");
         }
         else
         {
            outputText("Zenni lays out four sketches. \"True Dragon, Sphinx, Siren, Manticore. I have been looking for verified material from each for years.\" She taps one drawing. \"Not a story somebody told a merchant. Something we can prove.\"\n\n");
            if(this.hasAllSamples())
            {
               outputText("Zenni sets the four sealed samples beneath the lamp. \"They are all here.\" For once she does not reach for her pen. \"I could begin the final integration.\" She looks to you. \"I would like you to see it, when we are both ready.\"\n\n");
            }
            else
            {
               outputText("Zenni arranges the completed sketches. \"My wings, eyes, and arms already work together. The new armor and stinger, and the changes to perception, need their own checks.\" She looks up. \"I know it is slow. I am not risking the last step by rushing it.\"\n\n");
            }
            outputText("<b>Research:</b> " + this.sampleStatus() + "\n\n");
         }
         menu();
         addButton(0,"Samples",this.sampleMenu);
         addButton(1,"Precautions",this.cautiousResearch).hint("Encourage strict containment and carefully repeatable work.");
         addButton(2,"Ambition",this.boldResearch).hint("Encourage Zenni to take calculated risks with her own experiments.");
         if(this.canBeginIntegration())
         {
            addButton(3,"Final Integration",this.prepareFinalIntegration);
         }
         addButton(5,"Field projects",this.fieldProjects).hint("Repeatable, consent-safe laboratory work using common materials.");
         addButton(4,"Back",this.returnToMain);
      }
      
      private function fieldProjects() : void
      {
         clearOutput();
         outputText("Zenni opens a drawer marked SENSIBLE RESEARCH and underlines the label again. \"Small batches, common ingredients, one result a day.\" She gives you a hopeful look. \"An experiment that does not end in an explosion. I am trying to enjoy those.\"\n\n");
         var _loc1_:Boolean = int(flags[kFLAGS.ZENNI_LAST_PROJECT_DAY]) == int(model.time.days) + 1;
         if(_loc1_)
         {
            outputText("\"Today\'s batch is already cooling. Come back tomorrow.\" Zenni lifts the flask away from you. \"I refuse to ruin a good seal for the sake of a few hours.\"\n\n");
         }
         menu();
         if(!_loc1_ && player.hasItem(consumables.HEALHERB,1) && player.gems >= 40 && (player.roomInExistingStack(consumables.L_DRAFT) >= 0 || player.emptySlot() >= 0))
         {
            addButton(0,"Restorative batch",this.makeFieldProject).hint("Use a healing herb and 40 gems to prepare a healing draft.");
         }
         else
         {
            addButtonDisabled(0,"Restorative batch",_loc1_ ? "Only one batch per day." : "Requires a healing herb, 40 gems and room for a healing draft.");
         }
         if(!_loc1_ && player.hasItem(consumables.SNAKEBANE,1) && player.gems >= 100 && (player.hasStatusEffect(StatusEffects.PoisonDoT) || player.hasStatusEffect(StatusEffects.BurnDoT) || player.hasStatusEffect(StatusEffects.FrostburnDoT)))
         {
            addButton(1,"Stabilizing wash",this.fieldAntitoxin).hint("Use snakebane and 100 gems for a stabilizing wash that treats poison and thermal injuries.");
         }
         else
         {
            addButtonDisabled(1,"Stabilizing wash",_loc1_ ? "Only one treatment per day." : "Requires snakebane, 100 gems, and a qualifying condition.");
         }
         addButton(14,"Back",this.researchMenu);
      }
      
      private function makeFieldProject() : void
      {
         var ingredient:* = undefined;
         var cost:int = 0;
         ingredient = consumables.HEALHERB;
         var result:* = consumables.L_DRAFT;
         cost = 40;
         if(int(flags[kFLAGS.ZENNI_LAST_PROJECT_DAY]) == int(model.time.days) + 1 || player.gems < cost || !player.hasItem(ingredient,1) || player.roomInExistingStack(result) < 0 && player.emptySlot() < 0)
         {
            this.fieldProjects();
            return;
         }
         clearOutput();
         outputText("Zenni measures the ingredients and tests the seal twice. \"There. Exactly what we wanted.\" She gives a pleased little laugh. \"A quiet success. I could get used to these.\"\n\n");
         inventory.takeItem(result,function():void
         {
            player.consumeItem(ingredient,1);
            player.gems -= cost;
            flags[kFLAGS.ZENNI_LAST_PROJECT_DAY] = int(model.time.days) + 1;
            ++flags[kFLAGS.ZENNI_PROJECT_COUNT];
            fieldProjects();
         },function():void
         {
            clearOutput();
            outputText("Zenni sets the reagents aside. \"No room in your pack? I will keep the notes, and you keep your ingredients.\" She glances at your bag. \"You cannot carry an entire laboratory in there.\"\n\n");
            menu();
            addButton(0,"Back",fieldProjects);
         });
      }
      
      private function fieldAntitoxin() : void
      {
         if(int(flags[kFLAGS.ZENNI_LAST_PROJECT_DAY]) == int(model.time.days) + 1 || player.gems < 100 || !player.hasItem(consumables.SNAKEBANE,1) || !(player.hasStatusEffect(StatusEffects.PoisonDoT) || player.hasStatusEffect(StatusEffects.BurnDoT) || player.hasStatusEffect(StatusEffects.FrostburnDoT)))
         {
            this.fieldProjects();
            return;
         }
         player.consumeItem(consumables.SNAKEBANE,1);
         player.gems -= 100;
         if(player.hasStatusEffect(StatusEffects.PoisonDoT))
         {
            player.removeStatusEffect(StatusEffects.PoisonDoT);
         }
         if(player.hasStatusEffect(StatusEffects.BurnDoT))
         {
            player.removeStatusEffect(StatusEffects.BurnDoT);
         }
         if(player.hasStatusEffect(StatusEffects.FrostburnDoT))
         {
            player.removeStatusEffect(StatusEffects.FrostburnDoT);
         }
         flags[kFLAGS.ZENNI_LAST_PROJECT_DAY] = int(model.time.days) + 1;
         ++flags[kFLAGS.ZENNI_PROJECT_COUNT];
         clearOutput();
         outputText("Zenni checks your symptoms and makes a stabilizing wash from the snakebane. She applies it carefully and watches your breathing ease. \"There. Better.\" A small smile. \"I do enjoy treatments that work without any surprises.\"\n\n");
         menu();
         addButton(0,"Back",this.fieldProjects);
      }
      
      private function cautiousResearch() : void
      {
         flags[APPROACH] = 1;
         clearOutput();
         outputText("You suggest checking the safeguards before going further. Zenni opens her mouth to argue, then notices the scorch mark on the nearest bench.\n\n");
         outputText("\"You have a point. An inconvenient one.\" Zenni fetches a checklist. \"Would you help me check the chamber seals? I made this after the last incident. I would rather not need to make another.\"\n\n");
         menu();
         addButton(0,"Help her",this.researchMenu);
      }
      
      private function boldResearch() : void
      {
         flags[APPROACH] = 2;
         clearOutput();
         outputText("You ask whether she is being more cautious than she needs to be. Zenni considers it, then laughs in surprise.\n\n");
         outputText("\"That is a dangerous question.\" She taps the emergency latch. \"Useful, though. I can choose risks for myself. I am not volunteering anybody else.\" Her grin returns. \"Within those limits, I would like to try.\"\n\n");
         menu();
         addButton(0,"Discuss further",this.researchMenu);
      }
      
      private function sampleMenu() : void
      {
         clearOutput();
         outputText("Zenni sets out four padded trays. She checks their seals and looks at you. \"True Dragon, Sphinx, Siren, Manticore. Those four. I need proof of the actual lineage, not something that looks similar at a distance.\"\n\n");
         outputText("\"A genuine transformative sample would work, or a small amount of blood from someone with the right lineage.\" She taps the clean needle, still sealed in its wrapper. \"If they agree to give it. Ordinary venom will not do the work of a complete specimen.\"\n\n");
         outputText("<b>Accepted specimens:</b> " + this.sampleStatus() + "\n\n");
         menu();
         if(flags[DRAGON] > 0 && flags[DRAGON_SPECIAL] == 0 && flags[EMBER_INGESTED] > 0)
         {
            addButton(0,"Ember\'s Trace",this.offerEmberUpgrade).hint("Share a new consenting sample of the blood that carries Ember\'s unique signature. The True Dragon slot is already complete.");
         }
         else if(flags[DRAGON] == 0 && flags[EMBER_INGESTED] > 0)
         {
            addButton(0,"Ember\'s Blood",this.donateEmberBlood).hint("Offer blood carrying the True Dragon sample from Ember you previously drank.");
         }
         else if(flags[DRAGON] == 0 && player.isRace(Races.DRAGON,3))
         {
            addButton(0,"Dragon Blood",this.donateAncientDragon).hint("Offer your own blood as an Ancient Dragon donor; this does not grant Ember\'s special lineage upgrade.");
         }
         else
         {
            addButtonDisabled(0,"True Dragon",flags[DRAGON] > 0 ? "Already verified." : "Zenni needs verified True Dragon material. A history of drinking Ember\'s blood qualifies.");
         }
         if(flags[SPHINX] == 0 && player.isRace(Races.SPHINX))
         {
            addButton(1,"Sphinx Blood",this.donateSphinx);
         }
         else
         {
            addButtonDisabled(1,"Sphinx",flags[SPHINX] > 0 ? "Already verified." : "Requires a genuine sphinx donor.");
         }
         if(flags[SIREN] == 0 && player.isRace(Races.SIREN))
         {
            addButton(2,"Siren Blood",this.donateSiren);
         }
         else
         {
            addButtonDisabled(2,"Siren",flags[SIREN] > 0 ? "Already verified." : "Requires a genuine siren donor.");
         }
         if(flags[MANTICORE] == 0 && player.isRace(Races.MANTICORE))
         {
            addButton(3,"Manticore Blood",this.donateManticore);
         }
         else if(flags[MANTICORE] == 0 && player.hasItem(consumables.MANTICV,1))
         {
            addButton(3,"Venom Study",this.examineManticoreVenom).hint("A manticore venom vial can be examined, but is not a complete mutagenic specimen.");
         }
         else
         {
            addButtonDisabled(3,"Manticore",flags[MANTICORE] > 0 ? "Already verified." : "A genuine manticore donor or confirmed transforming material is required.");
         }
         addButton(4,"Back",this.returnToMain);
         addButton(5,"Mutagenics",this.mutagenMenu).hint("Offer a genuine transformative specimen instead of blood from a donor.");
         if(this.canBeginIntegration())
         {
            addButton(6,"Final Integration",this.prepareFinalIntegration);
         }
      }
      
      private function sampleStatus() : String
      {
         return "Dragon " + (flags[DRAGON] > 0 ? "verified" : "missing") + ", Sphinx " + (flags[SPHINX] > 0 ? "verified" : "missing") + ", Siren " + (flags[SIREN] > 0 ? "verified" : "missing") + ", Manticore " + (flags[MANTICORE] > 0 ? "verified" : "missing") + ".";
      }
      
      private function donateAncientDragon() : void
      {
         if(flags[DRAGON] > 0 || !player.isRace(Races.DRAGON,3))
         {
            this.sampleMenu();
            return;
         }
         this.acceptSample(DRAGON,"True Dragon");
      }
      
      private function offerEmberUpgrade() : void
      {
         if(flags[DRAGON] == 0 || flags[DRAGON_SPECIAL] > 0 || flags[EMBER_INGESTED] == 0)
         {
            this.sampleMenu();
            return;
         }
         flags[DRAGON_SPECIAL] = 1;
         clearOutput();
         outputText("Zenni studies the second sample so closely she nearly forgets you are waiting. Her hand stops over the lens. \"Oh. That is new. This is not just a stronger reading. It is different.\"\n\n");
         outputText("She pulls down an old set of schematics. \"I could never make sense of one part of the breath gland. Now I can. Ember\'s trace in your blood answers it.\" She pauses. \"If you are still willing, I can make the correction without disturbing the other work.\"\n\n");
         outputText("After you give permission, she seals the sample inside a crystal tube. \"You brought back an answer I did not even know I was missing.\" She looks up from her notes. \"Thank you.\"\n\n");
         menu();
         addButton(0,"Continue",this.returnToMain);
      }
      
      private function donateEmberBlood() : void
      {
         if(flags[EMBER_INGESTED] == 0 || flags[DRAGON] > 0)
         {
            this.sampleMenu();
            return;
         }
         flags[DRAGON_SPECIAL] = 1;
         this.acceptSample(DRAGON,"True Dragon");
      }
      
      private function donateSphinx() : void
      {
         if(!player.isRace(Races.SPHINX) || flags[SPHINX] > 0)
         {
            this.sampleMenu();
            return;
         }
         this.acceptSample(SPHINX,"Sphinx");
      }
      
      private function donateSiren() : void
      {
         if(!player.isRace(Races.SIREN) || flags[SIREN] > 0)
         {
            this.sampleMenu();
            return;
         }
         this.acceptSample(SIREN,"Siren");
      }
      
      private function donateManticore() : void
      {
         if(!player.isRace(Races.MANTICORE) || flags[MANTICORE] > 0)
         {
            this.sampleMenu();
            return;
         }
         this.acceptSample(MANTICORE,"Manticore");
      }
      
      private function examineManticoreVenom() : void
      {
         this.mutagenMenu();
      }
      
      private function mutagenMenu() : void
      {
         clearOutput();
         outputText("Zenni looks from your supplies to the four sample trays. \"Some mutagens carry a genuine lineage. I can isolate what I need, but the process consumes the whole sample.\" She frowns at an unlabeled bottle. \"A potion that resembles dragon blood is not dragon blood, whatever the seller says.\"\n\n");
         menu();
         if(flags[SPHINX] == 0 && player.hasItem(consumables.ENIGMANIUM,1))
         {
            addButton(0,"Enigmanium",this.giveSphinxMutagen);
         }
         else
         {
            addButtonDisabled(0,"Enigmanium",flags[SPHINX] > 0 ? "Sphinx source already verified." : "Requires Enigmanium carrying a Sphinx lineage.");
         }
         if(flags[SIREN] == 0 && player.hasItem(consumables.AQUSEED,1))
         {
            addButton(1,"Aqua Seed",this.giveSirenMutagen);
         }
         else
         {
            addButtonDisabled(1,"Aqua Seed",flags[SIREN] > 0 ? "Siren source already verified." : "Requires an aqua seed with a viable Siren lineage.");
         }
         if(flags[MANTICORE] == 0 && player.hasItem(consumables.MANTICV,1))
         {
            addButton(2,"MantiVen",this.giveManticoreMutagen);
         }
         else
         {
            addButtonDisabled(2,"MantiVen",flags[MANTICORE] > 0 ? "Manticore source already verified." : "Requires transformative manticore venom.");
         }
         addButton(4,"Back",this.sampleMenu);
      }
      
      private function giveSphinxMutagen() : void
      {
         if(flags[SPHINX] > 0 || !player.hasItem(consumables.ENIGMANIUM,1))
         {
            this.mutagenMenu();
            return;
         }
         player.consumeItem(consumables.ENIGMANIUM,1);
         this.acceptMutagen(SPHINX,"Sphinx");
      }
      
      private function giveSirenMutagen() : void
      {
         if(flags[SIREN] > 0 || !player.hasItem(consumables.AQUSEED,1))
         {
            this.mutagenMenu();
            return;
         }
         player.consumeItem(consumables.AQUSEED,1);
         this.acceptMutagen(SIREN,"Siren");
      }
      
      private function giveManticoreMutagen() : void
      {
         if(flags[MANTICORE] > 0 || !player.hasItem(consumables.MANTICV,1))
         {
            this.mutagenMenu();
            return;
         }
         player.consumeItem(consumables.MANTICV,1);
         this.acceptMutagen(MANTICORE,"Manticore");
      }
      
      private function acceptMutagen(param1:int, param2:String) : void
      {
         flags[param1] = 1;
         clearOutput();
         outputText("Zenni puts the specimen under a glass separator. The colors settle into clean bands. She looks up. \"There. That is a genuine " + param2 + " inheritance.\"\n\n");
         outputText("\"I have heard merchants promise that so many times.\" Zenni pulls back from the lens and grins. \"Sorry. I know I should say thank you first. Thank you.\"\n\n");
         this.finishSample();
      }
      
      private function acceptSample(param1:int, param2:String) : void
      {
         if(flags[param1] > 0)
         {
            this.sampleMenu();
            return;
         }
         flags[param1] = 1;
         clearOutput();
         outputText("Zenni unwraps a sterile needle and asks if you are still comfortable with the donation. She takes only the amount needed and dresses the wound before turning to her instruments.\n\n");
         outputText("\"Wait. That is...\" Zenni peers into the lens, then jerks back so abruptly her chair taps the bench. \"It is real. " + param2 + ". I can trace the signatures all the way through.\" She pauses. \"Would you mind terribly if I stared at this for another minute?\"\n\n");
         this.finishSample();
      }
      
      private function finishSample() : void
      {
         if(this.canBeginIntegration())
         {
            outputText("Zenni sets all four vessels in a row. \"They are real,\" she says after a long silence. \"I thought I would make more noise when this happened.\" She smiles slowly. \"Will you stay for the integration? I would rather not be alone.\"\n\n");
         }
         else if(flags[SHOP] == 0)
         {
            flags[SHOP] = 1;
         }
         menu();
         addButton(0,"Continue",this.returnToMain);
         if(this.canBeginIntegration())
         {
            addButton(1,"Prepare",this.prepareFinalIntegration);
         }
      }
      
      private function prepareFinalIntegration() : void
      {
         if(!this.canBeginIntegration())
         {
            this.researchMenu();
            return;
         }
         spriteSelect(SpriteDb.s_zenniPrototype);
         clearOutput();
         outputText("Four sealed cultures wait under the lamp. Zenni stands beside them in her four-sleeved coat, keeping her wings clear of the instruments. Her six eyes return again and again to a drawing of her completed form.\n\n");
         outputText("\"I can finally do it properly. Make the systems cooperate instead of hoping they will.\" Two hands hold the bench while the others check the seals. \"I have wanted this for years. I think I am allowed to be a little frightened.\"\n\n");
         menu();
         addButton(0,"What changes?",this.finalIntegrationChanges);
         addButton(1,"Is it safe?",this.finalIntegrationRisk);
         addButton(2,"Encourage her",this.finalIntegrationEncourage);
         addButton(3,"Begin",this.performFinalIntegration);
         addButton(14,"Not yet",this.returnToMain);
      }
      
      private function finalIntegrationChanges() : void
      {
         clearOutput();
         outputText("Zenni traces each diagram in turn. \"Dragon armor. Sphinx perception. The manticore tail and its venom glands. The siren changes to voice and sensory control.\" She checks the connections between them. \"The important part is what happens when they work together.\"\n\n");
         outputText("Zenni spreads her phoenix wings when you look toward them. \"Those are familiar, yes. The arms, horns, and eyes as well. I have been working with them for a long time.\" She folds the wings again. \"I am keeping what works.\"\n\n");
         menu();
         addButton(0,"Continue",this.prepareFinalIntegration);
      }
      
      private function finalIntegrationRisk() : void
      {
         clearOutput();
         outputText("Zenni checks the emergency release beside the chamber. \"Dangerous, yes. But the pumps have independent cutoffs, the culture can be isolated, and there are precautions outside this room.\" She tests the latch once more. \"I have not left this to luck.\"\n\n");
         outputText("For a moment she says nothing. \"I am choosing to do this. I do not expect you to take the same risk.\" She looks at you through the glass. \"Will you stay until I come out?\"\n\n");
         menu();
         addButton(0,"Continue",this.prepareFinalIntegration);
      }
      
      private function finalIntegrationEncourage() : void
      {
         clearOutput();
         outputText("You remind Zenni how carefully she prepared. Her six eyes blink; then she gives an unsteady laugh. \"Right. I did do all that work, didn\'t I?\" She smooths the sleeves of her coat. \"You may need to remind me again if the chamber rattles.\"\n\n");
         outputText("\"Right. Thank you.\" Zenni smooths the edges of her coat. \"If the chamber starts making that dreadful rattling noise, you may have to remind me again.\"\n\n");
         menu();
         addButton(0,"Continue",this.prepareFinalIntegration);
      }
      
      private function performFinalIntegration() : void
      {
         if(!this.canBeginIntegration())
         {
            this.researchMenu();
            return;
         }
         clearOutput();
         spriteSelect(SpriteDb.s_zenniPrototype);
         outputText("Zenni hangs her white coat beside the chamber and tests each lock herself. Four sealed vessels begin to empty into the channels beyond the glass. The pumps thrum. She folds her phoenix wings close and meets your gaze once before the inner lights come on.\n\n");
         outputText("Her muscles lock as the first changes take hold. The glass rattles. Green, blue, pink, violet, and black scales rise across her limbs, while dark umber plates settle over her torso. Behind her, a ridged tail grows heavy and curves upward, ending in an enormous hooked stinger. Her four arms brace against the chamber wall. She is breathing hard, but the seals hold.\n\n");
         outputText("For several breaths she stays still. Then her six eyes open, each focusing on a different part of the chamber. Her wings spread, and the last safety locks click free.\n\n");
         menu();
         addButton(0,"Open chamber",this.completeFinalIntegration);
      }
      
      private function completeFinalIntegration() : void
      {
         if(!this.canBeginIntegration())
         {
            this.returnToMain();
            return;
         }
         clearOutput();
         flags[INTEGRATED] = 1;
         flags[SHOP] = 2;
         spriteSelect(SpriteDb.s_zenniPerfected);
         outputText("Zenni steps out barefoot. Five dark claws tip each of her scaled, humanoid feet. The familiar phoenix wings spread behind new plates of armor, and her strengthened shoulders roll as she tests the weight of her limbs. The white coat hangs untouched beside the chamber.\n\n");
         outputText("Zenni checks each of her four hands, then turns to examine the new tail. Its stinger catches the edge of the doorframe. \"Oh! Right. Wider doors.\" She laughs, loses her breath for a moment, and looks at you.\n\n");
         outputText("\"It worked.\" Zenni stands very still. Then she lifts one foot and sets it down again. \"I can feel every plate shift when I move. Even the air beneath my wings is different.\" The stinger taps against the floor. She looks down at it. \"I clearly have more to learn.\"\n\n");
         outputText("She turns to the chamber. \"I imagined this moment so many times. There was usually a speech. Once I even dreamed that my notebooks applauded me.\" Her laugh wavers. \"I think I prefer this. You standing here, and me actually having to learn to walk with a tail.\"\n\n");
         outputText("\"I got tired of other people deciding what I was allowed to become. The Harpy Queen wanted an obedient creature in her court. Phoenix Tower wanted something they could hurt and study again and again.\" Her upper hands curl into fists. \"For years I told myself that if I became strong enough, nobody could do that to me again.\"\n\n");
         outputText("Her fists slowly open. \"But I did not do all this only because I was afraid. I love learning. I love building something and seeing it work. I wanted to choose a change because I was curious, because it mattered to me. Not because someone had tied me down and told me to be useful.\"\n\n");
         outputText("She tests the reach of all four arms and carefully folds her wings. \"The samples are holding. I will have to adjust things. Probably break several innocent doorframes.\" She gives the new stinger a warning look. \"And being perfected does not mean I am finished. I still have to decide what I do with the result.\"\n\n");
         outputText("Her voice grows quieter. \"I know I get carried away. I make jokes when I should probably tell someone that I am frightened.\" She meets your eyes. \"You stayed. You asked before helping. And when I was wrong, you told me. I noticed all of that.\"\n\n");
         outputText("She offers you a lower hand, but leaves the choice to take it with you. \"Thank you. For the samples, yes, but mostly for remembering that this was my decision.\" She breathes in, slowly, and smiles. \"Now we get to find out what comes next.\"\n\n");
         outputText("Her eyes flick toward the hanging coat. \"First I am getting that back. Second, wider doors. Third...\" She looks at you, finally grinning without reservation. \"Tea? The kettle is the one thing I promise not to improve today.\"\n\n");
         menu();
         addButton(0,"Look at Zenni",this.lookAtZenni);
         addButton(1,"Continue",this.returnToMain);
      }
      
      private function journal() : void
      {
         clearOutput();
         outputText("Zenni\'s notebook lies open under a heading: <b>Four Paths</b>. There is a little star beside it, crossed out and drawn again. Another page, marked <b>Phoenix Rebirth — completed</b>, records the Angeloid Soul Residue she worked with before meeting you and the recovery response she adapted to her own phoenix biology. She has written: No further specimen required.\n\n");
         outputText("Four living threads against the night,\nA scale, a riddle, song, and bite.\nNot stolen blood, nor borrowed pain,\nBut trust enough to try again.\n\n");
         outputText("At the bottom, squeezed into the margin, she wrote: \"Remember to thank people who actually help. Preferably before they leave.\"\n\n");
         if(this.canDiscussCliffDocket())
         {
            var act:int = int(flags[kFLAGS.ZENNI_FAMILY_ACT]);
            var objectives:int = int(flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES]);
            outputText("<b>Cliff docket:</b> ");
            if(act == 0) outputText("Zenni wants your opinion about the theft. Speak with her here or at camp.\n\n");
            else if(act == 1) outputText("Check the seal, cart route, and transfer papers. Find Vey's scout above the depot.\n\n");
            else if(act == 2) outputText("Help the four sisters get into the depot and recover Zenni's research.\n\n");
            else if(act == 3 && (objectives & 16) != 0) outputText("Arrange protected transport to the magistrate for 2,000 gems and a day.\n\n");
            else if(act == 3) outputText("Confront Vey's enforcer and recover the trial notebook.\n\n");
            else outputText("Zenni has recovered her work. Return to the docket to see what followed the sale.\n\n");
         }
         outputText("<b>Hollow Star containment annex</b>: Hidden stair in the Cliffs, with directions available at my laboratory.\n");
         var _loc1_:int = Math.max(0,Math.min(10,int(flags[kFLAGS.ZENNI_STAR_ENCOUNTERS])));
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(_loc3_ < 4)
         {
            if((int(flags[kFLAGS.ZENNI_STAR_TRAPS_DISABLED]) & 1 << _loc3_) != 0)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         outputText("Contained: " + _loc1_ + " of 10 nonsentient composites. Traps cleared: " + _loc2_ + "/4. ");
         outputText(flags[kFLAGS.ZENNI_STAR_WARDEN] > 0 ? "Warden defeated. " : "Warden remains active. ");
         outputText(flags[kFLAGS.ZENNI_STAR_REWARD] > 0 ? "Concordance claimed.\n\n" : "Vault reward: Hollow Star Concordance (unclaimed).\n\n");
         menu();
         addButton(0,"Close",this.returnToMain);
      }
      
      private function shopMenu() : void
      {
         clearOutput();
         outputText("Zenni opens the cabinet behind her bench. \"Useful things in here. Some are only useful if you read the label first.\" She hands you a list. \"I am trying to avoid the sort of surprise that sends people back to my treatment table.\"\n\n");
         outputText("You have <b>" + player.gems + " gems</b>.\n\n");
         menu();
         if(player.gems >= 150)
         {
            addButton(0,"Healing Draft",function():void
            {
               buyItem(consumables.L_DRAFT,150);
            });
         }
         else
         {
            addButtonDisabled(0,"Healing Draft","150 gems needed.");
         }
         if(player.gems >= 300)
         {
            addButton(1,"Purity Peach",function():void
            {
               buyItem(consumables.PURPEAC,300);
            });
         }
         else
         {
            addButtonDisabled(1,"Purity Peach","300 gems needed.");
         }
         if(flags[SHOP] > 0 && player.gems >= 500)
         {
            addButton(2,"Vitality",function():void
            {
               buyItem(consumables.VITAL_T,500);
            });
         }
         else
         {
            addButtonDisabled(2,"Vitality",flags[SHOP] > 0 ? "500 gems needed." : "Zenni has not prepared this stock yet.");
         }
         if(this.isPerfected() && player.gems >= 900)
         {
            addButton(3,"Spring Water",function():void
            {
               buyItem(consumables.S_WATER,900);
            });
         }
         else
         {
            addButtonDisabled(3,"Spring Water",this.isPerfected() ? "900 gems needed." : "This stock is not yet available.");
         }
         if(flags[SPHINX] > 0 && player.gems >= 750)
         {
            addButton(5,"Enigmanium",function():void
            {
               buyItem(consumables.ENIGMANIUM,750);
            });
         }
         else
         {
            addButtonDisabled(5,"Enigmanium","A verified Sphinx lineage and 750 gems are needed.");
         }
         if(flags[SIREN] > 0 && player.gems >= 600)
         {
            addButton(6,"Aqua Seed",function():void
            {
               buyItem(consumables.AQUSEED,600);
            });
         }
         else
         {
            addButtonDisabled(6,"Aqua Seed","A verified Siren lineage and 600 gems are needed.");
         }
         if(flags[MANTICORE] > 0 && player.gems >= 950)
         {
            addButton(7,"MantiVen",function():void
            {
               buyItem(consumables.MANTICV,950);
            });
         }
         else
         {
            addButtonDisabled(7,"MantiVen","A verified Manticore lineage and 950 gems are needed.");
         }
         addButton(4,"Leave",this.returnToMain);
      }
      
      private function buyItem(param1:*, param2:int) : void
      {
         var item:* = param1;
         var cost:int = param2;
         if(player.gems < cost)
         {
            this.shopMenu();
            return;
         }
         player.gems -= cost;
         clearOutput();
         outputText("Zenni wraps your purchase and checks the stopper. \"There. All yours. Be careful with the seal. It survived my test, but I would rather you did not have to test it again.\"\n\n");
         inventory.takeItem(item,this.shopMenu,function():void
         {
            player.gems += cost;
            clearOutput();
            outputText("Zenni takes back the unopened package. \"Your bags are full. Fair enough.\" She returns your " + cost + " gems.\n\n");
            menu();
            addButton(0,"Back to shop",shopMenu);
         });
      }
      
      public function startDebugCombat() : void
      {
         this.sleepAmbushCombat = false;
         clearOutput();
         spriteSelect(this.isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
         outputText("Zenni draws her claws from their sheath and takes up a practiced stance. \"Ready?\"\n\n");
         startCombat(new ZenniBoss());
      }
      
      private function trainingMenu() : void
      {
         clearOutput();
         outputText("Zenni clears two stools out of the arena. \"The chamber downstairs is reinforced. Upstairs I kept finding pieces of shelving where shelving should not be.\"\n\n");
         if(flags[BETRAYED] > 0)
         {
            this.betrayedEntrance();
            return;
         }
         outputText("\"If we spar, I stop the moment you fall. I will patch you up, too.\" She checks the safety ward. \"I want a good fight, not another reason to rebuild the laboratory.\"\n\n");
         menu();
         addButton(0,"Spar",this.startSpar);
         addButton(1,"Back",this.returnToMain);
      }
      
      private function startSpar() : void
      {
         this.sleepAmbushCombat = false;
         if(flags[BETRAYED] > 0)
         {
            this.startBetrayalCombat();
            return;
         }
         clearOutput();
         outputText("Zenni takes a slow breath. All four hands settle into a practiced guard while her wings open just enough to balance her stance. \"Tell me if you need to stop. I will take you seriously.\"\n\n");
         startCombat(new ZenniBoss());
      }
      
      public function afterVictory(param1:Boolean) : void
      {
         var _loc2_:ZenniBoss = CoC.instance.monster as ZenniBoss;
         var _loc3_:Boolean = _loc2_ != null && _loc2_.isRecruitmentTrial();
         var _loc4_:Boolean = _loc3_ && param1 && _loc2_.hasUsedPhoenixRebirth() && this.hasAllSamples() && this.isPerfected() && flags[BETRAYED] == 0;
         CoC.instance.inCombat = false;
         player.clearStatuses(false);
         statScreenRefresh();
         var _loc5_:Boolean = this.sleepAmbushCombat;
         this.sleepAmbushCombat = false;
         clearOutput();
         if(flags[BETRAYED] > 0)
         {
            if(_loc5_)
            {
               outputText("Zenni stumbles away from your bedroll, her wings burning bright. Then she vanishes into the dark. The shredded bedding and the heat left in the air make it impossible to mistake the attack for a dream.\n\n");
               outputText("Whatever happens next, you won\'t be getting any more sleep tonight.\n\n");
            }
            else
            {
               outputText("Zenni goes down on one knee. Even wounded, she looks straight at you. \"You can break this body. It does not change what you did.\" A concealed mechanism carries her out of reach before you can approach.\n\n");
            }
         }
         else
         {
            if(_loc4_)
            {
               flags[TRIAL_WON] = 1;
               outputText("Zenni falls to one knee for the second time. Her wings dim. She stares at the scorched floor where she first fell, then looks up at you. \"Well. That was the part where my theory was supposed to win.\"\n\n");
               outputText("She counts with all four hands, then laughs at herself. \"Everything I had. Even the rebirth. And you still beat me.\" She looks at you, suddenly serious. \"If we can get through that together, I think I would like to see what else we can survive. Will you have me?\"\n\n");
               menu();
               addButton(0,"Join me",this.joinParty);
               addButton(1,"Not yet",this.enterLab);
               return;
            }
            if(_loc3_)
            {
               outputText("Zenni brushes ash from her hands and catches her breath. \"Good fight. But I did promise you the full test, including the rebirth and the second round.\" She points toward the arena. \"Whenever you are ready to try again.\"\n\n");
            }
            else
            {
               outputText("Zenni sits against the padded wall, wiping blood from her mouth. \"Oh, that was good. You nearly caught me at the end.\" She raises a hand before you approach. \"One minute. I can still stand. Just not quite yet.\"\n\n");
            }
         }
         menu();
         addButton(0,"Continue",_loc5_ ? SceneLib.camp.doCamp : (flags[BETRAYED] > 0 ? explorer.done : this.enterLab));
      }
      
      public function afterDefeat() : void
      {
         var _loc1_:ZenniBoss = CoC.instance.monster as ZenniBoss;
         var _loc2_:Boolean = _loc1_ != null && _loc1_.isRecruitmentTrial();
         CoC.instance.inCombat = false;
         var _loc3_:Boolean = this.sleepAmbushCombat;
         this.sleepAmbushCombat = false;
         player.clearStatuses(false);
         statScreenRefresh();
         clearOutput();
         if(flags[BETRAYED] > 0)
         {
            outputText(_loc3_ ? "You manage to lift yourself from the ruined bedroll, then collapse again. Sparks drift from Zenni\'s wings as she steps close.\n\n" : "You strike the floor and struggle for breath. When you reach for your weapon, one of Zenni\'s claws pins it down. Her wings throw red light across the room.\n\n");
            outputText("For a moment Zenni only looks at you. All four hands are shaking. She lets out a short laugh that ends badly, almost before it begins.\n\n");
            outputText("\"I told you about the Queen. The Tower. I thought you understood why it mattered.\" Her voice catches. \"I trusted you. I thought you were my friend.\"\n\n");
            outputText("Zenni crouches close enough for you to see the tears in her eyes. \"I can grow another body,\" she says. \"I know how. Once I have a sample from you, I can make a clone.\" Her jaw tightens. \"After I kill you, I will raise that one differently. I will teach it to be a better friend. One who would never do this to me.\"\n\n");
            outputText("Her face twists between anger and grief. She draws a breath. The decision has already been made.\n\n");
            if(this.isPerfected())
            {
               outputText("Every power she has answers at once. Her six eyes flare in different colors. Venom races into the enormous stinger; acid hisses along her claws. Fire, ice, lightning, wind, and a piercing vibration tear through the air together. Her four hands strike through the storm as " + (_loc3_ ? "the campsite" : "the chamber") + " fills with acid, lightning, frost, and flame. Her wings close around the storm and give it nowhere else to go.\n\n");
            }
            else
            {
               outputText("Every weapon in her body answers together. Her six eyes fix on you. Four claws carve through the air as venom and acid spray from their tips. A harsh resonance rises beneath a rush of fire from her phoenix wings, swallowing " + (_loc3_ ? "the remains of your bedding" : "the instruments scattered around you") + ".\n\n");
            }
            outputText("The combined attack tears through everything in its path. Through the glare you glimpse Zenni crying, forcing still more power into the strike. When the light finally ends, nothing of you remains. Not even ash.\n\n");
            outputText("Zenni does not move for a long while. Finally she wipes her eyes with one hand and whispers to " + (_loc3_ ? "the ruined camp" : "the empty room") + ", \"I\'ll get it right this time. I have to.\"\n\n");
            doNext(EventParser.gameOver);
            return;
         }
         player.HP = player.maxHP();
         if(_loc2_)
         {
            outputText("You wake on a clean cot with far too many pillows beneath your head. Zenni sits beside the bed. \"There you are! You are all right. I checked more than once.\" She offers you water.\n\n");
            outputText("Zenni sets down the cooling salve. \"The full challenge still stands. Rebirth and all. We can try again when you have recovered.\"\n\n");
         }
         else
         {
            outputText("A soft lamp is burning when you wake. Every wound has been cleaned and dressed. Zenni holds out a cup. \"You fell, so I stopped. Here. Water.\" She waits until you have it. \"Just water, I promise.\"\n\n");
         }
         menu();
         addButton(0,"Get up",this.enterLab);
      }
      
      private function labProgress() : String
      {
         var _loc1_:int = 0;
         if(flags[ARCHIVE] > 0)
         {
            _loc1_++;
         }
         if(flags[GROWTH] > 0)
         {
            _loc1_++;
         }
         if(flags[CONTAIN] > 0)
         {
            _loc1_++;
         }
         if(flags[RESONANCE] > 0)
         {
            _loc1_++;
         }
         if(flags[WORKSHOP] > 0)
         {
            _loc1_++;
         }
         if(flags[PRESSURE] > 0)
         {
            _loc1_++;
         }
         return String(_loc1_) + " of 6 investigations complete";
      }
      
      private function lowerLab() : void
      {
         spriteSelect(this.isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
         clearOutput();
         outputText("An iron stair drops below the main benches. Beyond the heavy doors, the air cools. Copper pipes run overhead, and hand-lettered arrows point toward the wards. Someone has drawn a miserable little face next to an old claw mark in the wall.\n\n");
         outputText("Zenni checks the pressure gauge. \"Every door opens from this side. If you hear an alarm, follow the lights upstairs.\" She notices you looking at the scorch mark. \"That happened before I learned to trust the new cutoffs.\"\n\n");
         outputText("You have examined " + this.labProgress() + ". The lower chambers branch in several directions.\n\n");
         menu();
         addButton(0,"Archives",this.lowerArchives);
         addButton(1,"Growth Ward",this.growthWard);
         addButton(2,"Containment",this.containmentRoom);
         addButton(3,"Resonance",this.resonanceChamber);
         addButton(4,"Workshop",this.machineWorkshop);
         addButton(5,"Maintenance",this.maintenanceTunnels);
         addButton(6,"Observation",this.observationGallery);
         addButton(7,"Safeguards",this.askVault);
         addButton(8,"Training Arena",this.trainingMenu);
         addButton(9,"Upstairs",this.returnToMain);
         if(flags[kFLAGS.ZENNI_THIEF_HELD] > 0)
         {
            addButton(10,"Calibration",this.captiveStudyMenu).hint("Visit the locked room where Zenni and her daughters are experimenting on Vey and the thief.");
         }
      }

      private function captiveStudyMenu() : void
      {
         clearOutput();
         if(flags[kFLAGS.ZENNI_THIEF_HELD] <= 0)
         {
            this.lowerLab();
            return;
         }
         outputText("Below the laboratory, Vespera unlocks the outer door. Beyond it, Oren Vey and the thief are still held in adjoining rooms. Each can hear the other. Seraphine takes her seat between the two doors with a blank interview sheet.\n\n");
         outputText("Vey asks how long she means to keep him. Zenni checks tomorrow's roster before she answers. \"Tomorrow, certainly. After that I will be able to tell you what I need from the day after.\" The thief tells her they are done. Zenni sets both room keys beside Vespera. \"You are both here for the same reason now. The study is mine. I will say when it ends.\"\n\n");
         outputText("<b>Sessions recorded:</b> " + int(flags[kFLAGS.ZENNI_STUDY_COUNT]) + ". " + (flags[kFLAGS.ZENNI_SUBJECT_SYNTHESIS] > 0 ? "Subject Synthesis is complete. Its combat effect does not stack." : "Subject Synthesis unlocks after the third session.") + "\n");
         outputText("<b>Daily session:</b> " + CALIBRATION_GEM_COST + " gems and one healing herb for both subjects.\n\n");
         menu();
         if(int(flags[kFLAGS.ZENNI_LAST_STUDY_DAY]) == this.studyDayKey())
         {
            addButtonDisabled(0,"Begin a session","Zenni has already run a session today.");
         }
         else if(player.gems < CALIBRATION_GEM_COST || !player.hasItem(consumables.HEALHERB,1))
         {
            addButtonDisabled(0,"Begin a session","A session uses " + CALIBRATION_GEM_COST + " gems and one healing herb.");
         }
         else
         {
            addButton(0,"Begin a session",this.studyCaptive).hint("Cost: " + CALIBRATION_GEM_COST + " gems and one healing herb.");
         }
         addButton(1,"Inspect the readings",this.captiveReadings);
         addButton(14,"Back",this.lowerLab);
      }

      private function captiveReadings() : void
      {
         clearOutput();
         outputText("Two ledgers sit open side by side. Oren Vey used to ask whether he could buy his way out. The thief used to ask when someone from outside would come. Seraphine has marked the day each question stopped. There is no release date in either ledger.\n\n");
         outputText("Frostwhisper has drawn a line between two entries in Zenni's notes. Vey and the thief show different changes after the same session. On the following page both names appear under a fresh date. The next appointment is already marked.\n\n");
         menu();
         addButton(0,"Calibration",this.captiveStudyMenu);
      }

      private function studyCaptive() : void
      {
         if(flags[kFLAGS.ZENNI_THIEF_HELD] <= 0 || int(flags[kFLAGS.ZENNI_LAST_STUDY_DAY]) == this.studyDayKey() || player.gems < CALIBRATION_GEM_COST || !player.hasItem(consumables.HEALHERB,1))
         {
            this.captiveStudyMenu();
            return;
         }
         if(!player.consumeItem(consumables.HEALHERB,1))
         {
            this.captiveStudyMenu();
            return;
         }
         player.gems -= CALIBRATION_GEM_COST;
         flags[kFLAGS.ZENNI_LAST_STUDY_DAY] = this.studyDayKey();
         var session:int = int(flags[kFLAGS.ZENNI_STUDY_COUNT]) + 1;
         flags[kFLAGS.ZENNI_STUDY_COUNT] = session;
         clearOutput();

         if(session == 1)
         {
            outputText("Seraphine asks both prisoners whether they understand what will happen. They refuse. She records both answers, slides the sheet under Zenni's hand, and makes room for Cindra at the controls. Vespera checks both doors before she gives her sister the signal.\n\n");
            outputText("When Vey asks Cindra to stop, she turns to Zenni. \"Have you seen enough?\" Zenni looks across to the second room. The thief has not yet shown the same change. She tells Cindra to continue. Cindra does. Frostwhisper opens a fresh page for the results.\n\n");
         }
         else if(session == 2)
         {
            outputText("Vey's eyes catch the light with a color they did not have yesterday. Across the wall the thief's shadow bends out of step with them. Frostwhisper compares the two records. \"Yesterday I thought the same part of each would change first. Today we know why that assumption would ruin the next test. Leave them in separate rooms. I want to follow both changes.\"\n\n");
            outputText("Vey tries to trade a buyer's name for the key. Vespera gets him to say it loud enough for the thief to hear, writes it down, and puts the key back on her ring. When Cindra asks whether she should begin, Vespera opens the viewing shutter.\n\n");
         }
         else if(session == 3)
         {
            outputText("Zenni sets all four sets of notes on the bench. Seraphine caught the first change when Vey tried to hide it. Vespera kept him from coordinating answers with the thief. Cindra got a second result, and Frostwhisper showed Zenni what the two results had in common.\n\n");
            outputText("\"Now I can carry it into the field,\" Zenni says. \"Tomorrow we find out what else it can do.\" She waits while each daughter signs the new entry. From behind the partition the thief asks if that means it is over. Vespera takes the keys off the bench.\n\n");
         }
         else
         {
            outputText("Seraphine collects both accounts. Vespera closes the outer door as Cindra takes her place at the controls. Frostwhisper adds a fresh line to each ledger. Neither Vey nor the thief has agreed to another session. By the time Zenni arrives, both rooms are ready.\n\n");
         }

         outputText("<b>Spent:</b> " + CALIBRATION_GEM_COST + " gems and one healing herb.\n\n");
         if(session >= 3 && flags[kFLAGS.ZENNI_SUBJECT_SYNTHESIS] == 0)
         {
            flags[kFLAGS.ZENNI_SUBJECT_SYNTHESIS] = 1;
            outputText("<b>Subject Synthesis unlocked.</b> The active family companion gains a fixed alchemical pulse. Later sessions do not increase it.\n\n");
         }
         statScreenRefresh();
         menu();
         addButton(0,"Review the room",this.captiveStudyMenu);
      }

      private function studyDayKey() : int
      {
         // Zero marks an unused day. New Game Plus can start before day zero.
         var day:int = int(model.time.days);
         return day < 0 ? day : day + 1;
      }
      
      private function lowerArchives() : void
      {
         clearOutput();
         outputText("In the cool vault, ledgers fill shelves from floor to ceiling. Each specimen has a matching record: origin, intended use, and what actually happened. One entire cabinet is labeled MISTAKES WORTH KEEPING.\n\n");
         outputText("Zenni pulls a folder loose. \"This one! I spent a month blaming the copper. It turned out I measured the wrong side of the pump.\" She offers you the page. \"If I throw the record away, I am going to do it again.\"\n\n");
         if(flags[ARCHIVE] > 0)
         {
            outputText("The corrected circulation sketches are still open. Your earlier annotations mark the fault that nearly ruined the system.\n\n");
         }
         menu();
         if(flags[ARCHIVE] == 0)
         {
            addButton(0,"Trace design",this.archiveTrace).hint("Compare the diagrams and work out why the first pump failed.");
         }
         else
         {
            addButton(0,"Read notes",this.archiveAfter);
         }
         addButton(1,"Consent ledger",this.consentLedger);
         addButton(2,"Old letters",this.oldLetters);
         addButton(3,"Back",this.lowerLab);
      }
      
      private function archiveTrace() : void
      {
         clearOutput();
         outputText("Three circulation drawings lie together. The first shows two copper tubes crossing over a fragile reservoir. The second is covered in hurried corrections. Something about the measurements looks wrong.\n\n");
         outputText("Zenni puts a ruler beside the drawings. \"I know the answer now. Can you spot what I missed before I tell you?\"\n\n");
         menu();
         addButton(0,"Reversed flow",this.archiveWrong);
         addButton(1,"Wrong scale",this.archiveSolve);
         addButton(2,"Missing valve",this.archiveWrong);
         addButton(3,"Put away",this.lowerArchives);
      }
      
      private function archiveWrong() : void
      {
         clearOutput();
         outputText("Zenni leans over the drawings. \"Look at the little marks on the edge. The flow arrow is correct, and the valve is already there.\" She moves the middle page toward you. \"Another try?\"\n\n");
         menu();
         addButton(0,"Examine marks",this.archiveTrace);
         addButton(1,"Leave it",this.lowerArchives);
      }
      
      private function archiveSolve() : void
      {
         flags[ARCHIVE] = 1;
         clearOutput();
         outputText("One diagram uses finger-widths, the other inches. Once you compare them, the difference is nearly a third. The fault becomes obvious.\n\n");
         outputText("Zenni stares at the scale marks, then laughs. \"Yes! You got it.\" She rubs her forehead. \"I would be annoyed if I were not so relieved.\" She adds your observation to the margin in green ink.\n\n");
         outputText("The corrected design is now available for the maintenance system.\n\n");
         menu();
         addButton(0,"Back",this.lowerArchives);
         addButton(1,"Maintenance",this.maintenanceTunnels);
      }
      
      private function archiveAfter() : void
      {
         clearOutput();
         outputText("The corrected measurements make the old design legible. Zenni clips your note to the front. \"Leave that where I can see it, please. I like having proof someone else caught the mistake.\"\n\n");
         menu();
         addButton(0,"Back",this.lowerArchives);
      }
      
      private function consentLedger() : void
      {
         clearOutput();
         outputText("The ledger keeps donated samples apart from laboratory-grown tissues. Signed permissions list exactly what may be done with each donation. Several entries have a single word beside them: REFUSED. No work follows those entries.\n\n");
         outputText("Zenni notices where you stopped reading. \"They said no. That was the end of the request.\" She closes the ledger. \"I was disappointed. That did not make the answer any less important.\"\n\n");
         menu();
         addButton(0,"Back",this.lowerArchives);
      }
      
      private function oldLetters() : void
      {
         clearOutput();
         outputText("A shallow drawer contains letters from a clockmaker, two exasperated glassblowers, and an apothecary who keeps asking why Zenni orders corks seven at a time. The correspondence sounds almost ordinary.\n\n");
         outputText("Zenni reaches for an envelope and pauses. \"I was going to call these boring. They are not.\" She folds it carefully. \"These people kept writing back. I did not expect that to matter so much.\"\n\n");
         menu();
         addButton(0,"Back",this.lowerArchives);
      }
      
      private function growthWard() : void
      {
         clearOutput();
         outputText("Four glass vessels stand under bright lamps. Pale muscle grows along carefully supported frameworks, each watched by instruments. The cultures have no higher neural structures or awareness; the monitors are there to confirm that remains true.\n\n");
         outputText("Zenni taps the gauge. \"Tissue, not a person. But I should be able to show you why that is true.\" She moves aside. \"Come check the readings with me.\"\n\n");
         if(flags[GROWTH] > 0)
         {
            outputText("The inspection record now bears both your initials, and the culture is stable.\n\n");
         }
         menu();
         if(flags[GROWTH] == 0)
         {
            addButton(0,"Check monitors",this.growthAudit);
         }
         else
         {
            addButton(0,"Check growth",this.growthRecheck);
         }
         addButton(1,"Inspect scaffolds",this.inspectScaffolds);
         addButton(2,"Back",this.lowerLab);
      }
      
      private function growthAudit() : void
      {
         clearOutput();
         outputText("One gauge holds steady. Another rises slowly beside a rear seal where a bead of moisture has gathered. Zenni waits for your assessment. \"Open it, shut it down, or check the cooling line?\"\n\n");
         menu();
         addButton(0,"Check coolant",this.growthSolve);
         addButton(1,"Open vessel",this.growthWrong);
         addButton(2,"Shut it down",this.growthWrong);
         addButton(3,"Step away",this.growthWard);
      }
      
      private function growthWrong() : void
      {
         clearOutput();
         outputText("Zenni raises a hand. \"We can stop everything, yes. But opening a warm sterile vessel creates another problem.\" She points toward the outer pipe. \"The cooling line is still accessible. Could we check it first?\"\n\n");
         menu();
         addButton(0,"Look again",this.growthAudit);
         addButton(1,"Leave it",this.growthWard);
      }
      
      private function growthSolve() : void
      {
         flags[GROWTH] = 1;
         clearOutput();
         outputText("The coolant pipe leads to a clogged return filter. Once you clear it, the temperature begins to fall and the condensation dries. The culture remains undisturbed.\n\n");
         outputText("Zenni watches the numbers settle and exhales. \"A dirty filter. I had prepared for much worse.\" She smiles. \"Thank you. That is the kind of embarrassment I can appreciate.\" She adds your name beside hers on the inspection sheet.\n\n");
         menu();
         addButton(0,"Back",this.growthWard);
      }
      
      private function growthRecheck() : void
      {
         clearOutput();
         outputText("The new filter hums quietly. Zenni points at the stable line on the gauge. \"Look at that. Boring.\" She grins. \"I have never been happier to see something boring.\"\n\n");
         menu();
         addButton(0,"Back",this.growthWard);
      }
      
      private function inspectScaffolds() : void
      {
         clearOutput();
         outputText("Flexible mesh holds the tissue in place while separate nutrient lines prevent a leak from spreading. An unfinished joint sketch hangs nearby; its hinges have been erased and redrawn several times.\n\n");
         outputText("\"That joint is mine,\" Zenni says. She flexes her lower left hand and listens to the tiny clicks. \"The tendons still need adjustment.\" She shrugs. \"There is always another little problem.\"\n\n");
         menu();
         addButton(0,"Back",this.growthWard);
      }
      
      private function containmentRoom() : void
      {
         clearOutput();
         outputText("The eastern chamber has an airlock and thick reinforced walls. Three outer release levers mirror handles inside. Old burn marks are numbered and dated. A red handle beside the door reads EXIT FIRST.\n\n");
         outputText("Zenni folds her arms. \"Yes, those are my scorch marks. And yes, every door opens from within.\" She points at the handles. \"You can test it yourself.\"\n\n");
         menu();
         if(flags[CONTAIN] == 0)
         {
            addButton(0,"Test releases",this.containmentTest);
         }
         else
         {
            addButton(0,"Review seals",this.containmentReview);
         }
         addButton(1,"Old scorch marks",this.containmentScars);
         addButton(2,"Spar here",this.trainingMenu);
         addButton(3,"Back",this.lowerLab);
      }
      
      private function containmentTest() : void
      {
         clearOutput();
         outputText("Zenni closes the shutters. A bell rings once. Through the glass you can see a hand crank, pressure latch, and exit lever. One gauge is still too high.\n\n");
         outputText("\"What order?\" she asks. \"I\'d like the answer before we put pressure behind the shutters.\"\n\n");
         menu();
         addButton(0,"Vent then open",this.containmentSolve);
         addButton(1,"Open immediately",this.containmentWrong);
         addButton(2,"Lock inner hatch",this.containmentWrong);
         addButton(3,"Back",this.containmentRoom);
      }
      
      private function containmentWrong() : void
      {
         clearOutput();
         outputText("Zenni shakes her head. \"That keeps the pressure inside. Or traps someone with it.\" She points at the gauge. \"The exit has to work without anybody waiting outside.\"\n\n");
         menu();
         addButton(0,"Recheck",this.containmentTest);
         addButton(1,"Stop",this.containmentRoom);
      }
      
      private function containmentSolve() : void
      {
         flags[CONTAIN] = 1;
         clearOutput();
         outputText("You open the vent. The gauge drops to zero, the interior handle moves freely, and the shutter rolls up without resistance.\n\n");
         outputText("Zenni resets the bell. \"Good. That is the order.\" She hangs a copy of the instructions by the door. \"Nobody should have to rely on me being here when something goes wrong.\"\n\n");
         menu();
         addButton(0,"Back",this.containmentRoom);
      }
      
      private function containmentReview() : void
      {
         clearOutput();
         outputText("The releases operate in the proper order, and the exit latch stays within easy reach. Zenni motions toward it. \"Try it again, if you want. I would rather be certain.\"\n\n");
         menu();
         addButton(0,"Back",this.containmentRoom);
      }
      
      private function containmentScars() : void
      {
         clearOutput();
         outputText("The oldest burns reach high up the wall. A claw-shaped mark sits below them. Zenni touches the date carved beside it, but leaves the mark alone.\n\n");
         outputText("\"I rebuilt the room after that,\" she says quietly. \"I remember the heat. I do not remember much else.\" She looks toward the exit. \"That is enough to remind me where the door belongs.\"\n\n");
         menu();
         addButton(0,"Back",this.containmentRoom);
      }
      
      private function resonanceChamber() : void
      {
         clearOutput();
         outputText("Porous stone covers the western chamber. Brass tuning forks stand around an empty plinth, and colored glass plates hang on insulated hinges. The glass quivers when you step inside.\n\n");
         outputText("Zenni touches her throat. \"It is not always about being loud. Sometimes the sound finds something that answers it.\" She points to the tuning forks. \"That is what we test here. Without living test subjects.\"\n\n");
         if(flags[RESONANCE] > 0)
         {
            outputText("The tuning array is now aligned. A soft hum follows your movement through the room.\n\n");
         }
         menu();
         if(flags[RESONANCE] == 0)
         {
            addButton(0,"Tune forks",this.resonanceTest);
         }
         else
         {
            addButton(0,"Hear tuning",this.resonanceAfter);
         }
         addButton(1,"Listen to room",this.resonanceListen);
         addButton(2,"Back",this.lowerLab);
      }
      
      private function resonanceTest() : void
      {
         clearOutput();
         outputText("Three forks sound together. The blue glass disc rattles with the highest note while the lower tones barely touch it. Zenni keeps her lower hands clear of the equipment. \"Which one would you silence first?\"\n\n");
         menu();
         addButton(0,"High pitch",this.resonanceSolve);
         addButton(1,"Low pitch",this.resonanceWrong);
         addButton(2,"Middle note",this.resonanceWrong);
         addButton(3,"Back",this.resonanceChamber);
      }
      
      private function resonanceWrong() : void
      {
         clearOutput();
         outputText("The blue glass starts to strike its frame. Zenni catches it. \"Not that one. Watch the plate, not me. It is answering one of the notes.\"\n\n");
         menu();
         addButton(0,"Try again",this.resonanceTest);
         addButton(1,"Stop",this.resonanceChamber);
      }
      
      private function resonanceSolve() : void
      {
         flags[RESONANCE] = 1;
         clearOutput();
         outputText("You silence the highest fork. The blue disc stops shaking; the remaining two notes drift into a quiet rhythm.\n\n");
         outputText("Zenni looks from the still glass to you. \"Exactly. A sound can break stone if it catches the right weakness.\" Her wings settle. \"Or you can choose not to make it.\"\n\n");
         menu();
         addButton(0,"Back",this.resonanceChamber);
      }
      
      private function resonanceAfter() : void
      {
         clearOutput();
         outputText("Zenni sings one soft note. The lowest fork answers and fades. Nothing breaks. She smiles at you. \"There. That is much better.\"\n\n");
         menu();
         addButton(0,"Back",this.resonanceChamber);
      }
      
      private function resonanceListen() : void
      {
         clearOutput();
         outputText("You wait a moment. Beneath the machines, water moves through the stone, carrying a faint hollow note along the pipes. Zenni looks toward the ceiling with all six eyes.\n\n");
         outputText("\"I can hear the pumps from here.\" Zenni catches your expression. \"Yes, I know there are quieter rooms upstairs. I like knowing when the pipes need attention.\"\n\n");
         menu();
         addButton(0,"Back",this.resonanceChamber);
      }
      
      private function machineWorkshop() : void
      {
         clearOutput();
         outputText("Half-built devices crowd the workshop bench. A small brass assistant stands on four legs beneath the lamps, holding a dinner bell. Its glass eyes follow Zenni without expression.\n\n");
         outputText("Zenni points at the little machine. \"It used to follow me until I ate, and then it forgot how to stop ringing.\" She looks at the crowded bench. \"Would you help me teach it the second part?\"\n\n");
         menu();
         if(flags[WORKSHOP] == 0)
         {
            addButton(0,"Repair assistant",this.workshopRepair);
         }
         else
         {
            addButton(0,"Meet assistant",this.workshopAssistant);
         }
         addButton(1,"Spare parts",this.workshopParts);
         if(flags[ARCHIVE] > 0 && flags[PRESSURE] > 0 && flags[WORKSHOP_GIFT] == 0)
         {
            addButton(2,"Assemble filter",this.assembleFilter);
         }
         else
         {
            addButtonDisabled(2,"Assemble filter",flags[WORKSHOP_GIFT] > 0 ? "The replacement filter has already been fitted." : "Review the circulation archives and repair the pressure regulator first.");
         }
         addButton(3,"Back",this.lowerLab);
      }
      
      private function workshopRepair() : void
      {
         clearOutput();
         outputText("The assistant raises its bell. Beside its clockwork heart is a punched strip labeled SENSE, RING, REST. Its legs twitch as the bell moves.\n\n");
         outputText("Zenni offers you a screwdriver. \"What order would make it stop?\" She looks at the bell. \"It stopped being funny after the third day.\"\n\n");
         menu();
         addButton(0,"Sense, ring, rest",this.workshopSolve);
         addButton(1,"Ring, sense, rest",this.workshopWrong);
         addButton(2,"Sense, rest, ring",this.workshopWrong);
         addButton(3,"Back",this.machineWorkshop);
      }
      
      private function workshopWrong() : void
      {
         clearOutput();
         outputText("The assistant chimes indignantly. Zenni grabs the bell before it rings again. \"I think we have made it worse. That is why it is not allowed near the beds.\"\n\n");
         menu();
         addButton(0,"Try again",this.workshopRepair);
         addButton(1,"Leave it",this.machineWorkshop);
      }
      
      private function workshopSolve() : void
      {
         flags[WORKSHOP] = 1;
         clearOutput();
         outputText("You put the strip in order. The little assistant approaches, rings once, and crouches neatly at your feet. Zenni waits. Silence follows.\n\n");
         outputText("\"It stopped!\" Zenni stares at the machine, then at you. \"You have no idea how long I have been hiding from that bell.\" She lifts it gently. \"Thank you.\"\n\n");
         menu();
         addButton(0,"Back",this.machineWorkshop);
      }
      
      private function workshopAssistant() : void
      {
         clearOutput();
         outputText("The assistant circles the bench, rings once, and sits. Zenni smiles at it. \"See? We can both learn to enjoy silence.\"\n\n");
         menu();
         addButton(0,"Back",this.machineWorkshop);
      }
      
      private function workshopParts() : void
      {
         clearOutput();
         outputText("You sort copper gears, insulated thread, and glass lenses into trays. Zenni shows you a small counterweight pump capable of pushing water uphill.\n\n");
         outputText("\"I used to buy these from someone who insisted on knowing why I needed them,\" Zenni says. She grimaces. \"Explaining that I wanted twelve in my chest was rather awkward.\"\n\n");
         menu();
         addButton(0,"Back",this.machineWorkshop);
      }
      
      private function assembleFilter() : void
      {
         flags[WORKSHOP_GIFT] = 1;
         clearOutput();
         outputText("With the corrected archive sketch and the pressure regulator working, you and Zenni assemble a finer filter. You set it into the growth ward loop. The gauge drops into the safe range.\n\n");
         outputText("Zenni watches the needle settle. \"That saved me a week. I was treating two problems as separate ones.\" She smiles. \"I should have asked you to come down here sooner.\"\n\n");
         menu();
         addButton(0,"Back",this.machineWorkshop);
      }
      
      private function maintenanceTunnels() : void
      {
         clearOutput();
         outputText("The maintenance tunnels wind beneath the laboratory, lit by glowstones in small cages. Water trickles through a crack near several hand valves and a pressure gauge whose needle will not settle.\n\n");
         outputText("Zenni points to the restless gauge. \"This feeds the growth ward and the chamber cooling jacket. If it fails, everything shuts down.\" She eyes a nearby bucket. \"I would rather not carry water down here by hand.\"\n\n");
         menu();
         if(flags[ARCHIVE] > 0 && flags[PRESSURE] == 0)
         {
            addButton(0,"Fix regulator",this.pressureRepair);
         }
         else if(flags[PRESSURE] > 0)
         {
            addButton(0,"Check repairs",this.pressureAfter);
         }
         else
         {
            addButtonDisabled(0,"Fix regulator","The pressure markings are unclear. The old circulation diagrams in the archives may explain them.");
         }
         addButton(1,"Follow water",this.followWater);
         addButton(2,"Back",this.lowerLab);
      }
      
      private function pressureRepair() : void
      {
         clearOutput();
         outputText("Remembering the archive measurements, you turn the dial a quarter revolution. The needle steadies. Farther down the tunnel, the pipes stop knocking.\n\n");
         outputText("Zenni wipes her hands on a rag and listens. \"Hear that?\" The pipes are silent. She beams. \"Wonderful. I could almost kiss that valve.\" She looks at the grime. \"Almost.\"\n\n");
         flags[PRESSURE] = 1;
         menu();
         addButton(0,"Back",this.maintenanceTunnels);
      }
      
      private function pressureAfter() : void
      {
         clearOutput();
         outputText("The gauges remain within their marked ranges. Zenni touches the cool regulator housing. \"Still holding. You did good work.\"\n\n");
         menu();
         addButton(0,"Back",this.maintenanceTunnels);
      }
      
      private function followWater() : void
      {
         clearOutput();
         outputText("The stream vanishes behind an old grate. Cold air carries the smell of wet moss from the crack. A plaque dates the channel to long before Zenni came here.\n\n");
         outputText("\"I found the channels,\" Zenni says. \"Whoever used this cliff before me knew how to move water.\" She looks down the passage. \"I have not explored every corner. Yet.\"\n\n");
         menu();
         addButton(0,"Back",this.maintenanceTunnels);
      }
      
      private function observationGallery() : void
      {
         clearOutput();
         outputText("The observation gallery looks down through heavy glass onto the containment room. A slate holds repair notes, dates, and drawings of six-eyed faces with increasingly ridiculous expressions. Pressed wildflowers sit in a small box beside it.\n\n");
         outputText("Zenni follows your gaze. \"I used to sit here when I could not stand another minute beside the instruments.\" She points toward a narrow vent. \"On a clear night you can see the stars. Just barely.\"\n\n");
         if(flags[ARCHIVE] > 0 && flags[GROWTH] > 0 && flags[CONTAIN] > 0 && flags[RESONANCE] > 0 && flags[WORKSHOP] > 0 && flags[PRESSURE] > 0)
         {
            outputText("Zenni counts the six signed inspections. \"Everything is in better shape than when you arrived.\" She glances toward the chairs. \"Would you sit with me? Just for a little while.\"\n\n");
         }
         menu();
         addButton(0,"Sit with her",this.galleryConversation);
         if(flags[ARCHIVE] > 0 && flags[GROWTH] > 0 && flags[CONTAIN] > 0 && flags[RESONANCE] > 0 && flags[WORKSHOP] > 0 && flags[PRESSURE] > 0 && flags[ARCHIVE_GIFT] == 0)
         {
            addButton(1,"Inspection gift",this.galleryGift);
         }
         else if(flags[ARCHIVE_GIFT] == 0)
         {
            addButtonDisabled(1,"Inspection gift","Finish all six downstairs investigations together.");
         }
         addButton(2,"Read field log",this.galleryLog);
         addButton(3,"Back",this.lowerLab);
      }
      
      private function galleryConversation() : void
      {
         clearOutput();
         outputText("You sit together by the glass. The machinery ticks softly. Zenni listens for a while before asking, \"Do you ever get tired of fixing something and immediately finding the next thing that broke?\"\n\n");
         outputText("She catches herself and smiles. \"Sorry. That sounded miserable. I just meant that it is easier when someone stays and helps. Even with the boring parts.\"\n\n");
         menu();
         addButton(0,"Back",this.observationGallery);
      }
      
      private function galleryLog() : void
      {
         clearOutput();
         outputText("The field log records six ongoing projects. Circulation: " + (flags[ARCHIVE] > 0 ? "corrected" : "unresolved") + ". Growth ward: " + (flags[GROWTH] > 0 ? "stable" : "needs inspection") + ". Containment: " + (flags[CONTAIN] > 0 ? "certified" : "unchecked") + ". Resonance: " + (flags[RESONANCE] > 0 ? "tuned" : "unaligned") + ". Workshop: " + (flags[WORKSHOP] > 0 ? "repaired" : "unfinished") + ". Pressure: " + (flags[PRESSURE] > 0 ? "restored" : "unreliable") + ".\n\n");
         menu();
         addButton(0,"Back",this.observationGallery);
      }
      
      private function galleryGift() : void
      {
         clearOutput();
         outputText("Zenni ties the finished inspection sheets with a red ribbon, stops, and replaces it with blue. \"Right. Red means dangerous things. Old habit.\"\n\n");
         outputText("Zenni offers you a carefully corked vial of purified water. \"From the new filter. It is not a grand gift, but we made the system work.\" She waits until you take it. \"Thank you for staying.\"\n\n");
         inventory.takeItem(consumables.S_WATER,function():void
         {
            flags[ARCHIVE_GIFT] = 1;
            observationGallery();
         },function():void
         {
            clearOutput();
            outputText("Zenni corks the vial again. \"Better on the shelf than broken in your pack. Come back when there\'s room.\"\n\n");
            menu();
            addButton(0,"Back",observationGallery);
         });
      }
      
      private function askVault() : void
      {
         clearOutput();
         if(!this.isPerfected())
         {
            outputText("Zenni looks toward the closed shutters. \"That room can wait for another day.\" She sees your expression. \"Not because I plan to hurt anyone. I simply have not finished explaining it yet.\"\n\n");
         }
         else
         {
            flags[REVEAL] = 1;
            outputText("Zenni goes quiet for a moment. \"I have lost bodies before. That never made losing one easy.\" She takes a slow breath. \"An anchor can keep the part that is me safe while a new living body grows. Real blood, lungs, a heartbeat. Not a corpse.\"\n\n");
            outputText("\"Some safeguards are kept away from this laboratory. I am not going to show you where.\" She looks at you to make sure you understand. \"If one fails, I have others. But I would much rather not have to test any of them.\"\n\n");
         }
         menu();
         addButton(0,"Back",this.lowerLab);
      }
      
      public function campVisit() : void
      {
         var _loc1_:Boolean = this.recoverPartyBodyAtCamp();
         this.atCamp = true;
         if(flags[FOLLOWER] == 0 || flags[BETRAYED] > 0)
         {
            this.atCamp = false;
            camp.campFollowers();
            return;
         }
         spriteSelect(this.isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
         clearOutput();
         if(_loc1_)
         {
            outputText("Zenni sits at the edge of camp with a warm mug in two hands, alive again. Sparks still drift from her phoenix wings. \"Oh. You are back.\" She looks at her regenerated claws. \"Yes, I died out there. The second time was final for that body.\" She holds up the mug. \"The anchor did what it was meant to. I would like to stop testing it for today.\"\n\n");
            outputText("She closes her notebook. \"I am staying here until you ask me along again. No surprise return to the battlefield.\" She takes a sip. \"I would like to finish my tea first.\"\n\n");
         }
         else if(flags[kFLAGS.ZENNI_FAMILY_ROUTE] == 2)
         {
            outputText("Zenni has taken over a table at the edge of camp. Reports are laid out according to how quickly she expects an answer. She moves one aside for you. \"Tell me which matter requires my attention.\"\n\n");
         }
         else
         {
            outputText("At camp, Zenni is working at a desk made from two crates. Two hands catch an inkpot while another closes her notebook. She looks up. \"Oh, there you are. Is that the kettle or my equipment making that noise?\"\n\n");
            outputText(this.isTraveling() ? "Her bag is already packed. \"I am still coming with you. I just wanted to make sure the seals held overnight.\"\n\n" : "Zenni glances toward the road. \"I have my kit ready if you want me. Four hands might be useful.\"\n\n");
         }
         menu();
         addButton(0,"Talk",this.talkMenu);
         if(flags[kFLAGS.ZENNI_FAMILY_CAMPAIGN_COMPLETE] > 0)
         {
            addButton(1,"Field roster",this.familyRoster);
         }
         else
         {
            addButton(1,"Travel together",this.teamMenu);
         }
         addButton(2,"Field treatment",this.fieldTreatment);
         addButton(3,"Training",this.trainingMenu);
         addButton(4,"Equipment",this.shopMenu);
         addButton(5,"Visit Lab",this.enterLab);
         addButton(6,"Her condition",this.partyCondition);
         if(this.canDiscussCliffDocket())
         {
            addButton(7,"Cliff docket",this.familyCampaignMenu).hint("Speak with Zenni about her stolen research.");
         }
         addButton(14,"Followers",camp.campFollowers);
      }
      
      private function partyCondition() : void
      {
         this.initializePartyBody();
         clearOutput();
         outputText("Zenni examines a healing mark on her forearm. Her wounds knit steadily, even when she is resting.\n\n" + "Health: " + Math.round(this.partyHP()) + "/" + Math.round(this.partyMaxHP()) + ". She makes her own decisions in battle.\n\n");
         menu();
         addButton(0,"Back",this.campVisit);
      }
      
      private function companyMenu() : void
      {
         clearOutput();
         if(flags[FOLLOWER] > 0)
         {
            outputText("Zenni checks the straps on her field bag. \"I meant what I said about traveling. I like being out there with you.\" She looks at the specimen case and smiles. \"And not just because I get to collect things.\" " + (this.isPerfected() ? "Her stinger curls away from you as she makes room on the bench.\n\n" : "She folds one white coat sleeve clear of a nearby candle and makes room on the bench.\n\n"));
            outputText(this.isTraveling() ? "\"If you need me to stay behind for a while, say so. I have notes to catch up on.\"\n\n" : "\"I\'ve kept the kit packed. Want to make room for me with the others?\"\n\n");
         }
         else if(flags[TRIAL_WON] > 0 && this.hasAllSamples() && this.isPerfected())
         {
            outputText("Zenni closes her field case and reaches out with her free hands. \"You beat me, rebirth and all. I meant the offer. The laboratory can survive without me for a little while.\"\n\n");
         }
         else if(!this.hasAllSamples())
         {
            outputText("Zenni looks from the field kit to the four sample trays. \"I would like to travel with you. But I have to finish the Dragon, Sphinx, Siren, and Manticore work first.\" She counts them again. \"Four. Yes. I thought so.\"\n\n");
         }
         else if(!this.isPerfected())
         {
            outputText("Zenni gestures toward the integration chamber. \"We have all four samples. Wonderful! Now I need to use them properly.\" She grins. \"After that we can discuss the rather exciting problem of challenging me.\"\n\n");
         }
         else
         {
            outputText("All six of Zenni\'s eyes settle on you. \"You helped me reach this point. If we travel together, I need to know we can look after each other out there.\"\n\n");
            outputText("Zenni grins. \"A real fight. Everything I have, including Phoenix Rebirth. You will have to bring me down twice.\" Her expression softens. \"There are safeguards in place. Neither of us needs to stay hurt.\"\n\n");
         }
         menu();
         if(flags[FOLLOWER] > 0)
         {
            if(flags[kFLAGS.ZENNI_FAMILY_CAMPAIGN_COMPLETE] > 0)
            {
               addButton(0,"Field roster",this.familyRoster);
            }
            else
            {
               addButton(0,"Travel together",this.teamMenu).hint("Ask Zenni to come along or stay at camp.");
            }
            addButton(1,"Field treatment",this.fieldTreatment);
         }
         else if(flags[TRIAL_WON] > 0 && this.hasAllSamples() && this.isPerfected())
         {
            addButton(0,"Recruit Zenni",this.joinParty).hint("Zenni agreed to join after you defeated her through Phoenix Rebirth.");
         }
         else if(this.canChallengeForRecruitment())
         {
            addButton(0,"Full-power duel",this.confirmRecruitmentTrial).hint("Face perfected Zenni at full strength, defeat Phoenix Rebirth and earn her partnership.");
         }
         else if(this.hasAllSamples())
         {
            addButtonDisabled(0,"Full-power duel","Finish Final Integration before challenging Zenni.");
         }
         else
         {
            addButtonDisabled(0,"Full-power duel","All four rare samples must be verified first.");
         }
         addButton(14,"Back",this.returnToMain);
      }
      
      private function confirmRecruitmentTrial() : void
      {
         if(!this.canChallengeForRecruitment())
         {
            this.companyMenu();
            return;
         }
         clearOutput();
         outputText("Zenni locks her last cabinet and checks the arena wards. \"I have a theory. A good one, I think.\" She touches the emergency release. \"I would rather test it somewhere that can survive being wrong.\"\n\n");
         outputText("\"I will fight with everything I have: my perfected body, the full Chimera progression, regeneration, and Phoenix Rebirth. You will need to defeat me twice. If you fall, I treat you. If you win, I travel with you.\" She offers her hand. \"Are we agreed?\"\n\n");
         menu();
         addButton(0,"Begin duel",this.startRecruitmentTrial);
         addButton(1,"Not now",this.companyMenu);
      }
      
      private function startRecruitmentTrial() : void
      {
         if(!this.canChallengeForRecruitment())
         {
            this.companyMenu();
            return;
         }
         clearOutput();
         spriteSelect(SpriteDb.s_zenniPerfected);
         outputText("Zenni takes her place beneath the reinforced ceiling. Four hands flex, six eyes fix on you, and her huge stinger rises above her shoulder. \"All right. No holding back.\" Her phoenix wings spread. \"If I catch fire after the first defeat, keep fighting. That part is supposed to happen.\"\n\n");
         startCombat(new ZenniBoss(true));
      }
      
      private function fieldTreatment() : void
      {
         var _loc1_:Number = NaN;
         clearOutput();
         if(flags[FOLLOWER] <= 0 || flags[BETRAYED] > 0)
         {
            this.companyMenu();
            return;
         }
         if(player.HP >= player.maxHP())
         {
            outputText("Zenni checks your pulse and puts the bandages away. \"You are fine. I could wrap something for the dramatic effect, but then you would just have to unwrap it.\"\n\n");
         }
         else if(int(flags[kFLAGS.ZENNI_LAST_TREATMENT_DAY]) == int(model.time.days) + 1)
         {
            outputText("Zenni checks her notes and shakes her head. \"I treated you today. Your body still needs time to recover.\" She points at the bedroll. \"Do not make me build that meal-reminder machine a cousin that tells you when to rest.\"\n\n");
         }
         else
         {
            _loc1_ = Math.min(player.maxHP() - player.HP,Math.round(player.maxHP() * 0.2));
            player.HP += _loc1_;
            flags[kFLAGS.ZENNI_LAST_TREATMENT_DAY] = int(model.time.days) + 1;
            statScreenRefresh();
            outputText("Zenni washes the wounds and works a cool, sharp-smelling salve into the bandages. \"Tell me if that burns. I can adjust it.\" She waits for your answer before finishing. The pain eases as she works.\n\n");
         }
         menu();
         addButton(0,"Thank her",this.atCamp ? this.campVisit : this.companyMenu);
      }
      
      private function joinParty() : void
      {
         this.initializePartyBody();
         if(flags[BETRAYED] > 0 || !this.hasAllSamples() || !this.isPerfected() || flags[TRIAL_WON] == 0)
         {
            this.companyMenu();
            return;
         }
         flags[FOLLOWER] = 1;
         clearOutput();
         outputText("Zenni packs her tools so quickly she has to stop and rearrange them. \"Four samples, one integration, and a duel. You know, most laboratories have an easier interview.\" She grins at you. \"I would rather go exploring with someone who can keep up.\"\n\n");
         outputText("Zenni moves her field kit to your camp. The laboratory remains hers, but from now on she can travel beside you or stay behind to work.\n\n");
         menu();
         addButton(0,"Travel together",this.teamMenu);
         addButton(1,"Later",this.returnToMain);
      }
      
      private function teamMenu() : void
      {
         clearOutput();
         if(flags[FOLLOWER] == 0 || flags[BETRAYED] > 0)
         {
            this.companyMenu();
            return;
         }
         if(this.isTraveling())
         {
            outputText("Zenni checks the seals in her field case. " + "\"Everything is still where it belongs. More or less.\" " + "She closes the lid with two hands while the other pair straightens her pack. " + "\"I\'m happy to keep traveling. If you\'d rather I stay here for a while, just say so.\"\n\n");
         }
         else
         {
            outputText("Zenni looks toward the road, her wings stirring. " + "\"I\'ve packed my notes and medical supplies. I can come with you, if you\'d like.\" " + (this.isPerfected() ? "She pauses to make certain the stinger on her manticore tail clears your shoulder. " : "She gathers the hem of her white coat, ensuring her wings clear your shoulder. ") + "\"And I won\'t be borrowing anyone else\'s place. I make my own room.\"\n\n");
         }
         menu();
         if(this.isTraveling())
         {
            addButton(0,"Stay at camp",this.setTeamPosition,24).hint("Ask Zenni to remain at camp and maintain her laboratory.");
         }
         else if(this.partyHP() <= 0)
         {
            addButtonDisabled(0,"Come along","Zenni must finish rebuilding her body at camp first.");
         }
         else
         {
            addButton(0,"Come along",this.setTeamPosition,1).hint("Zenni accompanies you independently of your regular companions.");
         }
         addButton(14,"Leave",this.atCamp ? this.campVisit : this.companyMenu);
      }
      
      private function setTeamPosition(param1:int) : void
      {
         if(flags[FOLLOWER] <= 0 || flags[BETRAYED] > 0)
         {
            this.companyMenu();
            return;
         }
         clearOutput();
         if(param1 == 24)
         {
            this.removeFromTeam();
            outputText("Zenni nods. Her wings dip before she catches herself. \"I will keep the instruments running, then.\" She glances toward the laboratory. \"And perhaps finish that repair while you are gone.\" " + "She brightens. \"Actually, that gives me time to finish something useful.\"\n\n");
         }
         else
         {
            this.initializePartyBody();
            if(this.partyHP() <= 0)
            {
               outputText("Zenni is still rebuilding at camp. Her soul-anchor has not finished the recovery, and she cannot travel again yet.\n\n");
               menu();
               addButton(0,"Continue",this.teamMenu);
               return;
            }
            this.clearLegacySlots();
            flags[kFLAGS.ZENNI_TRAVELING] = 1;
            flags[kFLAGS.ZENNI_FAMILY_ACTIVE] = 1;
            outputText("Zenni shoulders her field bag, checks her wings against the doorway, and falls into step beside you. " + "\"Oh, good. I was beginning to think I\'d have to go looking for trouble myself.\"\n\n");
         }
         statScreenRefresh();
         menu();
         addButton(0,"Continue",this.teamMenu);
      }
      
      public function discoverHollowStar() : void
      {
         clearOutput();
         flags[STAR] = 1;
         outputText("A narrow stair opens below an old stone outcrop. Copper warning wire follows the rock beside a small painted star. A note in Zenni\'s handwriting reads: \"Containment annex. Please do not open every door just because something scratches.\"\n\n");
         outputText("Ten sealed habitats stretch toward a separate Warden chamber. Each contains a nonsentient body built from mismatched tissue, driven by reflex and held together by alchemical scaffolds. Zenni has marked four dangerous security mechanisms along the route.\n\n");
         this.hollowStarMenu();
      }
      
      private function hollowStarMenu() : void
      {
         menu();
         addButton(0,"Containment",this.hollowContainment).hint("Clear ten animal-like composites, four traps, and the final Warden.");
         addButton(3,"Research logs",this.hollowRecords).hint("Read the annex\'s recovered containment records.");
         if(flags[kFLAGS.ZENNI_STAR_WARDEN] > 0)
         {
            addButton(4,"Simulations",this.hollowSimulations).hint("Replay archived composite encounters without resetting progress or rewards.");
         }
         if(flags[kFLAGS.ZENNI_STAR_WARDEN] > 0)
         {
            addButton(1,"Inner vault",this.innerSanctuary);
         }
         else
         {
            addButtonDisabled(1,"Inner vault","Defeat all ten composites, bypass four traps, then defeat the Warden.");
         }
         addButton(2,"Back to Cliffs",explorer.done);
      }
      
      private function nextStarTrapIndex() : int
      {
         var _loc1_:int = Math.max(0,Math.min(10,int(flags[kFLAGS.ZENNI_STAR_ENCOUNTERS])));
         var _loc2_:int = int(flags[kFLAGS.ZENNI_STAR_TRAPS_DISABLED]);
         var _loc3_:int = 0;
         while(_loc3_ < 4)
         {
            if(_loc1_ == int(STAR_TRAP_STAGES[_loc3_]) && (_loc2_ & 1 << _loc3_) == 0)
            {
               return _loc3_;
            }
            _loc3_++;
         }
         return -1;
      }
      
      private function hollowContainment() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = Math.max(0,Math.min(10,int(flags[kFLAGS.ZENNI_STAR_ENCOUNTERS])));
         clearOutput();
         outputText("The corridor climbs past ten heavy habitat doors toward the Warden chamber. Green lamps mark the rooms you have already secured.\n\n");
         outputText("Composites cleared: <b>" + _loc1_ + " / 10</b>. " + (flags[kFLAGS.ZENNI_STAR_WARDEN] > 0 ? "The Warden is destroyed.\n\n" : "The Warden is still active.\n\n"));
         menu();
         if(flags[kFLAGS.ZENNI_STAR_WARDEN] > 0)
         {
            outputText("The last containment seal has opened. Only ash and inert tissue remain. The vault lies ahead.\n\n");
            addButton(0,"Inner vault",this.innerSanctuary);
         }
         else
         {
            _loc2_ = this.nextStarTrapIndex();
            if(_loc2_ >= 0)
            {
               outputText("<b>Security trap:</b> " + STAR_TRAP_DESC[_loc2_] + "\n\n");
               addButton(0,"Assess trap",this.hollowTrapMenu,_loc2_);
            }
            else
            {
               outputText("<b>Next habitat:</b> " + ZenniComposite.descriptionAt(_loc1_) + "\n\n");
               addButton(0,_loc1_ == 10 ? "Face Warden" : "Enter habitat",this.startCompositeFight,_loc1_).hint(_loc1_ == 10 ? "Fight the two-phase Angeloid/demon Warden." : "Fight nonsentient composite " + (_loc1_ + 1) + " of 10.");
            }
         }
         addButton(1,"Entrance",this.hollowStarMenu);
         addButton(4,"Research logs",this.hollowRecords);
         addButton(14,"Exit",explorer.done);
      }
      
      private function hollowRecords() : void
      {
         var _loc1_:int = int(flags[kFLAGS.ZENNI_STAR_ENCOUNTERS]);
         clearOutput();
         outputText("<b>Hollow Star — recovered field records</b>\n\n");
         outputText("<b>Entry A: The old annex.</b> These chambers existed before Zenni moved into the cliffs. Her notes show where she repaired the rails, added warning lamps, and marked the old vaults with colored ribbon. One margin reads: \"Do not assume a door is safe just because it is closed.\"\n\n");
         if(_loc1_ >= 2)
         {
            outputText("<b>Entry B: An origin without a mind.</b> Unrelated tissues can react when their reflex nerves are linked. None of these ten bodies shows memory, language, or awareness. The notes dwell instead on damaged nerves, pain responses, and the difficulty of keeping the organisms contained.\n\n");
         }
         if(_loc1_ >= 5)
         {
            outputText("<b>Entry C: Failure cascade.</b> Acid, fungus, heat, and stray electrical signals entered the old plumbing. The four security mechanisms were installed after the breaches. A note in the margin reads: \"These are repairs, not games.\"\n\n");
         }
         if(_loc1_ >= 8)
         {
            outputText("<b>Entry D: Responsibility.</b> Zenni wrote this entry in a heavier hand. \"I did not invent all of this. Once I began repairing it, though, I took responsibility for what was still alive inside. If the seals fail, end the suffering quickly. Do not take the creatures away.\"\n\n");
         }
         if(_loc1_ >= 10)
         {
            outputText("<b>Entry E: The Warden.</b> Angeloid features hide the Warden\'s hydra spine, salamander heat sacs, and demonic nerve strands. Its eye-rings move by reflex. There is no central awareness. Zenni underlined one warning twice: none of these organisms may contain True Dragon, Sphinx, Siren, or Manticore material.\n\n");
         }
         if(flags[kFLAGS.ZENNI_STAR_WARDEN] > 0)
         {
            outputText("<b>Final entry.</b> After the Warden\'s second collapse, the final recovery pulse stopped. The inner vault is secure. Zenni has written SIMULATIONS ONLY across the last page. There will be no more living composites grown here.\n\n");
         }
         menu();
         addButton(0,"Containment",this.hollowContainment);
         addButton(14,"Entrance",this.hollowStarMenu);
      }
      
      private function hollowSimulations() : void
      {
         if(flags[kFLAGS.ZENNI_STAR_WARDEN] == 0)
         {
            this.hollowStarMenu();
            return;
         }
         clearOutput();
         outputText("The projector lights up the empty chamber with outlines of the Hollow Star organisms. They are simulations made from the old records. No living tissue has been grown, and the vault reward remains a one-time find.\n\n");
         menu();
         var _loc1_:int = 0;
         while(_loc1_ < 10)
         {
            addButton(_loc1_,ZenniComposite.nameAt(_loc1_),this.startStarSimulation,_loc1_);
            _loc1_++;
         }
         addButton(10,"Warden",this.startStarSimulation,10);
         addButton(14,"Leave",this.hollowStarMenu);
      }
      
      private function startStarSimulation(param1:int) : void
      {
         if(flags[kFLAGS.ZENNI_STAR_WARDEN] == 0 || param1 < 0 || param1 > 10)
         {
            this.hollowStarMenu();
            return;
         }
         clearOutput();
         outputText("Light from the projector gathers into the shape of a " + ZenniComposite.nameAt(param1) + ". The archived attack patterns run at full strength.\n\n");
         spriteSelect(ZenniComposite.spriteAt(param1));
         startCombat(new ZenniComposite(param1,true));
      }
      
      private function hollowTrapMenu(param1:int) : void
      {
         if(param1 != this.nextStarTrapIndex())
         {
            this.hollowContainment();
            return;
         }
         clearOutput();
         outputText("<b>" + STAR_TRAP_NAMES[param1] + "</b>\n\n" + STAR_TRAP_DESC[param1] + "\n\n");
         outputText("Zenni has pinned a hand-drawn diagram to the bulkhead. Beneath it she wrote: \"If you can read the controls, disarm them. If you cannot, the passage is survivable. I said survivable, not comfortable.\"\n\n");
         outputText("Safe solutions — Intelligence: <b>" + STAR_TRAP_INT[param1] + "</b> (" + Math.floor(player.inte) + "), Strength: <b>" + STAR_TRAP_STR[param1] + "</b> (" + Math.floor(player.str) + "), Wisdom: <b>" + STAR_TRAP_WIS[param1] + "</b> (" + Math.floor(player.wis) + ").\n\n");
         menu();
         if(player.inte >= int(STAR_TRAP_INT[param1]))
         {
            addButton(0,"Disarm",this.hollowDisarmTrap,param1).hint("Bypass safely through a high-Intelligence solution.");
         }
         else
         {
            addButtonDisabled(0,"Disarm","Requires " + STAR_TRAP_INT[param1] + " Intelligence.");
         }
         if(player.str >= int(STAR_TRAP_STR[param1]))
         {
            addButton(2,"Smash controls",this.hollowSkillTrap,param1,1).hint("Use raw Strength to disable the dangerous mechanism without taking damage.");
         }
         else
         {
            addButtonDisabled(2,"Smash controls","Requires " + STAR_TRAP_STR[param1] + " Strength.");
         }
         if(player.wis >= int(STAR_TRAP_WIS[param1]))
         {
            addButton(3,"Ward controls",this.hollowSkillTrap,param1,2).hint("Use Wisdom to redirect the mechanism safely.");
         }
         else
         {
            addButtonDisabled(3,"Ward controls","Requires " + STAR_TRAP_WIS[param1] + " Wisdom.");
         }
         addButton(1,"Force passage",this.hollowForceTrap,param1).hint("Take environmental damage and open the passage anyway. Cannot defeat the player outright.");
         addButton(14,"Retreat",this.hollowStarMenu);
      }
      
      private function hollowDisarmTrap(param1:int) : void
      {
         if(param1 != this.nextStarTrapIndex())
         {
            this.hollowContainment();
            return;
         }
         if(player.inte < int(STAR_TRAP_INT[param1]))
         {
            this.hollowTrapMenu(param1);
            return;
         }
         flags[kFLAGS.ZENNI_STAR_TRAPS_DISABLED] = int(flags[kFLAGS.ZENNI_STAR_TRAPS_DISABLED]) | 1 << param1;
         clearOutput();
         if(param1 == 0)
         {
            outputText("You notice the repeated prism alignment, turn the copper collars, and watch the cutting light slip clear of the walkway.");
         }
         else if(param1 == 1)
         {
            outputText("You wait for the silent interval between pressure pulses and synchronize the exhaust valves. The shutters settle closed.");
         }
         else if(param1 == 2)
         {
            outputText("You find the reversed pressure loop, close the spore intake, and send the trapped fluid into the filter instead of the passage.");
         }
         else
         {
            outputText("You find the faulty ground and redirect the charge into an inert crystal sink. The arc lamps go out one by one.");
         }
         outputText("The green containment lamp lights up. The mechanism gives a final quiet click. The passage is safe.\n\n");
         menu();
         addButton(0,"Continue",this.hollowContainment);
         addButton(14,"Leave",explorer.done);
      }
      
      private function hollowSkillTrap(param1:int, param2:int) : void
      {
         if(param1 != this.nextStarTrapIndex())
         {
            this.hollowContainment();
            return;
         }
         if(param2 == 1 && player.str < int(STAR_TRAP_STR[param1]) || param2 == 2 && player.wis < int(STAR_TRAP_WIS[param1]))
         {
            this.hollowTrapMenu(param1);
            return;
         }
         flags[kFLAGS.ZENNI_STAR_TRAPS_DISABLED] = int(flags[kFLAGS.ZENNI_STAR_TRAPS_DISABLED]) | 1 << param1;
         clearOutput();
         if(param2 == 1)
         {
            outputText("You brace against the mounting and wrench the drive shaft loose before the mechanism can fire. The danger stops with a hard metallic crack.\n\n");
         }
         else
         {
            outputText("You follow the energy through the mechanism and give it a safer path. One dangerous channel after another falls quiet.\n\n");
         }
         outputText("A green light comes on above the door. Nothing in the mechanism moves now. You can go through safely.\n\n");
         menu();
         addButton(0,"Continue",this.hollowContainment);
         addButton(14,"Leave",explorer.done);
      }
      
      private function hollowForceTrap(param1:int) : void
      {
         if(param1 != this.nextStarTrapIndex())
         {
            this.hollowContainment();
            return;
         }
         flags[kFLAGS.ZENNI_STAR_TRAPS_DISABLED] = int(flags[kFLAGS.ZENNI_STAR_TRAPS_DISABLED]) | 1 << param1;
         var _loc2_:Number = Number([0.09,0.12,0.16,0.2][param1]);
         var _loc3_:Number = Math.min(Math.max(0,player.HP - 1),Math.max(1,Math.round(player.maxHP() * _loc2_)));
         player.HP = Math.max(1,player.HP - _loc3_);
         statScreenRefresh();
         clearOutput();
         if(param1 == 0)
         {
            outputText("You dash through the slicing lattice, taking shallow but painful cuts before tearing its main lead free.");
         }
         else if(param1 == 1)
         {
            outputText("You throw yourself through the blast doors as scorching jets strike the passage, then tear the control linkage free.");
         }
         else if(param1 == 2)
         {
            outputText("You cross the spore flood under a coating of caustic runoff, then smash the valve that kept it flowing.");
         }
         else
         {
            outputText("The conductor lashes you with a sharp shock. You force yourself forward and pull the crystal relay free before it can fire again.");
         }
         outputText("\n\nYou lose <b>" + Math.round(_loc3_) + " HP</b>, but the way is permanently open. Zenni\'s scrawl on the far side reads: \'That was the <i>less</i> elegant solution, wasn\'t it?\'\n\n");
         menu();
         addButton(0,"Continue",this.hollowContainment);
         addButton(14,"Leave",explorer.done);
      }
      
      private function startCompositeFight(param1:int) : void
      {
         var _loc2_:int = Math.max(0,Math.min(10,int(flags[kFLAGS.ZENNI_STAR_ENCOUNTERS])));
         if(param1 != _loc2_ || this.nextStarTrapIndex() >= 0 || param1 == 10 && flags[kFLAGS.ZENNI_STAR_WARDEN] > 0)
         {
            this.hollowContainment();
            return;
         }
         clearOutput();
         if(param1 == 10)
         {
            outputText("The final chamber is almost silent. A beautiful, empty-eyed face rises above immense coils of hydra flesh. Golden eye-rings twitch beneath demonic horns, and fire pulses through armored scales under ivory wings. The Warden follows your movement by reflex; there is no one inside to reason with.\n\n");
         }
         else
         {
            outputText("The " + ZenniComposite.nameAt(param1) + " thrashes free of its seal. " + ZenniComposite.descriptionAt(param1) + "\n\n");
         }
         spriteSelect(ZenniComposite.spriteAt(param1));
         startCombat(new ZenniComposite(param1));
      }
      
      public function afterCompositeVictory(param1:int, param2:Boolean, param3:Boolean = false) : void
      {
         CoC.instance.inCombat = false;
         player.clearStatuses(false);
         statScreenRefresh();
         clearOutput();
         if(param3)
         {
            outputText("The projected creature loses its shape and dissolves into harmless light. The original containment records and one-time reward remain unchanged.\n\n");
            menu();
            addButton(0,"Simulations",this.hollowSimulations);
            addButton(14,"Exit",explorer.done);
            return;
         }
         if(!param2)
         {
            outputText("The creature falls still, then twitches again. It does not understand surrender. The unstable body is already moving, and the chamber will not be safe until the containment is complete.\n\n");
         }
         else if(param1 == 10 && int(flags[kFLAGS.ZENNI_STAR_ENCOUNTERS]) >= 10)
         {
            flags[kFLAGS.ZENNI_STAR_WARDEN] = 1;
            outputText("The Warden\'s halo gives one last flash. Its many-necked body sags, and the last nerve pulses go quiet. Behind the remains, the inner vault seal finally clicks open.\n\n");
         }
         else if(param1 >= 0 && param1 < 10 && param1 == int(flags[kFLAGS.ZENNI_STAR_ENCOUNTERS]))
         {
            flags[kFLAGS.ZENNI_STAR_ENCOUNTERS] = param1 + 1;
            outputText("The creature\'s mismatched organs stop working together. Its body collapses into inert residue, and the next containment lamp turns green.\n\n");
         }
         menu();
         addButton(0,"Continue",this.hollowContainment);
         addButton(14,"Exit",explorer.done);
      }
      
      public function afterCompositeDefeat(param1:Boolean = false) : void
      {
         CoC.instance.inCombat = false;
         player.clearStatuses(false);
         player.HP = Math.max(1,Math.round(player.maxHP() * 0.3));
         statScreenRefresh();
         clearOutput();
         outputText(param1 ? "The projector cuts power before the copy can finish you. The image vanishes. You are hurt, but alive, and the original dungeon progress has not changed.\n\n" : "The emergency wards drag you out before the composite can finish the attack. A mechanical stretcher carries you toward the stairs. On the wall is Zenni\'s handwriting: \"Redundant safeguards. Told you they mattered.\"\n\n");
         menu();
         addButton(0,"Regroup",this.hollowStarMenu);
         addButton(14,"Exit",explorer.done);
      }
      
      private function innerSanctuary() : void
      {
         if(flags[kFLAGS.ZENNI_STAR_WARDEN] == 0)
         {
            this.hollowContainment();
            return;
         }
         clearOutput();
         outputText("Beyond the secured habitats and disabled traps lies a quiet vault. The masonry is ancient, but the reinforcing braces bear Zenni\'s workmanship. An attunement core rests inside a lead-lined case labeled EXTERNAL USE ONLY.\n\n");
         if(flags[kFLAGS.ZENNI_STAR_REWARD] == 0)
         {
            outputText("Beside it lies a page from Zenni\'s private research notebook: \"Hollow Star Concordance. May stabilize an ordinary living body. Do not test on my own body until its interaction with Phoenix Rebirth and the soul-anchors is understood. Begin with inert tissue and verify the safeguards.\" A second line records the unresolved variables in her compact handwriting.\n\n");
         }
         else
         {
            outputText("The Concordance case is empty, its one-of-a-kind core already claimed.\n\n");
         }
         if(flags[PHYL_DESTROYED_PRE] > 0 && flags[MET] == 0 || flags[BETRAYED] > 0)
         {
            outputText("The adjacent soul-anchor frame lies empty and cracked.\n\n");
            menu();
            if(flags[kFLAGS.ZENNI_STAR_REWARD] == 0)
            {
               addButton(0,"Claim core",this.claimStarReward);
            }
            addButton(1,"Hall",this.hollowStarMenu);
            return;
         }
         if(flags[REVEAL] > 0 || flags[MET] == 0)
         {
            outputText("A separate, many-faceted crystal hangs inside an intricate copper frame. Its filaments pulse softly. This is Zenni\'s private phylactery, not the Concordance.\n\n");
            menu();
            if(flags[kFLAGS.ZENNI_STAR_REWARD] == 0)
            {
               addButton(0,"Claim core",this.claimStarReward);
            }
            addButton(1,"Phylactery",this.examinePhylactery);
            addButton(2,"Hall",this.hollowStarMenu);
         }
         else
         {
            outputText("A reinforced door conceals another apparatus. It stays locked until Zenni chooses to explain it through her research.\n\n");
            menu();
            if(flags[kFLAGS.ZENNI_STAR_REWARD] == 0)
            {
               addButton(0,"Claim core",this.claimStarReward);
            }
            addButton(1,"Hall",this.hollowStarMenu);
         }
      }
      
      private function claimStarReward() : void
      {
         if(flags[kFLAGS.ZENNI_STAR_WARDEN] == 0 || flags[kFLAGS.ZENNI_STAR_REWARD] != 0)
         {
            this.innerSanctuary();
            return;
         }
         flags[kFLAGS.ZENNI_STAR_REWARD] = 1;
         clearOutput();
         outputText("You lift the core from its insulated case. A tiny point of light bends inward behind the facets, like a star seen through deep water. Zenni\'s private research card lists a possible stabilizing effect on ordinary living tissue, then warns that Phoenix Rebirth and the soul-anchor system make her own body an unsuitable test case. The compatibility question is still open.\n\n");
         inventory.takeItem(consumables.HS_CONC,this.innerSanctuary,this.starRewardAbandoned);
      }
      
      private function starRewardAbandoned() : void
      {
         flags[kFLAGS.ZENNI_STAR_REWARD] = 0;
         clearOutput();
         outputText("There is no room to carry the Concordance. You return it to its insulated case, where the light inside continues its quiet pulse.\n\n");
         menu();
         addButton(0,"Back to vault",this.innerSanctuary);
      }
      
      private function examinePhylactery() : void
      {
         clearOutput();
         outputText("The crystal sends a faint pulse through its frame. It is too regular to be a heartbeat, almost like a quiet signal checking whether someone has returned. Beneath it are three words: Return. Reconstruct. Remember.\n\n");
         menu();
         addButton(0,"Break it",this.confirmPhylactery);
         addButton(1,"Leave intact",this.innerSanctuary);
      }
      
      private function confirmPhylactery() : void
      {
         clearOutput();
         outputText("The crystal catches the light as your hand moves toward it. Someone built this as a safeguard. Breaking it would be deliberate.\n\n");
         menu();
         addButton(0,"Destroy",this.destroyPhylacteryScene);
         addButton(1,"Leave it",this.examinePhylactery);
      }
      
      private function destroyPhylacteryScene() : void
      {
         var _loc1_:Boolean = flags[MET] > 0 && flags[BETRAYED] <= 0;
         this.destroyPhylactery();
         if(_loc1_ && flags[BETRAYED] > 0)
         {
            this.betrayalConfrontation();
            return;
         }
         clearOutput();
         if(flags[BETRAYED] > 0)
         {
            if(_loc1_)
            {
               outputText("The crystal shatters. Zenni stops so abruptly one of her hands catches the doorframe. She looks at the pieces, then at you. None of her six eyes look away.\n\n");
               outputText("\"You knew what that was.\" The words come out quietly. Then her wings rise, filling the passage with heat. \"Do not follow me. Do not come looking for an apology to fix it.\"\n\n");
               outputText("She vanishes through a side passage. Behind her, the broken frame gives one last click and goes dark.\n\n");
            }
            else
            {
               outputText("The crystal splinters across the floor. The filaments inside its frame fall slack, and somewhere in the wall a bell rings once.\n\n");
               outputText("One of Zenni\'s soul-anchors is gone. She will know it was deliberate.\n\n");
            }
         }
         else
         {
            outputText("The crystal crumbles into pale dust. The frame lets out a long hiss as its last energy fades. Far away, whoever made it is still alive.\n\n");
         }
         menu();
         addButton(0,"Leave",explorer.done);
      }
      
      private function betrayedEntrance() : void
      {
         this.betrayalConfrontation();
      }
      
      public function destroyPhylactery() : void
      {
         if(flags[BETRAYED] > 0)
         {
            return;
         }
         if(flags[MET] > 0)
         {
            flags[BETRAYED] = 1;
            flags[FOLLOWER] = 0;
            this.removeFromTeam();
         }
         else
         {
            flags[PHYL_DESTROYED_PRE] = 1;
         }
      }
      
      private function betrayalConfrontation() : void
      {
         spriteSelect(this.isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
         clearOutput();
         var _loc1_:int = int(flags[LAB_CONFRONTATIONS]);
         flags[LAB_CONFRONTATIONS] = _loc1_ + 1;
         if(_loc1_ == 0)
         {
            outputText("A door opens behind you. Zenni stands in the passage, six eyes fixed on you, all four hands empty. \"You came back.\"\n\n");
            outputText("She steps around the bench. \"You went somewhere private. Somewhere I trusted you not to break into. And then you broke the anchor.\"\n\n");
            outputText("\"Did you think that would make me mortal?\" Her claws slide free. \"That was one anchor. There are others, and backups for those. You destroyed a safeguard, not my chance to survive.\" She stares directly at you. \"You destroyed the part where I trusted you.\"\n\n");
            outputText("Fire crawls along the edges of her wings. \"I told you what the Queen did. What Phoenix Tower did. I told you because I thought you would understand why nobody gets to choose this for me.\" Her voice rises. \"And you did it anyway. I am not frightened of you. I am furious.\"\n\n");
            outputText("\"I know exactly how easily a body can die. They made sure of that.\" She flexes her lower hands and forces them open. \"I made plans for that possibility long before you arrived. I did not share every safeguard with you, because trusting someone does not mean handing them a way to destroy you.\"\n\n");
            outputText("Her gaze catches on the bench where you used to stand while she showed you new sketches. \"I remember you being here. Asking questions. Telling me when something sounded ridiculous.\" She looks back at you. \"I thought I could be excited about things around you without wondering what you would do with what I told you.\"\n\n");
            outputText("\"You did not defeat immortality. You broke one machine and proved you were willing to hurt me.\" She spreads her wings across the passage. \"I will not ask you to understand now. Fight me, or try to run. But do not stand there expecting me to forget.\"\n\n");
         }
         else if(_loc1_ % 3 == 1)
         {
            outputText("The laboratory lights come on one after another. Zenni is waiting beside the locked stair with a closed notebook in her hands.\n\n");
            outputText("\"Again?\" She lays the notebook down. \"Time has not made me forget your face over that broken crystal.\" Her wings spread. \"Leave while you can, or fight.\"\n\n");
         }
         else if(_loc1_ % 3 == 2)
         {
            outputText("A latch clicks behind you. Zenni looks up from her desk; the exhaustion leaves her face as soon as she recognizes you.\n\n");
            outputText("\"I used to look forward to seeing you in that doorway.\" She sounds surprised to hear herself say it. Her claws extend. \"That is not going to happen again.\"\n\n");
         }
         else
         {
            outputText("Zenni sets down the instrument she was working on and turns toward you without asking why you are here.\n\n");
            outputText("\"I made more safeguards after you left.\" She gives you a sharp look. \"You understand what that means, I hope. So. What are you going to do?\"\n\n");
         }
         menu();
         addButton(0,"Fight",this.startBetrayalCombat);
         addButton(1,"Run",this.attemptBetrayalEscape).hint("Escape only if you are faster than Zenni.");
      }
      
      public function startBetrayalSleepAmbush() : Boolean
      {
         var _loc1_:Number = NaN;
         if(flags[BETRAYED] <= 0 || flags[SLEEP_AMBUSH_DONE] > 0)
         {
            return false;
         }
         flags[SLEEP_AMBUSH_DONE] = 1;
         this.sleepAmbushCombat = true;
         spriteSelect(this.isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
         clearOutput();
         outputText("At last you lie down. Camp noises fade, one by one, until all you can hear is the wind worrying the canvas.\n\n");
         outputText("Something shifts beside the bedroll. A claw tears through the place your throat occupied a moment earlier. You roll clear as fire races over the bedding.\n\n");
         outputText("Zenni stands beyond the burning bedroll. All four hands shake, but her six eyes stay fixed on you. \"You went to sleep,\" she says. \"You did that to me, and then you slept.\"\n\n");
         outputText("Her wings flare. \"I have not.\" She attacks before you can answer.\n\n");
         startCombat(new ZenniBoss());
         if(player.HP > player.minHP() + 1)
         {
            _loc1_ = Math.max(1,Math.round(player.maxHP() * 0.12));
            player.HP = Math.max(player.minHP() + 1,player.HP - _loc1_);
            statScreenRefresh();
         }
         return true;
      }
      
      private function startBetrayalCombat() : void
      {
         this.sleepAmbushCombat = false;
         clearOutput();
         outputText("Zenni moves before you finish taking your stance. Her claws are out, and this time the attack is meant to kill.\n\n");
         startCombat(new ZenniBoss());
      }
      
      private function attemptBetrayalEscape() : void
      {
         var _loc1_:ZenniBoss = new ZenniBoss();
         clearOutput();
         if(player.spe > _loc1_.spe)
         {
            outputText("You run while the passage is still open. Zenni strikes the wall where you stood, then stops at the threshold. Her eyes follow you into the dark. \"Keep going. Do not mistake this for forgiveness.\" You get away, for now.\n\n");
            menu();
            addButton(0,"Continue",explorer.done);
         }
         else
         {
            outputText("You turn for the exit. Zenni is already there, wings spread across the passage. \"No. You do not get to decide when this stops.\" She attacks.\n\n");
            this.sleepAmbushCombat = false;
            startCombat(_loc1_);
         }
      }
   }
}

