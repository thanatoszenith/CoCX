package classes
{
   import classes.BodyParts.Antennae;
   import classes.BodyParts.Arms;
   import classes.BodyParts.Beard;
   import classes.BodyParts.Ears;
   import classes.BodyParts.Eyes;
   import classes.BodyParts.Face;
   import classes.BodyParts.Hair;
   import classes.BodyParts.Horns;
   import classes.BodyParts.LowerBody;
   import classes.BodyParts.Skin;
   import classes.BodyParts.Tail;
   import classes.BodyParts.Tongue;
   import classes.BodyParts.Wings;
   import classes.GlobalFlags.kFLAGS;
   import classes.IMutations.IMutationsLib;
   import classes.Items.ArmorLib;
   import classes.Items.ConsumableLib;
   import classes.Items.DynamicItems;
   import classes.Items.HeadJewelryLib;
   import classes.Items.IELib;
   import classes.Items.JewelryLib;
   import classes.Items.NecklaceLib;
   import classes.Items.ShieldLib;
   import classes.Items.UndergarmentLib;
   import classes.Items.UseableLib;
   import classes.Items.WeaponLib;
   import classes.Items.WeaponRangeLib;
   import classes.Items.Weapons.HuntsmansCane;
   import classes.Races.HumanRace;
   import classes.Scenes.Areas.Caves.Matango;
   import classes.Scenes.Areas.DeepSea.JuvenileAbyssalShark;
   import classes.Scenes.Areas.Forest.Alraune;
   import classes.Scenes.Areas.Ocean.UnderwaterSharkGirl;
   import classes.Scenes.Areas.Ocean.UnderwaterSharkGirlsPack;
   import classes.Scenes.Areas.Ocean.UnderwaterTigersharkGirl;
   import classes.Scenes.Camp.TrainingDummy;
   import classes.Scenes.Combat.CombatAbilities;
   import classes.Scenes.Combat.CombatAbility;
   import classes.Scenes.Dungeons.DenOfDesire.HeroslayerOmnibus;
   import classes.Scenes.Dungeons.DungeonAbstractContent;
   import classes.Scenes.Dungeons.Factory.OmnibusOverseer;
   import classes.Scenes.Dungeons.Factory.SecretarialSuccubus;
   import classes.Scenes.Dungeons.TwilightGrove.LadyRafflesia;
   import classes.Scenes.NPCs.ChiChi;
   import classes.Scenes.Places.Boat.Marae;
   import classes.Scenes.Quests.UrtaQuest.MilkySuccubus;
   import classes.Scenes.SceneLib;
   import classes.StatusEffects.VampireThirstEffect;
   import classes.internals.ChainedDrop;
   import classes.internals.RandomDrop;
   import classes.internals.Utils;
   import classes.internals.WeightedDrop;
   import coc.view.ButtonData;
   import flash.utils.getQualifiedClassName;
   
   public class Monster extends Creature
   {
      
      public var bonusHP:Number = 0;
      
      public var bonusLust:Number = 0;
      
      public var bonusSoulforce:Number = 0;
      
      public var bonusWrath:Number = 0;
      
      public var bonusMana:Number = 0;
      
      protected var bonusAscStr:Number = 0;
      
      protected var bonusAscTou:Number = 0;
      
      protected var bonusAscSpe:Number = 0;
      
      protected var bonusAscInt:Number = 0;
      
      protected var bonusAscWis:Number = 0;
      
      protected var bonusAscLib:Number = 0;
      
      protected var bonusAscSen:Number = 0;
      
      protected var bonusAscMaxHP:Number = 0;
      
      private var _long:String = "<b>You have encountered something uninitialized. Please report this as a bug</b>.";

      private var basicAttackTargetedFamily:Boolean = false;
      
      public var plural:Boolean = false;
      
      public var flyer:Boolean = false;
      
      public var digger:Boolean = false;
      
      public var aquatic:Boolean = false;
      
      public var rangeuser:Boolean = false;
      
      public var magicuser:Boolean = false;
      
      public var soulforceuser:Boolean = false;
      
      public var psychicuser:Boolean = false;
      
      public var meleemultiatks:Number = 1;
      
      public var imageName:String = "";
      
      public var lustVuln:Number = 1;
      
      public var special1:Function = null;
      
      public var special2:Function = null;
      
      public var special3:Function = null;
      
      public var resoluteBuffDuration:int = 2;
      
      public var abilities:Array = [];
      
      public var pronoun1:String = "";
      
      public var pronoun2:String = "";
      
      public var pronoun3:String = "";
      
      private var _drop:RandomDrop = new ChainedDrop();
      
      public var noFetishDrop:Boolean = false;
      
      public var randomDropChance:Number = 0;
      
      public var randomDropParams:Object;
      
      private var _checkCalled:Boolean = false;
      
      public var checkError:String = "";
      
      public var initsCalled:Object = {
         "a":false,
         "short":false,
         "long":false,
         "genitals":false,
         "breasts":false,
         "tallness":false,
         "str_tou_spe_inte":false,
         "wis_lib_sens_cor":false,
         "drop":false
      };
      
      protected const NO_DROP:WeightedDrop = new WeightedDrop();
      
      public var onDefeated:Function = null;
      
      public var onWon:Function = null;
      
      public var onPcRunAttempt:Function = null;
      
      public function Monster()
      {
         super();
      }
      
      protected static function showStatDown(param1:String) : void
      {
         CoC.instance.mainViewManager.showStatDown(param1);
      }
      
      protected function silly() : Boolean
      {
         return EngineCore.silly();
      }
      
      protected function get sceneHunter() : SceneHunter
      {
         return CoC.instance.gameSettings.sceneHunter_inst;
      }
      
      final protected function get player() : Player
      {
         return game.player;
      }
      
      final protected function get pc() : PlayerController
      {
         return game.playerController;
      }
      
      public function newGamePlusMod() : int
      {
         return this.player.newGamePlusMod();
      }
      
      final protected function outputText(param1:String, param2:Boolean = false) : void
      {
         if(param2)
         {
            EngineCore.clearOutputTextOnly();
         }
         EngineCore.outputText(param1);
      }
      
      final protected function cleanupAfterCombat() : void
      {
         SceneLib.combat.cleanupAfterCombatImpl();
      }
      
      final protected function statScreenRefresh() : void
      {
         EngineCore.statScreenRefresh();
      }
      
      final protected function doNext(param1:Function, ... rest) : void
      {
         EngineCore.doNext.apply(null,[param1].concat(rest));
      }
      
      final protected function combatParry() : Boolean
      {
         return SceneLib.combat.combatParry();
      }
      
      final protected function combatParry2() : Number
      {
         return SceneLib.combat.combatParry2();
      }
      
      final protected function combatBlock(param1:Boolean = false) : Boolean
      {
         return SceneLib.combat.combatBlock(param1);
      }
      
      final protected function combatBlock2() : Number
      {
         return SceneLib.combat.combatBlock2();
      }
      
      protected function get consumables() : ConsumableLib
      {
         return game.consumables;
      }
      
      protected function get useables() : UseableLib
      {
         return game.useables;
      }
      
      protected function get weapons() : WeaponLib
      {
         return game.weapons;
      }
      
      protected function get weaponsrange() : WeaponRangeLib
      {
         return game.weaponsrange;
      }
      
      protected function get shields() : ShieldLib
      {
         return game.shields;
      }
      
      protected function get armors() : ArmorLib
      {
         return game.armors;
      }
      
      protected function get headjewelries() : HeadJewelryLib
      {
         return game.headjewelries;
      }
      
      protected function get necklaces() : NecklaceLib
      {
         return game.necklaces;
      }
      
      protected function get jewelries() : JewelryLib
      {
         return game.jewelries;
      }
      
      protected function get undergarments() : UndergarmentLib
      {
         return game.undergarments;
      }
      
      protected function get inDungeon() : Boolean
      {
         return DungeonAbstractContent.inDungeon;
      }
      
      protected function set inDungeon(param1:Boolean) : void
      {
         DungeonAbstractContent.inDungeon = param1;
      }
      
      public function get long() : String
      {
         return this._long;
      }
      
      public function set long(param1:String) : void
      {
         this.initsCalled.long = true;
         this._long = param1;
      }
      
      public function get Pronoun1() : String
      {
         if(this.pronoun1 == "")
         {
            return "";
         }
         return this.pronoun1.substr(0,1).toUpperCase() + this.pronoun1.substr(1);
      }
      
      public function get Pronoun2() : String
      {
         if(this.pronoun2 == "")
         {
            return "";
         }
         return this.pronoun2.substr(0,1).toUpperCase() + this.pronoun2.substr(1);
      }
      
      public function get Pronoun3() : String
      {
         if(this.pronoun3 == "")
         {
            return "";
         }
         return this.pronoun3.substr(0,1).toUpperCase() + this.pronoun3.substr(1);
      }
      
      public function get drop() : RandomDrop
      {
         return this._drop;
      }
      
      public function set drop(param1:RandomDrop) : void
      {
         this._drop = param1;
         this.initedDrop = true;
      }
      
      public function interceptPlayerAbility(param1:CombatAbility) : Boolean
      {
         return false;
      }
      
      public function postPlayerAbility(param1:CombatAbility, param2:Boolean = true) : void
      {
      }
      
      override protected function maxHP_base() : Number
      {
         var _loc1_:Number = 100 + this.level * 30 + this.bonusHP;
         var _loc2_:Number = 0;
         if(hasPerk(PerkLib.IcyFlesh))
         {
            _loc2_ += this.inte;
         }
         else if(hasPerk(PerkLib.HaltedVitals))
         {
            _loc2_ += this.lib;
         }
         else
         {
            _loc2_ += this.tou;
         }
         _loc1_ += _loc2_;
         if(_loc2_ >= 21)
         {
            _loc1_ += _loc2_ * 2;
         }
         if(_loc2_ >= 41)
         {
            _loc1_ += _loc2_ * 3;
         }
         if(_loc2_ >= 61)
         {
            _loc1_ += _loc2_ * 4;
         }
         if(_loc2_ >= 81)
         {
            _loc1_ += _loc2_ * 5;
         }
         var _loc3_:Number = 6;
         var _loc4_:Number = 101;
         while(_loc4_ >= 4999951)
         {
            if(_loc2_ < _loc4_)
            {
               break;
            }
            _loc1_ += _loc2_ * _loc3_;
            _loc3_ += 2;
            _loc4_ += 50;
         }
         _loc1_ += this.bonusAscMaxHP * this.newGamePlusMod();
         if(hasPerk(PerkLib.TankI))
         {
            if(this is TrainingDummy)
            {
               _loc1_ += _loc2_ * 6000 * (1 + this.newGamePlusMod());
            }
            else
            {
               _loc1_ += _loc2_ * 12 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.GoliathI))
         {
            if(this is TrainingDummy)
            {
               _loc1_ += this.str * 4000 * (1 + this.newGamePlusMod());
            }
            else
            {
               _loc1_ += this.str * 8 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.CheetahI))
         {
            if(this is TrainingDummy)
            {
               _loc1_ += this.spe * 2000 * (1 + this.newGamePlusMod());
            }
            else
            {
               _loc1_ += this.spe * 4 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.SeducerResilience))
         {
            if(this is TrainingDummy)
            {
               _loc1_ += this.lib * 6000 * (1 + this.newGamePlusMod());
               _loc1_ += this.sens * 6000 * (1 + this.newGamePlusMod());
            }
            else
            {
               _loc1_ += this.lib * 12 * (1 + this.newGamePlusMod());
               _loc1_ += this.sens * 12 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.JobGuardian))
         {
            _loc1_ += 120;
         }
         if(hasPerk(PerkLib.FleshBodyVoLApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc1_ += 1000 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc1_ += 1000 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc1_ += 1000 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodyVoLWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc1_ += 2000 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc1_ += 2000 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc1_ += 2000 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodyVoLElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc1_ += 3000 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc1_ += 3000 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc1_ += 3000 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodyVoLOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc1_ += 4000 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc1_ += 4000 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc1_ += 4000 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodyVoLTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc1_ += 5000 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodyApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc1_ += 400 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc1_ += 400 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc1_ += 400 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodyWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc1_ += 800 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc1_ += 800 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc1_ += 800 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodyElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc1_ += 1200 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc1_ += 1200 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc1_ += 1200 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodyOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc1_ += 1600 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc1_ += 1600 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc1_ += 1600 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodyTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc1_ += 2000 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.HclassHeavenTribulationSurvivor))
         {
            _loc1_ += 150 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.GclassHeavenTribulationSurvivor))
         {
            _loc1_ += 225 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.FclassHeavenTribulationSurvivor))
         {
            _loc1_ += 300 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.FFclassHeavenTribulationSurvivor))
         {
            _loc1_ += 375 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.EclassHeavenTribulationSurvivor))
         {
            _loc1_ += 450 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.ShieldWielder))
         {
            _loc1_ *= 1.2;
         }
         if(hasPerk(PerkLib.EnemyHugeType))
         {
            _loc1_ *= 1.5;
         }
         if(hasPerk(PerkLib.EnemyGigantType))
         {
            _loc1_ *= 2.25;
         }
         if(hasPerk(PerkLib.EnemyColossalType))
         {
            _loc1_ *= 3;
         }
         if(hasPerk(PerkLib.EnemyGroupType))
         {
            _loc1_ *= 5;
         }
         if(hasPerk(PerkLib.EnemyLargeGroupType))
         {
            _loc1_ *= 10;
         }
         if(hasPerk(PerkLib.Enemy300Type))
         {
            _loc1_ *= 15;
         }
         if((hasPerk(PerkLib.EnemyEliteType) || hasPerk(PerkLib.EnemyChampionType) || hasPerk(PerkLib.EnemyBossType)) && flags[kFLAGS.BOSS_CHAMPION_ELITE_SCALING] > 0)
         {
            if(hasPerk(PerkLib.EnemyEliteType))
            {
               _loc1_ *= flags[kFLAGS.BOSS_CHAMPION_ELITE_SCALING] * 1.25;
            }
            if(hasPerk(PerkLib.EnemyChampionType))
            {
               _loc1_ *= flags[kFLAGS.BOSS_CHAMPION_ELITE_SCALING] * 2.5;
            }
            if(hasPerk(PerkLib.EnemyBossType))
            {
               _loc1_ *= flags[kFLAGS.BOSS_CHAMPION_ELITE_SCALING] * 5;
            }
         }
         if(hasPerk(PerkLib.EnemyTrueDemon))
         {
            _loc1_ *= 0.5;
         }
         _loc1_ *= this.stats_multi_based_on_misc();
         if(this.level < 9)
         {
            if(hasPerk(PerkLib.EnemyForBeginnersType))
            {
               _loc1_ *= 0.1;
            }
            else
            {
               _loc1_ *= 0.6;
            }
         }
         _loc1_ = Math.round(_loc1_);
         if(_loc1_ < 130 + 10 * this.level * (flags[kFLAGS.PRIMARY_DIFFICULTY] + 1) + 100 * this.newGamePlusMod())
         {
            _loc1_ = 130 + 10 * this.level * (flags[kFLAGS.PRIMARY_DIFFICULTY] + 1) + 100 * this.newGamePlusMod();
         }
         return _loc1_;
      }
      
      private function maxHPmult() : Number
      {
         var _loc1_:Number = 1;
         if(hasPerk(PerkLib.RefinedBodyI))
         {
            _loc1_ += 0.05 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.LimitBreakerBody1stStage))
         {
            _loc1_ += 0.05;
         }
         if(hasPerk(PerkLib.LimitBreakerBody2ndStage))
         {
            _loc1_ += 0.1;
         }
         if(hasPerk(PerkLib.LimitBreakerBody3rdStage))
         {
            _loc1_ += 0.15;
         }
         if(hasPerk(PerkLib.DeityJobMunchkin))
         {
            _loc1_ += 0.2;
         }
         if(statusEffectv2(StatusEffects.SaiyanNumber1a) > 0)
         {
            _loc1_ += statusEffectv2(StatusEffects.SaiyanNumber1a);
         }
         if(statusEffectv2(StatusEffects.SaiyanNumber2a) > 0)
         {
            _loc1_ += statusEffectv2(StatusEffects.SaiyanNumber2a);
         }
         if(statusEffectv2(StatusEffects.SaiyanNumber3a) > 0)
         {
            _loc1_ += statusEffectv2(StatusEffects.SaiyanNumber3a);
         }
         return _loc1_;
      }
      
      override public function maxHP() : Number
      {
         return Math.round(this.maxHP_base() * this.maxHPmult());
      }
      
      override public function maxOverHP() : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc1_:Number = this.maxHP();
         var _loc2_:Number = 1;
         if(hasPerk(PerkLib.HiddenJobBloodDemon))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.WayOfTheBlood))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.BloodDemonToughness))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.MyBloodForBloodPuppies))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.YourPainMyPower))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.BloodDemonIntelligence))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.BloodDemonWisdom))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.MunchkinAtWork))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.OverMaxHP))
         {
            if(hasPerk(PerkLib.Enemy300Type))
            {
               _loc2_ += 0.15 * perkv1(PerkLib.OverMaxHP);
            }
            else if(hasPerk(PerkLib.EnemyLargeGroupType))
            {
               _loc2_ += 0.1 * perkv1(PerkLib.OverMaxHP);
            }
            else if(hasPerk(PerkLib.EnemyGroupType))
            {
               _loc2_ += 0.05 * perkv1(PerkLib.OverMaxHP);
            }
            else
            {
               _loc2_ += 0.01 * perkv1(PerkLib.OverMaxHP);
            }
         }
         if(hasPerk(PerkLib.EnemyEliteType))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.EnemyChampionType))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.EnemyBossType))
         {
            _loc2_ += 0.15;
         }
         if(hasPerk(PerkLib.SPSurvivalTrainingX))
         {
            _loc3_ = perkv1(PerkLib.SPSurvivalTrainingX) * 10;
            _loc4_ = Math.round((level - 1) / 3);
            if(_loc4_ > _loc3_)
            {
               _loc4_ = _loc3_;
            }
            _loc2_ += this.maxHP() * 0.01 * _loc4_;
         }
         if(hasPerk(PerkLib.FleshBodyVoLApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc2_ += 0.01;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc2_ += 0.01;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc2_ += 0.01;
            }
         }
         if(hasPerk(PerkLib.FleshBodyVoLWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc2_ += 0.02;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc2_ += 0.02;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc2_ += 0.02;
            }
         }
         if(hasPerk(PerkLib.FleshBodyVoLElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc2_ += 0.03;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc2_ += 0.03;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc2_ += 0.03;
            }
         }
         if(hasPerk(PerkLib.FleshBodyVoLOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc2_ += 0.04;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc2_ += 0.04;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc2_ += 0.04;
            }
         }
         if(perkv1(IMutationsLib.LizanMarrowIM) >= 4)
         {
            _loc2_ += 0.1;
         }
         if(perkv1(IMutationsLib.FerasBirthrightIM) >= 4)
         {
            _loc2_ += 0.2;
         }
         if(perkv1(IMutationsLib.HumanBonesIM) >= 4)
         {
            _loc2_ += 0.1;
         }
         if(perkv1(IMutationsLib.DrakeBonesIM) >= 4)
         {
            _loc2_ += 0.25;
         }
         if(hasStatusEffect(StatusEffects.CrimsonOverflowImperfect))
         {
            _loc2_ += 0.1;
         }
         if(hasStatusEffect(StatusEffects.CrimsonOverflow))
         {
            _loc2_ += 0.05 * statusEffectv1(StatusEffects.CrimsonOverflow);
         }
         _loc1_ *= _loc2_;
         if(hasStatusEffect(StatusEffects.CorpseExplosion))
         {
            _loc1_ *= 1 - 0.01 * statusEffectv1(StatusEffects.CorpseExplosion);
         }
         if(hasStatusEffect(StatusEffects.CombatWounds))
         {
            _loc1_ *= 1 - 0.01 * statusEffectv1(StatusEffects.CombatWounds);
         }
         return Math.round(_loc1_);
      }
      
      override public function minHP() : Number
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc1_:Number = 0;
         if(hasPerk(PerkLib.Diehard))
         {
            _loc1_ -= this.maxHP() * 0.02;
            _loc1_ -= 600 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(hasPerk(PerkLib.ImprovedDiehard))
         {
            _loc1_ -= this.maxHP() * 0.04;
            _loc1_ -= 1200 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(hasPerk(PerkLib.GreaterDiehard))
         {
            _loc1_ -= this.maxHP() * 0.06;
            _loc1_ -= 1800 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(hasPerk(PerkLib.EpicDiehard))
         {
            _loc1_ -= this.maxHP() * 0.08;
            _loc1_ -= 2400 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(perkv1(IMutationsLib.LizanMarrowIM) >= 3)
         {
            _loc1_ -= this.maxHP() * 0.05;
         }
         if(perkv1(IMutationsLib.LizanMarrowIM) >= 4)
         {
            _loc1_ -= this.maxHP() * 0.05;
         }
         if(perkv1(IMutationsLib.OrcAdrenalGlandsIM) >= 1)
         {
            _loc1_ -= this.maxHP() * 0.01;
         }
         if(perkv1(IMutationsLib.OrcAdrenalGlandsIM) >= 2)
         {
            _loc1_ -= this.maxHP() * 0.02;
         }
         if(perkv1(IMutationsLib.OrcAdrenalGlandsIM) >= 4)
         {
            _loc1_ -= this.maxHP() * 0.05;
         }
         if(hasPerk(PerkLib.Ferocity))
         {
            _loc1_ -= this.maxHP() * 0.07;
         }
         if(hasPerk(PerkLib.Rage))
         {
            _loc1_ -= this.maxHP() * 0.05;
         }
         if(hasPerk(PerkLib.TooAngryToDie))
         {
            _loc1_ -= this.maxWrath();
         }
         if(hasPerk(PerkLib.DeityJobMunchkin))
         {
            _loc1_ -= str;
            _loc1_ -= tou;
            _loc1_ -= spe;
            _loc1_ -= inte;
            _loc1_ -= wis;
            _loc1_ -= lib;
            _loc1_ -= sens;
         }
         if(hasPerk(PerkLib.DieHardHP))
         {
            if(hasPerk(PerkLib.Enemy300Type))
            {
               _loc1_ -= this.maxHP() * 0.15 * perkv1(PerkLib.DieHardHP);
            }
            else if(hasPerk(PerkLib.EnemyLargeGroupType))
            {
               _loc1_ -= this.maxHP() * 0.1 * perkv1(PerkLib.DieHardHP);
            }
            else if(hasPerk(PerkLib.EnemyGroupType))
            {
               _loc1_ -= this.maxHP() * 0.05 * perkv1(PerkLib.DieHardHP);
            }
            else
            {
               _loc1_ -= this.maxHP() * 0.01 * perkv1(PerkLib.DieHardHP);
            }
         }
         if(hasPerk(PerkLib.EnemyEliteType))
         {
            _loc1_ -= this.maxHP() * 0.025;
            _loc1_ -= 750 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(hasPerk(PerkLib.EnemyChampionType))
         {
            _loc1_ -= this.maxHP() * 0.05;
            _loc1_ -= 1500 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(hasPerk(PerkLib.EnemyBossType))
         {
            _loc1_ -= this.maxHP() * 0.075;
            _loc1_ -= 2250 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(hasPerk(PerkLib.SPSurvivalTrainingX))
         {
            _loc2_ = perkv1(PerkLib.SPSurvivalTrainingX) * 10;
            _loc3_ = Math.round((level - 1) / 3);
            if(_loc3_ > _loc2_)
            {
               _loc3_ = _loc2_;
            }
            _loc1_ -= this.maxHP() * 0.01 * _loc3_;
         }
         return Math.round(_loc1_);
      }
      
      public function addHP(param1:Number) : void
      {
         this.HP += param1;
         if(this.HP <= this.minHP())
         {
            this.HP = this.minHP();
         }
         else if(this.HP > this.maxOverHP())
         {
            this.HP = this.maxOverHP();
         }
      }
      
      public function addSoulforce(param1:Number) : void
      {
         this.soulforce += param1;
         if(this.soulforce > this.maxOverSoulforce())
         {
            this.soulforce = this.maxOverSoulforce();
         }
         if(this.soulforce < 0)
         {
            this.soulforce = 0;
         }
      }
      
      public function addMana(param1:Number) : void
      {
         this.mana += param1;
         if(this.mana > this.maxOverMana())
         {
            this.mana = this.maxMana();
         }
         if(this.mana < 0)
         {
            this.mana = 0;
         }
      }
      
      override public function maxLust() : Number
      {
         return Math.round(this.maxLust_base() * maxLust_mult());
      }
      
      override protected function maxLust_base() : Number
      {
         var _loc1_:Number = 100 + this.level * 4;
         if(this.level >= 24)
         {
            _loc1_ += (this.level - 23) * 6;
         }
         if(this.level >= 42)
         {
            _loc1_ += (this.level - 42) * 10;
         }
         if(this.level >= 72)
         {
            _loc1_ += (this.level - 72) * 20;
         }
         if(this.level >= 102)
         {
            _loc1_ += (this.level - 102) * 40;
         }
         if(hasPerk(PerkLib.BasicSelfControl))
         {
            _loc1_ += 45;
         }
         if(hasPerk(PerkLib.HalfStepToImprovedSelfControl))
         {
            _loc1_ += 75;
         }
         if(hasPerk(PerkLib.ImprovedSelfControl))
         {
            _loc1_ += 120;
         }
         if(hasPerk(PerkLib.HalfStepToAdvancedSelfControl))
         {
            _loc1_ += 180;
         }
         if(hasPerk(PerkLib.AdvancedSelfControl))
         {
            _loc1_ += 300;
         }
         if(hasPerk(PerkLib.HalfStepToSuperiorSelfControl))
         {
            _loc1_ += 480;
         }
         if(hasPerk(PerkLib.SuperiorSelfControl))
         {
            _loc1_ += 750;
         }
         if(hasPerk(PerkLib.HalfStepToPeerlessSelfControl))
         {
            _loc1_ += 1050;
         }
         if(hasPerk(PerkLib.PeerlessSelfControl))
         {
            _loc1_ += 1500;
         }
         if(hasPerk(PerkLib.HalfStepToInhumanSelfControl))
         {
            _loc1_ += 2250;
         }
         if(hasPerk(PerkLib.InhumanSelfControl))
         {
            _loc1_ += 3000;
         }
         if(hasPerk(PerkLib.HalfStepToEpicSelfControl))
         {
            _loc1_ += 4500;
         }
         if(hasPerk(PerkLib.EpicSelfControl))
         {
            _loc1_ += 6750;
         }
         if(hasPerk(PerkLib.HalfStepToLegendarySelfControl))
         {
            _loc1_ += 10500;
         }
         if(hasPerk(PerkLib.LegendarySelfControl))
         {
            _loc1_ += 15000;
         }
         if(hasPerk(PerkLib.HalfStepToMythicalSelfControl))
         {
            _loc1_ += 22500;
         }
         if(hasPerk(PerkLib.MythicalSelfControl))
         {
            _loc1_ += 30000;
         }
         if(hasPerk(PerkLib.Mage))
         {
            _loc1_ += 15;
         }
         if(hasPerk(PerkLib.GrandMage))
         {
            _loc1_ += 30;
         }
         if(hasPerk(PerkLib.Archmage))
         {
            _loc1_ += 45;
         }
         if(hasPerk(PerkLib.ArchmageEx))
         {
            _loc1_ += 135;
         }
         if(hasPerk(PerkLib.GrandArchmage))
         {
            _loc1_ += 60;
         }
         if(hasPerk(PerkLib.GrandArchmage2ndCircle))
         {
            _loc1_ += 75;
         }
         if(hasPerk(PerkLib.GrandArchmage3rdCircle))
         {
            _loc1_ += 90;
         }
         if(hasPerk(PerkLib.GreyMageApprentice))
         {
            _loc1_ += 20;
         }
         if(hasPerk(PerkLib.GreyMage))
         {
            _loc1_ += 40;
         }
         if(hasPerk(PerkLib.GreyArchmage))
         {
            _loc1_ += 80;
         }
         if(hasPerk(PerkLib.GrandGreyArchmage))
         {
            _loc1_ += 160;
         }
         if(hasPerk(PerkLib.GrandGreyArchmage2ndCircle))
         {
            _loc1_ += 320;
         }
         if(hasPerk(PerkLib.InhumanDesireI))
         {
            _loc1_ += Math.round(this.lib * 3 * (1 + this.newGamePlusMod()));
         }
         if(hasPerk(PerkLib.JobCourtesan))
         {
            _loc1_ += 60;
         }
         if(hasPerk(PerkLib.JobSeducer))
         {
            _loc1_ += 30;
         }
         if(hasPerk(PerkLib.HclassHeavenTribulationSurvivor))
         {
            _loc1_ += 150 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.GclassHeavenTribulationSurvivor))
         {
            _loc1_ += 225 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.FclassHeavenTribulationSurvivor))
         {
            _loc1_ += 300 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.FFclassHeavenTribulationSurvivor))
         {
            _loc1_ += 375 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.EclassHeavenTribulationSurvivor))
         {
            _loc1_ += 450 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.UnlockArdor))
         {
            _loc1_ += level * 3;
         }
         if(hasPerk(PerkLib.UnlockArdor2ndStage))
         {
            _loc1_ += level * 3;
         }
         if(hasPerk(PerkLib.UnlockArdor3rdStage))
         {
            _loc1_ += level * 3;
         }
         if(hasPerk(PerkLib.UnlockArdor4thStage))
         {
            _loc1_ += level * 3;
         }
         var _loc2_:Number = this.bonusLust;
         if(hasPerk(PerkLib.EnemyGroupType))
         {
            _loc2_ *= 5;
         }
         if(hasPerk(PerkLib.EnemyLargeGroupType))
         {
            _loc2_ *= 10;
         }
         if(hasPerk(PerkLib.Enemy300Type))
         {
            _loc2_ *= 15;
         }
         if(this is TrainingDummy)
         {
            _loc2_ *= 500;
         }
         _loc2_ *= 1 + this.newGamePlusMod();
         _loc1_ += _loc2_;
         var _loc3_:Number = 1;
         if(hasPerk(PerkLib.DemonicDesireI))
         {
            _loc3_ += 0.05 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.LimitBreakerHeart1stStage))
         {
            _loc3_ += 0.05;
         }
         if(hasPerk(PerkLib.LimitBreakerHeart2ndStage))
         {
            _loc3_ += 0.1;
         }
         if(hasPerk(PerkLib.LimitBreakerHeart3rdStage))
         {
            _loc3_ += 0.15;
         }
         if(hasPerk(PerkLib.DeityJobMunchkin))
         {
            _loc3_ += 0.2;
         }
         if(statusEffectv3(StatusEffects.SaiyanNumber1a) > 0)
         {
            _loc3_ += statusEffectv3(StatusEffects.SaiyanNumber1a);
         }
         if(statusEffectv3(StatusEffects.SaiyanNumber2a) > 0)
         {
            _loc3_ += statusEffectv3(StatusEffects.SaiyanNumber2a);
         }
         if(statusEffectv3(StatusEffects.SaiyanNumber3a) > 0)
         {
            _loc3_ += statusEffectv3(StatusEffects.SaiyanNumber3a);
         }
         _loc1_ *= _loc3_;
         _loc1_ *= this.stats_multi_based_on_misc();
         if(this.level < 9)
         {
            if(hasPerk(PerkLib.EnemyForBeginnersType))
            {
               _loc1_ *= 0.1;
            }
            else
            {
               _loc1_ *= 0.6;
            }
         }
         _loc1_ = Math.round(_loc1_);
         if(_loc1_ < 100 + 30 * this.newGamePlusMod())
         {
            _loc1_ = 100 + 30 * this.newGamePlusMod();
         }
         return _loc1_;
      }
      
      override public function maxOverLust() : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc1_:Number = Math.round(this.maxLust_base() * maxLust_mult());
         var _loc2_:Number = 1;
         if(hasPerk(PerkLib.MunchkinAtWork))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.OverMaxLust))
         {
            if(hasPerk(PerkLib.Enemy300Type))
            {
               _loc2_ += 0.15 * perkv1(PerkLib.OverMaxLust);
            }
            else if(hasPerk(PerkLib.EnemyLargeGroupType))
            {
               _loc2_ += 0.1 * perkv1(PerkLib.OverMaxLust);
            }
            else if(hasPerk(PerkLib.EnemyGroupType))
            {
               _loc2_ += 0.05 * perkv1(PerkLib.OverMaxLust);
            }
            else
            {
               _loc2_ += 0.01 * perkv1(PerkLib.OverMaxLust);
            }
         }
         if(hasPerk(PerkLib.EnemyEliteType))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.EnemyChampionType))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.EnemyBossType))
         {
            _loc2_ += 0.15;
         }
         if(hasPerk(PerkLib.SPSurvivalTrainingX))
         {
            _loc3_ = perkv1(PerkLib.SPSurvivalTrainingX) * 10;
            _loc4_ = Math.round((level - 1) / 3);
            if(_loc4_ > _loc3_)
            {
               _loc4_ = _loc3_;
            }
            _loc2_ += 0.01 * _loc4_;
         }
         _loc1_ *= _loc2_;
         return Math.round(_loc1_);
      }
      
      override public function maxFatigue() : Number
      {
         var _loc1_:Number = 100 + this.level * 5;
         if(hasPerk(PerkLib.BasicEndurance))
         {
            _loc1_ += 30;
         }
         if(hasPerk(PerkLib.HalfStepToImprovedEndurance))
         {
            _loc1_ += 50;
         }
         if(hasPerk(PerkLib.ImprovedEndurance))
         {
            _loc1_ += 80;
         }
         if(hasPerk(PerkLib.HalfStepToAdvancedEndurance))
         {
            _loc1_ += 120;
         }
         if(hasPerk(PerkLib.AdvancedEndurance))
         {
            _loc1_ += 200;
         }
         if(hasPerk(PerkLib.HalfStepToSuperiorEndurance))
         {
            _loc1_ += 320;
         }
         if(hasPerk(PerkLib.SuperiorEndurance))
         {
            _loc1_ += 500;
         }
         if(hasPerk(PerkLib.HalfStepToPeerlessEndurance))
         {
            _loc1_ += 700;
         }
         if(hasPerk(PerkLib.PeerlessEndurance))
         {
            _loc1_ += 1000;
         }
         if(hasPerk(PerkLib.HalfStepToInhumanEndurance))
         {
            _loc1_ += 1500;
         }
         if(hasPerk(PerkLib.InhumanEndurance))
         {
            _loc1_ += 2000;
         }
         if(hasPerk(PerkLib.HalfStepToEpicEndurance))
         {
            _loc1_ += 3000;
         }
         if(hasPerk(PerkLib.EpicEndurance))
         {
            _loc1_ += 4500;
         }
         if(hasPerk(PerkLib.HalfStepToLegendaryEndurance))
         {
            _loc1_ += 7000;
         }
         if(hasPerk(PerkLib.LegendaryEndurance))
         {
            _loc1_ += 10000;
         }
         if(hasPerk(PerkLib.HalfStepToMythicalEndurance))
         {
            _loc1_ += 15000;
         }
         if(hasPerk(PerkLib.MythicalEndurance))
         {
            _loc1_ += 20000;
         }
         if(hasPerk(PerkLib.ArchersStaminaI))
         {
            _loc1_ += Math.round(this.spe * (1 + this.newGamePlusMod()));
         }
         if(hasPerk(PerkLib.NaturesSpringI))
         {
            _loc1_ += 20 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.JobHunter))
         {
            _loc1_ += 50;
         }
         if(hasPerk(PerkLib.JobRanger))
         {
            _loc1_ += 5;
         }
         if(hasPerk(PerkLib.PrestigeJobArcaneArcher))
         {
            _loc1_ += 600;
         }
         if(hasPerk(PerkLib.PrestigeJobSoulArcher))
         {
            _loc1_ += 150;
         }
         if(hasPerk(PerkLib.PrestigeJobSeer))
         {
            _loc1_ += 900;
         }
         if(hasPerk(PerkLib.EromancyBeginner))
         {
            _loc1_ += Math.round(this.lib);
         }
         if(hasPerk(PerkLib.EromancyExpert))
         {
            _loc1_ += Math.round(this.lib * 2);
         }
         if(hasPerk(PerkLib.EromancyMaster))
         {
            _loc1_ += Math.round(this.lib * 2);
         }
         if(hasPerk(PerkLib.HclassHeavenTribulationSurvivor))
         {
            _loc1_ += 100 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.GclassHeavenTribulationSurvivor))
         {
            _loc1_ += 150 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.FclassHeavenTribulationSurvivor))
         {
            _loc1_ += 200 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.FFclassHeavenTribulationSurvivor))
         {
            _loc1_ += 250 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.EclassHeavenTribulationSurvivor))
         {
            _loc1_ += 300 * (1 + this.newGamePlusMod());
         }
         var _loc2_:Number = 1;
         if(hasPerk(PerkLib.LimitBreakerHeart1stStage))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.LimitBreakerHeart2ndStage))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.LimitBreakerHeart3rdStage))
         {
            _loc2_ += 0.15;
         }
         if(hasPerk(PerkLib.DeityJobMunchkin))
         {
            _loc2_ += 0.1;
         }
         _loc1_ *= _loc2_;
         _loc1_ *= this.stats_multi_based_on_misc();
         return Math.round(_loc1_);
      }
      
      override public function maxOverFatigue() : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc1_:Number = this.maxSoulforce();
         var _loc2_:Number = 1;
         if(hasPerk(PerkLib.HiddenJobSwordImmortal))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.SwordIntentAura))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.SwordImmortalFirstForm))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.MunchkinAtWork))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.SPMysticalTrainingX))
         {
            _loc3_ = perkv1(PerkLib.SPMysticalTrainingX) * 10;
            _loc4_ = Math.round((level - 1) / 3);
            if(_loc4_ > _loc3_)
            {
               _loc4_ = _loc3_;
            }
            _loc2_ += 0.01 * _loc4_;
         }
         _loc1_ *= _loc2_;
         return Math.round(_loc1_);
      }
      
      override public function maxSoulforce() : Number
      {
         var _loc1_:Number = 5;
         if(perkv1(IMutationsLib.WhiteFacedOneBirthrightIM) >= 3)
         {
            _loc1_ += 5;
         }
         if(perkv1(IMutationsLib.WhiteFacedOneBirthrightIM) >= 4)
         {
            _loc1_ += 5;
         }
         var _loc2_:Number = 50 + this.level * _loc1_ + this.bonusSoulforce * (_loc1_ * 0.4);
         if(hasPerk(PerkLib.JobSoulCultivator))
         {
            _loc2_ += 50;
         }
         if(hasPerk(PerkLib.SoulApprentice))
         {
            _loc2_ += 30;
            if(this.level >= 3)
            {
               _loc2_ += 30;
            }
            if(this.level >= 6)
            {
               _loc2_ += 30;
            }
         }
         if(hasPerk(PerkLib.SoulPersonage))
         {
            if(this.level >= 9)
            {
               _loc2_ += 45;
            }
            if(this.level >= 12)
            {
               _loc2_ += 45;
            }
            if(this.level >= 15)
            {
               _loc2_ += 45;
            }
         }
         if(hasPerk(PerkLib.SoulWarrior))
         {
            if(this.level >= 18)
            {
               _loc2_ += 60;
            }
            if(this.level >= 21)
            {
               _loc2_ += 60;
            }
            if(this.level >= 24)
            {
               _loc2_ += 60;
            }
         }
         if(hasPerk(PerkLib.SoulSprite))
         {
            if(this.level >= 27)
            {
               _loc2_ += 90;
            }
            if(this.level >= 30)
            {
               _loc2_ += 90;
            }
            if(this.level >= 33)
            {
               _loc2_ += 90;
            }
         }
         if(hasPerk(PerkLib.SoulScholar))
         {
            if(this.level >= 36)
            {
               _loc2_ += 120;
            }
            if(this.level >= 39)
            {
               _loc2_ += 120;
            }
            if(this.level >= 42)
            {
               _loc2_ += 120;
            }
         }
         if(hasPerk(PerkLib.SoulGrandmaster))
         {
            if(this.level >= 45)
            {
               _loc2_ += 150;
            }
            if(this.level >= 48)
            {
               _loc2_ += 150;
            }
            if(this.level >= 51)
            {
               _loc2_ += 150;
            }
         }
         if(hasPerk(PerkLib.SoulElder))
         {
            if(this.level >= 54)
            {
               _loc2_ += 210;
            }
            if(this.level >= 57)
            {
               _loc2_ += 210;
            }
            if(this.level >= 60)
            {
               _loc2_ += 210;
            }
            if(this.level >= 63)
            {
               _loc2_ += 210;
            }
         }
         if(hasPerk(PerkLib.InsightfulResourcesI))
         {
            _loc2_ += Math.round(this.wis * _loc1_ * (1 + this.newGamePlusMod()));
         }
         var _loc3_:Number = 1;
         if(hasPerk(PerkLib.DaoistApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc2_ += 50;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc2_ += 50;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc2_ += 50;
            }
            _loc3_ += 0.05;
         }
         if(hasPerk(PerkLib.DaoistWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc2_ += 100;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc2_ += 100;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc2_ += 100;
            }
            _loc3_ += 0.05;
         }
         if(hasPerk(PerkLib.DaoistElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc2_ += 200;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc2_ += 200;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc2_ += 200;
            }
            _loc3_ += 0.1;
         }
         if(hasPerk(PerkLib.DaoistOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc2_ += 300;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc2_ += 300;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc2_ += 300;
            }
            _loc3_ += 0.1;
         }
         if(hasPerk(PerkLib.DaoistTyrantStage))
         {
            _loc3_ += 0.1;
         }
         if(hasPerk(PerkLib.DaoistMDHiFApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc2_ += 125;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc2_ += 125;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc2_ += 125;
            }
            _loc3_ += 0.05;
         }
         if(hasPerk(PerkLib.DaoistMDHiFWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc2_ += 250;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc2_ += 250;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc2_ += 250;
            }
            _loc3_ += 0.05;
         }
         if(hasPerk(PerkLib.DaoistMDHiFElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc2_ += 375;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc2_ += 375;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc2_ += 375;
            }
            _loc3_ += 0.1;
         }
         if(hasPerk(PerkLib.DaoistMDHiFOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc2_ += 500;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc2_ += 500;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc2_ += 500;
            }
            _loc3_ += 0.1;
         }
         if(hasPerk(PerkLib.DaoistMDHiFTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc2_ += 625;
            }
            _loc3_ += 0.1;
         }
         if(hasPerk(PerkLib.DeityJobMunchkin))
         {
            _loc3_ += 0.1;
         }
         if(hasPerk(PerkLib.LimitBreakerSoul1stStage))
         {
            _loc3_ += 0.05;
         }
         if(hasPerk(PerkLib.LimitBreakerSoul2ndStage))
         {
            _loc3_ += 0.1;
         }
         if(hasPerk(PerkLib.LimitBreakerSoul3rdStage))
         {
            _loc3_ += 0.15;
         }
         _loc2_ *= _loc3_;
         _loc2_ *= this.stats_multi_based_on_misc();
         _loc2_ = Math.round(_loc2_);
         if(hasPerk(PerkLib.EnemyTrueDemon) && (!hasPerk(PerkLib.Phylactery) || !hasPerk(PerkLib.EnemyTrueAngel)) || hasPerk(PerkLib.EnemyConstructType) && !hasPerk(PerkLib.Sentience))
         {
            _loc2_ = 0;
         }
         return _loc2_;
      }
      
      override public function maxOverSoulforce() : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc1_:Number = this.maxSoulforce();
         var _loc2_:Number = 1;
         if(hasPerk(PerkLib.HiddenJobSwordImmortal))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.SwordIntentAura))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.SwordImmortalFirstForm))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.MunchkinAtWork))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.SPMysticalTrainingX))
         {
            _loc3_ = perkv1(PerkLib.SPMysticalTrainingX) * 10;
            _loc4_ = Math.round((level - 1) / 3);
            if(_loc4_ > _loc3_)
            {
               _loc4_ = _loc3_;
            }
            _loc2_ += 0.01 * _loc4_;
         }
         _loc1_ *= _loc2_;
         return Math.round(_loc1_);
      }
      
      override public function maxWrath() : Number
      {
         var _loc1_:Number = 500 + this.level * 5 + this.bonusWrath * 5;
         if(hasPerk(PerkLib.WeaponNormalDoubleAttack))
         {
            _loc1_ += 50;
         }
         if(hasPerk(PerkLib.WeaponNormalTripleAttack))
         {
            _loc1_ += 50;
         }
         if(hasPerk(PerkLib.WeaponNormalQuadrupleAttack))
         {
            _loc1_ += 50;
         }
         if(hasPerk(PerkLib.WeaponNormalPentaAttack))
         {
            _loc1_ += 50;
         }
         if(hasPerk(PerkLib.WeaponNormalHexaAttack))
         {
            _loc1_ += 50;
         }
         if(hasPerk(PerkLib.WeaponLargeDoubleAttack))
         {
            _loc1_ += 100;
         }
         if(hasPerk(PerkLib.WeaponLargeTripleAttack))
         {
            _loc1_ += 100;
         }
         if(hasPerk(PerkLib.FeralArmor))
         {
            _loc1_ += 100;
         }
         if(hasPerk(PerkLib.WeaponClawsClawTraining))
         {
            _loc1_ += 100;
         }
         if(hasPerk(PerkLib.WeaponClawsExtraClawAttack))
         {
            _loc1_ += 150;
         }
         if(hasPerk(PerkLib.WeaponClawsMultiClawAttack))
         {
            _loc1_ += 200;
         }
         if(hasPerk(PerkLib.WeaponClawsClawingFlurry))
         {
            _loc1_ += 250;
         }
         if(hasPerk(PerkLib.WeaponClawsSavageRend))
         {
            _loc1_ += 300;
         }
         if(hasPerk(PerkLib.BasicTranquilness))
         {
            _loc1_ += 75;
         }
         if(hasPerk(PerkLib.HalfStepToImprovedTranquilness))
         {
            _loc1_ += 125;
         }
         if(hasPerk(PerkLib.ImprovedTranquilness))
         {
            _loc1_ += 200;
         }
         if(hasPerk(PerkLib.HalfStepToAdvancedTranquilness))
         {
            _loc1_ += 300;
         }
         if(hasPerk(PerkLib.AdvancedTranquilness))
         {
            _loc1_ += 500;
         }
         if(hasPerk(PerkLib.HalfStepToSuperiorTranquilness))
         {
            _loc1_ += 800;
         }
         if(hasPerk(PerkLib.SuperiorTranquilness))
         {
            _loc1_ += 1250;
         }
         if(hasPerk(PerkLib.HalfStepToPeerlessTranquilness))
         {
            _loc1_ += 1750;
         }
         if(hasPerk(PerkLib.PeerlessTranquilness))
         {
            _loc1_ += 2500;
         }
         if(hasPerk(PerkLib.HalfStepToInhumanTranquilness))
         {
            _loc1_ += 3750;
         }
         if(hasPerk(PerkLib.InhumanTranquilness))
         {
            _loc1_ += 5000;
         }
         if(hasPerk(PerkLib.HalfStepToEpicTranquilness))
         {
            _loc1_ += 7500;
         }
         if(hasPerk(PerkLib.EpicTranquilness))
         {
            _loc1_ += 11250;
         }
         if(hasPerk(PerkLib.HalfStepToLegendaryTranquilness))
         {
            _loc1_ += 17500;
         }
         if(hasPerk(PerkLib.LegendaryTranquilness))
         {
            _loc1_ += 25000;
         }
         if(hasPerk(PerkLib.HalfStepToMythicalTranquilness))
         {
            _loc1_ += 37500;
         }
         if(hasPerk(PerkLib.MythicalTranquilness))
         {
            _loc1_ += 50000;
         }
         if(hasPerk(PerkLib.JobSwordsman))
         {
            _loc1_ += 100;
         }
         if(hasPerk(PerkLib.JobBeastWarrior))
         {
            _loc1_ += 100;
         }
         if(hasPerk(PerkLib.JobDervish))
         {
            _loc1_ += 100;
         }
         if(hasPerk(PerkLib.JobWarlord))
         {
            _loc1_ += 100;
         }
         if(hasPerk(PerkLib.JobWarrior))
         {
            _loc1_ += 50;
         }
         if(hasPerk(PerkLib.ImprovedCrinosShape))
         {
            _loc1_ += 200;
         }
         if(hasPerk(PerkLib.GreaterCrinosShape))
         {
            _loc1_ += 400;
         }
         if(hasPerk(PerkLib.MasterCrinosShape))
         {
            _loc1_ += 800;
         }
         if(hasPerk(PerkLib.Berzerker))
         {
            _loc1_ += 500;
         }
         if(hasPerk(PerkLib.ColdFury))
         {
            _loc1_ += 250;
         }
         if(hasPerk(PerkLib.ColderFury))
         {
            _loc1_ += 375;
         }
         if(hasPerk(PerkLib.Lustzerker))
         {
            _loc1_ += 500;
         }
         if(hasPerk(PerkLib.ColdLust))
         {
            _loc1_ += 250;
         }
         if(hasPerk(PerkLib.ColderLust))
         {
            _loc1_ += 375;
         }
         if(hasPerk(PerkLib.PrestigeJobBerserker))
         {
            _loc1_ += 1000;
         }
         if(hasPerk(PerkLib.FuelForTheFire))
         {
            _loc1_ += 1500;
         }
         if(hasPerk(PerkLib.Rage))
         {
            _loc1_ += 2000;
         }
         if(hasPerk(PerkLib.Anger))
         {
            _loc1_ += 2500;
         }
         if(hasPerk(PerkLib.TooAngryToDie))
         {
            _loc1_ += 3000;
         }
         if(hasPerk(PerkLib.EndlessRage))
         {
            _loc1_ += 3500;
         }
         if(hasPerk(PerkLib.PrestigeJobTempest))
         {
            _loc1_ += 500;
         }
         if(hasPerk(PerkLib.WarMageNovice))
         {
            _loc1_ += 50;
         }
         if(hasPerk(PerkLib.WarMageApprentice))
         {
            _loc1_ += 50;
         }
         if(hasPerk(PerkLib.WarMageAdept))
         {
            _loc1_ += 150;
         }
         if(hasPerk(PerkLib.EnemyFeralType))
         {
            _loc1_ += 2500;
            if(hasPerk(PerkLib.EnemyGroupType))
            {
               _loc1_ += 10000;
            }
            if(hasPerk(PerkLib.EnemyLargeGroupType))
            {
               _loc1_ += 20000;
            }
            if(hasPerk(PerkLib.Enemy300Type))
            {
               _loc1_ += 300000;
            }
         }
         _loc1_ += this.level * 5;
         var _loc2_:Number = 1;
         if(hasPerk(PerkLib.PrimalFuryI))
         {
            _loc2_ += 0.05 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.LimitBreakerBody1stStage))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.LimitBreakerBody2ndStage))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.LimitBreakerBody3rdStage))
         {
            _loc2_ += 0.15;
         }
         if(hasPerk(PerkLib.DeityJobMunchkin))
         {
            _loc2_ += 0.2;
         }
         if(hasPerk(PerkLib.ICastAsuraFist))
         {
            _loc2_ += 0.5;
         }
         if(statusEffectv4(StatusEffects.SaiyanNumber1a) > 0)
         {
            _loc2_ += statusEffectv4(StatusEffects.SaiyanNumber1a);
         }
         if(statusEffectv4(StatusEffects.SaiyanNumber2a) > 0)
         {
            _loc2_ += statusEffectv4(StatusEffects.SaiyanNumber2a);
         }
         if(statusEffectv4(StatusEffects.SaiyanNumber3a) > 0)
         {
            _loc2_ += statusEffectv4(StatusEffects.SaiyanNumber3a);
         }
         _loc1_ *= _loc2_;
         _loc1_ *= this.stats_multi_based_on_misc();
         _loc1_ = Math.round(_loc1_);
         if(hasPerk(PerkLib.EnemyConstructType) && !hasPerk(PerkLib.Sentience))
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function maxOverWrath() : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc1_:Number = this.maxWrath();
         var _loc2_:Number = 1;
         if(hasPerk(PerkLib.HiddenJobAsura))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.AbsoluteStrength))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.AsuraStrength))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.ICastAsuraFist))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.LikeAnAsuraBoss))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.AsuraToughness))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.ItsZerkingTime))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.AsuraSpeed))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.HiddenJobSwordImmortal))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.SwordIntentAura))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.SwordImmortalFirstForm))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.MunchkinAtWork))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.SPMagicalTrainingX))
         {
            _loc3_ = perkv1(PerkLib.SPMagicalTrainingX) * 10;
            _loc4_ = Math.round((level - 1) / 3);
            if(_loc4_ > _loc3_)
            {
               _loc4_ = _loc3_;
            }
            _loc2_ += 0.01 * _loc4_;
         }
         _loc1_ *= _loc2_;
         return Math.round(_loc1_);
      }
      
      override public function maxMana() : Number
      {
         var _loc1_:Number = 300 + this.level * 10 + this.bonusMana * 3;
         if(hasPerk(PerkLib.BasicSpirituality))
         {
            _loc1_ += 135;
         }
         if(hasPerk(PerkLib.HalfStepToImprovedSpirituality))
         {
            _loc1_ += 225;
         }
         if(hasPerk(PerkLib.ImprovedSpirituality))
         {
            _loc1_ += 360;
         }
         if(hasPerk(PerkLib.HalfStepToAdvancedSpirituality))
         {
            _loc1_ += 540;
         }
         if(hasPerk(PerkLib.AdvancedSpirituality))
         {
            _loc1_ += 900;
         }
         if(hasPerk(PerkLib.HalfStepToSuperiorSpirituality))
         {
            _loc1_ += 1440;
         }
         if(hasPerk(PerkLib.SuperiorSpirituality))
         {
            _loc1_ += 2250;
         }
         if(hasPerk(PerkLib.HalfStepToPeerlessSpirituality))
         {
            _loc1_ += 3150;
         }
         if(hasPerk(PerkLib.PeerlessSpirituality))
         {
            _loc1_ += 4500;
         }
         if(hasPerk(PerkLib.HalfStepToInhumanSpirituality))
         {
            _loc1_ += 6750;
         }
         if(hasPerk(PerkLib.InhumanSpirituality))
         {
            _loc1_ += 9000;
         }
         if(hasPerk(PerkLib.HalfStepToEpicSpirituality))
         {
            _loc1_ += 13500;
         }
         if(hasPerk(PerkLib.EpicSpirituality))
         {
            _loc1_ += 20250;
         }
         if(hasPerk(PerkLib.HalfStepToLegendarySpirituality))
         {
            _loc1_ += 31500;
         }
         if(hasPerk(PerkLib.LegendarySpirituality))
         {
            _loc1_ += 45000;
         }
         if(hasPerk(PerkLib.HalfStepToMythicalSpirituality))
         {
            _loc1_ += 67500;
         }
         if(hasPerk(PerkLib.MythicalSpirituality))
         {
            _loc1_ += 90000;
         }
         if(hasPerk(PerkLib.MindOverBodyI))
         {
            _loc1_ += Math.round(this.inte * 6 * (1 + this.newGamePlusMod()));
         }
         if(hasPerk(PerkLib.ArcanePoolI))
         {
            _loc1_ += Math.round(this.inte * (3 + this.newGamePlusMod()));
            _loc1_ += Math.round(this.wis * (3 + this.newGamePlusMod()));
         }
         if(hasPerk(PerkLib.Archmage) && inte >= 100)
         {
            _loc1_ += 180;
         }
         if(hasPerk(PerkLib.ArchmageEx) && inte >= 100)
         {
            _loc1_ += 600;
         }
         if(hasPerk(PerkLib.Channeling) && inte >= 60)
         {
            _loc1_ += 90;
         }
         if(hasPerk(PerkLib.GrandArchmage) && inte >= 125)
         {
            _loc1_ += 225;
         }
         if(hasPerk(PerkLib.GrandArchmage2ndCircle) && inte >= 150)
         {
            _loc1_ += 270;
         }
         if(hasPerk(PerkLib.GrandArchmage3rdCircle) && inte >= 175)
         {
            _loc1_ += 315;
         }
         if(hasPerk(PerkLib.GrandGreyArchmage) && inte >= 225)
         {
            _loc1_ += 600;
         }
         if(hasPerk(PerkLib.GrandGreyArchmage2ndCircle) && inte >= 275)
         {
            _loc1_ += 900;
         }
         if(hasPerk(PerkLib.GrandMage) && inte >= 75)
         {
            _loc1_ += 135;
         }
         if(hasPerk(PerkLib.GreyArchmage) && inte >= 175)
         {
            _loc1_ += 450;
         }
         if(hasPerk(PerkLib.GreyMage) && inte >= 125)
         {
            _loc1_ += 300;
         }
         if(hasPerk(PerkLib.GreyMageApprentice) && inte >= 75)
         {
            _loc1_ += 150;
         }
         if(hasPerk(PerkLib.Mage) && inte >= 50)
         {
            _loc1_ += 90;
         }
         if(hasPerk(PerkLib.Spellpower) && inte >= 50)
         {
            _loc1_ += 45;
         }
         if(hasPerk(PerkLib.JobSorcerer))
         {
            _loc1_ += 45;
         }
         if(hasPerk(PerkLib.JobHaruspex))
         {
            _loc1_ += 100;
         }
         if(hasPerk(PerkLib.JobHealer))
         {
            _loc1_ += 90;
         }
         if(hasPerk(PerkLib.SpellpowerGrey) && inte >= 50)
         {
            _loc1_ += 75;
         }
         if(hasPerk(PerkLib.SpellpowerHealing) && wis >= 50)
         {
            _loc1_ += 90;
         }
         if(hasPerk(PerkLib.EromancyBeginner))
         {
            _loc1_ += Math.round(this.inte * 3);
         }
         if(hasPerk(PerkLib.EromancyExpert))
         {
            _loc1_ += Math.round(this.inte * 3);
         }
         if(hasPerk(PerkLib.EromancyMaster))
         {
            _loc1_ += Math.round(this.inte * 6);
         }
         var _loc2_:Number = 1;
         if(hasPerk(PerkLib.ArcaneRegenerationMinor))
         {
            _loc2_ += 0.05;
            if(hasPerk(PerkLib.ArcaneRegenerationMajor))
            {
               _loc2_ += 0.1;
            }
            if(hasPerk(PerkLib.ArcaneRegenerationEpic))
            {
               _loc2_ += 0.15;
            }
            if(hasPerk(PerkLib.ArcaneRegenerationLegendary))
            {
               _loc2_ += 0.2;
            }
            if(hasPerk(PerkLib.ArcaneRegenerationMythical))
            {
               _loc2_ += 0.25;
            }
         }
         if(hasPerk(PerkLib.ManaAffinityI))
         {
            _loc2_ += 0.03 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.LimitBreakerSoul1stStage))
         {
            _loc2_ += 0.05;
         }
         if(hasPerk(PerkLib.LimitBreakerSoul2ndStage))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.LimitBreakerSoul3rdStage))
         {
            _loc2_ += 0.15;
         }
         if(hasPerk(PerkLib.DeityJobMunchkin))
         {
            _loc2_ += 0.1;
         }
         _loc1_ *= _loc2_;
         _loc1_ *= this.stats_multi_based_on_misc();
         _loc1_ = Math.round(_loc1_);
         if(hasPerk(PerkLib.EnemyConstructType) && !hasPerk(PerkLib.Sentience))
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function maxOverMana() : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc1_:Number = this.maxMana();
         var _loc2_:Number = 1;
         if(hasPerk(PerkLib.PrestigeJobGreySage))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.Equilibrium))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.GreySageIntelligence))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.HyperCasting))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.MunchkinAtWork))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.WellOfMana))
         {
            _loc2_ += 0.1;
         }
         if(hasPerk(PerkLib.SPMagicalTrainingX))
         {
            _loc3_ = perkv1(PerkLib.SPMagicalTrainingX) * 10;
            _loc4_ = Math.round((level - 1) / 3);
            if(_loc4_ > _loc3_)
            {
               _loc4_ = _loc3_;
            }
            _loc2_ += 0.01 * _loc4_;
         }
         _loc1_ *= _loc2_;
         return Math.round(_loc1_);
      }
      
      private function stats_multi_based_on_misc() : Number
      {
         var _loc1_:Number = 1;
         if(hasPerk(PerkLib.EnemyEliteType))
         {
            _loc1_ += 1;
         }
         if(hasPerk(PerkLib.EnemyChampionType))
         {
            _loc1_ += 2;
         }
         if(hasPerk(PerkLib.EnemyBossType))
         {
            _loc1_ += 3;
         }
         if(this.level >= 25 && this.level < 50)
         {
            _loc1_ *= 2;
         }
         if(this.level >= 50 && this.level < 75)
         {
            _loc1_ *= 3;
         }
         if(this.level >= 75 && this.level < 100)
         {
            _loc1_ *= 4;
         }
         if(this.level >= 100 && this.level < 125)
         {
            _loc1_ *= 5;
         }
         if(this.level >= 125 && this.level < 150)
         {
            _loc1_ *= 6;
         }
         if(this.level >= 150 && this.level < 175)
         {
            _loc1_ *= 7;
         }
         if(this.level >= 175 && this.level < 200)
         {
            _loc1_ *= 8;
         }
         if(this.level >= 200 && this.level < 225)
         {
            _loc1_ *= 9;
         }
         if(this.level >= 225 && this.level < 250)
         {
            _loc1_ *= 10;
         }
         if(this.level >= 250 && this.level < 275)
         {
            _loc1_ *= 11;
         }
         if(this.level >= 275 && this.level < 300)
         {
            _loc1_ *= 12;
         }
         if(this.level >= 300 && this.level < 325)
         {
            _loc1_ *= 13;
         }
         if(this.level >= 325 && this.level < 350)
         {
            _loc1_ *= 14;
         }
         if(this.level >= 350)
         {
            _loc1_ *= 15;
         }
         if(hasPerk(PerkLib.EnemyForBeginnersType))
         {
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 1)
            {
               _loc1_ *= 1.5;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 2)
            {
               _loc1_ *= 2;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 3)
            {
               _loc1_ *= 3;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 4)
            {
               _loc1_ *= 5;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 5)
            {
               _loc1_ *= 7;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] >= 6)
            {
               _loc1_ *= 10;
            }
         }
         else if(hasPerk(PerkLib.EnemyBossType))
         {
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 1)
            {
               _loc1_ *= 10;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 2)
            {
               _loc1_ *= 30;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 3)
            {
               _loc1_ *= 100;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 4)
            {
               _loc1_ *= 500;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 5)
            {
               _loc1_ *= 3000;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] >= 6)
            {
               _loc1_ *= 21000;
            }
         }
         else
         {
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 1)
            {
               _loc1_ *= 5;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 2)
            {
               _loc1_ *= 10;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 3)
            {
               _loc1_ *= 25;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 4)
            {
               _loc1_ *= 100;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 5)
            {
               _loc1_ *= 500;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] >= 6)
            {
               _loc1_ *= 3000;
            }
         }
         if(flags[kFLAGS.EASY_MODE_ENABLE_FLAG] == 1)
         {
            _loc1_ = 1;
         }
         return _loc1_;
      }
      
      private function capForDmgReduction() : Number
      {
         var _loc1_:Number = 20;
         if(hasPerk(PerkLib.EnemyUndeadType))
         {
            _loc1_ -= 15;
         }
         return _loc1_;
      }
      
      public function damageReductionBasedOnDifficulty() : Number
      {
         var _loc1_:Number = 1;
         if(hasPerk(PerkLib.EnemyForBeginnersType))
         {
            if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 1)
            {
               _loc1_ *= 1.25;
            }
            if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 2)
            {
               _loc1_ *= 1.5;
            }
            if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 3)
            {
               _loc1_ *= 2.25;
            }
            if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 4)
            {
               _loc1_ *= 4.75;
            }
            if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 5)
            {
               _loc1_ *= 16;
            }
         }
         else
         {
            if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 1)
            {
               _loc1_ *= 5;
            }
            if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 2)
            {
               _loc1_ *= 10;
            }
            if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 3)
            {
               _loc1_ *= 25;
            }
            if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 4)
            {
               _loc1_ *= 75;
            }
            if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 5)
            {
               _loc1_ *= 300;
            }
         }
         return _loc1_;
      }
      
      public function lustVulnCap() : Number
      {
         var _loc1_:Number = 1;
         if(game.player.hasPerk(PerkLib.CorruptTheBody))
         {
            _loc1_ += 1;
         }
         if(game.player.hasPerk(PerkLib.CorruptTheHeart))
         {
            _loc1_ += 1;
         }
         if(game.player.hasPerk(PerkLib.CorruptTheMind))
         {
            _loc1_ += 1;
         }
         if(game.player.hasPerk(PerkLib.CorruptTheSoul))
         {
            _loc1_ += 996;
         }
         return _loc1_;
      }
      
      override public function damagePercent() : Number
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:Number = 100;
         var _loc2_:Number = armorDef;
         if((game.player.weapon.isWandType() || game.player.weaponOff.isWandType() || game.player.weapon.isStaffType() || game.player.weaponOff.isStaffType()) && game.player.hasPerk(PerkLib.StaffChanneling))
         {
            _loc2_ = 0;
         }
         else
         {
            _loc3_ = game.player.weapon.effectPower(IELib.ArmorReduction);
            _loc2_ -= _loc3_;
            _loc4_ = game.player.weapon.effectPower(IELib.ArmorPenetration);
            if(game.player.isSpearTypeWeapon() && game.player.hasPerk(PerkLib.SpearAffinity))
            {
               _loc4_ = 100;
            }
            if(game.player.isStaffTypeWeapon() && game.player.hasPerk(PerkLib.Shillelagh))
            {
               _loc4_ = 40;
            }
            _loc2_ *= (100 - _loc4_) / 100;
         }
         if(game.player.hasPerk(PerkLib.LungingAttacks))
         {
            _loc2_ *= 0.5;
         }
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         _loc1_ -= _loc2_;
         _loc1_ -= resPhysicalStat.value;
         _loc1_ -= this.damagePercentShared();
         if(_loc1_ < this.capForDmgReduction())
         {
            _loc1_ = this.capForDmgReduction();
         }
         return _loc1_;
      }
      
      override public function damageRangePercent() : Number
      {
         var _loc1_:Number = 100;
         var _loc2_:Number = armorDef;
         if(game.player.weaponRange == game.weaponsrange.SHUNHAR || game.player.weaponRange == game.weaponsrange.KSLHARP || game.player.weaponRange == game.weaponsrange.LEVHARP)
         {
            _loc2_ = 0;
         }
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         _loc1_ -= _loc2_;
         _loc1_ -= resPhysicalStat.value;
         _loc1_ -= this.damagePercentShared();
         if(_loc1_ < this.capForDmgReduction())
         {
            _loc1_ = this.capForDmgReduction();
         }
         return _loc1_;
      }
      
      private function damagePercentShared() : Number
      {
         var _loc1_:Number = 0;
         if(hasPerk(PerkLib.Masochist) && lib >= 40)
         {
            _loc1_ += 40;
            lust += Math.round(this.maxLust() * 0.01);
            if(armorName == "Scandalous Succubus Clothing")
            {
               _loc1_ += 40;
               lust += Math.round(this.maxLust() * 0.01);
            }
         }
         if(hasPerk(PerkLib.FenrirSpikedCollar))
         {
            _loc1_ += 15;
         }
         if(hasPerk(PerkLib.Juggernaut) && tou >= 100)
         {
            _loc1_ += 10;
         }
         if(hasPerk(PerkLib.ImmovableObject) && tou >= 75)
         {
            _loc1_ += 10;
         }
         if(hasPerk(PerkLib.AyoArmorProficiency) && tou >= 75)
         {
            _loc1_ += 10;
         }
         if(hasPerk(PerkLib.HeavyArmorProficiency) && tou >= 75)
         {
            _loc1_ += 10;
         }
         if(hasPerk(PerkLib.ShieldHarmony) && tou >= 100 && !hasStatusEffect(StatusEffects.Stunned))
         {
            _loc1_ += 10;
         }
         if(hasPerk(PerkLib.NakedTruth) && spe >= 75 && lib >= 60)
         {
            _loc1_ += 10;
         }
         if(statusEffectv1(StatusEffects.OniRampage) > 0)
         {
            _loc1_ += 20;
         }
         if(CombatAbilities.EarthStance.isActive())
         {
            _loc1_ += 30;
         }
         if(hasPerk(PerkLib.EnemyGooType))
         {
            _loc1_ += 80;
         }
         if(hasPerk(PerkLib.EnemyUndeadType))
         {
            _loc1_ += 95;
         }
         return _loc1_;
      }
      
      override public function damageMagicalPercent() : Number
      {
         var _loc1_:Number = 100;
         var _loc2_:Number = armorMDef;
         _loc1_ -= _loc2_;
         _loc1_ -= resMagicStat.value;
         _loc1_ -= this.damagePercentShared();
         if(statusEffectv1(StatusEffects.OniRampage) > 0)
         {
            _loc1_ -= 20;
         }
         if(_loc1_ < this.capForDmgReduction())
         {
            _loc1_ = this.capForDmgReduction();
         }
         return _loc1_;
      }
      
      override public function getEvasionChance() : Number
      {
         var _loc1_:Number = 0;
         if(hasStatusEffect(StatusEffects.HurricaneDance))
         {
            _loc1_ += 25;
         }
         _loc1_ += super.getEvasionChance();
         if(hasStatusEffect(StatusEffects.GreenCovenant) || this.canAutoHit())
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function canAutoHit() : Boolean
      {
         return hasPerk(PerkLib.NoDodges);
      }
      
      override public function calcSpeedDodge(param1:int) : int
      {
         if(this.canAutoHit())
         {
            return 0;
         }
         return super.calcSpeedDodge(param1);
      }
      
      override public function getEvasionReason(param1:Boolean = true, param2:int = -2147483648, param3:int = 0, param4:Array = null) : String
      {
         var _loc5_:String = null;
         if(this.canAutoHit())
         {
            return null;
         }
         if(hasStatusEffect(StatusEffects.HurricaneDance))
         {
            param4.push([25,EVASION_HURRICANE_DANCE]);
         }
         if(!_loc5_)
         {
            _loc5_ = super.getEvasionReason(param1,param2,param3,param4);
         }
         return _loc5_;
      }
      
      override public function isFlying() : Boolean
      {
         return hasStatusEffect(StatusEffects.Flying) && !hasStatusEffect(StatusEffects.EntangledByNet) && !hasStatusEffect(StatusEffects.Nailed) && !hasStatusEffect(StatusEffects.Grounded);
      }
      
      public function canMonsterBleed() : Boolean
      {
         return !hasPerk(PerkLib.EnemyConstructType) && !hasPerk(PerkLib.EnemyPlantType) && !hasPerk(PerkLib.EnemyGooType) && !hasPerk(PerkLib.EnemyGhostType) && !hasPerk(PerkLib.EnemyUndeadType);
      }
      
      public function HPRatio() : Number
      {
         return HP / this.maxHP();
      }
      
      public function eBaseDamage() : Number
      {
         var _loc1_:Number = 0;
         _loc1_ += str;
         if(str >= 21)
         {
            _loc1_ += (str - 20) * 0.25;
         }
         if(str >= 41)
         {
            _loc1_ += (str - 40) * 0.25;
         }
         if(str >= 61)
         {
            _loc1_ += (str - 60) * 0.25;
         }
         if(str >= 81)
         {
            _loc1_ += (str - 80) * 0.25;
         }
         if(str >= 101)
         {
            _loc1_ += tieredBonus(str,50,100) * 0.25;
         }
         if(str < 10)
         {
            _loc1_ = 10;
         }
         if(weaponAttack < 51)
         {
            _loc1_ *= 1 + weaponAttack * 0.01;
         }
         else if(weaponAttack >= 51 && weaponAttack < 101)
         {
            _loc1_ *= 1.5 + (weaponAttack - 50) * 0.015;
         }
         else if(weaponAttack >= 101 && weaponAttack < 151)
         {
            _loc1_ *= 2.25 + (weaponAttack - 100) * 0.02;
         }
         else if(weaponAttack >= 151 && weaponAttack < 201)
         {
            _loc1_ *= 3.25 + (weaponAttack - 150) * 0.025;
         }
         else if(weaponAttack >= 201 && weaponAttack < 251)
         {
            _loc1_ *= 5.5 + (weaponAttack - 200) * 0.03;
         }
         else if(weaponAttack >= 251 && weaponAttack < 301)
         {
            _loc1_ *= 7 + (weaponAttack - 250) * 0.035;
         }
         else if(weaponAttack >= 301 && weaponAttack < 351)
         {
            _loc1_ *= 8.75 + (weaponAttack - 300) * 0.04;
         }
         else if(weaponAttack >= 351 && weaponAttack < 401)
         {
            _loc1_ *= 10.75 + (weaponAttack - 350) * 0.045;
         }
         else
         {
            _loc1_ *= 13 + (weaponAttack - 400) * 0.05;
         }
         if(hasStatusEffect(StatusEffects.PunishingKick))
         {
            _loc1_ *= 0.5;
         }
         if(hasStatusEffect(StatusEffects.OniRampage))
         {
            _loc1_ *= 2;
         }
         if(hasStatusEffect(StatusEffects.Hypermode))
         {
            _loc1_ *= 10;
         }
         if(hasStatusEffect(StatusEffects.Provoke))
         {
            _loc1_ *= statusEffectv2(StatusEffects.Provoke);
         }
         _loc1_ *= this.eBaseMultis();
         if(hasStatusEffect(StatusEffects.Bloodlust))
         {
            _loc1_ *= 1 + 0.1 * statusEffectv2(StatusEffects.Bloodlust);
         }
         if(!hasPerk(PerkLib.JobWarrior) && !hasPerk(PerkLib.JobBeastWarrior) && wrath >= 200)
         {
            wrath -= 200;
            _loc1_ *= 2;
         }
         if((hasPerk(PerkLib.JobWarrior) || hasPerk(PerkLib.JobBeastWarrior) || hasPerk(PerkLib.EnemyFeralType)) && wrath >= 50)
         {
            if(this.level >= 48 && wrath >= 800 && rand(2) == 0)
            {
               wrath -= 800;
               _loc1_ *= 10;
            }
            else if(this.level >= 42 && wrath >= 700 && rand(2) == 0)
            {
               wrath -= 700;
               _loc1_ *= 9;
            }
            else if(this.level >= 36 && wrath >= 600 && rand(2) == 0)
            {
               wrath -= 600;
               _loc1_ *= 8;
            }
            else if(this.level >= 30 && wrath >= 500 && rand(2) == 0)
            {
               wrath -= 500;
               _loc1_ *= 7;
            }
            else if(this.level >= 24 && wrath >= 400 && rand(2) == 0)
            {
               wrath -= 400;
               _loc1_ *= 6;
            }
            else if(this.level >= 18 && wrath >= 300 && rand(2) == 0)
            {
               wrath -= 300;
               _loc1_ *= 5;
            }
            else if(this.level >= 12 && wrath >= 200 && rand(2) == 0)
            {
               wrath -= 200;
               _loc1_ *= 4;
            }
            else if(this.level >= 6 && wrath >= 100 && rand(2) == 0)
            {
               wrath -= 100;
               _loc1_ *= 3;
            }
            else
            {
               wrath -= 50;
               _loc1_ *= 2;
            }
         }
         return Math.round(_loc1_);
      }
      
      public function eBaseStrengthDamage() : Number
      {
         return this.eBasePhysModifier(this.eBaseStatDamage(str));
      }
      
      public function eBaseToughnessDamage() : Number
      {
         return this.eBasePhysModifier(this.eBaseStatDamage(tou));
      }
      
      public function eBaseSpeedDamage() : Number
      {
         return this.eBasePhysModifier(this.eBaseStatDamage(spe));
      }
      
      public function eBaseIntelligenceDamage() : Number
      {
         return this.eBaseStatDamage(inte);
      }
      
      public function eBaseWisdomDamage() : Number
      {
         return this.eBaseStatDamage(wis);
      }
      
      public function eBaseLibidoDamage() : Number
      {
         return this.eBaseStatDamage(lib);
      }
      
      private function eBaseStatDamage(param1:Number) : Number
      {
         var _loc2_:Number = param1;
         if(param1 >= 21)
         {
            _loc2_ += param1 - 20;
         }
         if(param1 >= 41)
         {
            _loc2_ += param1 - 40;
         }
         if(param1 >= 61)
         {
            _loc2_ += param1 - 60;
         }
         if(param1 >= 81)
         {
            _loc2_ += param1 - 80;
         }
         if(param1 >= 101)
         {
            _loc2_ += tieredBonus(param1,50,100);
         }
         if(param1 < 10)
         {
            _loc2_ = 10;
         }
         _loc2_ *= this.eBaseMultis();
         return Math.round(_loc2_);
      }
      
      private function eBasePhysModifier(param1:Number) : Number
      {
         if(hasStatusEffect(StatusEffects.PunishingKick))
         {
            param1 *= 0.5;
         }
         if(hasStatusEffect(StatusEffects.Provoke))
         {
            param1 *= statusEffectv2(StatusEffects.Provoke);
         }
         return Math.round(param1);
      }
      
      private function inteligencescalingbonusMonster(param1:int) : Number
      {
         var _loc2_:Number = 250.75;
         var _loc3_:Number = 0.5;
         if(param1 <= 5000000)
         {
            if(param1 <= 100)
            {
               _loc2_ = 2 / 6 + int(param1 / 100) / 20 * (1 / 6);
               _loc3_ = 0.25;
            }
            else
            {
               _loc2_ = 1 + int((param1 - 100) / 50) * 0.25;
            }
         }
         return Math.round(param1 * _loc2_ + rand(param1 * (_loc2_ + _loc3_)) * this.eBaseMultis());
      }
      
      public function inteligencescalingbonus() : Number
      {
         return this.inteligencescalingbonusMonster(inte);
      }
      
      public function wisdomscalingbonus() : Number
      {
         return this.inteligencescalingbonusMonster(wis);
      }
      
      private function eBaseMultis() : Number
      {
         var _loc1_:Number = 1;
         if(level >= 1)
         {
            _loc1_ += 0.01;
         }
         if(hasPerk(PerkLib.EnemyBossType))
         {
            _loc1_ *= 2;
         }
         if(hasPerk(PerkLib.EnemyHugeType))
         {
            _loc1_ *= 2;
         }
         if(hasPerk(PerkLib.EnemyGigantType))
         {
            _loc1_ *= 4;
         }
         if(hasPerk(PerkLib.EnemyColossalType))
         {
            _loc1_ *= 6;
         }
         if(hasPerk(PerkLib.Enemy300Type))
         {
            _loc1_ *= 15;
         }
         if(flags[kFLAGS.EASY_MODE_ENABLE_FLAG] == 1)
         {
            _loc1_ = 1;
         }
         return _loc1_;
      }
      
      public function calcDamage() : int
      {
         return this.player.reducePhysDamage(this.eBaseDamage());
      }
      
      public function calcFireDamage() : int
      {
         return this.player.reduceFireDamage(this.eBaseDamage());
      }
      
      public function calcLightningDamage() : int
      {
         return this.player.reduceLightningDamage(this.eBaseDamage());
      }
      
      public function calcIceDamage() : int
      {
         return this.player.reduceIceDamage(this.eBaseDamage());
      }
      
      public function totalXP(param1:Number = -1) : Number
      {
         var _loc5_:Number = NaN;
         var _loc2_:Number = 1;
         _loc2_ += game.player.perkv1(PerkLib.AscensionWisdom) * 0.2;
         if(param1 == -1)
         {
            param1 = game.player.level;
         }
         var _loc3_:Number = 1;
         var _loc4_:Number = this.level;
         if(param1 > 90)
         {
            param1 = 90;
         }
         _loc4_ -= param1;
         if(game.player.hasPerk(PerkLib.AscensionUnderdog))
         {
            if(_loc4_ >= 40)
            {
               _loc3_ += 8;
            }
            if(_loc4_ >= 1 && _loc4_ < 40)
            {
               _loc3_ += _loc4_ * 0.2;
            }
         }
         else
         {
            if(_loc4_ >= 20)
            {
               _loc3_ += 2;
            }
            if(_loc4_ >= 1 && _loc4_ < 20)
            {
               _loc3_ += _loc4_ * 0.1;
            }
         }
         if(_loc4_ == -1)
         {
            _loc3_ -= 0.05;
         }
         if(_loc4_ == -2)
         {
            _loc3_ -= 0.1;
         }
         if(_loc4_ == -3)
         {
            _loc3_ -= 0.15;
         }
         if(_loc4_ == -4)
         {
            _loc3_ -= 0.2;
         }
         if(_loc4_ == -5)
         {
            _loc3_ -= 0.25;
         }
         if(_loc4_ == -6)
         {
            _loc3_ -= 0.3;
         }
         if(_loc4_ == -7)
         {
            _loc3_ -= 0.35;
         }
         if(_loc4_ == -8)
         {
            _loc3_ -= 0.4;
         }
         if(_loc4_ == -9)
         {
            _loc3_ -= 0.45;
         }
         if(_loc4_ == -10)
         {
            _loc3_ -= 0.5;
         }
         if(_loc4_ == -11)
         {
            _loc3_ -= 0.55;
         }
         if(_loc4_ == -12)
         {
            _loc3_ -= 0.6;
         }
         if(_loc4_ == -13)
         {
            _loc3_ -= 0.65;
         }
         if(_loc4_ == -14)
         {
            _loc3_ -= 0.7;
         }
         if(_loc4_ == -15)
         {
            _loc3_ -= 0.75;
         }
         if(_loc4_ == -16)
         {
            _loc3_ -= 0.8;
         }
         if(_loc4_ == -17)
         {
            _loc3_ -= 0.85;
         }
         if(_loc4_ == -18)
         {
            _loc3_ -= 0.9;
         }
         if(_loc4_ == -19)
         {
            _loc3_ -= 0.99;
         }
         if(_loc4_ < -19)
         {
            _loc5_ = 1;
            if(hasPerk(PerkLib.ShieldWielder))
            {
               _loc5_ *= 1.5;
            }
            if(hasPerk(PerkLib.EnemyBossType))
            {
               _loc5_ *= 2;
            }
            if(hasPerk(PerkLib.EnemyHugeType))
            {
               _loc5_ *= 2;
            }
            if(hasPerk(PerkLib.EnemyTrueAngel))
            {
               _loc5_ *= 3;
            }
            if(hasPerk(PerkLib.EnemyGigantType))
            {
               _loc5_ *= 4;
            }
            if(hasPerk(PerkLib.EnemyColossalType))
            {
               _loc5_ *= 6;
            }
            if(hasPerk(PerkLib.EnemyGroupType))
            {
               _loc5_ *= 5;
            }
            if(hasPerk(PerkLib.EnemyLargeGroupType))
            {
               _loc5_ *= 10;
            }
            if(hasPerk(PerkLib.Enemy300Type))
            {
               _loc5_ *= 15;
            }
            if(this.player.level == CoC.instance.levelCap)
            {
               _loc5_ *= 30;
            }
            if(this.humanityBoostExpValue() > 0)
            {
               _loc5_ += this.humanityBoostExpValue();
            }
            return Math.round(_loc5_);
         }
         return Math.round((this.additionalXP + this.baseXP()) * this.bonusXP() * this.player.XPMultiplier * _loc3_ * _loc2_ + this.humanityBoostExpValue());
      }
      
      protected function baseXP() : Number
      {
         var _loc1_:Number = this.level * 5;
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 1)
         {
            _loc1_ *= 1.2;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 2)
         {
            _loc1_ *= 1.4;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 3)
         {
            _loc1_ *= 2;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 4)
         {
            _loc1_ *= 4;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 5)
         {
            _loc1_ *= 13;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 6)
         {
            _loc1_ *= 13;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] >= 7)
         {
            _loc1_ *= 13;
         }
         if(this.level < 7)
         {
            _loc1_ += this.level * 5 + rand(this.level * 5);
         }
         else
         {
            _loc1_ += rand(this.level * 5);
         }
         return _loc1_;
      }
      
      protected function bonusXP() : Number
      {
         var _loc1_:Number = 1;
         if(hasPerk(PerkLib.ShieldWielder))
         {
            _loc1_ *= 1.5;
         }
         if(hasPerk(PerkLib.EnemyBossType))
         {
            _loc1_ *= 2;
         }
         if(hasPerk(PerkLib.EnemyHugeType))
         {
            _loc1_ *= 2;
         }
         if(hasPerk(PerkLib.EnemyGigantType))
         {
            _loc1_ *= 4;
         }
         if(hasPerk(PerkLib.EnemyColossalType))
         {
            _loc1_ *= 6;
         }
         if(hasPerk(PerkLib.EnemyGroupType))
         {
            _loc1_ *= 5;
         }
         if(hasPerk(PerkLib.EnemyLargeGroupType))
         {
            _loc1_ *= 10;
         }
         if(hasPerk(PerkLib.Enemy300Type))
         {
            _loc1_ *= 15;
         }
         return _loc1_;
      }
      
      public function humanityBoostExpValue() : Number
      {
         return HumanRace.xpBoost(game.player,game.player.humanScore());
      }
      
      public function get checkCalled() : Boolean
      {
         return this._checkCalled;
      }
      
      protected function set initedGenitals(param1:Boolean) : void
      {
         this.initsCalled.genitals = param1;
      }
      
      protected function set initedBreasts(param1:Boolean) : void
      {
         this.initsCalled.breasts = param1;
      }
      
      protected function set initedDrop(param1:Boolean) : void
      {
         this.initsCalled.drop = param1;
      }
      
      protected function set initedStrTouSpeInte(param1:Boolean) : void
      {
         this.initsCalled.str_tou_spe_inte = param1;
      }
      
      protected function set initedWisLibSensCor(param1:Boolean) : void
      {
         this.initsCalled.wis_lib_sens_cor = param1;
      }
      
      public function isFullyInit() : Boolean
      {
         var _loc1_:Object = null;
         for each(_loc1_ in Utils.values(this.initsCalled))
         {
            if(_loc1_ is Boolean && !_loc1_)
            {
               return false;
            }
         }
         return true;
      }
      
      public function missingInits() : String
      {
         var _loc2_:String = null;
         var _loc1_:String = "";
         for(_loc2_ in this.initsCalled)
         {
            if(this.initsCalled[_loc2_] is Boolean && !this.initsCalled[_loc2_])
            {
               if(_loc1_ == "")
               {
                  _loc1_ = _loc2_;
               }
               else
               {
                  _loc1_ += ", " + _loc2_;
               }
            }
         }
         return _loc1_;
      }
      
      override public function set a(param1:String) : void
      {
         this.initsCalled.a = true;
         super.a = param1;
      }
      
      override public function set short(param1:String) : void
      {
         this.initsCalled.short = true;
         super.short = param1;
      }
      
      override public function createCock(param1:Number = 5.5, param2:Number = 1, param3:CockTypesEnum = null) : Boolean
      {
         this.initedGenitals = true;
         if(!this._checkCalled)
         {
            if(this.plural)
            {
               this.pronoun1 = "they";
               this.pronoun2 = "them";
               this.pronoun3 = "their";
            }
            else
            {
               this.pronoun1 = "he";
               this.pronoun2 = "him";
               this.pronoun3 = "his";
            }
         }
         return Boolean(super.createCock(param1,param2,param3));
      }
      
      override public function createVagina(param1:Boolean = true, param2:Number = 1, param3:Number = 0) : Boolean
      {
         this.initedGenitals = true;
         if(!this._checkCalled)
         {
            if(this.plural)
            {
               this.pronoun1 = "they";
               this.pronoun2 = "them";
               this.pronoun3 = "their";
            }
            else
            {
               this.pronoun1 = "she";
               this.pronoun2 = "her";
               this.pronoun3 = "her";
            }
         }
         return Boolean(super.createVagina(param1,param2,param3));
      }
      
      protected function initGenderless() : void
      {
         this.cocks = [];
         this.vaginas = new Vector.<VaginaClass>(0);
         this.initedGenitals = true;
         if(this.plural)
         {
            this.pronoun1 = "they";
            this.pronoun2 = "them";
            this.pronoun3 = "their";
         }
         else
         {
            this.pronoun1 = "it";
            this.pronoun2 = "it";
            this.pronoun3 = "its";
         }
      }
      
      override public function createBreastRow(param1:Number = 0, param2:Number = 1) : Boolean
      {
         this.initedBreasts = true;
         return super.createBreastRow(param1,param2);
      }
      
      override public function set tallness(param1:Number) : void
      {
         this.initsCalled.tallness = true;
         super.tallness = param1;
      }
      
      protected function initStrTouSpeInte(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         this.strStat.core.value = param1;
         this.touStat.core.value = param2;
         this.speStat.core.value = param3;
         this.intStat.core.value = param4;
         this.initedStrTouSpeInte = true;
      }
      
      protected function initWisLibSensCor(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         this.wisStat.core.value = param1;
         this.libStat.core.value = param2;
         sensStat.redefine({"base":param3});
         this.cor = param4 + 100;
         this.initedWisLibSensCor = true;
      }
      
      override public function validate() : String
      {
         var _loc2_:* = undefined;
         var _loc1_:String = "";
         if(!this.isFullyInit())
         {
            _loc1_ += "Missing phases: " + this.missingInits() + ". ";
         }
         this.HP = this.maxHP();
         this.XP = this.totalXP();
         _loc1_ += super.validate();
         _loc1_ += Utils.validateNonNegativeNumberFields(this,"Monster.validate",["lustVuln"]);
         for each(_loc2_ in this.abilities)
         {
            if(_loc2_.call)
            {
               if("condition" in _loc2_ && !(_loc2_.condition is Function))
               {
                  _loc1_ += "Ability condition is not a Function. ";
               }
            }
         }
         this.cor -= 100;
         if(hasPerk(PerkLib.EnemyTrueDemon))
         {
            this.cor += 1 + rand(100);
         }
         if(hasPerk(PerkLib.EnemyTrueAngel))
         {
            this.cor -= 1 + rand(100);
         }
         return _loc1_;
      }
      
      public function checkMonster() : Boolean
      {
         this._checkCalled = true;
         this.checkError = this.validate();
         if(this.checkError.length > 0)
         {
            CoC_Settings.error("Monster not initialized:" + this.checkError);
         }
         return this.checkError.length == 0;
      }
      
      public function eOneAttack(param1:Boolean = false) : int
      {
         this.basicAttackTargetedFamily = SceneLib.combat.zenniEnemyAction && SceneLib.combat.zenniEnemyTargetsFollower && !SceneLib.combat.zenniEnemyAreaAttack && SceneLib.zenniScene.familyCompanionAlive();
         // A redirected attack is reduced by the companion's defenses in takeDamage.
         var familyDamage:Number = this.basicAttackTargetedFamily ? this.eBaseDamage() : 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Number = 0;
         if(hasStatusEffect(StatusEffects.FlameBlade))
         {
            _loc3_ = this.basicAttackTargetedFamily ? familyDamage : this.calcFireDamage();
            if(_loc3_ > 0)
            {
               _loc2_ = this.player.takeFireDamage(_loc3_,param1);
            }
         }
         else if(hasStatusEffect(StatusEffects.ElectrifyWeapon))
         {
            _loc4_ = this.basicAttackTargetedFamily ? familyDamage : this.calcLightningDamage();
            if(_loc4_ > 0)
            {
               _loc2_ = this.player.takeLightningDamage(_loc4_,param1);
            }
         }
         else if(hasStatusEffect(StatusEffects.WinterRider))
         {
            _loc5_ = this.basicAttackTargetedFamily ? familyDamage : this.calcIceDamage();
            if(_loc5_ > 0)
            {
               _loc2_ = this.player.takeIceDamage(_loc5_,param1);
            }
         }
         else
         {
            _loc2_ = this.basicAttackTargetedFamily ? familyDamage : this.calcDamage();
            if(_loc2_ > 0)
            {
               _loc2_ = this.player.takePhysDamage(_loc2_,param1);
            }
         }
         return _loc2_;
      }
      
      protected function attackSucceeded() : Boolean
      {
         var _loc1_:Boolean = true;
         if(hasStatusEffect(StatusEffects.LoweredAccuracy))
         {
            _loc1_ &&= this.handleBlind();
         }
         if(hasStatusEffect(StatusEffects.Blind))
         {
            _loc1_ &&= this.handleBlind();
         }
         return _loc1_ && !this.playerAttackedCheck();
      }
      
      public function eAttack() : void
      {
         var _loc2_:int = 0;
         if(game.player.hasStatusEffect(StatusEffects.Hemorrhage) && (this is UnderwaterSharkGirl || this is UnderwaterTigersharkGirl || this is UnderwaterSharkGirlsPack || this is JuvenileAbyssalShark))
         {
            if(hasStatusEffect(StatusEffects.Bloodlust))
            {
               addStatusValue(StatusEffects.Bloodlust,1,10);
            }
            else
            {
               createStatusEffect(StatusEffects.Bloodlust,10,0,0,0);
            }
         }
         if(hasStatusEffect(StatusEffects.Bloodlust) && !game.player.hasStatusEffect(StatusEffects.Hemorrhage))
         {
            if(statusEffectv1(StatusEffects.Bloodlust) <= 10)
            {
               removeStatusEffect(StatusEffects.Bloodlust);
            }
            else
            {
               addStatusValue(StatusEffects.Bloodlust,1,-10);
            }
         }
         var _loc1_:* = int(statusEffectv1(StatusEffects.Attacks));
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
         }
         while(_loc1_ > 0)
         {
            this.basicAttackTargetedFamily = false;
            _loc2_ = this.eOneAttack();
            if(!this.basicAttackTargetedFamily)
            {
               this.outputAttack(_loc2_);
            }
            this.postAttack(_loc2_);
            EngineCore.statScreenRefresh();
            this.outputText("\n");
            if(statusEffectv1(StatusEffects.Attacks) >= 0)
            {
               addStatusValue(StatusEffects.Attacks,1,-1);
            }
            _loc1_--;
         }
         removeStatusEffect(StatusEffects.Attacks);
      }
      
      protected function postAttack(param1:int) : void
      {
         if(param1 > 0)
         {
            if(this.lustVuln > 0 && this.player.armorName == "barely-decent bondage straps")
            {
               if(!this.plural)
               {
                  this.outputText("\n[Themonster] brushes against your exposed skin and jerks back in surprise, coloring slightly from seeing so much of you revealed.");
               }
               else
               {
                  this.outputText("\n[Themonster] brush against your exposed skin and jerk back in surprise, coloring slightly from seeing so much of you revealed.");
               }
               lust += 5 * this.lustVuln;
            }
         }
      }
      
      public function outputAttack(param1:int) : void
      {
         if(param1 <= 0)
         {
            if(rand(this.player.armorDef + this.player.tou) < this.player.armorDef)
            {
               this.outputText("You absorb and deflect every " + weaponVerb + " with your " + (!this.player.armor.isNothing ? this.player.armor.name : this.player.armorName) + ".");
            }
            else if(this.plural)
            {
               this.outputText("You deflect and block every " + weaponVerb + " [themonster] throw at you. ");
            }
            else
            {
               this.outputText("You deflect and block every " + weaponVerb + " [themonster] throws at you. ");
            }
         }
         else if(param1 < 6)
         {
            this.outputText("You are struck a glancing blow by [themonster]! ");
         }
         else if(param1 < 11)
         {
            this.outputText("[Themonster] wound");
            if(!this.plural)
            {
               this.outputText("s");
            }
            this.outputText(" you! ");
         }
         else if(param1 < 21)
         {
            this.outputText("[Themonster] stagger");
            if(!this.plural)
            {
               this.outputText("s");
            }
            this.outputText(" you with the force of " + this.pronoun3 + " " + weaponVerb + "! ");
         }
         else if(param1 > 20)
         {
            this.outputText("[Themonster] <b>mutilate");
            if(!this.plural)
            {
               this.outputText("s");
            }
            this.outputText("</b> you with " + this.pronoun3 + " powerful " + weaponVerb + "! ");
         }
         if(param1 > 0)
         {
            if(flags[kFLAGS.ENEMY_CRITICAL] > 0)
            {
               this.outputText("<b>Critical hit! </b>");
            }
            SceneLib.combat.CommasForDigits(param1);
         }
         else
         {
            this.outputText("<b>([font-miss]" + param1 + "[/font])</b>");
         }
      }
      
      protected function handleBlind() : Boolean
      {
         if(hasStatusEffect(StatusEffects.LoweredAccuracy) && rand(100) < statusEffectv1(StatusEffects.LoweredAccuracy))
         {
            if(weaponVerb == "tongue-slap")
            {
               this.outputText("[Themonster] completely misses you with a thrust from " + this.pronoun3 + " tongue!\n");
            }
            else
            {
               this.outputText("[Themonster] completely misses you with an attack!\n");
            }
            return false;
         }
         if(rand(3) < 2)
         {
            if(weaponVerb == "tongue-slap")
            {
               this.outputText("[Themonster] completely misses you with a thrust from " + this.pronoun3 + " tongue!\n");
            }
            else
            {
               this.outputText("[Themonster] completely misses you with a blind attack!\n");
            }
            return false;
         }
         return true;
      }
      
      public function handleTease(param1:Number, param2:Boolean, param3:Boolean = true) : Boolean
      {
         return true;
      }
      
      protected function outputPlayerDodged(param1:int) : void
      {
         if(param1 == 1)
         {
            this.outputText("You narrowly avoid [themonster]\'s " + weaponVerb + "!\n");
         }
         else if(param1 == 2)
         {
            this.outputText("You dodge [themonster]\'s " + weaponVerb + " with superior quickness!\n");
         }
         switch(param1)
         {
            case 3:
               this.outputText("Using your skills at evading attacks, you anticipate and sidestep [themonster]\'");
               if(!this.plural)
               {
                  this.outputText("s");
               }
               this.outputText(" attack.\n");
               break;
            case 4:
               this.outputText("Using Raphael\'s teachings, you anticipate and sidestep [themonster]\' attacks.\n");
               break;
            case 5:
               this.outputText("With your incredible flexibility, you squeeze out of the way of [themonster]");
               if(this.plural)
               {
                  this.outputText("\' attacks.\n");
               }
               else
               {
                  this.outputText("\'s attack.\n");
               }
               break;
            case 6:
               this.outputText("Using your superior combat skills you manage to avoid attack completely.\n");
               break;
            default:
               this.outputText("You deftly avoid " + a + short);
               if(this.plural)
               {
                  this.outputText("\'");
               }
               else
               {
                  this.outputText("\'s");
               }
               this.outputText(" slow " + weaponVerb + ".\n");
         }
      }
      
      public function isHPDefeatable() : Boolean
      {
         return true;
      }
      
      public function isLustDefeatable() : Boolean
      {
         return true;
      }
      
      public function playerAttackedCheck() : Boolean
      {
         if(this.playerPreDodged())
         {
            return true;
         }
         if(this.playerDodged())
         {
            this.player.evadeRetaliate();
            return true;
         }
         if(this.playerParry())
         {
            return true;
         }
         if(this.playerBlock())
         {
            return true;
         }
         return false;
      }
      
      public function playerPreDodged() : Boolean
      {
         var _loc1_:Number = NaN;
         if(this.player.hasStatusEffect(StatusEffects.MirrorImage) && !hasPerk(PerkLib.TrueSeeing) && rand(1 + this.player.statusEffectv1(StatusEffects.MirrorImage)) != 1)
         {
            this.outputText("Unable to determine the real one from the fake");
            if(this.player.statusEffectv1(StatusEffects.MirrorImage) >= 2)
            {
               this.outputText("s");
            }
            this.outputText(", your opponent");
            if(this.plural)
            {
               this.outputText("s");
            }
            this.outputText(" targets");
            if(this.player.statusEffectv1(StatusEffects.MirrorImage) >= 2)
            {
               this.outputText(" one of your many illusions");
            }
            else
            {
               this.outputText(" your remaining illusion");
            }
            this.outputText(" instead causing the fake to vanish.");
            this.player.addStatusValue(StatusEffects.MirrorImage,1,-1);
            if(this.player.statusEffectv1(StatusEffects.MirrorImage) >= 1)
            {
               this.outputText(" You now have " + this.player.statusEffectv1(StatusEffects.MirrorImage) + " illusion left.");
            }
            if(this.player.statusEffectv1(StatusEffects.MirrorImage) == 0)
            {
               this.player.removeStatusEffect(StatusEffects.MirrorImage);
               this.outputText(" Your last illusion now destroyed, you will now have to be cautious of your opponent attacks.");
            }
            return true;
         }
         if(this.player.hasStatusEffect(StatusEffects.CombatFollowerZenji))
         {
            _loc1_ = 25;
            if(this.player.statusEffectv4(StatusEffects.CombatFollowerZenji) > 1)
            {
               _loc1_ += 15;
            }
            if(rand(100) > _loc1_)
            {
               this.outputText("[Themonster] goes in for a strike, but Zenji is able to intervene, blocking any opening they have on you, leaving you safe behind him.\n\n");
               this.outputText("\"<i>You’re gonna have ta try harda dan dat!</i>\" Zenji shouts.");
               return true;
            }
         }
         return false;
      }
      
      public function playerDodged() : Boolean
      {
         var _loc1_:int = this.player.speedDodge(this);
         if(_loc1_ > 0 && _loc1_ < 3)
         {
            this.outputPlayerDodged(_loc1_);
            if(this.player.zerkSereneMind())
            {
               this.pc.WrathChange(Math.round(this.player.maxWrath() * 0.01));
            }
            return true;
         }
         var _loc2_:String = this.player.getEvasionReason(false);
         switch(_loc2_)
         {
            case EVASION_EVADE:
               this.outputPlayerDodged(3);
               if(this.player.zerkSereneMind())
               {
                  this.pc.WrathChange(Math.round(this.player.maxWrath() * 0.01));
               }
               return true;
            case EVASION_MISDIRECTION:
               this.outputPlayerDodged(4);
               if(this.player.zerkSereneMind())
               {
                  this.pc.WrathChange(Math.round(this.player.maxWrath() * 0.01));
               }
               return true;
            case EVASION_FLEXIBILITY:
               this.outputPlayerDodged(5);
               if(this.player.zerkSereneMind())
               {
                  this.pc.WrathChange(Math.round(this.player.maxWrath() * 0.01));
               }
               return true;
            default:
               if(_loc2_ != null)
               {
                  this.outputPlayerDodged(6);
                  if(this.player.zerkSereneMind())
                  {
                     this.pc.WrathChange(Math.round(this.player.maxWrath() * 0.01));
                  }
                  return true;
               }
               return false;
         }
      }
      
      public function playerParry() : Boolean
      {
         if(this.combatParry())
         {
            this.outputText("You manage to block [themonster]");
            if(this.plural)
            {
               this.outputText("\' attacks ");
            }
            else
            {
               this.outputText("\'s attack ");
            }
            this.outputText("with your [weapon].\n");
            if(game.player.hasPerk(PerkLib.TwinRiposte) && game.player.weapon.isDualWielded())
            {
               this.player.createStatusEffect(StatusEffects.CounterAction,1,0,0,0);
               SceneLib.combat.basemeleeattacks();
            }
            if(game.player.hasPerk(PerkLib.Backlash) && game.player.isFistOrFistWeapon())
            {
               this.player.createStatusEffect(StatusEffects.CounterAction,1,0,0,0);
               this.outputText("As you block the blow you exploit the opening in your opponent’s guard to deliver a vicious kick.");
               SceneLib.combat.basemeleeattacks();
            }
            if(this.player.zerkSereneMind())
            {
               this.pc.WrathChange(Math.round(this.player.maxWrath() * 0.01));
            }
            return true;
         }
         return false;
      }
      
      public function playerBlock() : Boolean
      {
         if(this.combatBlock(true))
         {
            this.outputText("You block [themonster]\'s " + weaponVerb + " with your [shield]! ");
            if(game.player.hasPerk(PerkLib.ShieldCombat))
            {
               this.player.createStatusEffect(StatusEffects.CounterAction,1,0,0,0);
               SceneLib.combat.pspecials.shieldBash();
            }
            SceneLib.combat.ShieldsStatusProcs();
            if(this.player.zerkSereneMind())
            {
               this.pc.WrathChange(Math.round(this.player.maxWrath() * 0.01));
            }
            return true;
         }
         return false;
      }
      
      public function monsterIsStunned() : Boolean
      {
         var _loc2_:StatusEffectType = null;
         var _loc1_:Array = [StatusEffects.Stunned,StatusEffects.FrozenSolid,StatusEffects.StunnedTornado,StatusEffects.Polymorphed,StatusEffects.HypnosisNaga,StatusEffects.Sleep,StatusEffects.InvisibleOrStealth,StatusEffects.Fascinated,StatusEffects.Camouflage];
         for each(_loc2_ in _loc1_)
         {
            if(hasStatusEffect(_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function monsterIsConstricted() : Boolean
      {
         var _loc2_:StatusEffectType = null;
         var _loc1_:Array = [StatusEffects.ConstrictedWhip,StatusEffects.Constricted,StatusEffects.ConstrictedScylla,StatusEffects.GooEngulf,StatusEffects.EmbraceVampire,StatusEffects.ManticorePlug,StatusEffects.Pounce,StatusEffects.PouncedByCompanion,StatusEffects.GrabBear,StatusEffects.CancerGrab,StatusEffects.MysticWeb,StatusEffects.BloodWeb,StatusEffects.TelekineticGrab,StatusEffects.Entangled,StatusEffects.Swallowed,StatusEffects.Straddle,StatusEffects.SlimeInsert];
         for each(_loc2_ in _loc1_)
         {
            if(hasStatusEffect(_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function monsterIsBleeding() : Boolean
      {
         var _loc2_:StatusEffectType = null;
         var _loc1_:Array = [StatusEffects.ZenniBloodLoss,StatusEffects.KamaitachiBleed,StatusEffects.Hemorrhage,StatusEffects.SharkBiteBleed,StatusEffects.IzmaBleed,StatusEffects.CouatlHurricane,StatusEffects.GoreBleed,StatusEffects.Hemorrhage2,StatusEffects.Briarthorn];
         for each(_loc2_ in _loc1_)
         {
            if(hasStatusEffect(_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function monsterIsPoisoned() : Boolean
      {
         return hasStatusEffect(StatusEffects.PoisonDoT) || hasStatusEffect(StatusEffects.PoisonDoTH);
      }
      
      public function monsterIsLustPoisoned() : Boolean
      {
         var _loc2_:StatusEffectType = null;
         var _loc1_:Array = [StatusEffects.LustDoT,StatusEffects.LustDoTH,StatusEffects.LustStick];
         for each(_loc2_ in _loc1_)
         {
            if(hasStatusEffect(_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function monsterIsBurned() : Boolean
      {
         var _loc2_:StatusEffectType = null;
         var _loc1_:Array = [StatusEffects.BurnDoT,StatusEffects.FirePunchBurnDoT,StatusEffects.ImmolationDoT];
         for each(_loc2_ in _loc1_)
         {
            if(hasStatusEffect(_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function monsterIsFrostbiten() : Boolean
      {
         var _loc2_:StatusEffectType = null;
         var _loc1_:Array = [StatusEffects.FrostburnDoT];
         for each(_loc2_ in _loc1_)
         {
            if(hasStatusEffect(_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function monsterIsElectrocuted() : Boolean
      {
         var _loc2_:StatusEffectType = null;
         var _loc1_:Array = [StatusEffects.ElectrocutionDoT];
         for each(_loc2_ in _loc1_)
         {
            if(hasStatusEffect(_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function monsterIsHavingNecrosis() : Boolean
      {
         var _loc2_:StatusEffectType = null;
         var _loc1_:Array = [StatusEffects.NecrosisDoT];
         for each(_loc2_ in _loc1_)
         {
            if(hasStatusEffect(_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function monsterIsAcidBurned() : Boolean
      {
         var _loc2_:StatusEffectType = null;
         var _loc1_:Array = [StatusEffects.AcidDoT,StatusEffects.SandWormAcid,StatusEffects.AntAcid];
         for each(_loc2_ in _loc1_)
         {
            if(hasStatusEffect(_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function doAI() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         if(hasStatusEffect(StatusEffects.AbilityCooldown1))
         {
            if(statusEffectv1(StatusEffects.AbilityCooldown1) <= 0)
            {
               removeStatusEffect(StatusEffects.AbilityCooldown1);
            }
            else
            {
               addStatusValue(StatusEffects.AbilityCooldown1,1,-1);
            }
         }
         if(hasStatusEffect(StatusEffects.AbilityCooldown2))
         {
            if(statusEffectv1(StatusEffects.AbilityCooldown2) <= 0)
            {
               removeStatusEffect(StatusEffects.AbilityCooldown2);
            }
            else
            {
               addStatusValue(StatusEffects.AbilityCooldown2,1,-1);
            }
         }
         if(hasStatusEffect(StatusEffects.AbilityCooldown3))
         {
            if(statusEffectv1(StatusEffects.AbilityCooldown3) <= 0)
            {
               removeStatusEffect(StatusEffects.AbilityCooldown3);
            }
            else
            {
               addStatusValue(StatusEffects.AbilityCooldown3,1,-1);
            }
         }
         if(hasStatusEffect(StatusEffects.AbilityCooldown4))
         {
            if(statusEffectv1(StatusEffects.AbilityCooldown4) <= 0)
            {
               removeStatusEffect(StatusEffects.AbilityCooldown4);
            }
            else
            {
               addStatusValue(StatusEffects.AbilityCooldown4,1,-1);
            }
         }
         if(this.hasTempResolute())
         {
            _loc1_ = getPerkValue(PerkLib.Resolute,4);
            _loc2_ = getPerkValue(PerkLib.Resolute,3);
            if(_loc2_ == 1)
            {
               if(_loc1_ <= 0)
               {
                  this.clearTempResolute();
               }
               else
               {
                  setPerkValue(PerkLib.Resolute,4,_loc1_ - 1);
               }
            }
         }
         if(hasStatusEffect(StatusEffects.Lustzerking))
         {
            this.wrath += 5;
            if(statusEffectv1(StatusEffects.Lustzerking) > 1)
            {
               addStatusValue(StatusEffects.Lustzerking,1,-1);
            }
            else
            {
               weaponAttack -= statusEffectv2(StatusEffects.Lustzerking);
               removeStatusEffect(StatusEffects.Lustzerking);
            }
         }
         if(this.monsterIsStunned())
         {
            if(!this.handleStun())
            {
               return;
            }
         }
         if(hasStatusEffect(StatusEffects.Fear))
         {
            if(this is Marae)
            {
               this.outputText("\n\n\"<i>You think I\'m afraid of anything? Foolish mortal.</i>\" Marae snarls.");
               this.speStat.core.value += statusEffectv2(StatusEffects.Fear);
               removeStatusEffect(StatusEffects.Fear);
            }
            else if(!this.handleFear())
            {
               return;
            }
         }
         if(hasStatusEffect(StatusEffects.ConfusionM))
         {
            addStatusValue(StatusEffects.ConfusionM,1,-1);
            if(!this.handleConfusion() && rand(2) == 0)
            {
               return;
            }
         }
         if(SceneLib.exgartuan.exgartuanCombatUpdate())
         {
            EngineCore.outputText("\n\n");
         }
         if(this.monsterIsConstricted())
         {
            if(!this.handleConstricted())
            {
               return;
            }
         }
         if(hasStatusEffect(StatusEffects.OrcaPlay))
         {
            this.interruptAbility();
            if(!this.handleStatusEffects(StatusEffects.OrcaPlay))
            {
               return;
            }
         }
         if(hasStatusEffect(StatusEffects.Straddle))
         {
            this.interruptAbility();
            if(!this.handleStatusEffects(StatusEffects.Straddle))
            {
               return;
            }
         }
         if(hasStatusEffect(StatusEffects.Provoke))
         {
            this.interruptAbility();
            if(!this.handleStatusEffects(StatusEffects.Provoke))
            {
               addStatusValue(StatusEffects.Provoke,1,-1);
               if(!hasPerk(PerkLib.EnemyConstructType) && !hasPerk(PerkLib.EnemyFleshConstructType))
               {
                  if(statusEffectv1(StatusEffects.Provoke) <= 0)
                  {
                     armorDef += statusEffectv3(StatusEffects.Provoke);
                  }
                  this.eAttack();
                  return;
               }
            }
         }
         if(hasStatusEffect(StatusEffects.Dig))
         {
            this.outputText("\n\nYour opponent is still looking for you as you remain quietly hiding underground, away from view.");
            addStatusValue(StatusEffects.Dig,1,-1);
            return;
         }
         if(hasStatusEffect(StatusEffects.OrcaHasWackedFinish))
         {
            this.interruptAbility();
            if(!this.handleStatusEffects(StatusEffects.OrcaHasWackedFinish))
            {
               this.outputText("\n\nYour opponent is still stunned from the powerful blow of your tail.");
               createStatusEffect(StatusEffects.Stunned,2,0,0,0);
               return;
            }
         }
         if(hasStatusEffect(StatusEffects.Swarmbringer))
         {
            _loc3_ = 0;
            _loc3_ += this.str;
            _loc3_ += this.eBaseStrengthDamage();
            _loc3_ += this.weaponAttack;
            _loc3_ = Math.round(_loc3_);
            this.outputText("\n\nThe swarm continues their relentless assault, practically blinding you with their sheer numbers. You need to do something about this swarm, and quickly!");
            this.player.takePhysDamage(_loc3_,true);
            this.outputText("\n\n");
            this.player.buff("Swarmbringer").addStats({
               "str":-20,
               "spe":-20
            }).withText("Swarmbringer!").combatPermanent();
         }
         if(this.hasTempResolute() && getPerkValue(PerkLib.Resolute,3) == 2)
         {
            setPerkValue(PerkLib.Resolute,3,1);
         }
         if(this.attackSucceeded())
         {
            this.performCombatAction();
         }
      }
      
      protected function handleConstricted() : Boolean
      {
         this.interruptAbility();
         if(hasStatusEffect(StatusEffects.Entangled) || hasStatusEffect(StatusEffects.EntangledByNet) || hasStatusEffect(StatusEffects.EntangledBySpell))
         {
            if(this.player.hasPerk(PerkLib.ControlFreak))
            {
               this.ControlFreakStacking();
            }
            return false;
         }
         if(hasStatusEffect(StatusEffects.MysticWeb))
         {
            EngineCore.outputText("[Themonster] struggle to get free from your web!");
            if(statusEffectv1(StatusEffects.MysticWeb) <= 0)
            {
               EngineCore.outputText("[Themonster] struggle to get free and manage to shove you break off your webbing.");
               if(this.player.hasStatusEffect(StatusEffects.ControlFreak))
               {
                  removeStatusEffect(StatusEffects.ControlFreak);
               }
               removeStatusEffect(StatusEffects.MysticWeb);
            }
            addStatusValue(StatusEffects.MysticWeb,1,-1);
            if(this.player.hasPerk(PerkLib.ControlFreak))
            {
               this.ControlFreakStacking();
            }
            return false;
         }
         if(hasStatusEffect(StatusEffects.BloodWeb))
         {
            EngineCore.outputText("[Themonster] struggle to get free from your web!");
            if(statusEffectv1(StatusEffects.BloodWeb) <= 0)
            {
               EngineCore.outputText("[Themonster] struggle to get free and manage to shove you break off your webbing.");
               if(this.player.hasStatusEffect(StatusEffects.ControlFreak))
               {
                  removeStatusEffect(StatusEffects.ControlFreak);
               }
               removeStatusEffect(StatusEffects.BloodWeb);
            }
            addStatusValue(StatusEffects.BloodWeb,1,-1);
            if(this.player.hasPerk(PerkLib.ControlFreak))
            {
               this.ControlFreakStacking();
            }
            return false;
         }
         if(hasStatusEffect(StatusEffects.TelekineticGrab))
         {
            EngineCore.outputText("[Themonster] struggle to get free from your telekinetic grasp!");
            if(statusEffectv1(StatusEffects.TelekineticGrab) <= 0)
            {
               EngineCore.outputText("[Themonster] struggle to get free and manage to free from your telekinetic grasp.");
               if(this.player.hasStatusEffect(StatusEffects.ControlFreak))
               {
                  removeStatusEffect(StatusEffects.ControlFreak);
               }
               removeStatusEffect(StatusEffects.TelekineticGrab);
            }
            addStatusValue(StatusEffects.TelekineticGrab,1,-1);
            if(this.player.hasPerk(PerkLib.ControlFreak))
            {
               this.ControlFreakStacking();
            }
            return false;
         }
         if(hasStatusEffect(StatusEffects.Pounce))
         {
            EngineCore.outputText("[Themonster] struggle to get free.");
            if(statusEffectv1(StatusEffects.Pounce) <= 0)
            {
               EngineCore.outputText("[Themonster] struggle to get free and manage to shove you off.");
               if(hasStatusEffect(StatusEffects.DisplacerPlug))
               {
                  removeStatusEffect(StatusEffects.DisplacerPlug);
               }
               removeStatusEffect(StatusEffects.Pounce);
            }
            addStatusValue(StatusEffects.Pounce,1,-1);
            return false;
         }
         if(hasStatusEffect(StatusEffects.PouncedByCompanion))
         {
            EngineCore.outputText("[Themonster] struggle to get free.");
            if(statusEffectv1(StatusEffects.PouncedByCompanion) <= 0)
            {
               EngineCore.outputText("[Themonster] struggle to get free and manage to shove your companion off.");
               removeStatusEffect(StatusEffects.PouncedByCompanion);
            }
            addStatusValue(StatusEffects.PouncedByCompanion,1,-1);
            return false;
         }
         if(hasStatusEffect(StatusEffects.ManticorePlug))
         {
            EngineCore.outputText("[Themonster] pulls to unplug your tail from [monster his] " + cockDescriptShort() + ".");
            if(statusEffectv1(StatusEffects.ManticorePlug) <= 0)
            {
               EngineCore.outputText("[Themonster] pulls to unplug your tail from [monster his] " + cockDescriptShort() + " and manages with great efforts to get it off.");
               if(statusEffectv3(StatusEffects.ManticorePlug) >= 1)
               {
                  EngineCore.outputText("You lick your paws in delight still feeling the remains of your recent meal in your tail.");
               }
               else
               {
                  EngineCore.outputText("You growl in annoyance at your denied meal.");
               }
               createStatusEffect(StatusEffects.Straddle,statusEffectv2(StatusEffects.ManticorePlug),0,0,0);
               removeStatusEffect(StatusEffects.ManticorePlug);
            }
            addStatusValue(StatusEffects.ManticorePlug,1,-1);
            return false;
         }
         if(hasStatusEffect(StatusEffects.DisplacerPlug))
         {
            EngineCore.outputText("[Themonster] struggle to unplug your tentacles suckers.");
            if(statusEffectv1(StatusEffects.DisplacerPlug) <= 0)
            {
               EngineCore.outputText("[Themonster] struggle to unplug your tentacles suckers from [monster his] " + breastDescript(0) + " and manages with great efforts to get them off.");
               if(statusEffectv3(StatusEffects.DisplacerPlug) >= 1)
               {
                  EngineCore.outputText("You lick your paws in delight still feeling the remains of the recent milk flow in your tentacles.");
               }
               else
               {
                  EngineCore.outputText("You growl in annoyance at your denied meal.");
               }
               removeStatusEffect(StatusEffects.DisplacerPlug);
            }
            addStatusValue(StatusEffects.DisplacerPlug,1,-1);
            return false;
         }
         if(hasStatusEffect(StatusEffects.SlimeInsert))
         {
            EngineCore.outputText("[Themonster] struggle to force you out of [monster his] body.");
            if(statusEffectv1(StatusEffects.SlimeInsert) <= 0)
            {
               EngineCore.outputText("[Themonster] struggle to force you out of [monster his] body.");
               if(statusEffectv3(StatusEffects.SlimeInsert) >= 1)
               {
                  EngineCore.outputText("You drool in pleasure, your opponent fluids still floating within your body.");
               }
               else
               {
                  EngineCore.outputText("You sigh in frustration as you couldn\'t extract anything from your unwilling partner.");
               }
               createStatusEffect(StatusEffects.Straddle,statusEffectv2(StatusEffects.SlimeInsert),0,0,0);
               removeStatusEffect(StatusEffects.SlimeInsert);
            }
            addStatusValue(StatusEffects.SlimeInsert,1,-1);
            return false;
         }
         if(hasStatusEffect(StatusEffects.StraddleRoundLeft))
         {
            addStatusValue(StatusEffects.StraddleRoundLeft,1,-1);
            if(statusEffectv1(StatusEffects.StraddleRoundLeft) <= 0)
            {
               removeStatusEffect(StatusEffects.Straddle);
               removeStatusEffect(StatusEffects.StraddleRoundLeft);
               if(this.player.isRace(Races.MUMMY))
               {
                  EngineCore.outputText("Your victim finally manages to break free from your bandages, shoving you off.");
               }
               else
               {
                  EngineCore.outputText("Your opponent finally manages to struggle free of your grapple!");
               }
            }
            return false;
         }
         if(LowerBody.hasTentacles(this.player))
         {
            EngineCore.outputText("Your prey pushes at your tentacles, twisting and writhing in an effort to escape from your tentacle\'s tight bonds.");
            if(statusEffectv1(StatusEffects.ConstrictedScylla) <= 0)
            {
               EngineCore.outputText("  [Themonster] proves to be too much for your tentacles to handle, breaking free of your tightly bound coils.");
               if(this.player.hasStatusEffect(StatusEffects.ControlFreak))
               {
                  removeStatusEffect(StatusEffects.ControlFreak);
               }
               removeStatusEffect(StatusEffects.ConstrictedScylla);
            }
            if(this.player.perkv1(IMutationsLib.ScyllaInkGlandsIM) < 4)
            {
               addStatusValue(StatusEffects.ConstrictedScylla,1,-1);
            }
            if(this.player.hasPerk(PerkLib.ControlFreak))
            {
               this.ControlFreakStacking();
            }
            return false;
         }
         if(LowerBody.hasPincers(this.player))
         {
            EngineCore.outputText("Your prey pushes at your pincer, twisting and writhing in an effort to escape from your iron grip.");
            if(statusEffectv1(StatusEffects.CancerGrab) <= 0)
            {
               EngineCore.outputText("  [Themonster] proves to be too much for your pincer to handle, breaking free of your iron grip.");
               removeStatusEffect(StatusEffects.CancerGrab);
            }
            addStatusValue(StatusEffects.CancerGrab,1,-1);
            return false;
         }
         if(LowerBody.isGoo(this.player))
         {
            EngineCore.outputText("[Themonster] struggle in your fluid form kicking and screaming to try and get out.");
            if(statusEffectv1(StatusEffects.GooEngulf) <= 0)
            {
               EngineCore.outputText("  [Themonster] proves to be too much for your slimy body to handle, breaking free of your fluids.");
               if(this.player.hasStatusEffect(StatusEffects.ControlFreak))
               {
                  removeStatusEffect(StatusEffects.ControlFreak);
               }
               removeStatusEffect(StatusEffects.GooEngulf);
            }
            addStatusValue(StatusEffects.GooEngulf,1,-1);
            if(this.player.hasPerk(PerkLib.ControlFreak))
            {
               this.ControlFreakStacking();
            }
            return false;
         }
         if(hasStatusEffect(StatusEffects.ConstrictedWhip))
         {
            EngineCore.outputText("[Themonster] pushes, twisting and writhing in an effort to escape from your whip\'s tight bonds.");
            if(statusEffectv1(StatusEffects.ConstrictedWhip) <= 0)
            {
               EngineCore.outputText("  [Themonster] proves to be too much for your whip to handle, breaking free of your tightly bound whip coils.");
               if(this.player.hasStatusEffect(StatusEffects.ControlFreak))
               {
                  removeStatusEffect(StatusEffects.ControlFreak);
               }
               removeStatusEffect(StatusEffects.ConstrictedWhip);
            }
            addStatusValue(StatusEffects.ConstrictedWhip,1,-1);
            if(this.player.hasPerk(PerkLib.ControlFreak))
            {
               this.ControlFreakStacking();
            }
            return false;
         }
         if(hasStatusEffect(StatusEffects.EmbraceVampire))
         {
            if(statusEffectv1(StatusEffects.EmbraceVampire) <= 0)
            {
               EngineCore.outputText("You try to maintain your grip but [themonster] shove you off escaping your embrace!");
               removeStatusEffect(StatusEffects.EmbraceVampire);
            }
            else
            {
               EngineCore.outputText("[Themonster] struggle but you manage to maintain the embrace.");
            }
            addStatusValue(StatusEffects.EmbraceVampire,1,-1);
            return false;
         }
         if(hasStatusEffect(StatusEffects.GrabBear))
         {
            if(statusEffectv1(StatusEffects.GrabBear) <= 0)
            {
               EngineCore.outputText("You try to maintain your grip but [themonster] shove you off escaping your grab!");
               removeStatusEffect(StatusEffects.GrabBear);
            }
            else
            {
               EngineCore.outputText("[Themonster] struggle but you manage to maintain the grab.");
            }
            addStatusValue(StatusEffects.GrabBear,1,-1);
            return false;
         }
         if(hasStatusEffect(StatusEffects.Swallowed))
         {
            if(statusEffectv1(StatusEffects.Swallowed) <= 0)
            {
               EngineCore.outputText("Desperately punching around to get free from the fleshy tentacle hell that is your insides your opponent finally strikes a weak spot forcing you to spit [monster him] out as you contort yourself.");
               if(this.player.hasStatusEffect(StatusEffects.ControlFreak))
               {
                  removeStatusEffect(StatusEffects.ControlFreak);
               }
               removeStatusEffect(StatusEffects.Swallowed);
               removeStatusEffect(StatusEffects.Dig);
            }
            else
            {
               EngineCore.outputText("Your newest unwilling mate tries really hard to get free but simply fails to inflict any lasting damage to you.");
            }
            addStatusValue(StatusEffects.Swallowed,1,-1);
            if(this.player.hasPerk(PerkLib.ControlFreak))
            {
               this.ControlFreakStacking();
            }
            return false;
         }
         if(hasStatusEffect(StatusEffects.Straddle))
         {
            if(this.player.hasPerk(PerkLib.ControlFreak))
            {
               this.ControlFreakStacking();
            }
            return false;
         }
         EngineCore.outputText("Your prey pushes at your tail, twisting and writhing in an effort to escape from your tail\'s tight bonds.");
         if(statusEffectv1(StatusEffects.Constricted) <= 0)
         {
            EngineCore.outputText("  [Themonster] proves to be too much for your tail to handle, breaking free of your tightly bound coils.");
            if(this.player.hasStatusEffect(StatusEffects.ControlFreak))
            {
               removeStatusEffect(StatusEffects.ControlFreak);
            }
            removeStatusEffect(StatusEffects.Constricted);
         }
         addStatusValue(StatusEffects.Constricted,1,-1);
         if(this.player.hasPerk(PerkLib.ControlFreak))
         {
            this.ControlFreakStacking();
         }
         return false;
      }
      
      private function ControlFreakStacking() : void
      {
         if(this.player.hasStatusEffect(StatusEffects.ControlFreak))
         {
            this.player.addStatusValue(StatusEffects.ControlFreak,1,0.5);
         }
         else
         {
            this.player.createStatusEffect(StatusEffects.ControlFreak,1.5,0,0,0);
         }
      }
      
      protected function handleConfusion() : Boolean
      {
         this.interruptAbility();
         if(statusEffectv1(StatusEffects.ConfusionM) == 0)
         {
            removeStatusEffect(StatusEffects.ConfusionM);
            if(this.plural)
            {
               EngineCore.outputText("Your foes shake free of their confusion and ready themselves for battle.");
            }
            else
            {
               EngineCore.outputText("Your foe shakes free of its confusion and readies itself for battle.");
            }
         }
         else
         {
            EngineCore.outputText("[Themonster] wobble about in confusion!");
         }
         return false;
      }
      
      protected function handleFear() : Boolean
      {
         this.interruptAbility();
         if(statusEffectv1(StatusEffects.Fear) == 0)
         {
            if(this.plural)
            {
               this.speStat.core.value += statusEffectv2(StatusEffects.Fear);
               removeStatusEffect(StatusEffects.Fear);
               EngineCore.outputText("Your foes shake free of their fear and ready themselves for battle.");
            }
            else
            {
               this.speStat.core.value += statusEffectv2(StatusEffects.Fear);
               removeStatusEffect(StatusEffects.Fear);
               EngineCore.outputText("Your foe shakes free of its fear and readies itself for battle.");
            }
         }
         else
         {
            addStatusValue(StatusEffects.Fear,1,-1);
            if(this.plural)
            {
               EngineCore.outputText("[Themonster] are too busy shivering with fear to fight.");
            }
            else
            {
               EngineCore.outputText("[Themonster] is too busy shivering with fear to fight.");
            }
         }
         return false;
      }
      
      protected function handleStun() : Boolean
      {
         this.interruptAbility();
         if(statusEffectv1(StatusEffects.Stunned) <= 0)
         {
            this.handleStunEnd(StatusEffects.Stunned);
         }
         else
         {
            addStatusValue(StatusEffects.Stunned,1,-1);
         }
         if(hasPerk(PerkLib.EnemyResiliance))
         {
            addStatusValue(StatusEffects.Stunned,1,-5);
         }
         if(statusEffectv1(StatusEffects.StunnedTornado) <= 0)
         {
            this.handleStunEnd(StatusEffects.StunnedTornado);
         }
         else
         {
            EngineCore.outputText("[Themonster] is still caught in the tornado.");
            addStatusValue(StatusEffects.StunnedTornado,1,-1);
            if(hasPerk(PerkLib.EnemyResiliance))
            {
               addStatusValue(StatusEffects.StunnedTornado,1,-5);
            }
         }
         if(hasStatusEffect(StatusEffects.InkBlind))
         {
            if(this.plural)
            {
               EngineCore.outputText("Your foes are busy trying to remove the ink and therefore does no other action than flay their hand about its faces.");
            }
            else
            {
               EngineCore.outputText("Your foe is busy trying to remove the ink and therefore does no other action than flay its hand about its face.");
            }
         }
         if(hasStatusEffect(StatusEffects.Fascinated))
         {
            if(this.plural)
            {
               EngineCore.outputText("Your opponents stares emptily in the space in front of [monster him] a dreamy expression on [monster his] face, totally entranced. A brief moment later [monster he] realises [monster he]\'s been doing nothing for the past few seconds and snaps out of it.");
            }
            else
            {
               EngineCore.outputText("Your opponent stares emptily in the space in front of [monster him] a dreamy expression on [monster his] face, totally entranced. A brief moment later [monster he] realises [monster he]\'s been doing nothing for the past few seconds and snaps out of it.");
            }
            this.handleStunEnd(StatusEffects.Fascinated);
         }
         else if(hasStatusEffect(StatusEffects.FrozenSolid))
         {
            if(this.plural)
            {
               EngineCore.outputText("Your foes are too busy trying to break out of their icy prison to fight back.");
            }
            else
            {
               EngineCore.outputText("Your foe is too busy trying to break out of its icy prison to fight back.");
            }
         }
         else if(hasStatusEffect(StatusEffects.Sleep))
         {
            if(this.plural)
            {
               EngineCore.outputText("Your foes are fast asleep.");
            }
            else
            {
               EngineCore.outputText("Your foe is fast asleep.");
            }
         }
         else if(hasStatusEffect(StatusEffects.InvisibleOrStealth) || hasStatusEffect(StatusEffects.Camouflage))
         {
            if(this.plural)
            {
               EngineCore.outputText("Your foes are still looking for you, swearing in annoyance.");
            }
            else
            {
               EngineCore.outputText("Your foe is still looking for you, swearing in annoyance.");
            }
         }
         else if(hasStatusEffect(StatusEffects.Polymorphed))
         {
            EngineCore.outputText("[Themonster] is fighting against the curse.");
         }
         else if(hasStatusEffect(StatusEffects.MonsterAttacksDisabled))
         {
            EngineCore.outputText("[Themonster] tries to hit you, but is unable to reach you!");
         }
         else if(this.plural)
         {
            EngineCore.outputText("Your foes are too dazed from your last hit to strike back!");
         }
         else
         {
            EngineCore.outputText("Your foe is too dazed from your last hit to strike back!");
            if(hasStatusEffect(StatusEffects.Uber) && this is Marae)
            {
               EngineCore.outputText(" You\'ve managed to interrupt her smite attack!");
               removeStatusEffect(StatusEffects.Uber);
            }
         }
         return false;
      }
      
      public function handleStunEnd(param1:StatusEffectType) : void
      {
         if(hasStatusEffect(param1) && this.canGainTempStunImmunity())
         {
            createPerk(PerkLib.Resolute,0,0,2,this.resoluteBuffDuration);
            this.outputText("<b>[Themonster] is now temporarily resistant to being stunned!</b>\n\n");
         }
         removeStatusEffect(param1);
      }
      
      public function canGainTempStunImmunity() : Boolean
      {
         return (hasPerk(PerkLib.EnemyBossType) || hasPerk(PerkLib.EnemyChampionType) || hasPerk(PerkLib.EnemyEliteType)) && !hasPerk(PerkLib.Resolute);
      }
      
      public function clearTempResolute(param1:Boolean = true) : void
      {
         if(this.hasTempResolute())
         {
            removePerk(PerkLib.Resolute);
            if(param1)
            {
               this.outputText("<b>[Themonster] is no longer resistant to being stunned!</b>\n\n");
            }
         }
      }
      
      public function hasTempResolute() : Boolean
      {
         return hasPerk(PerkLib.Resolute) && (getPerkValue(PerkLib.Resolute,3) == 1 || getPerkValue(PerkLib.Resolute,3) == 2);
      }
      
      public function interruptAbility() : void
      {
      }
      
      protected function doNothing(param1:Boolean = true, param2:String = "") : void
      {
         if(param1)
         {
            this.outputText("Unable to do anything [monster a] [monster name] takes a defensive stance ready to prepare for your attacks");
            if(EngineCore.silly())
            {
               this.outputText(" screaming [race]phobic insults");
            }
            this.outputText(".");
         }
         else
         {
            this.outputText("" + param2 + "");
         }
      }
      
      public function preAttackSeal() : Boolean
      {
         return true;
      }
      
      public function preAttack() : void
      {
      }
      
      public function midAttackSkip() : Boolean
      {
         return true;
      }
      
      public function midAttackSeal() : Boolean
      {
         return true;
      }
      
      public function midDodge() : void
      {
         if(this.player.weapon is HuntsmansCane && rand(2) == 0)
         {
            if(rand(2) == 0)
            {
               this.outputText("You slice through the air with your cane, completely missing your enemy.");
            }
            else
            {
               this.outputText("You lunge at your enemy with the cane.  It glows with a golden light but fails to actually hit anything.");
            }
         }
         if(!SceneLib.combat.MSGControll)
         {
            if(spe - this.player.spe < 8)
            {
               this.outputText("[Themonster] narrowly avoids your attack!");
            }
            if(spe - this.player.spe >= 8 && spe - this.player.spe < 20)
            {
               this.outputText("[Themonster] dodges your attack with superior speed!");
            }
            if(spe - this.player.spe >= 20)
            {
               this.outputText("[Themonster] deftly avoids your attack.");
            }
         }
      }
      
      public function postDodge() : Boolean
      {
         return true;
      }
      
      public function preMeleeDmg(param1:Number) : Number
      {
         return param1;
      }
      
      public function postMeleeDmg() : void
      {
      }
      
      public function postMeleeDmgSkip(param1:int) : Boolean
      {
         return true;
      }
      
      public function preMeleeMissed() : void
      {
         this.outputText("You swing your [weapon] ferociously, confident that you can strike a crushing blow. In your confidence, you focus too much on force, and not where your swing is headed. You miss, your enemy barely needing to move to evade your blow.\n");
      }
      
      public function postPlayerBusyBtnSpecial(param1:ButtonData, param2:ButtonData) : void
      {
      }
      
      public function changeBtnWhenBound(param1:ButtonData, param2:ButtonData) : void
      {
      }
      
      public function combatStatusesUpdateWhenBound() : void
      {
      }
      
      public function playerBoundStruggle() : Boolean
      {
         return false;
      }
      
      public function playerBoundWait() : Boolean
      {
         return false;
      }
      
      protected function tentacleBindUpdateWhenBound() : void
      {
         this.outputText("You are firmly trapped in the tentacle\'s coils.  <b>The only thing you can try to do is struggle free!</b>\n\n");
         if(flags[kFLAGS.PC_FETISH] >= 2)
         {
            this.outputText("Wrapped tightly in the tentacles, you find it hard to resist becoming more and more aroused...\n\n");
            this.player.takeLustDamage(3,true);
         }
      }
      
      protected function nagaBindUpdateWhenBound() : void
      {
         if(flags[kFLAGS.PC_FETISH] >= 2)
         {
            this.outputText("Coiled tightly by [themonster] and utterly immobilized, you can\'t help but become aroused thanks to your bondage fetish.\n\n");
            this.player.takeLustDamage(5,true);
         }
      }
      
      protected function tentacleBindStruggle() : Boolean
      {
         this.clearOutput();
         this.outputText("You struggle with all of your might to free yourself from the tentacles before the creature can fulfill whatever unholy desire it has for you.\n");
         if(SceneLib.combat.struggleCentralizedCheck())
         {
            this.outputText("As the creature attempts to adjust your position in its grip, you free one of your [legs] and hit the beast in its beak, causing it to let out an inhuman cry and drop you to the ground smartly.\n\n");
            this.player.removeStatusEffect(StatusEffects.PlayerBoundPhysical);
            createStatusEffect(StatusEffects.TentacleCoolDown,3,0,0,0);
            return false;
         }
         this.outputText("Despite trying to escape, the creature only tightens its grip, making it difficult to breathe.\n\n");
         this.player.takePhysDamage(5);
         if(this.player.cocks.length > 0)
         {
            this.outputText("The creature continues spiraling around your cock, sending shivers up and down your body. You must escape or this creature will overwhelm you!");
         }
         else if(this.player.hasVagina())
         {
            this.outputText("The creature continues sucking your clit and now has latched two more suckers on your nipples, amplifying your growing lust. You must escape or you will become a mere toy to this thing!");
         }
         else
         {
            this.outputText("The creature continues probing at your asshole and has now latched " + num2Text(this.player.totalNipples()) + " more suckers onto your nipples, amplifying your growing lust.  You must escape or you will become a mere toy to this thing!");
         }
         this.player.takeLustDamage(3 + this.player.effectiveSensitivity() / 10 + this.player.lib / 20,true);
         return true;
      }
      
      protected function tentacleBindWait() : Boolean
      {
         this.clearOutput();
         if(this.player.cocks.length > 0)
         {
            this.outputText("The creature continues spiraling around your cock, sending shivers up and down your body. You must escape or this creature will overwhelm you!");
         }
         else if(this.player.hasVagina())
         {
            this.outputText("The creature continues sucking your clit and now has latched two more suckers on your nipples, amplifying your growing lust. You must escape or you will become a mere toy to this thing!");
         }
         else
         {
            this.outputText("The creature continues probing at your asshole and has now latched " + num2Text(this.player.totalNipples()) + " more suckers onto your nipples, amplifying your growing lust.  You must escape or you will become a mere toy to this thing!");
         }
         this.player.takeLustDamage(8 + this.player.effectiveSensitivity() / 10,true);
         return true;
      }
      
      protected function nagaBindWait() : Boolean
      {
         this.clearOutput();
         this.outputText("The [monster name]\'s grip on you tightens as you relax into the stimulating pressure.");
         this.player.takeLustDamage(this.player.effectiveSensitivity() / 5 + 5,true);
         this.player.takePhysDamage(5 + rand(5));
         return true;
      }
      
      public function monsterSlimeMetabolismRecovery() : void
      {
         var _loc1_:Number = 0.01;
         _loc1_ += 0.01 * perkv1(IMutationsLib.SlimeMetabolismIM);
         this.pc.HPChange(Math.round(this.maxHP() * _loc1_),false,false);
         this.pc.ManaChange(Math.round(this.maxMana() * _loc1_));
         EngineCore.changeFatigue(-Math.round(this.maxFatigue() * _loc1_));
      }
      
      public function doDamageBefore(param1:Number) : Number
      {
         return param1;
      }
      
      public function doMagicDamageBefore(param1:Number) : Number
      {
         return param1;
      }
      
      public function doFireDamageBefore(param1:Number) : Number
      {
         return param1;
      }
      
      public function doIceDamageBefore(param1:Number) : Number
      {
         return param1;
      }
      
      public function doLightningDamageBefore(param1:Number) : Number
      {
         return param1;
      }
      
      public function doDarknessDamageBefore(param1:Number) : Number
      {
         return param1;
      }
      
      public function doPoisonDamageBefore(param1:Number) : Number
      {
         return param1;
      }
      
      public function doWindDamageBefore(param1:Number) : Number
      {
         return param1;
      }
      
      public function doWaterDamageBefore(param1:Number) : Number
      {
         return param1;
      }
      
      public function doEarthDamageBefore(param1:Number) : Number
      {
         return param1;
      }
      
      public function doAcidDamageBefore(param1:Number) : Number
      {
         return param1;
      }
      
      public function doPsychicDamageBefore(param1:Number) : Number
      {
         return param1;
      }
      
      public function doTrueDamageBefore(param1:Number) : Number
      {
         return param1;
      }
      
      public function handleStatusEffects(param1:StatusEffectType) : Boolean
      {
         return false;
      }
      
      public function preCompanionSeal(param1:String) : Boolean
      {
         return true;
      }
      
      public function postCompanionAction() : void
      {
      }
      
      public function displaySpecialStatuses() : Array
      {
         return [];
      }
      
      protected function performCombatAction() : void
      {
         if(!this.abilities || this.abilities.length == 0)
         {
            this.abilities = [{
               "call":this.eAttack,
               "type":ABILITY_PHYSICAL,
               "range":RANGE_MELEE,
               "tags":[]
            },{
               "call":this.special1,
               "type":ABILITY_PHYSICAL,
               "range":RANGE_MELEE,
               "tags":[]
            },{
               "call":this.special2,
               "type":ABILITY_PHYSICAL,
               "range":RANGE_MELEE,
               "tags":[]
            },{
               "call":this.special3,
               "type":ABILITY_PHYSICAL,
               "range":RANGE_MELEE,
               "tags":[]
            }];
         }
         var _loc1_:Object = pickRandomAbility(this.abilities,this.player);
         if(!_loc1_)
         {
            this.doNothing();
            return;
         }
         _loc1_.call();
      }
      
      public function defeated(param1:Boolean) : void
      {
         SceneLib.combat.finishCombat();
      }
      
      public function won(param1:Boolean, param2:Boolean) : void
      {
         var _loc3_:Number = NaN;
         if(param1)
         {
            this.player.HP = 1;
            this.outputText("Your wounds are too great to bear, and you fall unconscious.",true);
         }
         else
         {
            this.outputText("Your desire reaches uncontrollable levels, and you end up openly masturbating.\n\nThe lust and pleasure cause you to black out for hours on end.",true);
            this.player.lust = 0;
         }
         game.inCombat = false;
         game.player.clearStatuses(false);
         if(!this.player.hasCock() && !this.player.hasStatusEffect(StatusEffects.MeetXuviel) && this.player.necklace != this.necklaces.SILCNEC && !flags[kFLAGS.IN_INGNAM] && !this.player.hasStatusEffect(StatusEffects.SoulArena) && !this.inDungeon && !hasPerk(PerkLib.NoSilverNecklaceGained))
         {
            this.outputText("\n\nYou\'ll probably wake up in six hours or so. Strangely, you discover a necklace you don’t recall putting on before around your neck. It is a simple chain with a silver cross.");
            this.player.createStatusEffect(StatusEffects.MeetXuviel,0,0,0,0);
            SceneLib.explorationEngine.stopExploring();
            SceneLib.inventory.takeItem(this.player.unequipNecklace(),SceneLib.camp.returnToCampUseSixHours);
            this.player.setNecklace(this.necklaces.SILCNEC);
         }
         else
         {
            _loc3_ = rand(10) + 1;
            if(_loc3_ > this.player.gems)
            {
               _loc3_ = this.player.gems;
            }
            this.outputText("\n\nYou\'ll probably wake up in six hours or so, missing " + _loc3_ + " gems.");
            this.player.gems -= _loc3_;
            SceneLib.explorationEngine.stopExploring();
            EngineCore.doNext(SceneLib.camp.returnToCampUseSixHours);
         }
      }
      
      final public function defeated_(param1:Boolean) : void
      {
         if(this.onDefeated != null)
         {
            this.onDefeated(param1);
         }
         else
         {
            this.defeated(param1);
         }
      }
      
      final public function won_(param1:Boolean, param2:Boolean) : void
      {
         if(this.onWon != null)
         {
            this.onWon(param1,param2);
         }
         else
         {
            this.won(param1,param2);
         }
      }
      
      public function teased(param1:Number, param2:Boolean = true, param3:Boolean = true, param4:Boolean = false) : void
      {
         var _loc5_:Number = NaN;
         if(param2)
         {
            this.outputDefaultTeaseReaction(param1);
         }
         if(param1 > 0)
         {
            if(hasStatusEffect(StatusEffects.ImpUber))
            {
               this.outputText("\nThe imps in the back stumble over their spell, their loincloths tenting obviously as your display interrupts their casting.  One of them spontaneously orgasms, having managed to have his spell backfire.  He falls over, weakly twitching as a growing puddle of whiteness surrounds his defeated form.");
               HP -= this.bonusHP * 0.05;
               lust -= 15;
               removeStatusEffect(StatusEffects.ImpUber);
               createStatusEffect(StatusEffects.ImpSkip,0,0,0,0);
            }
         }
         if(hasStatusEffect(StatusEffects.BerzerkingSiegweird))
         {
            param1 *= 0.5;
         }
         if(this.player.isGoblinoid() && this.player.perkv1(IMutationsLib.GoblinOvariesIM) >= 3 && hasCock())
         {
            _loc5_ = 1.25;
            if(this.player.perkv1(IMutationsLib.GoblinOvariesIM) >= 4)
            {
               _loc5_ += 0.25;
            }
            param1 *= _loc5_;
         }
         this.applyTease(param1,param3,param4);
      }
      
      protected function outputDefaultTeaseReaction(param1:Number) : void
      {
         if(hasPerk(PerkLib.EnemyConstructType) && !hasPerk(PerkLib.Sentience))
         {
            if(param1 == 0)
            {
               this.outputText("\n\nYour actions do not seem to leave any visible change on [themonster].");
            }
            if(param1 >= 0 && param1 < 10)
            {
               this.outputText("\n\nYour actions causes visible cracks over [themonster] rigid body. It would seem lust is a form of energy highly incompatible with this magical construct" + (this.plural ? "s" : "") + " constitution.");
            }
            if(param1 >= 10 && param1 < 20)
            {
               this.outputText("\n\nYour action causes the already visible crack in [themonster] structure to expend as lust clash with whatever magic is making the golem" + (this.plural ? "s" : "") + " function ravaging " + (this.plural ? "their" : "its") + " body from the inside.");
            }
            if(param1 >= 20)
            {
               this.outputText("\n\nYour action causes visible chunks of [themonster] to fall apart as lust ravage its magical structure just a little more and the construct" + (this.plural ? "s" : "") + " will break down into rubbles! ");
               this.outputText("At time the construct" + (this.plural ? "s" : "") + " movement seems to stop or freeze causing it to eraticaly halt and resume " + (this.plural ? "their" : "its") + " action at random.  ");
            }
         }
         else if(this.plural)
         {
            if(param1 == 0)
            {
               this.outputText("\n\n[Themonster] seem unimpressed.");
            }
            if(param1 > 0 && param1 < 4)
            {
               this.outputText("\n[Themonster] look intrigued by what " + this.pronoun1 + " see.");
            }
            if(param1 >= 4 && param1 < 10)
            {
               this.outputText("\n[Themonster] definitely seem to be enjoying the show.");
            }
            if(param1 >= 10 && param1 < 15)
            {
               this.outputText("\n[Themonster] openly stroke " + this.pronoun2 + "selves as " + this.pronoun1 + " watch you.");
            }
            if(param1 >= 15 && param1 < 20)
            {
               this.outputText("\n[Themonster] flush hotly with desire, " + this.pronoun3 + " eyes filled with longing.");
            }
            if(param1 >= 20)
            {
               this.outputText("\n[Themonster] lick " + this.pronoun3 + " lips in anticipation, " + this.pronoun3 + " hands idly stroking " + this.pronoun3 + " bodies.");
            }
         }
         else
         {
            if(param1 == 0)
            {
               this.outputText("\n[Themonster] seems unimpressed.");
            }
            if(param1 > 0 && param1 < 4)
            {
               if(this.plural)
               {
                  this.outputText("\n[Themonster] looks intrigued by what " + this.pronoun1 + " see.");
               }
               else
               {
                  this.outputText("\n[Themonster] looks intrigued by what " + this.pronoun1 + " sees.");
               }
            }
            if(param1 >= 4 && param1 < 10)
            {
               this.outputText("\n[Themonster] definitely seems to be enjoying the show.");
            }
            if(param1 >= 10 && param1 < 15)
            {
               if(this.plural)
               {
                  this.outputText("\n[Themonster] openly strokes " + this.pronoun2 + "selves as " + this.pronoun1 + " watch you.");
               }
               else
               {
                  this.outputText("\n[Themonster] openly strokes " + this.pronoun2 + "self as " + this.pronoun1 + " watches you.");
               }
            }
            if(param1 >= 15 && param1 < 20)
            {
               if(this.plural)
               {
                  this.outputText("\n[Themonster] flush hotly with desire, " + this.pronoun3 + " eyes filling with longing.");
               }
               else
               {
                  this.outputText("\n[Themonster] flushes hotly with desire, " + this.pronoun3 + " eyes filled with longing.");
               }
            }
            if(param1 >= 20)
            {
               if(this.plural)
               {
                  this.outputText("\n[Themonster] licks " + this.pronoun3 + " lips in anticipation, " + this.pronoun3 + " hands idly stroking " + this.pronoun3 + " own bodies.");
               }
               else
               {
                  this.outputText("\n[Themonster] licks " + this.pronoun3 + " lips in anticipation, " + this.pronoun3 + " hands idly stroking " + this.pronoun3 + " own body.");
               }
            }
         }
      }
      
      protected function applyTease(param1:Number, param2:Boolean = true, param3:Boolean = false) : void
      {
         if(this.damageReductionBasedOnDifficulty() > 1)
         {
            param1 *= 1 / this.damageReductionBasedOnDifficulty();
         }
         if(param3 && param1 > this.maxLust() * 0.1)
         {
            param1 = this.maxLust() * 0.1;
         }
         param1 *= SceneLib.combat.doDamageReduction();
         param1 = Math.round(param1);
         lust += param1;
         if(param2)
         {
            SceneLib.combat.CommasForDigits(param1,true);
         }
         if(this.player.armor == this.armors.ELFDRES && this.player.isElf() && flags[kFLAGS.COMBAT_TEASE_HEALING] == 0 && param1 >= 1)
         {
            if(param2)
            {
               this.outputText(" You cool down a little bit ");
            }
            this.player.takeLustDamage(Math.round(-(this.player.maxLust() * 0.01)),param2,true);
         }
      }
      
      public function generateDebugDescription() : String
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Cock = null;
         var _loc9_:VaginaClass = null;
         var _loc10_:String = null;
         var _loc11_:BreastRowClass = null;
         _loc2_ = this.plural ? "are" : "is";
         _loc3_ = this.plural ? "have" : "has";
         _loc4_ = this.Pronoun1 + " " + _loc2_ + " ";
         _loc5_ = this.Pronoun1 + " " + _loc3_ + " ";
         _loc1_ = "You are inspecting " + a + short + " (imageName=\'" + this.imageName + "\', class=\'" + getQualifiedClassName(this) + "\'). You are fighting " + this.pronoun2 + ".\n\n";
         _loc1_ += _loc4_ + (Appearance.DEFAULT_GENDER_NAMES[gender] || "gender#" + gender) + " with " + Appearance.numberOfThings(cocks.length,"cock") + ", " + Appearance.numberOfThings(vaginas.length,"vagina") + " and " + Appearance.numberOfThings(breastRows.length,"breast row") + ".\n\n";
         _loc1_ += _loc4_ + Appearance.inchesAndFeetsAndInches(tallness) + " tall with " + Appearance.describeByScale(hips.type,Appearance.DEFAULT_HIP_RATING_SCALES,"thinner than","wider than") + " hips and " + Appearance.describeByScale(butt.type,Appearance.DEFAULT_BUTT_RATING_SCALES,"thinner than","wider than") + " butt.\n";
         _loc1_ += this.Pronoun3 + " lower body is " + Object(LowerBody.Types[lowerBody] || {}).name;
         _loc1_ += ", " + this.pronoun3 + " arms are " + Object(Arms.Types[arms.type] || {}).name;
         _loc1_ += ", " + this.pronoun1 + " " + _loc3_ + " " + bodyColor + " " + skinAdj + " " + skinDesc + " (base " + Object(Skin.SkinTypes[skin.baseType()] || {}).id + ")." + " (coat " + Object(Skin.SkinTypes[skin.coatType()] || {}).id + ")." + "\n";
         _loc1_ += _loc5_;
         if(hairLength > 0)
         {
            _loc1_ += hairColor + " " + Appearance.inchesAndFeetsAndInches(hairLength) + " long " + Object(Hair.Types[hairType] || {}).name + " hair.\n";
         }
         else
         {
            _loc1_ += "no hair.\n";
         }
         _loc1_ += _loc5_;
         if(beardLength > 0)
         {
            _loc1_ += hairColor + " " + Appearance.inchesAndFeetsAndInches(beardLength) + " long " + Object(Beard.Types[beardStyle] || {}).name + " beard.\n";
         }
         else
         {
            _loc1_ += "no beard.\n";
         }
         _loc1_ += _loc5_ + Object(Face.Types[faceType] || {}).name + " face, " + Object(Ears.Types[ears.type] || {}).name + " ears, " + Object(Tongue.Types[tongue.type] || {}).name + " tongue and " + Object(Eyes.Types[eyes.type] || {}).name + " eyes.\n";
         _loc1_ += _loc5_;
         if(tailType == Tail.NONE)
         {
            _loc1_ += "no tail, ";
         }
         else
         {
            _loc1_ += Object(Tail.Types[tailType] || {}).name + " " + tailCount + " tails with venom=" + tailVenom + " and recharge=" + tailRecharge + ", ";
         }
         if(horns.type == Horns.NONE)
         {
            _loc1_ += "no horns, ";
         }
         else
         {
            _loc1_ += horns.count + " " + Object(Horns.Types[horns.type] || {}).name + " horns, ";
         }
         if(wings.type == Wings.NONE)
         {
            _loc1_ += "no wings, ";
         }
         else
         {
            _loc1_ += wings.desc + " wings (type " + Object(Wings.Types[wings.type] || {}).name + "), ";
         }
         if(antennae.type == Antennae.NONE)
         {
            _loc1_ += "no antennae.type.\n\n";
         }
         else
         {
            _loc1_ += Object(Antennae.Types[antennae.type] || {}).name + " antennae.type.\n\n";
         }
         _loc6_ = 0;
         while(_loc6_ < cocks.length)
         {
            _loc8_ = cocks[_loc6_] as Cock;
            _loc1_ += this.Pronoun3 + (_loc6_ > 0 ? " #" + (_loc6_ + 1) : "") + " " + _loc8_.cockType.toString().toLowerCase() + " cock is ";
            _loc1_ += Appearance.inchesAndFeetsAndInches(_loc8_.cockLength) + " long and " + _loc8_.cockThickness + "\" thick";
            if(_loc8_.isPierced)
            {
               _loc1_ += ", pierced with " + _loc8_.pLongDesc;
            }
            if(_loc8_.knotMultiplier != 1)
            {
               _loc1_ += ", with knot of size " + _loc8_.knotMultiplier;
            }
            _loc1_ += ".\n";
            _loc6_++;
         }
         if(balls > 0 || ballSize > 0)
         {
            _loc1_ += _loc5_ + Appearance.numberOfThings(balls,"ball") + " of size " + ballSize + ".\n";
         }
         if(cumMultiplier != 1 || cocks.length > 0)
         {
            _loc1_ += this.Pronoun1 + " " + _loc3_ + " cum multiplier " + cumMultiplier + ". ";
         }
         if(hoursSinceCum > 0 || cocks.length > 0)
         {
            _loc1_ += "It were " + hoursSinceCum + " hours since " + this.pronoun1 + " came.\n\n";
         }
         _loc6_ = 0;
         while(_loc6_ < vaginas.length)
         {
            _loc9_ = vaginas[_loc6_] as VaginaClass;
            _loc1_ += this.Pronoun3 + (_loc6_ > 0 ? " #" + (_loc6_ + 1) : "") + " " + (Appearance.DEFAULT_VAGINA_TYPE_NAMES[_loc9_.type] || "vaginaType#" + _loc9_.type) + (_loc9_.virgin ? " " : " non-") + "virgin vagina is ";
            _loc1_ += Appearance.describeByScale(_loc9_.vaginalLooseness,Appearance.DEFAULT_VAGINA_LOOSENESS_SCALES,"tighter than","looser than");
            _loc1_ += ", " + Appearance.describeByScale(_loc9_.vaginalWetness,Appearance.DEFAULT_VAGINA_WETNESS_SCALES,"drier than","wetter than");
            if(_loc9_.labiaPierced)
            {
               _loc1_ += ". Labia are pierced with " + _loc9_.labiaPLong;
            }
            if(_loc9_.clitPierced)
            {
               _loc1_ += ". Clit is pierced with " + _loc9_.clitPLong;
            }
            if(statusEffectv1(StatusEffects.BonusVCapacity) > 0)
            {
               _loc1_ += "; vaginal capacity is increased by " + statusEffectv1(StatusEffects.BonusVCapacity);
            }
            _loc1_ += ".\n";
            _loc6_++;
         }
         if(breastRows.length > 0)
         {
            _loc10_ = nippleLength + "\" ";
            if(nipplesPierced)
            {
               _loc10_ += "pierced by " + nipplesPLong;
            }
            _loc6_ = 0;
            while(_loc6_ < breastRows.length)
            {
               _loc11_ = breastRows[_loc6_] as BreastRowClass;
               _loc1_ += this.Pronoun3 + (_loc6_ > 0 ? " #" + (_loc6_ + 1) : "") + " breast row has " + _loc11_.breasts;
               _loc1_ += " " + _loc11_.breastRating.toFixed(2) + "-size (" + Appearance.breastCup(_loc11_.breastRating) + ") breasts with ";
               _loc1_ += Appearance.numberOfThings(_loc11_.nipplesPerBreast,_loc10_ + (_loc11_.fuckable ? "fuckable nipple" : "unfuckable nipple")) + " on each.\n";
               _loc6_++;
            }
         }
         _loc1_ += this.Pronoun3 + " ass is " + Appearance.describeByScale(ass.analLooseness,Appearance.DEFAULT_ANAL_LOOSENESS_SCALES,"tighter than","looser than") + ", " + Appearance.describeByScale(ass.analWetness,Appearance.DEFAULT_ANAL_WETNESS_SCALES,"drier than","wetter than");
         if(statusEffectv1(StatusEffects.BonusACapacity) > 0)
         {
            _loc1_ += "; anal capacity is increased by " + statusEffectv1(StatusEffects.BonusACapacity);
         }
         _loc1_ += ".\n\n";
         _loc1_ += _loc5_ + "str=" + this.strStat.core.value + ", tou=" + this.touStat.core.value + ", spe=" + this.speStat.core.value + ", inte=" + this.intStat.core.value + ", wis=" + this.wisStat.core.value + ", lib=" + this.libStat.core.value + ", sens=" + sens + ", cor=" + cor + ".\n";
         _loc1_ += this.Pronoun1 + " can " + weaponVerb + " you with  " + weaponName + " (attack " + weaponAttack + ", value " + weaponValue + ").\n";
         _loc1_ += this.Pronoun1 + " is guarded with " + armorPerk + " " + armorName + " (phys defense " + armorDef + ", mag defense " + armorMDef + ", value " + armorValue + ").\n";
         _loc1_ += _loc5_ + HP + "/" + this.maxHP() + " HP, " + lust + "/" + this.maxLust() + " lust, " + fatigue + "/" + this.maxFatigue() + " fatigue, " + wrath + "/" + this.maxWrath() + " wrath, " + soulforce + "/" + this.maxSoulforce() + " soulforce, " + mana + "/" + this.maxMana() + " mana. ";
         _loc1_ += this.Pronoun3 + " bonus HP=" + this.bonusHP + ", bonus lust=" + this.bonusLust + ", bonus wrath=" + this.bonusWrath + ", bonus mana=" + this.bonusMana + ", bonus soulforce=" + this.bonusSoulforce + ", and lust vulnerability=" + this.lustVuln + ".\n";
         _loc1_ += _loc4_ + "level " + level + " and " + _loc3_ + " " + gems + " gems. You will be awarded " + XP + " XP.\n";
         _loc7_ = (this.special1 != null ? 1 : 0) + (this.special2 != null ? 1 : 0) + (this.special3 != null ? 1 : 0);
         if(_loc7_ > 0)
         {
            _loc1_ += _loc5_ + _loc7_ + " special attack" + (_loc7_ > 1 ? "s" : "") + ".\n";
         }
         else
         {
            _loc1_ += _loc5_ + "no special attacks.\n";
         }
         return _loc1_;
      }
      
      protected function clearOutput() : void
      {
         EngineCore.clearOutput();
      }
      
      public function dropLoot() : ItemType
      {
         var _loc1_:ItemType = null;
         if(!CoC.instance.plotFight && !this.noFetishDrop && flags[kFLAGS.PC_FETISH] == 1 && !hasPerk(PerkLib.NoItemsGained) && rand(10) == 0 && !this.player.hasItem(this.armors.SEDUCTA,1) && !SceneLib.ceraphFollowerScene.ceraphIsFollower() && !this.player.hasStatusEffect(StatusEffects.CeraphOff) && !hasPerk(PerkLib.EnemyConstructType) && !hasPerk(PerkLib.EnemyTrueAngel))
         {
            return this.armors.SEDUCTA;
         }
         if(!game.plotFight && rand(50) == 0 && !hasPerk(PerkLib.NoItemsGained) && hasPerk(PerkLib.EnemyTrueDemon))
         {
            return this.headjewelries.GHORNAM;
         }
         if(!game.plotFight && rand(200) == 0 && !hasPerk(PerkLib.NoItemsGained) && !hasPerk(PerkLib.EnemyConstructType) && !hasPerk(PerkLib.EnemyTrueAngel) && this.player.level >= 7)
         {
            return this.consumables.BROBREW;
         }
         if(!game.plotFight && rand(200) == 0 && !hasPerk(PerkLib.NoItemsGained) && !hasPerk(PerkLib.EnemyConstructType) && !hasPerk(PerkLib.EnemyTrueAngel) && this.player.level >= 7)
         {
            return this.consumables.BIMBOLQ;
         }
         if(!game.plotFight && rand(1000) == 0 && !hasPerk(PerkLib.NoItemsGained) && !hasPerk(PerkLib.EnemyConstructType) && !hasPerk(PerkLib.EnemyTrueAngel) && this.player.level >= 7)
         {
            return this.consumables.RAINDYE;
         }
         if(!game.plotFight && rand(6) == 0 && !hasPerk(PerkLib.NoItemsGained) && SceneLib.holidays.isEaster() && !hasPerk(PerkLib.EnemyConstructType) && !hasPerk(PerkLib.EnemyTrueAngel))
         {
            return randomChoice(this.consumables.BROWNEG,this.consumables.L_BRNEG,this.consumables.PURPLEG,this.consumables.L_PRPEG,this.consumables.BLUEEGG,this.consumables.L_BLUEG,this.consumables.PINKEGG,this.consumables.NPNKEGG,this.consumables.L_PNKEG,this.consumables.L_WHTEG,this.consumables.WHITEEG,this.consumables.BLACKEG,this.consumables.L_BLKEG);
         }
         if(this.randomDropChance > Math.random())
         {
            this.randomDropParams = this.randomDropParams || {};
            if(!("level" in this.randomDropParams))
            {
               this.randomDropParams.level = this.level;
            }
            _loc1_ = DynamicItems.randomItem(this.randomDropParams);
            if(_loc1_ != null)
            {
               return _loc1_;
            }
         }
         return this._drop.roll() as ItemType;
      }
      
      public function isNightTime() : Boolean
      {
         return CoC.instance.model.time.hours <= 5 || CoC.instance.model.time.hours >= 21;
      }
      
      public function combatRoundUpdate() : void
      {
         var _loc1_:StatusEffectClass = null;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc22_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc24_:Number = NaN;
         var _loc25_:Number = NaN;
         var _loc26_:Number = NaN;
         var _loc27_:Number = NaN;
         var _loc28_:Number = NaN;
         var _loc29_:Number = NaN;
         var _loc30_:VampireThirstEffect = null;
         var _loc31_:Number = NaN;
         var _loc32_:Number = NaN;
         var _loc33_:Number = NaN;
         var _loc34_:Number = NaN;
         var _loc35_:Number = NaN;
         var _loc36_:Number = NaN;
         var _loc37_:Number = NaN;
         var _loc38_:Number = NaN;
         var _loc39_:Number = NaN;
         var _loc40_:Number = NaN;
         var _loc41_:Number = NaN;
         var _loc42_:Number = NaN;
         var _loc43_:Number = NaN;
         var _loc44_:Number = NaN;
         var _loc45_:Number = NaN;
         var _loc46_:Number = NaN;
         var _loc47_:Number = NaN;
         var _loc48_:Number = NaN;
         var _loc49_:Number = NaN;
         var _loc50_:Number = NaN;
         var _loc51_:Number = NaN;
         if(this.HP > this.maxOverHP())
         {
            this.HP = this.maxOverHP();
         }
         if(this.soulforce > this.maxOverSoulforce())
         {
            this.soulforce = this.maxOverSoulforce();
         }
         if(this.mana > this.maxOverMana())
         {
            this.mana = this.maxMana();
         }
         if((hasPerk(PerkLib.Regeneration) || hasPerk(PerkLib.LizanRegeneration) || hasPerk(PerkLib.LustyRegeneration) || perkv1(IMutationsLib.LizanMarrowIM) >= 1 || perkv1(IMutationsLib.DrakeHeartIM) >= 3 || perkv1(IMutationsLib.DrakeBloodIM) >= 1 || perkv1(IMutationsLib.FerasBirthrightIM) >= 1 || perkv1(IMutationsLib.HydraBloodIM) >= 1 || perkv1(IMutationsLib.FiendishBloodIM) >= 3 || perkv1(IMutationsLib.CelestialBloodIM) >= 3 || perkv1(IMutationsLib.HumanThyroidGlandIM) >= 1 || hasPerk(PerkLib.EnemyPlantType) || hasPerk(PerkLib.FleshBodyFoMApprenticeStage) || hasPerk(PerkLib.FleshBodySoDApprenticeStage) || hasPerk(PerkLib.FleshBodyVoLApprenticeStage) || hasPerk(PerkLib.FleshBodyApprenticeStage) || hasPerk(PerkLib.MonsterRegeneration) || hasPerk(PerkLib.HydraRegeneration) || hasPerk(PerkLib.TrollRegeneration) || hasPerk(PerkLib.Lifeline) || hasPerk(PerkLib.ImprovedLifeline) || hasPerk(PerkLib.GreaterLifeline) || hasPerk(PerkLib.EpicLifeline) || hasPerk(PerkLib.IcyFlesh) || hasPerk(PerkLib.HclassHeavenTribulationSurvivor) || hasPerk(PerkLib
         .GclassHeavenTribulationSurvivor) || hasPerk(PerkLib.FclassHeavenTribulationSurvivor) || hasPerk(PerkLib.FFclassHeavenTribulationSurvivor) || hasPerk(PerkLib.EclassHeavenTribulationSurvivor) || hasStatusEffect(StatusEffects.PostfluidIntakeRegen) || hasStatusEffect(StatusEffects.MonsterRegen) || hasStatusEffect(StatusEffects.MonsterRegen2) || hasPerk(PerkLib.EnemyTrueAngel) || hasPerk(PerkLib.EnemyTrueDemon)) && this.HP < this.maxOverHP() || hasStatusEffect(StatusEffects.MonsterVPT) && this.HP < this.maxOverHP() && this.HP > this.minHP())
         {
            _loc5_ = 0;
            _loc6_ = 0;
            _loc7_ = 0;
            if(hasPerk(PerkLib.Regeneration))
            {
               _loc5_ += 0.5 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.IceQueenGown) && this.player.isRace(Races.YUKIONNA))
            {
               _loc5_ += 5;
            }
            if(hasPerk(PerkLib.VladimirRegalia) && !this.isNightTime())
            {
               _loc5_ -= 5;
            }
            if(hasPerk(PerkLib.VladimirRegalia) && this.isNightTime())
            {
               _loc5_ += 5;
            }
            if(hasPerk(PerkLib.LustyRegeneration))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.LizanRegeneration) && !hasStatusEffect(StatusEffects.RegenInhibitor) && !hasStatusEffect(StatusEffects.RegenInhibitorPetrify))
            {
               _loc5_ += 2;
            }
            if(perkv1(IMutationsLib.LizanMarrowIM) >= 1 && !hasStatusEffect(StatusEffects.RegenInhibitor) && !hasStatusEffect(StatusEffects.RegenInhibitorPetrify))
            {
               _loc8_ = 1 * perkv1(IMutationsLib.LizanMarrowIM);
               if(perkv1(IMutationsLib.LizanMarrowIM) == 3 && this.HP < this.maxHP() * 0.25)
               {
                  _loc8_ *= 2;
               }
               if(perkv1(IMutationsLib.LizanMarrowIM) == 4)
               {
                  if(this.HP < this.maxHP() * 0.6)
                  {
                     _loc8_ *= 2;
                  }
                  if(this.HP < this.maxHP() * 0.2)
                  {
                     _loc8_ *= 1.5;
                  }
               }
               if(perkv1(PerkLib.LizanRegeneration) > 0)
               {
                  _loc5_ *= 1 + perkv1(PerkLib.LizanRegeneration);
               }
               _loc5_ += _loc8_;
            }
            if(perkv1(IMutationsLib.DrakeHeartIM) >= 3)
            {
               _loc5_ += 1;
            }
            if(perkv1(IMutationsLib.DrakeHeartIM) >= 4)
            {
               if(this.player.perkv1(IMutationsLib.DrakeBloodIM) >= 4)
               {
                  _loc5_ += 3;
               }
               else
               {
                  _loc5_ += 1;
               }
            }
            if(perkv1(IMutationsLib.DrakeBloodIM) >= 1)
            {
               _loc5_ += perkv1(IMutationsLib.DrakeBloodIM);
            }
            if(perkv1(IMutationsLib.FerasBirthrightIM) >= 1 && !hasStatusEffect(StatusEffects.WereraceRegenerationDisabled) && !hasStatusEffect(StatusEffects.RegenInhibitorPetrify))
            {
               _loc9_ = 0.5;
               _loc10_ = 2;
               if(flags[kFLAGS.LUNA_MOON_CYCLE] == 4)
               {
                  _loc10_--;
               }
               if(flags[kFLAGS.LUNA_MOON_CYCLE] == 8)
               {
                  _loc10_ += 2;
               }
               if(perkv1(IMutationsLib.FerasBirthrightIM) >= 2)
               {
                  _loc9_ += (perkv1(IMutationsLib.FerasBirthrightIM) - 1) * 0.5;
               }
               if(perkv1(IMutationsLib.FerasBirthrightIM) >= 3 && hasStatusEffect(StatusEffects.CrinosShape))
               {
                  _loc9_ *= 2;
               }
               _loc5_ += _loc9_ * _loc10_;
            }
            if(hasStatusEffect(StatusEffects.CrinosShape) && hasPerk(PerkLib.ImprovingNaturesBlueprintsApexPredator))
            {
               if(perkv1(IMutationsLib.FerasBirthrightIM) >= 3)
               {
                  _loc5_ += 2;
               }
               _loc5_ += 2;
            }
            if(perkv1(IMutationsLib.FiendishBloodIM) >= 3 && mana100 >= 50)
            {
               if(perkv1(IMutationsLib.FiendishBloodIM) >= 4 && mana100 >= 25)
               {
                  _loc5_ += 2;
               }
               else
               {
                  _loc5_ += 1;
               }
            }
            if(perkv1(IMutationsLib.CelestialBloodIM) >= 3 && mana100 >= 50)
            {
               if(perkv1(IMutationsLib.CelestialBloodIM) >= 4 && mana100 >= 25)
               {
                  _loc5_ += 4;
               }
               else
               {
                  _loc5_ += 2;
               }
            }
            if(perkv1(IMutationsLib.HumanThyroidGlandIM) >= 1)
            {
               _loc5_ += perkv1(IMutationsLib.HumanThyroidGlandIM);
            }
            if(hasStatusEffect(StatusEffects.PostfluidIntakeRegen))
            {
               _loc5_ += 1 * (perkv1(IMutationsLib.SlimeMetabolismIM) - 2);
            }
            if((hasPerk(PerkLib.HydraRegeneration) || perkv1(IMutationsLib.HydraBloodIM) >= 1) && !hasStatusEffect(StatusEffects.HydraRegenerationDisabled) && !hasStatusEffect(StatusEffects.RegenInhibitorPetrify))
            {
               if(hasPerk(PerkLib.HydraRegeneration))
               {
                  _loc5_ += 1 * perkv1(PerkLib.HydraRegeneration);
               }
               if(perkv1(IMutationsLib.HydraBloodIM) >= 1)
               {
                  _loc5_ += 1 * perkv1(IMutationsLib.HydraBloodIM);
               }
            }
            if(hasPerk(PerkLib.TrollRegeneration) && !hasStatusEffect(StatusEffects.TrollRegenerationDisabled) && !hasStatusEffect(StatusEffects.RegenInhibitorPetrify))
            {
               _loc5_ += 6;
            }
            if(hasPerk(PerkLib.IcyFlesh))
            {
               _loc5_ += 1;
            }
            if(hasPerk(PerkLib.FleshBodyVoLApprenticeStage))
            {
               _loc5_ += 1;
            }
            if(hasPerk(PerkLib.FleshBodyVoLWarriorStage))
            {
               _loc5_ += 1;
            }
            if(hasPerk(PerkLib.FleshBodyVoLElderStage))
            {
               _loc5_ += 1;
            }
            if(hasPerk(PerkLib.FleshBodyVoLOverlordStage))
            {
               _loc5_ += 1;
            }
            if(hasPerk(PerkLib.FleshBodyVoLTyrantStage))
            {
               _loc5_ += 1;
            }
            if(hasPerk(PerkLib.FleshBodyApprenticeStage))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.FleshBodyWarriorStage))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.FleshBodyElderStage))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.FleshBodyOverlordStage))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.FleshBodyTyrantStage))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.BloodDemonToughness))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.BloodDemonIntelligence))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.BloodDemonWisdom))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.HclassHeavenTribulationSurvivor))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.GclassHeavenTribulationSurvivor))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.FclassHeavenTribulationSurvivor))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.FFclassHeavenTribulationSurvivor))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.EclassHeavenTribulationSurvivor))
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.Ferocity) && this.HP < 1)
            {
               _loc5_--;
            }
            if(hasPerk(PerkLib.EnemyPlantType))
            {
               _loc5_ += 1;
            }
            if(hasPerk(PerkLib.MonsterRegeneration) && !hasStatusEffect(StatusEffects.RegenInhibitor) && !hasStatusEffect(StatusEffects.RegenInhibitorPetrify))
            {
               _loc5_ += perkv1(PerkLib.MonsterRegeneration);
            }
            if(hasStatusEffect(StatusEffects.MonsterRegen))
            {
               _loc5_ += statusEffectv2(StatusEffects.MonsterRegen);
            }
            if(hasPerk(PerkLib.Diehard) && !hasPerk(PerkLib.EpicDiehard) && this.HP < 1)
            {
               _loc5_--;
            }
            if(perkv1(IMutationsLib.LizanMarrowIM) >= 3 && this.HP < 1)
            {
               _loc5_--;
            }
            if(hasStatusEffect(StatusEffects.BloodRequiem) && _loc5_ > 0)
            {
               if(hasPerk(PerkLib.EnemyConstructType) || hasPerk(PerkLib.EnemyElementalType) || hasPerk(PerkLib.EnemyFleshConstructType) || hasPerk(PerkLib.EnemyGhostType))
               {
                  _loc5_ *= 0.8;
               }
               else if(hasPerk(PerkLib.EnemyPlantType))
               {
                  _loc5_ *= 0.5;
               }
               else
               {
                  _loc5_ *= 0.2;
               }
            }
            if(hasPerk(PerkLib.EnemyTrueAngel))
            {
               _loc5_ += 2;
            }
            if(hasPerk(PerkLib.EnemyTrueDemon))
            {
               _loc5_ += 1;
            }
            if(hasStatusEffect(StatusEffects.RegenSurge))
            {
               _loc5_ += 20;
               if(perkv1(IMutationsLib.FerasBirthrightIM) >= 4)
               {
                  _loc5_ += 10;
               }
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 1)
            {
               _loc7_ += 0.05;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 2)
            {
               _loc7_ += 0.12;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 3)
            {
               _loc7_ += 0.2;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 4)
            {
               _loc7_ += 0.3;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] == 5)
            {
               _loc7_ += 0.43;
            }
            if(flags[kFLAGS.SECONDARY_STATS_SCALING] >= 6)
            {
               _loc7_ += 0.6;
            }
            if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] == 1)
            {
               _loc7_ += 0.1;
            }
            if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] == 2)
            {
               _loc7_ += 0.2;
            }
            if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] == 3)
            {
               _loc7_ += 0.3;
            }
            if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] == 4)
            {
               _loc7_ += 0.4;
            }
            if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] == 5)
            {
               _loc7_ += 0.5;
            }
            if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] == 6)
            {
               _loc7_ += 0.6;
            }
            if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] == 7)
            {
               _loc7_ += 0.7;
            }
            if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] == 8)
            {
               _loc7_ += 0.8;
            }
            if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] == 9)
            {
               _loc7_ += 0.9;
            }
            if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] == 10)
            {
               _loc7_ += 1;
            }
            if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] == 11)
            {
               _loc7_ += 1.1;
            }
            if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] >= 12)
            {
               _loc7_ += 1.2;
            }
            if(_loc7_ > 0)
            {
               _loc5_ *= _loc7_;
            }
            if(hasPerk(PerkLib.EnemyTrueDemon))
            {
               _loc5_ *= 2;
            }
            _loc6_ = Math.round(this.maxHP() * _loc5_ / 100);
            if(hasPerk(PerkLib.Lifeline))
            {
               _loc6_ += 6 * level * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.ImprovedLifeline))
            {
               _loc6_ += 8 * level * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.GreaterLifeline))
            {
               _loc6_ += 12 * level * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.EpicLifeline))
            {
               _loc6_ += 16 * level * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.FleshBodyFoMApprenticeStage))
            {
               _loc6_ += 250 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.FleshBodyFoMWarriorStage))
            {
               _loc6_ += 500 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.FleshBodyFoMElderStage))
            {
               _loc6_ += 750 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.FleshBodyFoMOverlordStage))
            {
               _loc6_ += 1000 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.FleshBodyFoMTyrantStage))
            {
               _loc6_ += 1250 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.FleshBodySoDApprenticeStage))
            {
               _loc6_ += level * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.FleshBodySoDWarriorStage))
            {
               _loc6_ += 2 * level * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.FleshBodySoDElderStage))
            {
               _loc6_ += 3 * level * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.FleshBodySoDOverlordStage))
            {
               _loc6_ += 4 * level * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.FleshBodySoDTyrantStage))
            {
               _loc6_ += 5 * level * (1 + this.newGamePlusMod());
            }
            if(hasStatusEffect(StatusEffects.MonsterRegen2))
            {
               _loc6_ += statusEffectv2(StatusEffects.MonsterRegen2);
            }
            if(hasStatusEffect(StatusEffects.MonsterVPT))
            {
               _loc6_ += statusEffectv1(StatusEffects.MonsterVPT);
            }
            if(_loc6_ > 0)
            {
               _loc6_ = Math.round(_loc6_);
               if(this is ChiChi && (flags[kFLAGS.CHI_CHI_SAM_TRAINING] < 12 || hasStatusEffect(StatusEffects.MonsterRegen)))
               {
                  this.outputText("To your surprise, Chi Chi’s wounds start closing! <b>([font-heal]+" + _loc6_ + "[/font])</b>.\n\n");
               }
               else
               {
                  this.outputText("Due to natural regeneration " + short + " recover");
                  if(this.plural)
                  {
                     this.outputText("s");
                  }
                  else
                  {
                     this.outputText("ed");
                  }
                  this.outputText(" some HP! ");
                  SceneLib.combat.CommasForDigits(-_loc6_);
                  this.outputText(".\n\n");
               }
               this.addHP(_loc6_);
            }
         }
         if(hasPerk(PerkLib.JobSoulCultivator) && this.soulforce < this.maxOverSoulforce())
         {
            _loc11_ = 0;
            _loc12_ = 1;
            if(hasPerk(PerkLib.JobSoulCultivator))
            {
               _loc11_ += 4;
            }
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc11_ += 2;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc11_ += 2;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc11_ += 2;
            }
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc11_ += 3;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc11_ += 3;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc11_ += 3;
            }
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc11_ += 4;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc11_ += 4;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc11_ += 4;
            }
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc11_ += 5;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc11_ += 5;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc11_ += 5;
            }
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc11_ += 6;
            }
            if(hasPerk(PerkLib.DaoistApprenticeStage))
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.005);
            }
            if(hasPerk(PerkLib.DaoistWarriorStage))
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.005);
            }
            if(hasPerk(PerkLib.DaoistElderStage))
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.005);
            }
            if(hasPerk(PerkLib.DaoistOverlordStage))
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.005);
            }
            if(hasPerk(PerkLib.DaoistTyrantStage))
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.005);
            }
            if(hasPerk(PerkLib.DaoistMDHiFApprenticeStage))
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.01);
            }
            if(hasPerk(PerkLib.DaoistMDHiFWarriorStage))
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.01);
            }
            if(hasPerk(PerkLib.DaoistMDHiFElderStage))
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.01);
            }
            if(hasPerk(PerkLib.DaoistMDHiFOverlordStage))
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.01);
            }
            if(hasPerk(PerkLib.DaoistMDHiFTyrantStage))
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.01);
            }
            if(perkv1(IMutationsLib.DrakeHeartIM) >= 1)
            {
               _loc11_ += 5;
            }
            if(perkv1(IMutationsLib.DrakeHeartIM) >= 2)
            {
               _loc11_ += 5;
            }
            if(perkv1(IMutationsLib.DrakeHeartIM) >= 3)
            {
               _loc11_ += 5;
            }
            if(perkv1(IMutationsLib.DrakeHeartIM) >= 4)
            {
               _loc11_ += 5;
               if(perkv1(IMutationsLib.DrakeBloodIM) >= 4)
               {
                  _loc11_ += Math.round(this.maxSoulforce() * 0.02);
               }
               else
               {
                  _loc11_ += Math.round(this.maxSoulforce() * 0.01);
               }
            }
            if(perkv1(IMutationsLib.DrakeBloodIM) >= 1)
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.01 * perkv1(IMutationsLib.DrakeBloodIM));
            }
            if(perkv1(IMutationsLib.WhiteFacedOneBirthrightIM) >= 1)
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.0025 * this.tailCount);
            }
            if(perkv1(IMutationsLib.WhiteFacedOneBirthrightIM) >= 2)
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.0025 * this.tailCount);
            }
            if(perkv1(IMutationsLib.WhiteFacedOneBirthrightIM) >= 3)
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.0025 * this.tailCount);
            }
            if(perkv1(IMutationsLib.WhiteFacedOneBirthrightIM) >= 4)
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.0025 * this.tailCount);
            }
            if(perkv1(IMutationsLib.HumanThyroidGlandIM) >= 3)
            {
               _loc11_ += Math.round(this.maxSoulforce() * 0.01 * (perkv1(IMutationsLib.HumanThyroidGlandIM) - 2));
            }
            if(hasPerk(PerkLib.SPMysticalTrainingX))
            {
               _loc13_ = perkv1(PerkLib.SPMysticalTrainingX) * 10;
               _loc14_ = Math.round((level - 1) / 3);
               if(_loc14_ > _loc13_)
               {
                  _loc14_ = _loc13_;
               }
               _loc11_ += Math.round(this.maxSoulforce() * 0.001 * _loc14_);
            }
            _loc11_ *= _loc12_;
            if(hasStatusEffect(StatusEffects.RegenInhibitorPetrify))
            {
               _loc11_ = 0;
            }
            this.addSoulforce(_loc11_);
         }
         if(hasPerk(PerkLib.JobSorcerer) && this.mana < this.maxOverMana())
         {
            _loc15_ = 0;
            _loc16_ = 1;
            if(hasPerk(PerkLib.JobSorcerer))
            {
               _loc15_ += 10;
            }
            if(hasPerk(PerkLib.ArcaneRegenerationMinor))
            {
               _loc15_ += 10;
            }
            if(hasPerk(PerkLib.ArcaneRegenerationMajor))
            {
               _loc15_ += 20;
            }
            if(hasPerk(PerkLib.ArcaneRegenerationEpic))
            {
               _loc15_ += 30;
            }
            if(hasPerk(PerkLib.ArcaneRegenerationLegendary))
            {
               _loc15_ += 40;
            }
            if(hasPerk(PerkLib.ArcaneRegenerationMythical))
            {
               _loc15_ += 50;
            }
            if(perkv1(IMutationsLib.DrakeHeartIM) >= 1)
            {
               _loc15_ += 5;
            }
            if(perkv1(IMutationsLib.DrakeHeartIM) >= 2)
            {
               _loc15_ += 5;
            }
            if(perkv1(IMutationsLib.DrakeHeartIM) >= 3)
            {
               _loc15_ += 5;
            }
            if(perkv1(IMutationsLib.DrakeHeartIM) >= 4)
            {
               _loc15_ += 5;
               if(perkv1(IMutationsLib.DrakeBloodIM) >= 4)
               {
                  _loc15_ += Math.round(this.maxMana() * 0.02);
               }
               else
               {
                  _loc15_ += Math.round(this.maxMana() * 0.01);
               }
            }
            if(perkv1(IMutationsLib.DrakeBloodIM) >= 1)
            {
               _loc15_ += Math.round(this.maxMana() * 0.01 * perkv1(IMutationsLib.DrakeBloodIM));
            }
            if(perkv1(IMutationsLib.HumanThyroidGlandIM) >= 3)
            {
               _loc15_ += Math.round(this.maxMana() * 0.005 * (perkv1(IMutationsLib.HumanThyroidGlandIM) - 2));
            }
            if(hasPerk(PerkLib.GreyMageApprentice))
            {
               _loc16_ += 0.25;
            }
            if(hasPerk(PerkLib.GreyMage))
            {
               _loc16_ += 0.5;
            }
            if(hasPerk(PerkLib.GreyArchmage))
            {
               _loc16_ += 0.75;
            }
            if(hasPerk(PerkLib.GrandGreyArchmage))
            {
               _loc16_ += 1;
            }
            if(hasPerk(PerkLib.GrandGreyArchmage2ndCircle))
            {
               _loc16_ += 1.5;
            }
            if(hasPerk(PerkLib.ManaAffinityI))
            {
               _loc16_ += 0.2 * (1 + this.newGamePlusMod());
            }
            _loc15_ *= _loc16_;
            if(hasPerk(PerkLib.WarMageExpert))
            {
               _loc15_ += Math.round(this.maxMana() * 0.005);
            }
            if(hasPerk(PerkLib.WarMageMaster))
            {
               _loc15_ += Math.round(this.maxMana() * 0.01);
            }
            if(hasPerk(PerkLib.GreySageIntelligence))
            {
               _loc15_ += Math.round(this.maxMana() * 0.005);
            }
            if(hasPerk(PerkLib.WellOfMana))
            {
               if(this.inte >= 100 * (1 + 0.2 * (1 + this.newGamePlusMod())))
               {
                  _loc15_ += Math.round(this.maxMana() * 0.1);
               }
               else
               {
                  _loc15_ += Math.round(this.maxMana() * this.inte * 0.001);
               }
            }
            if(hasPerk(PerkLib.GreySageWisdom))
            {
               _loc15_ += Math.round(this.maxMana() * 0.005);
            }
            if(hasPerk(PerkLib.SPMagicalTrainingX))
            {
               _loc17_ = perkv1(PerkLib.SPMagicalTrainingX) * 10;
               _loc18_ = Math.round((level - 1) / 3);
               if(_loc18_ > _loc17_)
               {
                  _loc18_ = _loc17_;
               }
               _loc15_ += Math.round(this.maxMana() * 0.001 * _loc14_);
            }
            if(hasStatusEffect(StatusEffects.RegenInhibitorPetrify))
            {
               _loc15_ = 0;
            }
            this.addMana(_loc15_);
         }
         if(hasStatusEffect(StatusEffects.MilkyUrta))
         {
            SceneLib.urtaQuest.milkyUrtaTic();
         }
         if(hasStatusEffect(StatusEffects.UrtaSecondWinded))
         {
            addStatusValue(StatusEffects.UrtaSecondWinded,1,-1);
            if(statusEffectv1(StatusEffects.UrtaSecondWinded) <= 0)
            {
               removeStatusEffect(StatusEffects.UrtaSecondWinded);
            }
         }
         _loc1_ = statusEffectByType(StatusEffects.TentacleCoolDown);
         if(_loc1_)
         {
            --_loc1_.value1;
            if(_loc1_.value1 <= 0)
            {
               removeStatusEffect(StatusEffects.TentacleCoolDown);
            }
         }
         if(hasStatusEffect(StatusEffects.CoonWhip))
         {
            if(statusEffectv2(StatusEffects.CoonWhip) <= 0)
            {
               armorDef += statusEffectv1(StatusEffects.CoonWhip);
               this.outputText("<b>Tail whip wears off!</b>\n\n");
               removeStatusEffect(StatusEffects.CoonWhip);
            }
            else
            {
               addStatusValue(StatusEffects.CoonWhip,2,-1);
               this.outputText("<b>Tail whip is currently reducing your foe");
               if(this.plural)
               {
                  this.outputText("s\'");
               }
               else
               {
                  this.outputText("\'s");
               }
               this.outputText(" armor by " + statusEffectv1(StatusEffects.CoonWhip) + ".</b>\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.TailSlamWhip))
         {
            if(statusEffectv2(StatusEffects.TailSlamWhip) <= 0)
            {
               armorDef += statusEffectv1(StatusEffects.TailSlamWhip);
               this.outputText("<b>Tail slam wears off!</b>\n\n");
               removeStatusEffect(StatusEffects.TailSlamWhip);
            }
            else
            {
               addStatusValue(StatusEffects.TailSlamWhip,2,-1);
               this.outputText("<b>Tail slam is currently reducing your foe");
               if(this.plural)
               {
                  this.outputText("s\'");
               }
               else
               {
                  this.outputText("\'s");
               }
               this.outputText(" armor to 0.</b>\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.Blind))
         {
            addStatusValue(StatusEffects.Blind,1,-1);
            if(statusEffectv1(StatusEffects.Blind) <= 0)
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " no longer blind!</b>\n\n");
               removeStatusEffect(StatusEffects.Blind);
            }
            else
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " currently blind!</b>\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.InkBlind))
         {
            addStatusValue(StatusEffects.InkBlind,1,-1);
            if(hasPerk(PerkLib.EnemyResiliance))
            {
               addStatusValue(StatusEffects.InkBlind,1,-5);
            }
            if(statusEffectv1(StatusEffects.InkBlind) <= 0)
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " no longer blind!</b>\n\n");
               removeStatusEffect(StatusEffects.InkBlind);
            }
            else
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " currently blind!</b>\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.LoweredAccuracy))
         {
            addStatusValue(StatusEffects.LoweredAccuracy,1,-1);
            if(statusEffectv1(StatusEffects.LoweredAccuracy) <= 0)
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " no longer having lowered accuracy!</b>\n\n");
               removeStatusEffect(StatusEffects.LoweredAccuracy);
            }
         }
         if(hasStatusEffect(StatusEffects.FrozenSolid))
         {
            addStatusValue(StatusEffects.FrozenSolid,1,-1);
            if(hasPerk(PerkLib.EnemyResiliance))
            {
               addStatusValue(StatusEffects.FrozenSolid,1,-5);
            }
            if(statusEffectv1(StatusEffects.FrozenSolid) <= 0)
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " no longer encased in the ice prison!</b>\n\n");
               statStore.removeBuffs("FrozenSolid");
               this.handleStunEnd(StatusEffects.FrozenSolid);
            }
            else
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " currently encased in the ice prison!</b>\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.Polymorphed))
         {
            addStatusValue(StatusEffects.Polymorphed,1,-1);
            if(hasPerk(PerkLib.EnemyResiliance))
            {
               addStatusValue(StatusEffects.Polymorphed,1,-5);
            }
            if(statusEffectv1(StatusEffects.Polymorphed) <= 0)
            {
               this.outputText("<b>[Themonster] has freed " + this.pronoun2 + "self from the curse!</b>\n\n");
               this.handleStunEnd(StatusEffects.Polymorphed);
            }
            else
            {
               this.outputText("<b>[Themonster] is fighting against the curse.</b>\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.Sleep))
         {
            addStatusValue(StatusEffects.Sleep,1,-1);
            if(hasPerk(PerkLib.EnemyResiliance))
            {
               addStatusValue(StatusEffects.Sleep,1,-5);
            }
            if(statusEffectv1(StatusEffects.Sleep) <= 0)
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " no longer asleep!</b>\n\n");
               this.handleStunEnd(StatusEffects.Sleep);
            }
            else
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " currently asleep!</b>\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.InvisibleOrStealth))
         {
            if(statusEffectv2(StatusEffects.InvisibleOrStealth) > 0)
            {
               if(flags[kFLAGS.SOULFORCE_STORED_IN_AYO_ARMOR] < SceneLib.combat.StealthModeMechCost() || this.player.soulforce < SceneLib.combat.StealthModeMechCost())
               {
                  addStatusValue(StatusEffects.InvisibleOrStealth,1,-1);
               }
               else if(flags[kFLAGS.SOULFORCE_STORED_IN_AYO_ARMOR] >= SceneLib.combat.StealthModeMechCost())
               {
                  flags[kFLAGS.SOULFORCE_STORED_IN_AYO_ARMOR] -= SceneLib.combat.StealthModeMechCost();
               }
               else
               {
                  this.player.soulforce -= SceneLib.combat.StealthModeMechCost();
               }
            }
            else
            {
               addStatusValue(StatusEffects.InvisibleOrStealth,1,-1);
            }
            if(statusEffectv1(StatusEffects.InvisibleOrStealth) <= 0)
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " have" : " has") + " found you!</b>\n\n");
               this.handleStunEnd(StatusEffects.InvisibleOrStealth);
            }
            else
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " looking for you!</b>\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.Camouflage))
         {
            addStatusValue(StatusEffects.Camouflage,1,-1);
            if(statusEffectv1(StatusEffects.Camouflage) <= 0 || rand(inte + wis + level) > rand(this.player.spe + this.player.level))
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " have" : " has") + " found you!</b>\n\n");
               this.handleStunEnd(StatusEffects.Camouflage);
            }
            else
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " looking for you!</b>\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.Distracted))
         {
            addStatusValue(StatusEffects.Distracted,1,-1);
            if(hasPerk(PerkLib.EnemyResiliance))
            {
               addStatusValue(StatusEffects.Distracted,1,-5);
            }
            if(statusEffectv1(StatusEffects.Distracted) <= 0)
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " no longer distracted!</b>\n\n");
               removeStatusEffect(StatusEffects.Distracted);
            }
            else
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " currently distracted!</b>\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.HypnosisNaga))
         {
            addStatusValue(StatusEffects.HypnosisNaga,1,-1);
            if(hasPerk(PerkLib.EnemyResiliance))
            {
               addStatusValue(StatusEffects.HypnosisNaga,1,-5);
            }
            if(statusEffectv1(StatusEffects.HypnosisNaga) <= 0)
            {
               this.outputText("<b>You try to prolong the trance but [themonster] finally snaps out.</b>\n\n");
               this.handleStunEnd(StatusEffects.HypnosisNaga);
            }
            else
            {
               this.outputText("<b>[Themonster] is lost in your gaze unable to act.</b>\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.Polarize))
         {
            addStatusValue(StatusEffects.Polarize,1,-1);
            if(statusEffectv1(StatusEffects.Polarize) <= 0)
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " no longer polarized!</b>\n\n");
               removeStatusEffect(StatusEffects.Polarize);
            }
            else
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " currently polarized!</b>\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.LookoutUsed))
         {
            if(statusEffectv1(StatusEffects.LookoutUsed) <= 0)
            {
               removeStatusEffect(StatusEffects.LookoutUsed);
            }
            addStatusValue(StatusEffects.LookoutUsed,1,-1);
         }
         if(hasStatusEffect(StatusEffects.Earthshield))
         {
            this.outputText("<b>[Themonster] is protected by a shield of rocks!</b>\n\n");
         }
         if(hasStatusEffect(StatusEffects.Flying))
         {
            addStatusValue(StatusEffects.Flying,1,-1);
            if(statusEffectv1(StatusEffects.Flying) <= 0)
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " no longer flying!</b>\n\n");
               removeStatusEffect(StatusEffects.Flying);
            }
         }
         if(hasStatusEffect(StatusEffects.PunishingKick))
         {
            addStatusValue(StatusEffects.PunishingKick,1,-1);
            if(statusEffectv1(StatusEffects.PunishingKick) <= 0)
            {
               this.outputText("<b>" + capitalA + short + (this.plural ? " are" : " is") + " no longer under Punishing Kick effect!</b>\n\n");
               removeStatusEffect(StatusEffects.PunishingKick);
            }
         }
         if(hasStatusEffect(StatusEffects.Sandstorm))
         {
            if(this.player.hasStatusEffect(StatusEffects.Blind))
            {
               this.outputText("<b>You blink the sand from your eyes, but you\'re sure that more will get you if you don\'t end it soon!</b>\n\n");
               this.player.removeStatusEffect(StatusEffects.Blind);
            }
            else if((statusEffectv1(StatusEffects.Sandstorm) == 0 || statusEffectv1(StatusEffects.Sandstorm) % 4 == 0) && !this.player.isImmuneToBlind())
            {
               this.player.createStatusEffect(StatusEffects.Blind,0,0,0,0);
               this.outputText("<b>The sand is in your eyes!  You\'re blinded this turn!</b>\n\n");
            }
            else
            {
               this.outputText("<b>The grainy mess cuts at any exposed flesh and gets into every crack and crevice of your armor. ");
               _loc19_ = this.player.takePhysDamage(1 + rand(2),true);
               this.outputText("</b>\n\n");
            }
            addStatusValue(StatusEffects.Sandstorm,1,1);
         }
         if(hasStatusEffect(StatusEffects.Stunned))
         {
            this.outputText("<b>[Themonster] is still stunned!</b>\n\n");
         }
         if(this.player.hasStatusEffect(StatusEffects.ChanneledAttackType) && this.player.statusEffectv1(StatusEffects.ChanneledAttackType) == 10)
         {
            this.outputText("<b>[Themonster] is currently unable to reach you.</b>\n\n");
         }
         if(hasStatusEffect(StatusEffects.Shell))
         {
            if(statusEffectv1(StatusEffects.Shell) >= 0)
            {
               this.outputText("<b>A wall of many hues shimmers around [themonster].</b>\n\n");
               addStatusValue(StatusEffects.Shell,1,-1);
            }
            else
            {
               this.outputText("<b>The magical barrier [themonster] erected fades away to nothing at last.</b>\n\n");
               removeStatusEffect(StatusEffects.Shell);
            }
         }
         if(hasStatusEffect(StatusEffects.Hypermode))
         {
            if(statusEffectv1(StatusEffects.Hypermode) <= 0)
            {
               this.outputText("<b>[Themonster] is no longer rampaging!</b>\n\n");
               removeStatusEffect(StatusEffects.Hypermode);
            }
            addStatusValue(StatusEffects.Hypermode,1,-1);
         }
         if(hasStatusEffect(StatusEffects.CouatlHurricane))
         {
            if(hasPerk(PerkLib.EnemyFleshConstructType))
            {
               addStatusValue(StatusEffects.CouatlHurricane,1,-2);
            }
            else
            {
               addStatusValue(StatusEffects.CouatlHurricane,1,-1);
            }
            if(statusEffectv1(StatusEffects.CouatlHurricane) <= 0)
            {
               this.outputText("The wounds you left on [themonster] stop bleeding so profusely.\n\n");
               removeStatusEffect(StatusEffects.CouatlHurricane);
            }
            else
            {
               _loc20_ = (this.player.inte + this.player.spe) * 2;
               _loc21_ = this.player.spe * 5 + this.player.inte * 5;
               if(statusEffectv2(StatusEffects.CouatlHurricane) > 0)
               {
                  _loc20_ += _loc21_;
               }
               _loc20_ += this.maxHP() * 0.02;
               if(this.player.hasStatusEffect(StatusEffects.PhylacteryEnchantment2))
               {
                  _loc20_ += 8 * SceneLib.combat.scalingBonusIntelligence();
                  _loc20_ += 2 * SceneLib.combat.scalingBonusWisdom();
                  this.pc.HPChange(Math.round(this.player.maxHP() * 0.02),false,false);
               }
               _loc20_ = SceneLib.combat.fixPercentDamage(_loc20_,false);
               _loc20_ = SceneLib.combat.doPlayerDoTWindDamage(_loc20_,true,false,true);
               if(this.plural)
               {
                  this.outputText("[Themonster] is violently struck by the ever intensifying windstorm. ");
               }
               else
               {
                  this.outputText("[Themonster] are violently struck by the ever intensifying windstorm. ");
               }
               SceneLib.combat.CommasForDigits(_loc20_);
               this.outputText("[pg]");
               if(rand(4) == 3 && !hasPerk(PerkLib.Resolute))
               {
                  createStatusEffect(StatusEffects.Stunned,2,0,0,0);
                  this.outputText("<b>A random flying object caught in the hurricane rams into your opponent, stunning it!</b>");
               }
               if(statusEffectv2(StatusEffects.CouatlHurricane) > 0)
               {
                  changeStatusValue(StatusEffects.CouatlHurricane,2,0);
                  this.outputText("\nThe hurricane winds returned to their regular intensity.");
               }
               this.outputText("\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.IzmaBleed))
         {
            if(hasPerk(PerkLib.EnemyFleshConstructType))
            {
               addStatusValue(StatusEffects.IzmaBleed,1,-2);
            }
            else
            {
               addStatusValue(StatusEffects.IzmaBleed,1,-1);
            }
            if(statusEffectv2(StatusEffects.IzmaBleed) > 0)
            {
               addStatusValue(StatusEffects.IzmaBleed,2,-1);
            }
            if(statusEffectv4(StatusEffects.IzmaBleed) == 1)
            {
               addStatusValue(StatusEffects.IzmaBleed,4,-1);
            }
            if(statusEffectv1(StatusEffects.IzmaBleed) <= 0)
            {
               this.outputText("The wounds you left on [themonster] stop bleeding so profusely.\n\n");
               removeStatusEffect(StatusEffects.IzmaBleed);
            }
            else
            {
               _loc22_ = 4 + rand(7);
               if(statusEffectv2(StatusEffects.IzmaBleed) > 0)
               {
                  _loc22_ += statusEffectv2(StatusEffects.IzmaBleed);
               }
               _loc22_ = Math.round(_loc22_);
               _loc23_ = this.maxHP() * _loc22_ / 100;
               if(this.player.hasStatusEffect(StatusEffects.PhylacteryEnchantment2))
               {
                  _loc23_ += 8 * SceneLib.combat.scalingBonusIntelligence();
                  _loc23_ += 2 * SceneLib.combat.scalingBonusWisdom();
                  this.pc.HPChange(Math.round(this.player.maxHP() * 0.02),false,false);
               }
               _loc23_ *= SceneLib.combat.BleedDamageBoost();
               _loc23_ = SceneLib.combat.fixPercentDamage(_loc23_);
               _loc23_ = SceneLib.combat.doPlayerDoTPhysDamage(_loc23_,true,false,true);
               if(this.plural)
               {
                  this.outputText("[Themonster] bleed profusely from the jagged wounds your weapon left behind. ");
               }
               else
               {
                  this.outputText("[Themonster] bleeds profusely from the jagged wounds your weapon left behind. ");
               }
               SceneLib.combat.CommasForDigits(_loc23_);
               this.outputText("[pg]");
            }
         }
         if(hasStatusEffect(StatusEffects.SharkBiteBleed))
         {
            if(hasPerk(PerkLib.EnemyFleshConstructType))
            {
               addStatusValue(StatusEffects.SharkBiteBleed,1,-2);
            }
            else
            {
               addStatusValue(StatusEffects.SharkBiteBleed,1,-1);
            }
            if(statusEffectv1(StatusEffects.SharkBiteBleed) <= 0)
            {
               this.outputText("The bite wounds you left on [themonster] stop bleeding so profusely.\n\n");
               removeStatusEffect(StatusEffects.SharkBiteBleed);
            }
            else
            {
               _loc24_ = SceneLib.combat.CalcBaseDamageUnarmed() / 2;
               if(this.player.hasStatusEffect(StatusEffects.PhylacteryEnchantment2))
               {
                  _loc24_ += 8 * SceneLib.combat.scalingBonusIntelligence();
                  _loc24_ += 2 * SceneLib.combat.scalingBonusWisdom();
                  this.pc.HPChange(Math.round(this.player.maxHP() * 0.02),false,false);
               }
               _loc24_ *= SceneLib.combat.BleedDamageBoost(true);
               if(statusEffectv2(StatusEffects.SharkBiteBleed) > 0)
               {
                  _loc24_ *= statusEffectv2(StatusEffects.SharkBiteBleed);
               }
               _loc24_ = SceneLib.combat.fixPercentDamage(_loc24_,false);
               _loc24_ = SceneLib.combat.doPlayerDoTPhysDamage(_loc24_,true,false,true);
               if(this.plural)
               {
                  this.outputText("[Themonster] bleed profusely from the jagged wounds your bite left behind. ");
               }
               else
               {
                  this.outputText("[Themonster] bleeds profusely from the jagged wounds your bite left behind. ");
               }
               SceneLib.combat.CommasForDigits(_loc24_);
               this.outputText("[pg]");
            }
         }
         if(hasStatusEffect(StatusEffects.KamaitachiBleed))
         {
            _loc25_ = SceneLib.combat.CalcBaseDamageUnarmed() / 2;
            if(this.player.hasStatusEffect(StatusEffects.PhylacteryEnchantment2))
            {
               _loc25_ += 8 * SceneLib.combat.scalingBonusIntelligence();
               _loc25_ += 2 * SceneLib.combat.scalingBonusWisdom();
               this.pc.HPChange(Math.round(this.player.maxHP() * 0.02),false,false);
            }
            _loc25_ *= SceneLib.combat.BleedDamageBoost(true);
            _loc26_ = 0.2 * this.player.racialTierCached(Races.KAMAITACHI);
            _loc25_ *= 1 + _loc26_ * statusEffectv1(StatusEffects.KamaitachiBleed);
            _loc25_ = SceneLib.combat.doPlayerDoTPhysDamage(_loc25_,true,false,true);
            _loc25_ = SceneLib.combat.doPlayerDoTWindDamage(_loc25_,true,false,true);
            if(this.plural)
            {
               this.outputText("[Themonster] bleed profusely from the deep wounds your scythes left behind. ");
            }
            else
            {
               this.outputText("[Themonster] bleeds profusely from the deep wounds your scythes left behind. ");
            }
            SceneLib.combat.CommasForDigits(_loc25_);
            this.outputText("[pg]");
         }
         if(hasStatusEffect(StatusEffects.ZenniBloodLoss))
         {
            addStatusValue(StatusEffects.ZenniBloodLoss,1,-1);
            if(statusEffectv1(StatusEffects.ZenniBloodLoss) <= 0)
            {
               removeStatusEffect(StatusEffects.ZenniBloodLoss);
            }
            else
            {
               _loc27_ = Math.max(1,Math.round(this.maxHP() * 0.025));
               takePhysDamage(_loc27_);
               EngineCore.outputText(this.plural ? "[Themonster] bleed from Zenni\'s claw wounds. " : "[Themonster] bleeds from Zenni\'s claw wounds. ");
               SceneLib.combat.CommasForDigits(_loc27_);
               EngineCore.outputText("\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.GoreBleed))
         {
            if(hasPerk(PerkLib.EnemyFleshConstructType))
            {
               addStatusValue(StatusEffects.GoreBleed,1,-2);
            }
            else
            {
               addStatusValue(StatusEffects.GoreBleed,1,-1);
            }
            if(statusEffectv1(StatusEffects.GoreBleed) <= 0)
            {
               this.outputText("The ");
               if(this.player.horns.type == Horns.COW_MINOTAUR)
               {
                  this.outputText("horns wounds");
               }
               else
               {
                  this.outputText("horns wound");
               }
               this.outputText(" you left on [themonster] stop bleeding so profusely.\n\n");
               removeStatusEffect(StatusEffects.GoreBleed);
            }
            else
            {
               _loc28_ = SceneLib.combat.CalcBaseDamageUnarmed() / 2;
               if(this.player.hasStatusEffect(StatusEffects.PhylacteryEnchantment2))
               {
                  _loc28_ += 8 * SceneLib.combat.scalingBonusIntelligence();
                  _loc28_ += 2 * SceneLib.combat.scalingBonusWisdom();
                  this.pc.HPChange(Math.round(this.player.maxHP() * 0.02),false,false);
               }
               _loc28_ *= SceneLib.combat.BleedDamageBoost();
               _loc28_ = SceneLib.combat.fixPercentDamage(_loc28_,false);
               _loc28_ = SceneLib.combat.doPlayerDoTPhysDamage(_loc28_,true,false,true);
               if(this.plural)
               {
                  this.outputText("[Themonster] bleed profusely from the jagged ");
               }
               else
               {
                  this.outputText("[Themonster] bleeds profusely from the jagged ");
               }
               if(this.player.horns.type == Horns.COW_MINOTAUR)
               {
                  this.outputText("wounds your horns");
               }
               else
               {
                  this.outputText("wound your horns");
               }
               this.outputText(" left behind. ");
               SceneLib.combat.CommasForDigits(_loc28_);
               this.outputText("[pg]");
            }
         }
         if(hasStatusEffect(StatusEffects.Hemorrhage))
         {
            if(hasPerk(PerkLib.EnemyFleshConstructType))
            {
               addStatusValue(StatusEffects.Hemorrhage,1,-2);
            }
            else
            {
               addStatusValue(StatusEffects.Hemorrhage,1,-1);
            }
            if(statusEffectv1(StatusEffects.Hemorrhage) <= 0)
            {
               this.outputText("The wounds you left on [themonster] stop bleeding so profusely.\n\n");
               removeStatusEffect(StatusEffects.Hemorrhage);
            }
            else
            {
               _loc29_ = this.maxHP() * statusEffectv2(StatusEffects.Hemorrhage);
               if(this.player.hasStatusEffect(StatusEffects.PhylacteryEnchantment2))
               {
                  _loc29_ += 8 * SceneLib.combat.scalingBonusIntelligence();
                  _loc29_ += 2 * SceneLib.combat.scalingBonusWisdom();
                  this.pc.HPChange(Math.round(this.player.maxHP() * 0.02),false,false);
               }
               if(hasStatusEffect(StatusEffects.BloodWeb))
               {
                  this.pc.HPChange(Math.round(this.player.maxHP() * 0.01),false,false);
                  _loc30_ = this.player.statusEffectByType(StatusEffects.VampireThirst) as VampireThirstEffect;
                  _loc31_ = 1;
                  if(this.player.perkv1(IMutationsLib.HollowFangsIM) >= 3)
                  {
                     _loc31_ += 1;
                  }
                  if(this.player.perkv1(IMutationsLib.HollowFangsIM) >= 4)
                  {
                     _loc31_ += 3;
                  }
                  if(this.player.perkv1(IMutationsLib.VampiricBloodstreamIM) >= 4)
                  {
                     _loc31_ *= 2;
                  }
                  if(this.player.hasPerk(PerkLib.BloodMastery))
                  {
                     _loc31_ *= 2;
                  }
                  _loc30_.drink(_loc31_);
               }
               _loc29_ *= SceneLib.combat.BleedDamageBoost();
               _loc29_ = SceneLib.combat.fixPercentDamage(_loc29_);
               _loc29_ = SceneLib.combat.doPlayerDoTPhysDamage(_loc29_,true,false,true);
               if(this.plural)
               {
                  this.outputText("[Themonster] bleed profusely from the jagged wounds your attack left behind. ");
               }
               else
               {
                  this.outputText("[Themonster] bleeds profusely from the jagged wounds your attack left behind. ");
               }
               SceneLib.combat.CommasForDigits(_loc29_);
               this.outputText("[pg]");
            }
         }
         if(hasStatusEffect(StatusEffects.Hemorrhage2))
         {
            if(hasPerk(PerkLib.EnemyFleshConstructType))
            {
               addStatusValue(StatusEffects.Hemorrhage2,1,-2);
            }
            else
            {
               addStatusValue(StatusEffects.Hemorrhage2,1,-1);
            }
            if(statusEffectv1(StatusEffects.Hemorrhage2) <= 0)
            {
               this.outputText("The wounds your companion left on [themonster] stop bleeding so profusely.\n\n");
               removeStatusEffect(StatusEffects.Hemorrhage2);
            }
            else
            {
               _loc32_ = this.maxHP() * statusEffectv2(StatusEffects.Hemorrhage2);
               if(this.player.hasStatusEffect(StatusEffects.PhylacteryEnchantment2))
               {
                  _loc32_ += 8 * SceneLib.combat.scalingBonusIntelligence();
                  _loc32_ += 2 * SceneLib.combat.scalingBonusWisdom();
                  this.pc.HPChange(Math.round(this.player.maxHP() * 0.02),false,false);
               }
               _loc32_ = SceneLib.combat.fixPercentDamage(_loc32_);
               _loc32_ = SceneLib.combat.doMinionPhysDamage(_loc32_);
               if(this.plural)
               {
                  this.outputText("[Themonster] bleed profusely from the jagged wounds your companion\'s attack left behind. ");
               }
               else
               {
                  this.outputText("[Themonster] bleeds profusely from the jagged wounds your companion\'s attack left behind. ");
               }
               SceneLib.combat.CommasForDigits(_loc32_);
               this.outputText("[pg]");
            }
         }
         if(hasStatusEffect(StatusEffects.Bloodlust))
         {
            this.outputText("As blood flows through the water [themonster] grows increasingly vicious. ");
         }
         if(game.player.hasStatusEffect(StatusEffects.BloodField))
         {
            game.player.addStatusValue(StatusEffects.BloodField,1,-1);
            if(game.player.statusEffectv1(StatusEffects.BloodField) <= 0)
            {
               game.player.removeStatusEffect(StatusEffects.BloodField);
            }
            if(!game.player.hasStatusEffect(StatusEffects.MonsterDig) && !this.isFlying())
            {
               _loc33_ = statusEffectv2(StatusEffects.BloodField);
               if(this.plural)
               {
                  _loc33_ *= 5;
               }
               if(hasPerk(PerkLib.EnemyLargeGroupType))
               {
                  _loc33_ *= 5;
               }
               _loc33_ = SceneLib.combat.fixPercentDamage(_loc33_);
               _loc33_ = SceneLib.combat.doPlayerPhysDamage(_loc33_);
               this.pc.HPChange(_loc33_,false,false);
            }
         }
         if(hasStatusEffect(StatusEffects.WyrmRuinousBlood))
         {
            if(hasPerk(PerkLib.EnemyFleshConstructType))
            {
               addStatusValue(StatusEffects.WyrmRuinousBlood,1,-2);
            }
            else
            {
               addStatusValue(StatusEffects.WyrmRuinousBlood,1,-1);
            }
            if(statusEffectv1(StatusEffects.WyrmRuinousBlood) <= 0)
            {
               removeStatusEffect(StatusEffects.WyrmRuinousBlood);
            }
            else
            {
               game.player.wyrmRuinousBlood();
            }
         }
         if(hasStatusEffect(StatusEffects.BloodRequiem))
         {
            addStatusValue(StatusEffects.BloodRequiem,1,-1);
            if(statusEffectv1(StatusEffects.BloodRequiem) <= 0)
            {
               removeStatusEffect(StatusEffects.BloodRequiem);
            }
         }
         if(hasStatusEffect(StatusEffects.MonsterRegen))
         {
            if(statusEffectv1(StatusEffects.MonsterRegen) <= 0)
            {
               removeStatusEffect(StatusEffects.MonsterRegen);
            }
            addStatusValue(StatusEffects.MonsterRegen,1,-1);
         }
         if(hasStatusEffect(StatusEffects.MonsterRegen2))
         {
            if(statusEffectv1(StatusEffects.MonsterRegen2) <= 0)
            {
               removeStatusEffect(StatusEffects.MonsterRegen2);
            }
            addStatusValue(StatusEffects.MonsterRegen2,1,-1);
         }
         if(hasStatusEffect(StatusEffects.RegenSurge) && statusEffectv1(StatusEffects.RegenSurge) > 0)
         {
            addStatusValue(StatusEffects.RegenSurge,1,-1);
         }
         if(perkv1(IMutationsLib.FerasBirthrightIM) >= 3 && this.HP < 1 && !hasStatusEffect(StatusEffects.RegenSurge))
         {
            if(perkv1(IMutationsLib.FerasBirthrightIM) == 3)
            {
               createStatusEffect(StatusEffects.RegenSurge,3,0,0,0);
            }
            if(perkv1(IMutationsLib.FerasBirthrightIM) == 4)
            {
               createStatusEffect(StatusEffects.RegenSurge,4,0,0,0);
            }
         }
         if(hasStatusEffect(StatusEffects.Timer))
         {
            if(statusEffectv1(StatusEffects.Timer) <= 0)
            {
               removeStatusEffect(StatusEffects.Timer);
            }
            addStatusValue(StatusEffects.Timer,1,-1);
         }
         if(hasStatusEffect(StatusEffects.Briarthorn))
         {
            _loc34_ = (this.player.str + this.player.spe) * 0.5;
            if(this.player.hasStatusEffect(StatusEffects.PhylacteryEnchantment2))
            {
               _loc34_ += 8 * SceneLib.combat.scalingBonusIntelligence();
               _loc34_ += 2 * SceneLib.combat.scalingBonusWisdom();
               this.pc.HPChange(Math.round(this.player.maxHP() * 0.02),false,false);
            }
            if(this.player.hasPerk(PerkLib.GreenMagic))
            {
               _loc34_ *= 2;
            }
            if(this.player.checkNaturalOath())
            {
               _loc34_ *= 2;
            }
            _loc34_ *= SceneLib.combat.BleedDamageBoost();
            _loc34_ += this.maxHP() * 0.05;
            _loc34_ = SceneLib.combat.fixPercentDamage(_loc34_);
            _loc34_ = SceneLib.combat.doPlayerPhysDamage(_loc34_);
            if(this.plural)
            {
               this.outputText("[Themonster] bleed profusely from the deep wounds your vine thorns left behind. ");
            }
            else
            {
               this.outputText("[Themonster] bleeds profusely from the deep wounds your vine thorns left behind. ");
            }
            SceneLib.combat.CommasForDigits(_loc34_);
            this.outputText("[pg]");
         }
         if(hasStatusEffect(StatusEffects.Rosethorn))
         {
            if(statusEffectv1(StatusEffects.Rosethorn) <= 0)
            {
               removeStatusEffect(StatusEffects.Rosethorn);
               this.outputText("<b>Bleeding cause by deep wounds your rose thorns left behind stopped!</b>[pg]");
            }
            else
            {
               _loc35_ = (this.player.str + this.player.spe) * 0.25;
               if(this.player.hasPerk(PerkLib.GreenMagic))
               {
                  _loc35_ *= 2;
               }
               if(this.player.checkNaturalOath())
               {
                  _loc35_ *= 2;
               }
               _loc35_ *= SceneLib.combat.BleedDamageBoost();
               _loc35_ *= statusEffectv1(StatusEffects.Rosethorn) * 0.1;
               _loc35_ += this.maxHP() * 0.01;
               _loc35_ = SceneLib.combat.fixPercentDamage(_loc35_);
               _loc35_ = SceneLib.combat.doPlayerPhysDamage(_loc35_);
               if(this.plural)
               {
                  this.outputText("[Themonster] bleed profusely from the deep wounds your rose thorns left behind. ");
               }
               else
               {
                  this.outputText("[Themonster] bleeds profusely from the deep wounds your rose thorns left behind. ");
               }
               SceneLib.combat.CommasForDigits(_loc35_);
               this.outputText("[pg]");
               changeStatusValue(StatusEffects.Rosethorn,1,0);
            }
         }
         if(hasStatusEffect(StatusEffects.DeathBlossom))
         {
            if(statusEffectv1(StatusEffects.DeathBlossom) <= 0)
            {
               removeStatusEffect(StatusEffects.DeathBlossom);
               this.outputText("<b>Death Blossom effect wore off!</b>[pg]");
            }
            else
            {
               addStatusValue(StatusEffects.DeathBlossom,1,-1);
               addStatusValue(StatusEffects.DeathBlossom,2,0.2);
            }
         }
         if(hasStatusEffect(StatusEffects.LustStick))
         {
            switch(statusEffectv1(StatusEffects.LustStick))
            {
               case 1:
                  if(this.plural)
                  {
                     this.outputText("One of [themonster] pants and crosses " + mf("his","her") + " eyes for a moment.  " + mf("His","Her") + " dick flexes and bulges, twitching as " + mf("he","she") + " loses himself in a lipstick-fueled fantasy.  When " + mf("he","she") + " recovers, you lick your lips and watch " + mf("his","her") + " blush spread.\n\n");
                  }
                  else
                  {
                     this.outputText("[Themonster] pants and crosses " + this.pronoun3 + " eyes for a moment.  " + mf("His","Her") + " dick flexes and bulges, twitching as " + this.pronoun1 + " loses " + mf("himself","herself") + " in a lipstick-fueled fantasy.  When " + this.pronoun1 + " recovers, you lick your lips and watch " + mf("his","her") + " blush spread.\n\n");
                  }
                  break;
               case 2:
                  if(this.plural)
                  {
                     this.outputText("[Themonster] moan out loud, " + this.pronoun3 + " dicks leaking and dribbling while " + this.pronoun1 + " struggle not to touch " + this.pronoun2 + ".\n\n");
                  }
                  else
                  {
                     this.outputText("[Themonster] moans out loud, " + this.pronoun3 + " dick leaking and dribbling while " + this.pronoun1 + " struggles not to touch it.\n\n");
                  }
                  break;
               case 3:
                  if(this.plural)
                  {
                     this.outputText("[Themonster] pump " + this.pronoun3 + " hips futilely, air-humping non-existent partners.  Clearly your lipstick is getting to " + this.pronoun2 + ".\n\n");
                  }
                  else
                  {
                     this.outputText("[Themonster] pumps " + this.pronoun3 + " hips futilely, air-humping a non-existent partner.  Clearly your lipstick is getting to " + this.pronoun2 + ".\n\n");
                  }
                  break;
               case 4:
                  if(this.plural)
                  {
                     this.outputText("[Themonster] close " + this.pronoun3 + " eyes and grunt, " + this.pronoun3 + " cocks twitching, bouncing, and leaking pre-cum.\n\n");
                  }
                  else
                  {
                     this.outputText("[Themonster] closes " + this.pronoun2 + " eyes and grunts, " + this.pronoun3 + " cock twitching, bouncing, and leaking pre-cum.\n\n");
                  }
                  break;
               default:
                  if(this.plural)
                  {
                     this.outputText("Drops of pre-cum roll steadily out of their dicks.  It\'s a marvel " + this.pronoun1 + " haven\'t given in to " + this.pronoun3 + " lusts yet.\n\n");
                  }
                  else
                  {
                     this.outputText("Drops of pre-cum roll steadily out of [themonster]\'s dick.  It\'s a marvel " + this.pronoun1 + " hasn\'t given in to " + this.pronoun3 + " lust yet.\n\n");
                  }
            }
            addStatusValue(StatusEffects.LustStick,1,1);
            lust += Math.round(this.lustVuln * (5 + statusEffectv2(StatusEffects.LustStick)));
         }
         if(hasStatusEffect(StatusEffects.Swallowed))
         {
            if(rand(3))
            {
               this.outputText("The many fleshy tentacles lining your inner walls slither around [themonster], seeking out and caressing [monster his] vulnerable endowments as you insidiously try to draw [monster him] closer to cumming.\n\n");
               if(!this.lustVuln <= 0)
               {
                  this.teased(SceneLib.combat.teases.teaseBaseLustDamage() * this.lustVuln);
               }
            }
            if(!hasStatusEffect(StatusEffects.SandWormAcid))
            {
               createStatusEffect(StatusEffects.SandWormAcid,1,0,0,0);
            }
            addStatusValue(StatusEffects.SandWormAcid,1,1);
         }
         if(this.player.hasStatusEffect(StatusEffects.KitsuneTailTangle))
         {
            this.outputText("You are bound tightly in the kitsune\'s tails.  <b>The only thing you can do is try to struggle free!</b>\n\n");
            this.outputText("Stimulated by the coils of fur, you find yourself growing more and more aroused...\n\n");
            this.player.takeLustDamage(5 + this.player.effectiveSensitivity() / 10,true);
         }
         if(this.player.hasStatusEffect(StatusEffects.QueenBind))
         {
            this.outputText("You\'re utterly restrained by the Harpy Queen\'s magical ropes!\n\n");
            if(flags[kFLAGS.PC_FETISH] >= 2)
            {
               this.player.dynStats("lus",Math.round(this.player.maxLust() * 0.03));
            }
         }
         if(this is SecretarialSuccubus || this is MilkySuccubus)
         {
            if(this.player.lust < this.player.maxLust() * 0.45)
            {
               this.outputText("There is something in the air around your opponent that makes you feel warm. ");
            }
            else if(this.player.lust < this.player.maxLust() * 0.7)
            {
               this.outputText("You aren\'t sure why but you have difficulty keeping your eyes off your opponent\'s lewd form. ");
            }
            else if(this.player.lust < this.player.maxLust() * 0.9)
            {
               this.outputText("You blush when you catch yourself staring at your foe\'s rack, watching it wobble with every step she takes. ");
            }
            else
            {
               this.outputText("You have trouble keeping your greedy hands away from your groin.  It would be so easy to just lay down and masturbate to the sight of your curvy enemy.  The succubus looks at you with a sexy, knowing expression. ");
            }
            this.player.takeLustDamage(this.eBaseLibidoDamage() / 40 + rand(8),true);
            this.outputText("\n\n");
         }
         if(hasStatusEffect(StatusEffects.LustAura))
         {
            if(this is OmnibusOverseer || this is HeroslayerOmnibus)
            {
               if(this.player.lust < this.player.maxLust() * 0.33)
               {
                  this.outputText("Your groin tingles warmly.  The demon\'s aura is starting to get to you. ");
               }
               if(this.player.lust >= this.player.maxLust() * 0.33 && this.player.lust < this.player.maxLust() * 0.66)
               {
                  this.outputText("You blush as the demon\'s aura seeps into you, arousing you more and more. ");
               }
               if(this.player.lust >= this.player.maxLust() * 0.66)
               {
                  this.outputText("You flush bright red with desire as the lust in the air worms its way inside you.  ");
                  _loc19_ = rand(4);
                  if(_loc19_ == 0)
                  {
                     this.outputText("You have a hard time not dropping to your knees to service her right now. ");
                  }
                  if(_loc19_ == 2)
                  {
                     this.outputText("The urge to bury your face in her breasts and suckle her pink nipples nearly overwhelms you. ");
                  }
                  if(_loc19_ == 1)
                  {
                     this.outputText("You swoon and lick your lips, tasting the scent of the demon\'s pussy in the air. ");
                  }
                  if(_loc19_ == 3)
                  {
                     this.outputText("She winks at you and licks her lips, and you can\'t help but imagine her tongue sliding all over your body.  You regain composure moments before throwing yourself at her.  That was close. ");
                  }
               }
            }
            if(this is Alraune || this is LadyRafflesia || this is Marae)
            {
               if(this.player.lust < this.player.maxLust() * 0.33)
               {
                  this.outputText("The pollen in the air gradually increase your arousal. ");
               }
               if(this.player.lust >= this.player.maxLust() * 0.33 && this.player.lust < this.player.maxLust() * 0.66)
               {
                  this.outputText("The pollen in the air is getting to you. ");
               }
               if(this.player.lust >= this.player.maxLust() * 0.66)
               {
                  this.outputText("You flush bright red with desire as the lust in the air worms its way inside you. ");
               }
            }
            if(this is Matango)
            {
               if(!this.player.isRaceCached(Races.ALRAUNE) && !this.player.isRaceCached(Races.GARGOYLE))
               {
                  if(statusEffectv1(StatusEffects.ImmolationDoT) < 4)
                  {
                     this.outputText("The spores in the air gradually increase your arousal. ");
                  }
                  if(statusEffectv1(StatusEffects.ImmolationDoT) == 4)
                  {
                     this.outputText("The spores in the air are getting to you. ");
                  }
                  if(statusEffectv1(StatusEffects.ImmolationDoT) == 5)
                  {
                     this.outputText("The spores in the air are driving you mad with desire, you barely can hold yourself back anymore from jumping into the mushroom girl’s lap. ");
                  }
                  if(statusEffectv1(StatusEffects.ImmolationDoT) == 6)
                  {
                     this.outputText("Unable to fully control yourself anymore, you begin walking toward the mushroom girl of your own volition! If this continues, you will give in fully! ");
                  }
                  if(statusEffectv1(StatusEffects.ImmolationDoT) == 7)
                  {
                     if(!(this.player.isRace(Races.RAIJU,2) || this.player.isRace(Races.THUNDERBIRD) || this.player.isRace(Races.KIRIN)))
                     {
                        this.outputText("You lose all semblance of control and leap into the mushroom girl’s open embrace. All you can think of with your desire-overloaded brain is sex! ");
                        this.player.lust = this.player.maxOverLust();
                        EngineCore.doNext(SceneLib.combat.endLustLoss);
                        return;
                     }
                     this.outputText("You would lose all semblance of control to leap into the mushroom girl open embrace, but this state of mind is nothing new to you. You entered this battle determined to rape your opponent by any means necessary in order to deliver your electric payload. ");
                     this.outputText("A lewd, sinister smile breaks on your face as you become more feral and crazier by the second. Realizing this, the mushroom girl backs away in fear. ");
                     if(this.silly())
                     {
                        this.outputText("It was at this moment that the mushroom girl realized… she fucked up. ");
                     }
                     this.player.lust = Math.round(this.player.maxLust() * 0.81);
                     _loc36_ = 1;
                     if(this.player.perkv1(IMutationsLib.RaijuCathodeIM) >= 3)
                     {
                        _loc36_ *= 2;
                     }
                     this.player.statStore.replaceBuffObject({"spe.mult":Math.round(speStat.mult.value) * _loc36_},"Supercharged",{"text":"Supercharged!"});
                     CoC.instance.mainViewManager.refreshStats();
                     CoC.instance.mainViewManager.showStatUp("spe");
                     this.outputText("\n\nYour body suddenly begins to generate a massive amount of electricity and the barely contained lightning uncontrollably starts surging left and right around you in short bursts as what\'s left of your sanity completely gets washed away by the supercharged state. ");
                  }
                  if(statusEffectv1(StatusEffects.ImmolationDoT) > 7 && this.player.statStore.hasBuff("Supercharged"))
                  {
                     this.outputText("Well you would normally become crazier right now except you are already in the supercharged state. There\'s no way you can become more lustcrazed than you already are. ");
                  }
                  addStatusValue(StatusEffects.LustAura,1,1);
               }
            }
            if(statusEffectv1(StatusEffects.ImmolationDoT) < 8)
            {
               if(this is Matango)
               {
                  this.player.takeLustDamage(this.eBaseLibidoDamage() / 10 + int(this.player.lib / 10 + (this.player.cor + 200) / 10),true);
               }
               else
               {
                  this.player.takeLustDamage(this.eBaseLibidoDamage() / 40 + int(this.player.lib / 20 + (this.player.cor + 200) / 25),true);
               }
            }
            this.outputText("\n\n");
         }
         if(hasStatusEffect(StatusEffects.ImmolationDoT))
         {
            addStatusValue(StatusEffects.ImmolationDoT,1,-1);
            if(statusEffectv1(StatusEffects.ImmolationDoT) <= 0)
            {
               this.outputText("Flames left by immolation spell on [themonster] finally stop burning.\n\n");
               removeStatusEffect(StatusEffects.ImmolationDoT);
            }
            else
            {
               _loc37_ = int(50 + this.player.inte / 10);
               if(game.player.hasPerk(PerkLib.KingOfTheJungle))
               {
                  _loc37_ *= 1.2;
               }
               _loc37_ = Math.round(_loc37_ * SceneLib.combat.fireDamageBoostedByDao());
               if(this.plural)
               {
                  this.outputText("[Themonster] burn from lingering immolination after-effect. ");
               }
               else
               {
                  this.outputText("[Themonster] burns from lingering immolination after-effect. ");
               }
               _loc37_ = SceneLib.combat.doPlayerDoTFireDamage(_loc37_);
               this.outputText("\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.BurnDoT))
         {
            addStatusValue(StatusEffects.BurnDoT,1,-1);
            if(statusEffectv1(StatusEffects.BurnDoT) <= 0)
            {
               this.outputText("Flames left by Burn on [themonster] finally stop burning.\n\n");
               removeStatusEffect(StatusEffects.BurnDoT);
            }
            else
            {
               _loc38_ = (this.player.str + this.player.spe + this.player.tou) * 2.5;
               if(game.player.hasPerk(PerkLib.KingOfTheJungle))
               {
                  _loc38_ *= 1.2;
               }
               _loc38_ = Math.round(_loc38_ * SceneLib.combat.fireDamageBoostedByDao());
               _loc38_ += this.maxHP() * statusEffectv2(StatusEffects.BurnDoT);
               _loc38_ = SceneLib.combat.fixPercentDamage(_loc38_);
               if(this.plural)
               {
                  this.outputText("[Themonster] burn from lingering Burn after-effect. ");
               }
               else
               {
                  this.outputText("[Themonster] burns from lingering Burn after-effect. ");
               }
               _loc38_ = SceneLib.combat.doPlayerDoTFireDamage(_loc38_,true,true);
               this.outputText("\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.FirePunchBurnDoT))
         {
            addStatusValue(StatusEffects.FirePunchBurnDoT,1,-1);
            if(statusEffectv1(StatusEffects.FirePunchBurnDoT) <= 0)
            {
               this.outputText("Flames left by Fire Punch on [themonster] finally stop burning.\n\n");
               removeStatusEffect(StatusEffects.FirePunchBurnDoT);
            }
            else
            {
               _loc39_ = (this.player.spe + this.player.inte) * SceneLib.combat.soulskillMod() * 0.5;
               if(game.player.hasPerk(PerkLib.KingOfTheJungle))
               {
                  _loc39_ *= 1.2;
               }
               _loc39_ = Math.round(_loc39_ * SceneLib.combat.fireDamageBoostedByDao());
               if(this.plural)
               {
                  this.outputText("[Themonster] burn from lingering Fire Punch after-effect. ");
               }
               else
               {
                  this.outputText("[Themonster] burns from lingering Fire Punch after-effect. ");
               }
               _loc39_ = SceneLib.combat.doPlayerDoTFireDamage(_loc39_,true,true);
               this.outputText("\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.AntAcid))
         {
            addStatusValue(StatusEffects.AntAcid,1,-1);
            if(statusEffectv1(StatusEffects.AntAcid) <= 0)
            {
               this.outputText("The formic acid burning " + a + short + " finally wore out.\n\n");
               removeStatusEffect(StatusEffects.AntAcid);
            }
            else
            {
               _loc40_ = (this.player.str + this.player.tou) * 2.5;
               if(game.player.hasPerk(PerkLib.KingOfTheJungle))
               {
                  _loc40_ *= 1.2;
               }
               if(this.player.racialScore(Races.ANT) <= 4)
               {
                  _loc40_ *= 0.75;
               }
               if(this.player.perkv1(IMutationsLib.HydraBloodIM) >= 2)
               {
                  _loc40_ *= 1 + 0.25 * this.player.perkv1(IMutationsLib.HydraBloodIM);
               }
               _loc40_ = Math.round(_loc40_ * SceneLib.combat.poisonDamageBoostedByDao());
               _loc40_ += this.maxHP() * statusEffectv2(StatusEffects.AntAcid);
               _loc40_ = SceneLib.combat.fixPercentDamage(_loc40_);
               if(this.plural)
               {
                  this.outputText(capitalA + short + " burn from lingering formic acid.");
               }
               else
               {
                  this.outputText(capitalA + short + " burns from lingering formic acid.");
               }
               _loc40_ = SceneLib.combat.doPlayerDoTAcidDamage(_loc40_,true,true);
               this.outputText("\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.SandWormAcid))
         {
            addStatusValue(StatusEffects.SandWormAcid,1,-1);
            if(statusEffectv1(StatusEffects.SandWormAcid) <= 0)
            {
               this.outputText("The acid burning [themonster] finally wore out.\n\n");
               removeStatusEffect(StatusEffects.SandWormAcid);
            }
            else
            {
               this.outputText("Your lewd dissolving acid causes [themonster] to flush hotly with arousal.");
               _loc41_ = (this.player.str + this.player.spe + this.player.tou) * 0.5;
               if(game.player.hasPerk(PerkLib.KingOfTheJungle))
               {
                  _loc41_ *= 1.2;
               }
               if(this.player.perkv1(IMutationsLib.HydraBloodIM) >= 2)
               {
                  _loc41_ *= 1 + 0.25 * this.player.perkv1(IMutationsLib.HydraBloodIM);
               }
               _loc41_ = SceneLib.combat.fixPercentDamage(_loc41_);
               _loc41_ = SceneLib.combat.doPlayerDoTAcidDamage(_loc41_,true,true);
               if(!this.lustVuln <= 0)
               {
                  this.teased(SceneLib.combat.teases.teaseBaseLustDamage() * this.lustVuln);
               }
               this.outputText("\n\n");
            }
         }
         if(hasStatusEffect(StatusEffects.RegenInhibitor))
         {
            addStatusValue(StatusEffects.RegenInhibitor,1,-1);
            if(statusEffectv1(StatusEffects.RegenInhibitor) <= 0)
            {
               this.outputText("[Themonster] sighs in relief as " + this.pronoun3 + " wounds resume regenerating!\n\n");
               removeStatusEffect(StatusEffects.RegenInhibitor);
            }
         }
         if(hasStatusEffect(StatusEffects.HydraRegenerationDisabled))
         {
            addStatusValue(StatusEffects.HydraRegenerationDisabled,1,-1);
            if(statusEffectv1(StatusEffects.HydraRegenerationDisabled) <= 0)
            {
               this.outputText("[Themonster] sighs in relief as " + this.pronoun3 + " wounds resume regenerating!\n\n");
               removeStatusEffect(StatusEffects.HydraRegenerationDisabled);
            }
         }
         if(hasStatusEffect(StatusEffects.TrollRegenerationDisabled))
         {
            addStatusValue(StatusEffects.TrollRegenerationDisabled,1,-1);
            if(statusEffectv1(StatusEffects.TrollRegenerationDisabled) <= 0)
            {
               this.outputText("[Themonster] sighs in relief as " + this.pronoun3 + " wounds resume regenerating!\n\n");
               removeStatusEffect(StatusEffects.TrollRegenerationDisabled);
            }
         }
         if(hasStatusEffect(StatusEffects.RegenInhibitorPetrify))
         {
            addStatusValue(StatusEffects.RegenInhibitorPetrify,1,-1);
            if(statusEffectv1(StatusEffects.RegenInhibitorPetrify) <= 0)
            {
               removeStatusEffect(StatusEffects.RegenInhibitorPetrify);
            }
         }
         if(hasStatusEffect(StatusEffects.FrostburnDoT))
         {
            addStatusValue(StatusEffects.FrostburnDoT,1,-1);
            if(statusEffectv4(StatusEffects.FrostburnDoT) == 0)
            {
               if(statusEffectv1(StatusEffects.FrostburnDoT) > 1)
               {
                  addStatusValue(StatusEffects.FrostburnDoT,1,-1);
               }
               if(statusEffectv1(StatusEffects.FrostburnDoT) <= 0)
               {
                  this.outputText("The lingering frostburn on [themonster] finally fades away.\n\n");
                  removeStatusEffect(StatusEffects.FrostburnDoT);
               }
               else
               {
                  _loc42_ = (this.player.str + this.player.spe + this.player.tou) * 2.5;
                  if(game.player.hasPerk(PerkLib.KingOfTheJungle))
                  {
                     _loc42_ *= 1.2;
                  }
                  _loc42_ = Math.round(_loc42_ * SceneLib.combat.iceDamageBoostedByDao());
                  _loc42_ += this.maxHP() * statusEffectv2(StatusEffects.FrostburnDoT);
                  _loc42_ = SceneLib.combat.fixPercentDamage(_loc42_);
                  if(this.plural)
                  {
                     this.outputText("[Themonster] are hurt by the lingering frostburn. ");
                  }
                  else
                  {
                     this.outputText("[Themonster] is hurt by the lingering frostburn. ");
                  }
                  _loc42_ = SceneLib.combat.doPlayerDoTIceDamage(_loc42_,true,true);
                  this.outputText("\n\n");
               }
            }
         }
         if(hasStatusEffect(StatusEffects.ElectrocutionDoT))
         {
            addStatusValue(StatusEffects.ElectrocutionDoT,1,-1);
            if(statusEffectv4(StatusEffects.ElectrocutionDoT) == 0)
            {
               if(statusEffectv1(StatusEffects.ElectrocutionDoT) > 1)
               {
                  addStatusValue(StatusEffects.ElectrocutionDoT,1,-1);
               }
               if(statusEffectv1(StatusEffects.ElectrocutionDoT) <= 0)
               {
                  this.outputText("The lingering electrocution on [themonster] finally fades away.\n\n");
                  removeStatusEffect(StatusEffects.ElectrocutionDoT);
               }
               else
               {
                  _loc43_ = (this.player.str + this.player.spe + this.player.tou) * 2.5;
                  if(game.player.hasPerk(PerkLib.KingOfTheJungle))
                  {
                     _loc43_ *= 1.2;
                  }
                  _loc43_ = Math.round(_loc43_ * SceneLib.combat.lightningDamageBoostedByDao());
                  _loc43_ += this.maxHP() * statusEffectv2(StatusEffects.ElectrocutionDoT);
                  _loc43_ = SceneLib.combat.fixPercentDamage(_loc43_);
                  if(this.plural)
                  {
                     this.outputText("[Themonster] are hurt by the lingering electrocution. ");
                  }
                  else
                  {
                     this.outputText("[Themonster] is hurt by the lingering electrocution. ");
                  }
                  _loc43_ = SceneLib.combat.doPlayerDoTLightningDamage(_loc43_,true,true);
                  this.outputText("\n\n");
               }
            }
         }
         if(hasStatusEffect(StatusEffects.NecrosisDoT))
         {
            addStatusValue(StatusEffects.NecrosisDoT,1,-1);
            if(statusEffectv4(StatusEffects.NecrosisDoT) == 0)
            {
               if(statusEffectv1(StatusEffects.NecrosisDoT) > 1)
               {
                  addStatusValue(StatusEffects.NecrosisDoT,1,-1);
               }
               if(statusEffectv1(StatusEffects.NecrosisDoT) <= 0)
               {
                  this.outputText("The lingering necrosis on [themonster] finally fades away.\n\n");
                  removeStatusEffect(StatusEffects.NecrosisDoT);
               }
               else
               {
                  _loc44_ = (this.player.str + this.player.spe + this.player.tou) * 2.5;
                  if(game.player.hasPerk(PerkLib.KingOfTheJungle))
                  {
                     _loc44_ *= 1.2;
                  }
                  _loc44_ = Math.round(_loc44_ * SceneLib.combat.darknessDamageBoostedByDao());
                  _loc44_ += this.maxHP() * statusEffectv2(StatusEffects.NecrosisDoT);
                  _loc44_ = SceneLib.combat.fixPercentDamage(_loc44_);
                  if(this.plural)
                  {
                     this.outputText("[Themonster] are hurt by the lingering necrosis. ");
                  }
                  else
                  {
                     this.outputText("[Themonster] is hurt by the lingering necrosis. ");
                  }
                  _loc44_ = SceneLib.combat.doPlayerDoTDarknessDamage(_loc44_,true,true);
                  this.outputText("\n\n");
               }
            }
         }
         if(hasStatusEffect(StatusEffects.AcidDoT))
         {
            addStatusValue(StatusEffects.AcidDoT,1,-1);
            if(statusEffectv4(StatusEffects.AcidDoT) == 0)
            {
               if(statusEffectv1(StatusEffects.AcidDoT) > 1)
               {
                  addStatusValue(StatusEffects.AcidDoT,1,-1);
               }
               if(statusEffectv1(StatusEffects.AcidDoT) <= 0)
               {
                  this.outputText("Wound left by acid on [themonster] finally close ups.\n\n");
                  removeStatusEffect(StatusEffects.AcidDoT);
               }
               else
               {
                  _loc45_ = (this.player.str + this.player.spe + this.player.tou) * 2.5;
                  if(game.player.hasPerk(PerkLib.KingOfTheJungle))
                  {
                     _loc45_ *= 1.2;
                  }
                  if(this.player.perkv1(IMutationsLib.HydraBloodIM) >= 2)
                  {
                     _loc45_ *= 1 + 0.25 * this.player.perkv1(IMutationsLib.HydraBloodIM);
                  }
                  _loc45_ += this.maxHP() * statusEffectv2(StatusEffects.AcidDoT);
                  _loc45_ = SceneLib.combat.fixPercentDamage(_loc45_);
                  if(this.plural)
                  {
                     this.outputText("[Themonster] are hurt by lingering Acid after-effect. ");
                  }
                  else
                  {
                     this.outputText("[Themonster] is hurt by lingering Acid after-effect. ");
                  }
                  _loc45_ = SceneLib.combat.doPlayerDoTAcidDamage(_loc45_,true,true);
                  this.outputText("\n\n");
               }
            }
         }
         if(hasStatusEffect(StatusEffects.PoisonDoT))
         {
            addStatusValue(StatusEffects.PoisonDoT,1,-1);
            if(statusEffectv4(StatusEffects.PoisonDoT) == 0)
            {
               if(statusEffectv1(StatusEffects.PoisonDoT) > 1)
               {
                  addStatusValue(StatusEffects.PoisonDoT,1,-1);
               }
               if(statusEffectv1(StatusEffects.PoisonDoT) <= 0)
               {
                  this.outputText("Wound left by poison on [themonster] finally close ups.\n\n");
                  removeStatusEffect(StatusEffects.PoisonDoT);
               }
               else
               {
                  _loc46_ = (this.player.str + this.player.spe + this.player.tou) * 2.5;
                  if(game.player.hasPerk(PerkLib.KingOfTheJungle))
                  {
                     _loc46_ *= 1.2;
                  }
                  if(this.player.perkv1(IMutationsLib.HydraBloodIM) >= 2)
                  {
                     _loc46_ *= 1 + 0.25 * this.player.perkv1(IMutationsLib.HydraBloodIM);
                  }
                  _loc46_ += this.maxHP() * statusEffectv2(StatusEffects.PoisonDoT);
                  _loc46_ = SceneLib.combat.fixPercentDamage(_loc46_);
                  if(this.plural)
                  {
                     this.outputText("[Themonster] are hurt by lingering Poison after-effect. ");
                  }
                  else
                  {
                     this.outputText("[Themonster] is hurt by lingering Poison after-effect. ");
                  }
                  _loc46_ = SceneLib.combat.doPlayerDoTPoisonDamage(_loc46_,true,true);
                  this.outputText("\n\n");
               }
            }
         }
         if(hasStatusEffect(StatusEffects.PoisonDoTH))
         {
            addStatusValue(StatusEffects.PoisonDoTH,1,-1);
            if(statusEffectv4(StatusEffects.PoisonDoTH) == 0)
            {
               if(statusEffectv1(StatusEffects.PoisonDoTH) > 1)
               {
                  addStatusValue(StatusEffects.PoisonDoTH,1,-1);
               }
               if(statusEffectv1(StatusEffects.PoisonDoTH) <= 0)
               {
                  this.outputText("Wound left by poison on [themonster] finally close ups.\n\n");
                  removeStatusEffect(StatusEffects.PoisonDoTH);
               }
               else
               {
                  _loc47_ = 0;
                  _loc47_ += this.maxHP() * statusEffectv2(StatusEffects.PoisonDoTH);
                  _loc47_ = SceneLib.combat.fixPercentDamage(_loc47_);
                  if(this.plural)
                  {
                     this.outputText("[Themonster] are hurt by lingering Poison after-effect. ");
                  }
                  else
                  {
                     this.outputText("[Themonster] is hurt by lingering Poison after-effect. ");
                  }
                  _loc47_ = SceneLib.combat.doMinionPoisonDamage(_loc47_,true,true);
                  this.outputText("\n\n");
               }
            }
         }
         _loc2_ = 0;
         if(hasStatusEffect(StatusEffects.LustDoT))
         {
            addStatusValue(StatusEffects.LustDoT,1,-1);
            if(statusEffectv4(StatusEffects.LustDoT) == 0)
            {
               if(statusEffectv1(StatusEffects.LustDoT) > 1)
               {
                  addStatusValue(StatusEffects.LustDoT,1,-1);
               }
               if(statusEffectv1(StatusEffects.LustDoT) <= 0)
               {
                  this.outputText("Lingering lust-induncing after-effect on [themonster] finally ends.\n\n");
                  removeStatusEffect(StatusEffects.LustDoT);
               }
               else
               {
                  _loc48_ = this.player.lib / 10;
                  if(game.player.hasPerk(PerkLib.KingOfTheJungle))
                  {
                     _loc48_ *= 1.2;
                  }
                  if(this.player.perkv1(IMutationsLib.HydraBloodIM) >= 2)
                  {
                     _loc48_ *= 1 + 0.25 * this.player.perkv1(IMutationsLib.HydraBloodIM);
                  }
                  _loc48_ += this.maxLust() * statusEffectv2(StatusEffects.LustDoT);
                  _loc48_ = Math.round(_loc48_);
                  if(this.plural)
                  {
                     this.outputText("[Themonster] are aroused by lingering lust-induncing after-effect. ");
                  }
                  else
                  {
                     this.outputText("[Themonster] is aroused by lingering lust-induncing after-effect. ");
                  }
                  this.teased(_loc48_,false);
                  this.outputText("\n\n");
                  if(this.player.perkv1(IMutationsLib.PoisonGlandIM) >= 2)
                  {
                     _loc2_ = tou * 0.01 * (this.player.perkv1(IMutationsLib.PoisonGlandIM) - 1);
                  }
                  statStore.addBuffObject({"tou":-_loc2_},"Poison",{"text":"Poison"});
                  if(this.player.perkv1(IMutationsLib.PoisonGlandIM) >= 4)
                  {
                     SceneLib.combat.aPoisonGlandsMyconidSpores();
                  }
               }
            }
         }
         if(hasStatusEffect(StatusEffects.LustDoTH))
         {
            addStatusValue(StatusEffects.LustDoTH,1,-1);
            if(statusEffectv4(StatusEffects.LustDoTH) == 0)
            {
               if(statusEffectv1(StatusEffects.LustDoTH) > 1)
               {
                  addStatusValue(StatusEffects.LustDoTH,1,-1);
               }
               if(statusEffectv1(StatusEffects.LustDoTH) <= 0)
               {
                  this.outputText("Lingering lust-induncing after-effect on [themonster] finally ends.\n\n");
                  removeStatusEffect(StatusEffects.LustDoTH);
               }
               else
               {
                  _loc49_ = 0;
                  _loc49_ += this.maxLust() * statusEffectv2(StatusEffects.LustDoTH);
                  if(this.plural)
                  {
                     this.outputText("[Themonster] are aroused by lingering lust-induncing after-effect. ");
                  }
                  else
                  {
                     this.outputText("[Themonster] is aroused by lingering lust-induncing after-effect. ");
                  }
                  this.teased(_loc49_,false);
                  this.outputText("\n\n");
               }
            }
         }
         if(hasStatusEffect(StatusEffects.LustDoTSP))
         {
            addStatusValue(StatusEffects.LustDoTSP,1,-1);
            if(statusEffectv4(StatusEffects.LustDoTSP) == 0)
            {
               if(statusEffectv1(StatusEffects.LustDoTSP) > 1)
               {
                  addStatusValue(StatusEffects.LustDoTSP,1,-1);
               }
               if(statusEffectv1(StatusEffects.LustDoTSP) <= 0)
               {
                  this.outputText("Lingering lust-induncing after-effect on [themonster] finally ends.\n\n");
                  removeStatusEffect(StatusEffects.LustDoTSP);
               }
               else
               {
                  _loc50_ = SceneLib.combat.teases.teaseBaseLustDamage();
                  if(game.player.hasPerk(PerkLib.KingOfTheJungle))
                  {
                     _loc50_ *= 1.2;
                  }
                  _loc50_ = Math.round(_loc50_);
                  if(this.plural)
                  {
                     this.outputText("[Themonster] are both confused and aroused by your musical performance! ");
                  }
                  else
                  {
                     this.outputText("[Themonster] is both confused and aroused by your musical performance! ");
                  }
                  this.teased(_loc50_,false);
                  this.outputText("\n\n");
                  if(rand(10) == 0 && hasPerk(PerkLib.Resolute))
                  {
                     createStatusEffect(StatusEffects.Stunned,1,0,0,0);
                  }
               }
            }
         }
         if(hasStatusEffect(StatusEffects.Flasherbang))
         {
            _loc51_ = SceneLib.combat.teases.teaseBaseLustDamage();
            if(game.player.hasPerk(PerkLib.KingOfTheJungle))
            {
               _loc51_ *= 1.2;
            }
            _loc51_ = Math.round(_loc51_);
            this.outputText("The lingering image of the arousing grenade further arouses [themonster]. ");
            this.teased(_loc51_,false);
            this.outputText("\n\n");
            addStatusValue(StatusEffects.Flasherbang,1,-1);
            if(this.lustVuln != 0 && !this.player.enemiesImmuneToLustResistanceDebuff())
            {
               this.lustVuln += 0.01;
            }
            if(this.lustVuln > this.lustVulnCap())
            {
               this.lustVuln = this.lustVulnCap();
            }
            if(statusEffectv1(StatusEffects.Flasherbang) <= 0)
            {
               removeStatusEffect(StatusEffects.Flasherbang);
            }
         }
         _loc3_ = 0;
         _loc4_ = 0;
         if(hasStatusEffect(StatusEffects.NagaVenom))
         {
            if(this.player.perkv1(IMutationsLib.PoisonGlandIM) >= 2)
            {
               _loc2_ += tou * 0.01 * (this.player.perkv1(IMutationsLib.PoisonGlandIM) - 1);
            }
            statStore.addBuffObject({
               "str":-statusEffectv1(StatusEffects.NagaVenom),
               "spe":-statusEffectv1(StatusEffects.NagaVenom),
               "tou":-_loc2_
            },"Poison",{"text":"Poison"});
            if(statusEffectv3(StatusEffects.NagaVenom) >= 1)
            {
               _loc3_ += statusEffectv3(StatusEffects.NagaVenom);
            }
            if(this.player.perkv1(IMutationsLib.PoisonGlandIM) >= 4)
            {
               SceneLib.combat.aPoisonGlandsMyconidSpores();
            }
         }
         if(hasStatusEffect(StatusEffects.ApophisVenom))
         {
            _loc4_ = SceneLib.combat.teases.teaseBaseLustDamage();
            _loc2_ = statusEffectv1(StatusEffects.ApophisVenom) * 2;
            if(this.player.perkv1(IMutationsLib.PoisonGlandIM) >= 2)
            {
               _loc2_ += tou * 0.01 * (this.player.perkv1(IMutationsLib.PoisonGlandIM) - 1);
            }
            if(this.player.hasPerk(PerkLib.ImprovedVenomGlandSu))
            {
               _loc4_ *= 2;
            }
            _loc3_ += _loc4_;
            SceneLib.combat.teaseXP(1 + SceneLib.combat.bonusExpAfterSuccesfullTease());
            statStore.addBuffObject({
               "str":-statusEffectv1(StatusEffects.ApophisVenom) * 2,
               "spe":-statusEffectv1(StatusEffects.ApophisVenom) * 2,
               "tou":-_loc2_
            },"Poison",{"text":"Poison"});
            if(statusEffectv3(StatusEffects.ApophisVenom) >= 1)
            {
               _loc3_ += statusEffectv3(StatusEffects.ApophisVenom);
            }
            if(this.player.perkv1(IMutationsLib.PoisonGlandIM) >= 4)
            {
               SceneLib.combat.aPoisonGlandsMyconidSpores();
            }
         }
         if(hasStatusEffect(StatusEffects.BeeVenom))
         {
            _loc4_ = SceneLib.combat.teases.teaseBaseLustDamage();
            _loc2_ = statusEffectv1(StatusEffects.BeeVenom) * 2;
            if(this.player.perkv1(IMutationsLib.PoisonGlandIM) >= 2)
            {
               _loc2_ += tou * 0.01 * (this.player.perkv1(IMutationsLib.PoisonGlandIM) - 1);
            }
            if(this.player.hasPerk(PerkLib.ImprovedVenomGlandSu))
            {
               _loc4_ *= 2;
            }
            _loc3_ += _loc4_;
            SceneLib.combat.teaseXP(1 + SceneLib.combat.bonusExpAfterSuccesfullTease());
            if(this.lustVuln != 0)
            {
               this.lustVuln += 0.05;
            }
            statStore.addBuffObject({"tou":-_loc2_},"Poison",{"text":"Poison"});
            if(statusEffectv3(StatusEffects.BeeVenom) >= 1)
            {
               _loc3_ += statusEffectv3(StatusEffects.BeeVenom);
            }
            if(this.player.perkv1(IMutationsLib.PoisonGlandIM) >= 4)
            {
               SceneLib.combat.aPoisonGlandsMyconidSpores();
            }
         }
         if(hasStatusEffect(StatusEffects.JabberwockyVenom))
         {
            _loc4_ = SceneLib.combat.teases.teaseBaseLustDamage();
            _loc2_ = statusEffectv1(StatusEffects.JabberwockyVenom) * 2;
            if(this.player.perkv1(IMutationsLib.PoisonGlandIM) >= 2)
            {
               _loc2_ += tou * 0.01 * (this.player.perkv1(IMutationsLib.PoisonGlandIM) - 1);
            }
            if(this.player.hasPerk(PerkLib.ImprovedVenomGlandSu))
            {
               _loc4_ *= 2;
            }
            _loc3_ += _loc4_;
            SceneLib.combat.teaseXP(1 + SceneLib.combat.bonusExpAfterSuccesfullTease());
            if(this.lustVuln != 0)
            {
               this.lustVuln += 0.05;
            }
            statStore.addBuffObject({"tou":-_loc2_},"Poison",{"text":"Poison"});
            if(statusEffectv3(StatusEffects.JabberwockyVenom) >= 1)
            {
               _loc3_ += statusEffectv3(StatusEffects.JabberwockyVenom);
            }
            if(this.player.perkv1(IMutationsLib.PoisonGlandIM) >= 4)
            {
               SceneLib.combat.aPoisonGlandsMyconidSpores();
            }
         }
         if(hasStatusEffect(StatusEffects.ManticoreVenom))
         {
            _loc4_ = SceneLib.combat.teases.teaseBaseLustDamage();
            _loc2_ = statusEffectv1(StatusEffects.ManticoreVenom) * 2;
            if(this.player.perkv1(IMutationsLib.PoisonGlandIM) >= 2)
            {
               _loc2_ += tou * 0.01 * (this.player.perkv1(IMutationsLib.PoisonGlandIM) - 1);
            }
            if(this.player.hasPerk(PerkLib.ImprovedVenomGlandSu))
            {
               _loc4_ *= 2;
            }
            _loc3_ += _loc4_;
            SceneLib.combat.teaseXP(1 + SceneLib.combat.bonusExpAfterSuccesfullTease());
            statStore.addBuffObject({"tou":-_loc2_},"Poison",{"text":"Poison"});
            if(statusEffectv3(StatusEffects.ManticoreVenom) >= 1)
            {
               _loc3_ += statusEffectv3(StatusEffects.ManticoreVenom);
            }
            if(this.player.perkv1(IMutationsLib.PoisonGlandIM) >= 4)
            {
               SceneLib.combat.aPoisonGlandsMyconidSpores();
            }
         }
         if(_loc3_ > 0 && this.lustVuln != 0)
         {
            this.outputText("[Themonster] is aroused from the poison coursing through them ");
            this.teased(_loc3_ * this.lustVuln,false,true);
            this.outputText("\n\n");
         }
         if(hasStatusEffect(StatusEffects.Maleficium))
         {
            if(statusEffectv1(StatusEffects.Maleficium) <= 0)
            {
               removeStatusEffect(StatusEffects.Maleficium);
               this.outputText("<b>Enemy Maleficium effect wore off!</b>\n\n");
            }
            else
            {
               addStatusValue(StatusEffects.Maleficium,1,-1);
            }
         }
         if(hasStatusEffect(StatusEffects.IceArmor))
         {
            if(statusEffectv1(StatusEffects.IceArmor) <= 0)
            {
               removeStatusEffect(StatusEffects.IceArmor);
               this.outputText("<b>[Themonster] ice armor has thawed out.</b>\n\n");
            }
            else
            {
               addStatusValue(StatusEffects.IceArmor,1,-1);
            }
         }
         if(hasStatusEffect(StatusEffects.FlameBlade))
         {
            if(statusEffectv1(StatusEffects.FlameBlade) <= 0)
            {
               removeStatusEffect(StatusEffects.FlameBlade);
               this.outputText("<b>[Themonster]\'s Flame Blade effect wore off.</b>\n\n");
            }
            else
            {
               addStatusValue(StatusEffects.FlameBlade,1,-1);
            }
         }
         if(hasStatusEffect(StatusEffects.WinterRider))
         {
            if(statusEffectv1(StatusEffects.WinterRider) <= 0)
            {
               removeStatusEffect(StatusEffects.WinterRider);
               this.outputText("<b>[Themonster]\'s Winter Rider effect wore off.</b>\n\n");
            }
            else
            {
               addStatusValue(StatusEffects.WinterRider,1,-1);
            }
         }
         if(hasStatusEffect(StatusEffects.EnemyLoweredDamageH))
         {
            if(statusEffectv1(StatusEffects.EnemyLoweredDamageH) <= 0)
            {
               removeStatusEffect(StatusEffects.EnemyLoweredDamageH);
            }
            else
            {
               addStatusValue(StatusEffects.EnemyLoweredDamageH,1,-1);
            }
         }
         if(hasStatusEffect(StatusEffects.DefPDebuff))
         {
            if(statusEffectv1(StatusEffects.DefPDebuff) <= 0)
            {
               armorDef += statusEffectv2(StatusEffects.DefPDebuff);
               removeStatusEffect(StatusEffects.DefPDebuff);
            }
            else
            {
               addStatusValue(StatusEffects.DefPDebuff,1,-1);
            }
         }
         if(hasStatusEffect(StatusEffects.TimesBashed) && statusEffectv2(StatusEffects.TimesBashed) > 0)
         {
            addStatusValue(StatusEffects.TimesBashed,2,-1);
         }
         if(hasStatusEffect(StatusEffects.AbilityCooldownGrapple))
         {
            if(statusEffectv1(StatusEffects.AbilityCooldownGrapple) > 0)
            {
               addStatusValue(StatusEffects.AbilityCooldownGrapple,1,-1);
            }
            else
            {
               removeStatusEffect(StatusEffects.AbilityCooldownGrapple);
            }
         }
      }
      
      public function handleAwardItemText(param1:ItemType) : ItemType
      {
         if(param1 != null)
         {
            this.outputText("\nThere is " + param1.longName + " on your defeated opponent.  ");
         }
         return param1;
      }
      
      public function handleAwardText() : void
      {
         if(this.gems == 1)
         {
            this.outputText("\n\nYou snag a single gem and " + this.XP + " XP as you walk away from your victory.");
         }
         else if(this.gems > 1)
         {
            this.outputText("\n\nYou grab " + this.gems + " gems and " + this.XP + " XP from your victory.");
         }
         else if(this.gems == 0)
         {
            this.outputText("\n\nYou gain " + this.XP + " XP from the battle.");
         }
      }
      
      public function handleCombatLossText(param1:Boolean, param2:int) : int
      {
         if(!param1)
         {
            this.outputText("\n\nYou\'ll probably come to your senses in six hours or so");
            if(this.player.gems > 1 && param2 > 0)
            {
               this.outputText(", missing " + param2 + " gems.");
            }
            else if(this.player.gems == 1 && param2 > 0)
            {
               this.outputText(", missing your only gem.");
            }
            else
            {
               this.outputText(".");
            }
         }
         else
         {
            this.outputText("\n\nSomehow you came out of that alive");
            if(this.player.gems > 1)
            {
               this.outputText(", but after checking your gem pouch, you realize you\'re missing " + param2 + " gems.");
            }
            else if(this.player.gems == 1)
            {
               this.outputText(", but after checking your gem pouch, you realize you\'re missing your only gem.");
            }
            else
            {
               this.outputText(".");
            }
         }
         return 6;
      }
      
      public function prepareForCombat() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc1_ = 0.6;
         if(perkv1(IMutationsLib.TrachealSystemIM) >= 1)
         {
            this.speStat.core.value += 5 * (1 + this.newGamePlusMod());
         }
         if(perkv1(IMutationsLib.TrachealSystemIM) >= 2)
         {
            this.speStat.core.value += 10 * (1 + this.newGamePlusMod());
         }
         if(perkv1(IMutationsLib.TrachealSystemIM) >= 3)
         {
            this.speStat.core.value += 15 * (1 + this.newGamePlusMod());
         }
         if(perkv1(IMutationsLib.TrachealSystemIM) >= 4)
         {
            this.speStat.core.value += 20 * (1 + this.newGamePlusMod());
         }
         if(perkv1(IMutationsLib.MantislikeAgilityIM) >= 1)
         {
            this.speStat.core.value += 10 * (1 + this.newGamePlusMod());
         }
         if(perkv1(IMutationsLib.MantislikeAgilityIM) >= 2)
         {
            this.speStat.core.value += 20 * (1 + this.newGamePlusMod());
         }
         if(level > 25)
         {
            _loc1_ += 0.3 * (int(level - 1) / 25);
         }
         if(hasPerk(PerkLib.LimitBreakerFlesh1stStage))
         {
            this.bonusAscStr += 0.1 * str * this.newGamePlusMod();
            this.bonusAscTou += 0.1 * tou * this.newGamePlusMod();
            this.bonusAscSpe += 0.1 * spe * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.LimitBreakerFlesh2ndStage))
         {
            this.bonusAscStr += 0.2 * str * this.newGamePlusMod();
            this.bonusAscTou += 0.2 * tou * this.newGamePlusMod();
            this.bonusAscSpe += 0.2 * spe * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.LimitBreakerFlesh3rdStage))
         {
            this.bonusAscStr += 0.3 * str * this.newGamePlusMod();
            this.bonusAscTou += 0.3 * tou * this.newGamePlusMod();
            this.bonusAscSpe += 0.3 * spe * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.LimitBreakerPsyche1stStage))
         {
            this.bonusAscInt += 0.1 * inte * this.newGamePlusMod();
            this.bonusAscWis += 0.1 * wis * this.newGamePlusMod();
            this.bonusAscLib += 0.1 * lib * this.newGamePlusMod();
            this.bonusAscSen += 10 * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.LimitBreakerPsyche2ndStage))
         {
            this.bonusAscInt += 0.2 * inte * this.newGamePlusMod();
            this.bonusAscWis += 0.2 * wis * this.newGamePlusMod();
            this.bonusAscLib += 0.2 * lib * this.newGamePlusMod();
            this.bonusAscSen += 20 * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.LimitBreakerPsyche3rdStage))
         {
            this.bonusAscInt += 0.3 * inte * this.newGamePlusMod();
            this.bonusAscWis += 0.3 * wis * this.newGamePlusMod();
            this.bonusAscLib += 0.3 * lib * this.newGamePlusMod();
            this.bonusAscSen += 30 * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.ChimericalBodyInitialStage))
         {
            this.bonusAscTou += 0.05 * tou * this.newGamePlusMod();
            this.bonusAscLib += 0.05 * lib * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.ChimericalBodySemiBasicStage))
         {
            this.bonusAscStr += 0.05 * str * this.newGamePlusMod();
            this.bonusAscSpe += 0.05 * spe * this.newGamePlusMod();
            this.bonusAscInt += 0.05 * inte * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.ChimericalBodyBasicStage))
         {
            this.bonusAscStr += 0.05 * str * this.newGamePlusMod();
            this.bonusAscTou += 0.05 * tou * this.newGamePlusMod();
            this.bonusAscSpe += 0.05 * spe * this.newGamePlusMod();
            this.bonusAscInt += 0.05 * inte * this.newGamePlusMod();
            this.bonusAscWis += 0.1 * wis * this.newGamePlusMod();
            this.bonusAscSen += 5 * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.ChimericalBodyImprovedStage))
         {
            this.bonusAscStr += 0.05 * str * this.newGamePlusMod();
            this.bonusAscTou += 0.05 * tou * this.newGamePlusMod();
            this.bonusAscSpe += 0.05 * spe * this.newGamePlusMod();
            this.bonusAscInt += 0.05 * inte * this.newGamePlusMod();
            this.bonusAscWis += 0.05 * wis * this.newGamePlusMod();
            this.bonusAscLib += 0.1 * lib * this.newGamePlusMod();
            this.bonusAscSen += 5 * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.ChimericalBodySemiAdvancedStage))
         {
            this.bonusAscStr += 0.1 * str * this.newGamePlusMod();
            this.bonusAscTou += 0.1 * tou * this.newGamePlusMod();
            this.bonusAscSpe += 0.05 * spe * this.newGamePlusMod();
            this.bonusAscInt += 0.05 * inte * this.newGamePlusMod();
            this.bonusAscWis += 0.05 * wis * this.newGamePlusMod();
            this.bonusAscLib += 0.05 * lib * this.newGamePlusMod();
            this.bonusAscSen += 5 * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.ChimericalBodyAdvancedStage))
         {
            this.bonusAscStr += 0.1 * str * this.newGamePlusMod();
            this.bonusAscTou += 0.1 * tou * this.newGamePlusMod();
            this.bonusAscSpe += 0.15 * spe * this.newGamePlusMod();
            this.bonusAscInt += 0.05 * inte * this.newGamePlusMod();
            this.bonusAscWis += 0.1 * wis * this.newGamePlusMod();
            this.bonusAscSen += 5 * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.ChimericalBodySuperiorStage))
         {
            this.bonusAscStr += 0.1 * str * this.newGamePlusMod();
            this.bonusAscTou += 0.1 * tou * this.newGamePlusMod();
            this.bonusAscSpe += 0.1 * spe * this.newGamePlusMod();
            this.bonusAscInt += 0.1 * inte * this.newGamePlusMod();
            this.bonusAscWis += 0.1 * wis * this.newGamePlusMod();
            this.bonusAscLib += 0.05 * lib * this.newGamePlusMod();
            this.bonusAscSen += 5 * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.ChimericalBodySemiPeerlessStage))
         {
            this.bonusAscStr += 0.15 * str * this.newGamePlusMod();
            this.bonusAscTou += 0.15 * tou * this.newGamePlusMod();
            this.bonusAscSpe += 0.15 * spe * this.newGamePlusMod();
            this.bonusAscInt += 0.05 * inte * this.newGamePlusMod();
            this.bonusAscWis += 0.05 * wis * this.newGamePlusMod();
            this.bonusAscLib += 0.1 * lib * this.newGamePlusMod();
            this.bonusAscSen += 10 * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.ChimericalBodyPeerlessStage))
         {
            this.bonusAscStr += 0.15 * str * this.newGamePlusMod();
            this.bonusAscTou += 0.15 * tou * this.newGamePlusMod();
            this.bonusAscSpe += 0.15 * spe * this.newGamePlusMod();
            this.bonusAscInt += 0.1 * inte * this.newGamePlusMod();
            this.bonusAscWis += 0.1 * wis * this.newGamePlusMod();
            this.bonusAscLib += 0.05 * lib * this.newGamePlusMod();
            this.bonusAscSen += 10 * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.ChimericalBodyEpicStage))
         {
            this.bonusAscStr += 0.1 * str * this.newGamePlusMod();
            this.bonusAscTou += 0.1 * tou * this.newGamePlusMod();
            this.bonusAscSpe += 0.1 * spe * this.newGamePlusMod();
            this.bonusAscInt += 0.2 * inte * this.newGamePlusMod();
            this.bonusAscWis += 0.2 * wis * this.newGamePlusMod();
            this.bonusAscLib += 0.15 * lib * this.newGamePlusMod();
            this.bonusAscSen += 15 * this.newGamePlusMod();
         }
         this.bonusAscStr += _loc1_ * str * this.newGamePlusMod();
         this.bonusAscTou += _loc1_ * tou * this.newGamePlusMod();
         this.bonusAscSpe += _loc1_ * spe * this.newGamePlusMod();
         this.bonusAscInt += _loc1_ * inte * this.newGamePlusMod();
         this.bonusAscWis += _loc1_ * wis * this.newGamePlusMod();
         this.bonusAscLib += _loc1_ * lib * this.newGamePlusMod();
         this.bonusAscSen += _loc1_ * sens * this.newGamePlusMod();
         this.bonusAscStr = Math.round(this.bonusAscStr);
         this.bonusAscTou = Math.round(this.bonusAscTou);
         this.bonusAscSpe = Math.round(this.bonusAscSpe);
         this.bonusAscInt = Math.round(this.bonusAscInt);
         this.bonusAscWis = Math.round(this.bonusAscWis);
         this.bonusAscLib = Math.round(this.bonusAscLib);
         this.bonusAscSen = Math.round(this.bonusAscSen);
         this.strStat.core.value += this.bonusAscStr;
         this.touStat.core.value += this.bonusAscTou;
         this.speStat.core.value += this.bonusAscSpe;
         this.intStat.core.value += this.bonusAscInt;
         this.wisStat.core.value += this.bonusAscWis;
         this.libStat.core.value += this.bonusAscLib;
         statStore.addBuff("sens",this.bonusAscSen,"Ascension",{});
         _loc2_ = 0;
         this.strStat.core.value += _loc2_;
         this.touStat.core.value += _loc2_;
         this.speStat.core.value += _loc2_;
         _loc3_ = 0;
         this.intStat.core.value += _loc3_;
         this.wisStat.core.value += _loc3_;
         this.libStat.core.value += _loc3_;
         statStore.addBuff("sens",_loc3_,"AscensionMultiplier",{});
         this.bonusAscMaxHP += this.bonusAscStr + this.bonusAscTou + this.bonusAscSpe + this.bonusAscInt + this.bonusAscWis + this.bonusAscLib + this.bonusAscSen;
         if(level > 10)
         {
            this.bonusAscMaxHP *= int((level / 10 + 1) * 3);
         }
         weaponAttack += (1 + int(weaponAttack / 5)) * 3 * this.newGamePlusMod();
         if(weaponRangeAttack > 0)
         {
            weaponRangeAttack += (1 + int(weaponRangeAttack / 5)) * 3 * this.newGamePlusMod();
         }
         if(hasPerk(PerkLib.ToughHide))
         {
            armorDef += 2 * (1 + this.newGamePlusMod());
            armorMDef += 1 * (1 + this.newGamePlusMod());
         }
         if(hasPerk(PerkLib.FeralArmor))
         {
            armorDef += Math.round(tou / 20);
            armorMDef += Math.round(tou / 20);
         }
         if(hasPerk(PerkLib.FleshBodyApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               armorDef += 4 * (1 + this.newGamePlusMod());
               armorMDef += 4 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               armorDef += 4 * (1 + this.newGamePlusMod());
               armorMDef += 4 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               armorDef += 4 * (1 + this.newGamePlusMod());
               armorMDef += 4 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodyWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               armorDef += 6 * (1 + this.newGamePlusMod());
               armorMDef += 6 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               armorDef += 6 * (1 + this.newGamePlusMod());
               armorMDef += 6 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               armorDef += 6 * (1 + this.newGamePlusMod());
               armorMDef += 6 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodyElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               armorDef += 8 * (1 + this.newGamePlusMod());
               armorMDef += 8 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               armorDef += 8 * (1 + this.newGamePlusMod());
               armorMDef += 8 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               armorDef += 8 * (1 + this.newGamePlusMod());
               armorMDef += 8 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodyOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               armorDef += 10 * (1 + this.newGamePlusMod());
               armorMDef += 10 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               armorDef += 10 * (1 + this.newGamePlusMod());
               armorMDef += 10 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               armorDef += 10 * (1 + this.newGamePlusMod());
               armorMDef += 10 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodyTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               armorDef += 12 * (1 + this.newGamePlusMod());
               armorMDef += 12 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               armorDef += 10 * (1 + this.newGamePlusMod());
               armorMDef += 10 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               armorDef += 10 * (1 + this.newGamePlusMod());
               armorMDef += 10 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               armorDef += 10 * (1 + this.newGamePlusMod());
               armorMDef += 10 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               armorDef += 15 * (1 + this.newGamePlusMod());
               armorMDef += 15 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               armorDef += 15 * (1 + this.newGamePlusMod());
               armorMDef += 15 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               armorDef += 15 * (1 + this.newGamePlusMod());
               armorMDef += 15 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               armorDef += 20 * (1 + this.newGamePlusMod());
               armorMDef += 20 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               armorDef += 20 * (1 + this.newGamePlusMod());
               armorMDef += 20 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               armorDef += 20 * (1 + this.newGamePlusMod());
               armorMDef += 20 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               armorDef += 25 * (1 + this.newGamePlusMod());
               armorMDef += 25 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               armorDef += 25 * (1 + this.newGamePlusMod());
               armorMDef += 25 * (1 + this.newGamePlusMod());
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               armorDef += 25 * (1 + this.newGamePlusMod());
               armorMDef += 25 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               armorDef += 30 * (1 + this.newGamePlusMod());
               armorMDef += 30 * (1 + this.newGamePlusMod());
            }
         }
         if(hasPerk(PerkLib.EnemyTrueDemon))
         {
            armorMDef += 30;
         }
         armorDef += int(1 + armorDef / 10) * 3 * this.newGamePlusMod();
         armorMDef += int(1 + armorMDef / 10) * 3 * this.newGamePlusMod();
         if(hasPerk(PerkLib.EpicStrength))
         {
            this.strStat.core.value += Math.round(this.strStat.core.value * 0.35);
         }
         if(hasPerk(PerkLib.LegendaryStrength))
         {
            this.strStat.core.value += Math.round(this.strStat.core.value * 0.5);
         }
         if(hasPerk(PerkLib.MythicalStrength))
         {
            this.strStat.core.value += Math.round(this.strStat.core.value * 0.65);
         }
         if(hasPerk(PerkLib.EpicToughness))
         {
            this.touStat.core.value += Math.round(this.touStat.core.value * 0.35);
         }
         if(hasPerk(PerkLib.LegendaryToughness))
         {
            this.touStat.core.value += Math.round(this.touStat.core.value * 0.5);
         }
         if(hasPerk(PerkLib.MythicalToughness))
         {
            this.touStat.core.value += Math.round(this.touStat.core.value * 0.65);
         }
         if(hasPerk(PerkLib.EpicSpeed))
         {
            this.speStat.core.value += Math.round(this.speStat.core.value * 0.35);
         }
         if(hasPerk(PerkLib.LegendarySpeed))
         {
            this.speStat.core.value += Math.round(this.speStat.core.value * 0.5);
         }
         if(hasPerk(PerkLib.MythicalSpeed))
         {
            this.speStat.core.value += Math.round(this.speStat.core.value * 0.65);
         }
         if(hasPerk(PerkLib.EpicIntelligence))
         {
            this.intStat.core.value += Math.round(this.intStat.core.value * 0.35);
         }
         if(hasPerk(PerkLib.LegendaryIntelligence))
         {
            this.intStat.core.value += Math.round(this.intStat.core.value * 0.5);
         }
         if(hasPerk(PerkLib.MythicalIntelligence))
         {
            this.intStat.core.value += Math.round(this.intStat.core.value * 0.65);
         }
         if(hasPerk(PerkLib.EpicWisdom))
         {
            this.wisStat.core.value += Math.round(this.wisStat.core.value * 0.35);
         }
         if(hasPerk(PerkLib.LegendaryWisdom))
         {
            this.wisStat.core.value += Math.round(this.wisStat.core.value * 0.5);
         }
         if(hasPerk(PerkLib.MythicalWisdom))
         {
            this.wisStat.core.value += Math.round(this.wisStat.core.value * 0.65);
         }
         if(hasPerk(PerkLib.EpicLibido))
         {
            this.libStat.core.value += Math.round(this.libStat.core.value * 0.35);
         }
         if(hasPerk(PerkLib.LegendaryLibido))
         {
            this.libStat.core.value += Math.round(this.libStat.core.value * 0.5);
         }
         if(hasPerk(PerkLib.MythicalLibido))
         {
            this.libStat.core.value += Math.round(this.libStat.core.value * 0.65);
         }
         if(hasPerk(PerkLib.ArmorMaster))
         {
            armorDef += Math.round(this.speStat.core.value / 50);
            armorMDef += Math.round(this.speStat.core.value / 50);
         }
         if(hasPerk(PerkLib.EnemyHugeType))
         {
            this.strStat.core.value += Math.round(this.strStat.core.value * 0.25);
            this.touStat.core.value += Math.round(this.touStat.core.value * 0.3);
            this.speStat.core.value += Math.round(this.speStat.core.value * 0.2);
            weaponAttack += Math.round(weaponAttack * 0.2);
            if(weaponRangeAttack > 0)
            {
               weaponRangeAttack += Math.round(weaponRangeAttack * 0.2);
            }
            armorDef += Math.round(armorDef * 0.1);
            armorMDef += Math.round(armorMDef * 0.1);
         }
         if(hasPerk(PerkLib.EnemyGigantType))
         {
            this.strStat.core.value += Math.round(this.strStat.core.value * 1.25);
            this.touStat.core.value += Math.round(this.touStat.core.value * 1.5);
            this.speStat.core.value += Math.round(this.speStat.core.value * 0.8);
            weaponAttack *= 2;
            if(weaponRangeAttack > 0)
            {
               weaponRangeAttack *= 2;
            }
            armorDef += Math.round(armorDef * 0.5);
            armorMDef += Math.round(armorMDef * 0.5);
         }
         if(hasPerk(PerkLib.EnemyColossalType))
         {
            this.strStat.core.value += Math.round(this.strStat.core.value * 6.25);
            this.touStat.core.value += Math.round(this.touStat.core.value * 7.5);
            this.speStat.core.value += Math.round(this.speStat.core.value * 3.2);
            weaponAttack += Math.round(weaponAttack * 5);
            if(weaponRangeAttack > 0)
            {
               weaponRangeAttack += Math.round(weaponRangeAttack * 5);
            }
            armorDef += Math.round(armorDef * 2.5);
            armorMDef += Math.round(armorMDef * 2.5);
         }
         if(hasPerk(PerkLib.EnemyTrueDemon) && !hasPerk(PerkLib.EnemyTrueAngel))
         {
            this.cor += 1 + rand(50);
         }
         if(!hasPerk(PerkLib.EnemyTrueDemon) && hasPerk(PerkLib.EnemyTrueAngel))
         {
            this.cor -= 1 + rand(50);
         }
         if(level < 9)
         {
            if(hasPerk(PerkLib.EnemyForBeginnersType))
            {
               this.lust *= 0.1;
            }
            else
            {
               this.lust *= 0.6;
            }
            this.lust = Math.round(this.lust);
         }
      }
   }
}

